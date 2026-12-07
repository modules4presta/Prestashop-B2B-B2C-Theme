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
    var submitted = null;

    // The tap that loads the bundle reaches a control before its handler is
    // bound. Until the bundle runs, a click on a control (a button, a checkbox
    // or radio, a Bootstrap toggle, anything marked data-delay-replay) is held
    // whole – no native action, no handler – and clicked again once: a script
    // bound early (the header) and one in the bundle then each act once, a
    // submit button sends its form through the field checks, a checkbox
    // changes once.
    document.addEventListener('click', function (event) {
      if (bound || !event.target.closest) {
        return;
      }
      var control = event.target.closest('[data-delay-replay], [data-bs-toggle], button:not([disabled]), [role="button"], input[type="checkbox"], input[type="radio"], input[type="submit"]');
      if (control) {
        event.preventDefault();
        event.stopImmediatePropagation();
        replay = control;
      }
    }, true);

    // A form sent with Enter before the bundle runs is held the same way.
    document.addEventListener('submit', function (event) {
      if (!bound) {
        event.preventDefault();
        submitted = { form: event.target, submitter: event.submitter || null };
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
        } else if (submitted) {
          if (submitted.form.requestSubmit) {
            submitted.form.requestSubmit(submitted.submitter);
          } else {
            submitted.form.submit();
          }
        }
        submitted = null;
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
