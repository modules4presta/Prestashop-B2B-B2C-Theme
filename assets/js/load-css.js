/**
 * Applies the stylesheets parked in <noscript id="m4p-deferred-css"> once the first frame is painted, in
 * the noscript's place so the cascade order stays. The inlined critical CSS styles the first screen.
 */
(function () {
  'use strict';

  var parked = document.getElementById('m4p-deferred-css');
  if (!parked) {
    return;
  }

  function apply() {
    parked.insertAdjacentHTML('beforebegin', parked.textContent);
    parked.parentNode.removeChild(parked);
  }

  window.requestAnimationFrame(function () {
    window.setTimeout(apply, 0);
  });
})();
