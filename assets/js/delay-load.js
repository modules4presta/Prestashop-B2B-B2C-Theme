/**
 * Delays every bottom <script data-delay-src> until the first user
 * interaction. ~75% of the JS bundle is unused before any interaction
 * (Lighthouse "unused JavaScript" / TBT), and the page is fully
 * server-rendered, so nothing visible depends on it.
 *
 * While the delayed scripts load, document.readyState is masked as "loading".
 * Without it, jQuery sees a finished document and schedules its ready queue on
 * a timer that can run *between* two injected files — core.js then executed its
 * `$(() => prestashop.on(...))` blocks before theme.js had mixed EventEmitter
 * into window.prestashop, so those handlers died with "prestashop.on is not a
 * function" (killing e.g. the ajax listing: facet clicks and pagination emitted
 * updateFacets, nothing fetched, the spinner overlay never went away).
 * Masking makes every readyState-guarded init wait for the synthetic
 * DOMContentLoaded below instead, i.e. until the whole bundle has executed —
 * the same ordering the page has without delaying.
 *
 * DOMContentLoaded and load are then re-dispatched: the real ones fired long
 * before injection, and theme.js binds raw (unguarded) listeners to them.
 *
 * window.m4pInteracted lets the interaction-gated features inside the bundle
 * (hero slider cycle, advanced popup, wishlist chunks) start immediately
 * instead of waiting for a second interaction.
 */
(function () {
  'use strict';

  var events = ['mousemove', 'touchstart', 'keydown', 'wheel', 'scroll', 'pointerdown'];
  var fired = false;

  function maskReadyState() {
    try {
      Object.defineProperty(document, 'readyState', {
        configurable: true,
        get: function () {
          return 'loading';
        },
      });
      return function () {
        delete document.readyState; // back to the native Document getter
      };
    } catch (e) {
      return function () {};
    }
  }

  function go() {
    if (fired) {
      return;
    }
    fired = true;
    events.forEach(function (name) {
      window.removeEventListener(name, go);
    });
    window.m4pInteracted = true;

    var pending = document.querySelectorAll('script[data-delay-src]');
    if (!pending.length) {
      return;
    }

    var unmask = maskReadyState();
    var done = false;
    var bound = false;
    var replay = null;

    // The tap that loads the bundle reaches a control before its handler is
    // bound, so a Bootstrap toggle or a control marked data-delay-replay is
    // clicked again afterwards. A submit button or a link waits for that replay
    // instead of acting natively (e.g. "Add to cart" posting the form).
    document.addEventListener('click', function (event) {
      if (!bound && event.target.closest) {
        replay = event.target.closest('[data-delay-replay], [data-bs-toggle]');
        if (replay && (replay.type === 'submit' || replay.tagName === 'A')) {
          event.preventDefault();
        }
      }
    }, true);

    function finish() {
      if (done) {
        return;
      }
      done = true;
      unmask();
      document.dispatchEvent(new Event('DOMContentLoaded', { bubbles: true }));
      window.dispatchEvent(new Event('load'));
      // jQuery runs its ready queue on a timer, so core.js binds e.g. the
      // add-to-cart handler only after this task: clicks until then are held too.
      setTimeout(function () {
        bound = true;
        if (replay) {
          replay.click();
          replay = null;
        }
      }, 0);
    }

    var last = null;
    for (var i = 0; i < pending.length; i++) {
      var script = document.createElement('script');
      script.src = pending[i].getAttribute('data-delay-src');
      script.async = false; // keep execution order of the original markup
      document.body.appendChild(script);
      last = script;
    }

    // 'error' too: a single 404 must not leave readyState masked forever.
    last.addEventListener('load', finish);
    last.addEventListener('error', finish);
  }

  events.forEach(function (name) {
    window.addEventListener(name, go, { passive: true });
  });
})();
