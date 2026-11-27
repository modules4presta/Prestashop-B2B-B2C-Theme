/**
 * Applies the stylesheets parked in <noscript id="m4p-deferred-css"> once the first frame is painted, in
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

  window.requestAnimationFrame(function () {
    window.setTimeout(apply, 0);
  });
})();
