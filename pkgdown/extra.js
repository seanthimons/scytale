// Used only by the downloadable build. Keep pkgdown's own search interface.
function scytaleLocalSearch(entries) {
  const root = document.currentScript.src;
  for (const entry of entries) entry.path = new URL(entry.path, root).href;
  document.addEventListener("DOMContentLoaded", () => {
    const input = document.getElementById("search-input");
    if (input) {
      input.dataset.searchIndex = "data:application/json," +
        encodeURIComponent(JSON.stringify(entries));
    }
  });
}
