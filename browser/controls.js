const site = document.querySelector('#site');
const all = document.querySelector('#all');
const statusLine = document.querySelector('#status');
const everywhere = chrome.runtime.getManifest().optional_host_permissions;
let here;
let granted = [];

async function showAccess() {
  const {origins = []} = await chrome.permissions.getAll();
  granted = origins.filter(origin => /^https?:\/\//.test(origin));
  const global = everywhere.every(origin => granted.includes(origin));
  const onSite = granted.includes(here);
  site.disabled = !here || global;
  site.textContent = global ? 'Enabled on all websites' :
    onSite ? 'Disable on this site' : 'Enable on this site';
  all.textContent = global ? 'Remove all website access' : 'Enable on all websites';
  all.disabled = false;
}

async function change(origins, remove) {
  site.disabled = all.disabled = true;
  try {
    const accepted = remove ? await chrome.permissions.remove({origins}) :
      await chrome.permissions.request({origins});
    if (!accepted) {
      statusLine.textContent = 'Access unchanged.';
    } else if (await chrome.runtime.sendMessage('sync')) {
      statusLine.textContent = 'Refresh open pages to apply the change.';
    } else {
      statusLine.textContent = 'Could not apply the change. Reload the extension.';
    }
  } catch {
    statusLine.textContent = 'This browser could not change site access.';
  } finally {
    await showAccess();
  }
}

site.onclick = () => change([here], granted.includes(here));
all.onclick = () => everywhere.every(origin => granted.includes(origin))
  ? change(granted, true) : change(everywhere, false);

async function init() {
  const [tab] = await chrome.tabs.query({active: true, currentWindow: true});
  const url = tab?.url && new URL(tab.url);
  if (url && ['http:', 'https:'].includes(url.protocol)) {
    here = url.protocol + '//' + url.hostname + '/*';
  }
  document.querySelector('#host').textContent = here ? url.hostname : 'Open a regular web page to choose a site.';
  await showAccess();
}
init();
