/**
 * Arrow buttons for product rails ([data-rail-scope] holds the .rail-controls and
 * one or more rails; the visible one scrolls). Loaded deferred outside the
 * interaction-delayed bundle, so the arrows work on the first click.
 */
(function () {
  'use strict';

  var smooth = window.matchMedia('(prefers-reduced-motion: reduce)').matches ? 'auto' : 'smooth';

  function visibleTrack(scope) {
    // Tabs: the panel of the checked radio, even while the previous one is still fading out.
    var checked = scope.querySelector('input[type="radio"]:checked');
    var panel = checked && scope.querySelector('[data-rail-tab="' + checked.id + '"]');
    var own = panel && panel.querySelector('.product-rail__track');
    if (own) { return own; }
    var tracks = scope.querySelectorAll('.product-rail__track');
    for (var i = 0; i < tracks.length; i++) {
      if (tracks[i].getClientRects().length) { return tracks[i]; }
    }
    return null;
  }

  function syncButtons(scope) {
    var track = visibleTrack(scope);
    var buttons = scope.querySelectorAll('[data-rail-step]');
    var max = track ? track.scrollWidth - track.clientWidth : 0;
    for (var i = 0; i < buttons.length; i++) {
      var forward = buttons[i].getAttribute('data-rail-step') === '1';
      buttons[i].disabled = !track || max <= 2 || (forward ? track.scrollLeft >= max - 2 : track.scrollLeft <= 2);
    }
  }

  function init(scope) {
    var scheduled = false;
    function schedule() {
      if (scheduled) { return; }
      scheduled = true;
      window.requestAnimationFrame(function () { scheduled = false; syncButtons(scope); });
    }

    scope.addEventListener('click', function (event) {
      var button = event.target.closest('[data-rail-step]');
      var track = button && visibleTrack(scope);
      if (!track) { return; }
      var step = parseInt(button.getAttribute('data-rail-step'), 10);
      track.scrollBy({ left: track.clientWidth * 0.8 * step, behavior: smooth });
    });
    scope.addEventListener('scroll', schedule, { capture: true, passive: true });
    scope.addEventListener('change', schedule);
    // Track sizes change with the window and when the stylesheet arrives after the first paint.
    if ('ResizeObserver' in window) {
      var observer = new ResizeObserver(schedule);
      Array.prototype.forEach.call(scope.querySelectorAll('.product-rail__track'), function (track) { observer.observe(track); });
    } else {
      window.addEventListener('resize', schedule);
      window.addEventListener('load', schedule);
    }
    schedule();
  }

  /* Tabs: one indicator slides under the checked label (motion in product-rails.css). Placed without motion at the
     start, after a resize and once the fonts have loaded; it scrolls with the tab bar on phones. */
  function initIndicator(scope) {
    var ind = scope.querySelector('.rail-tabs__ind');
    var bar = ind && ind.parentNode;
    if (!bar) { return; }

    function place(snap) {
      var checked = scope.querySelector('input[type="radio"]:checked');
      var label = checked && bar.querySelector('label[for="' + checked.id + '"]');
      if (!label) { return; }
      var box = bar.getBoundingClientRect();
      var rect = label.getBoundingClientRect();
      if (snap) { ind.classList.add('is-snap'); }
      ind.style.setProperty('--ix', (rect.left - box.left + bar.scrollLeft) + 'px');
      ind.style.setProperty('--iw', rect.width + 'px');
      if (snap) {
        ind.getBoundingClientRect();
        ind.classList.remove('is-snap');
      }
      bar.classList.add('has-ind');
    }

    scope.addEventListener('change', function () { place(false); });
    if ('ResizeObserver' in window) {
      new ResizeObserver(function () { place(true); }).observe(bar);
    } else {
      window.addEventListener('resize', function () { place(true); });
    }
    if (document.fonts && document.fonts.ready) {
      document.fonts.ready.then(function () { place(true); });
    }
    place(true);
  }

  var scopes = document.querySelectorAll('[data-rail-scope]');
  for (var i = 0; i < scopes.length; i++) {
    init(scopes[i]);
    initIndicator(scopes[i]);
  }
})();
