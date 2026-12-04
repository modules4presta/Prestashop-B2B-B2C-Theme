/**
 * Applies the stylesheets parked in <noscript id="m4p-deferred-css"> once the first frame with content is painted, in
 * the noscript's place so the cascade order stays. The inlined critical CSS styles the first screen.
 * Transitions stay off (critical-root.css) until the stylesheets have been applied for a frame, or every
 * colour the critical CSS leaves out would animate in.
 */
(function () {
  'use strict';

  var parked = document.getElementById('m4p-deferred-css');

  function ready() {
    document.documentElement.classList.add('m4p-css-ready');
  }

  if (!parked) {
    ready();
    return;
  }

  function apply() {
    var fragment = document.createRange().createContextualFragment(parked.textContent);
    var links = fragment.querySelectorAll('link[rel="stylesheet"]');
    var pending = links.length;

    function settle() {
      pending -= 1;
      if (pending === 0) {
        window.requestAnimationFrame(function () { window.requestAnimationFrame(ready); });
      }
    }

    Array.prototype.forEach.call(links, function (link) {
      link.addEventListener('load', settle);
      link.addEventListener('error', settle);
    });
    parked.parentNode.replaceChild(fragment, parked);
    if (!links.length) {
      ready();
    }
  }

  var applied = false;

  function applyOnce() {
    if (applied) { return; }
    applied = true;
    window.setTimeout(apply, 0);
  }

  // A page that does not open at the top waits hidden under the header (css-wait.js): no reason to wait for its LCP.
  if (document.documentElement.classList.contains('m4p-css-wait')) {
    applyOnce();
    return;
  }

  // The first Largest Contentful Paint candidate marks the first frame with content: a frame painted earlier may
  // hold no text or image yet, and stylesheets requested before it would count towards the LCP of the page.
  var types = window.PerformanceObserver && PerformanceObserver.supportedEntryTypes;
  if (types && types.indexOf('largest-contentful-paint') !== -1) {
    var observer = new PerformanceObserver(function () {
      observer.disconnect();
      applyOnce();
    });
    observer.observe({ type: 'largest-contentful-paint', buffered: true });
    window.setTimeout(applyOnce, 3000);
  } else {
    window.requestAnimationFrame(applyOnce);
  }
})();
