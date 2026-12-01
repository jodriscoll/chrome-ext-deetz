const why = new URLSearchParams(location.search).get('why') === 'file' ? 'file' : 'blocked';
document.getElementById(why).hidden = false;
document.getElementById('settings').addEventListener('click', () => {
  chrome.tabs.create({ url: `chrome://extensions/?id=${chrome.runtime.id}` });
  window.close();
});
