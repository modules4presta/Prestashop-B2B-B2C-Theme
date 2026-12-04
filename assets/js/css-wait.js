/**
 * Inlined in <head> of the pages with a critical stylesheet, before their first paint. The critical CSS styles the
 * top of the page only, so a page that does not open at the top (reload or back with a restored scroll, an anchor)
 * would show unstyled sections that jump once the full stylesheets apply. Such a page hides what is under the header
 * until load-css.js marks the stylesheets applied (m4p-css-ready), and load-css.js applies them at once.
 */
(function () {
  var nav = window.performance && performance.getEntriesByType ? performance.getEntriesByType('navigation')[0] : null;
  var type = nav ? nav.type : '';
  if (type !== 'reload' && type !== 'back_forward' && !location.hash && !window.scrollY) {
    return;
  }
  var root = document.documentElement;
  root.classList.add('m4p-css-wait');
  window.setTimeout(function () { root.classList.remove('m4p-css-wait'); }, 3000);
})();
