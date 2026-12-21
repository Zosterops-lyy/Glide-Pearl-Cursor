// Keep one registration in sync with the browser's persistent site grants.
// No tab history or separate copy of the list of sites is needed.
const id = 'glide-pearl';
async function reconcile() {
  const {origins = []} = await chrome.permissions.getAll();
  const matches = origins.filter(origin => /^https?:\/\//.test(origin)).sort();
  const [current] = await chrome.scripting.getRegisteredContentScripts({ids: [id]});
  if (!matches.length) {
    if (current) await chrome.scripting.unregisterContentScripts({ids: [id]});
    return;
  }
  const rule = {id, matches, css: ['pearl.css'], js: ['pearl.js'],
    runAt: 'document_start', allFrames: true, persistAcrossSessions: true};
  if (!current) await chrome.scripting.registerContentScripts([rule]);
  else await chrome.scripting.updateContentScripts([rule]);
}

let pending = Promise.resolve();
function syncSites() {
  pending = pending.then(reconcile, reconcile);
  return pending;
}
chrome.permissions.onAdded.addListener(syncSites);
chrome.permissions.onRemoved.addListener(syncSites);
chrome.runtime.onInstalled.addListener(syncSites);
chrome.runtime.onStartup.addListener(syncSites);
chrome.runtime.onMessage.addListener((message, sender, reply) => {
  if (message !== 'sync' || sender.id !== chrome.runtime.id) return;
  syncSites().then(() => reply(true), () => reply(false));
  return true;
});
