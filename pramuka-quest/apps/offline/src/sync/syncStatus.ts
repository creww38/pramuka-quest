export function registerSyncStatus() {
  const btn = document.getElementById("sync-btn");
  const label = document.getElementById("sync-label");
  if (!btn || !label) return;

  const update = () => {
    const online = navigator.onLine;
    btn.dataset.status = online ? "online" : "offline";
    label.textContent = online ? "ONLINE" : "OFFLINE";
  };

  window.addEventListener("online", update);
  window.addEventListener("offline", update);
  update();
}
