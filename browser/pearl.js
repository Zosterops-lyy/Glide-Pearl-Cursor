// Only read CSS cursor keywords. No text, coordinates, storage, messaging or network.
(() => {
  'use strict';
  const roles = new Set(['col-resize','row-resize','cell','vertical-text',
    'zoom-in','zoom-out','grab','grabbing','copy','alias','context-menu']);
  const attr = 'data-glide-pearl';
  let marked = null, current = null, queued = false, held = false;

  function clear() {
    if (marked) marked.removeAttribute(attr);
    marked = null;
  }
  function update() {
    queued = false;
    clear();
    if (!current?.isConnected) return;
    const role = getComputedStyle(current).cursor;
    if (roles.has(role)) {
      current.setAttribute(attr, role);
      marked = current;
    }
  }
  function schedule() {
    if (!queued) {
      queued = true;
      requestAnimationFrame(update);
    }
  }
  function enter(e) {
    if (e.pointerType === 'touch') return;
    const target = e.target;
    if (!(target instanceof Element)) return;
    if (current !== target) {
      clear();
      current = target;
      update();
    }
    schedule();
  }
  function leave() {
    current = null;
    held = false;
    clear();
  }
  function listen(type, fn) {
    window.addEventListener(type, fn, { capture: true, passive: true });
  }
  listen('pointerover', enter);
  listen('pointerdown', e => { held = true; enter(e); });
  listen('pointerup', e => { held = false; enter(e); });
  listen('pointermove', e => {
    if (current !== e.target) enter(e);
    else if (held || !marked) schedule();
  });
  listen('pointerout', e => { if (!e.relatedTarget) leave(); });
  listen('pointercancel', leave);
  listen('blur', leave);
  listen('pagehide', leave);
})();
