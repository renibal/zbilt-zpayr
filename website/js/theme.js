// Explicit light/dark toggle. The page defaults to the visitor's OS
// preference (prefers-color-scheme, handled entirely in CSS) — this only
// takes over once the visitor clicks the toggle, storing the explicit
// choice so it sticks across visits. The very first paint's flash-of-
// wrong-theme is avoided by a tiny inline script in <head> that applies
// any saved choice before the stylesheet renders (see each page's <head>).
(function () {
  var STORAGE_KEY = 'zpayr-theme';

  function currentlyDark() {
    var explicit = document.documentElement.getAttribute('data-theme');
    if (explicit === 'dark') return true;
    if (explicit === 'light') return false;
    return window.matchMedia('(prefers-color-scheme: dark)').matches;
  }

  function init() {
    var button = document.getElementById('theme-toggle');
    if (!button) return;
    button.addEventListener('click', function () {
      var next = currentlyDark() ? 'light' : 'dark';
      document.documentElement.setAttribute('data-theme', next);
      try {
        localStorage.setItem(STORAGE_KEY, next);
      } catch (e) {
        // Private browsing / storage disabled — the choice just won't
        // persist across visits, which is a fine fallback.
      }
    });
  }

  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', init);
  } else {
    init();
  }
})();
