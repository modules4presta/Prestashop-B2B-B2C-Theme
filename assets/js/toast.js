/**
 * Toasts: the message component (.m4p-msg) floating in the #notifications stack.
 * Server notifications rendered by _partials/notifications.tpl and toasts added
 * here hide after 5 s; hovering or focusing the stack pauses every timer.
 *
 *   window.m4pToast.show('Saved', {type: 'success', title: 'Address'});
 *
 * useToast() of theme.js and the blockwishlist toast are routed here as well.
 * Loaded deferred outside the interaction-delayed bundle.
 */
(function () {
  'use strict';

  var DELAY_MS = 5000;
  var MAX_TOASTS = 4;
  var ICONS = { success: 'circle-check', danger: 'circle-alert', warning: 'triangle-alert', info: 'info' };
  var reducedMotion = window.matchMedia('(prefers-reduced-motion: reduce)');
  var stack = null;
  var paused = false;
  var refreshQueued = false;

  function getStack() {
    if (stack && stack.isConnected) {
      return stack;
    }
    stack = document.getElementById('notifications');
    if (!stack) {
      stack = document.createElement('div');
      stack.id = 'notifications';
      stack.className = 'm4p-toasts';
      document.body.appendChild(stack);
    }
    if (!stack.dataset.m4pToastReady) {
      stack.dataset.m4pToastReady = '1';
      stack.addEventListener('mouseover', function () { if (!paused) { setPaused(true); } });
      stack.addEventListener('focusin', function () { setPaused(true); });
      stack.addEventListener('focusout', function () { window.requestAnimationFrame(refreshPause); });
      stack.addEventListener('click', function (event) {
        var close = event.target.closest('.m4p-toast .m4p-msg__close');
        if (close) {
          dismiss(close.closest('.m4p-toast'), event.detail === 0);
        }
      });
      stack.addEventListener('keydown', function (event) {
        if (event.key === 'Escape') {
          dismiss(event.target.closest('.m4p-toast'), true);
        }
      });
    }
    return stack;
  }

  function normaliseType(type) {
    if (type === 'error') {
      return 'danger';
    }
    return ICONS[type] ? type : 'info';
  }

  function icon(name, size, className) {
    return '<svg class="m4p-icon' + (className ? ' ' + className : '') + '" width="' + size + '" height="' + size
      + '" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><use href="#i-' + name + '"></use></svg>';
  }

  function build(message, type, title) {
    var closeLabel = getStack().dataset.closeLabel || 'Close';
    var toast = document.createElement('div');
    toast.className = 'm4p-msg m4p-msg--' + type + ' m4p-toast';
    if (type === 'danger') {
      toast.setAttribute('role', 'alert');
    } else {
      toast.setAttribute('role', 'status');
      toast.setAttribute('aria-live', 'polite');
    }
    toast.setAttribute('aria-atomic', 'true');
    toast.innerHTML = icon(ICONS[type], 20, 'm4p-msg__icon')
      + '<div class="m4p-msg__body">'
      + (title ? '<p class="m4p-msg__title"></p>' : '')
      + '<div class="m4p-msg__text"></div></div>'
      + '<button type="button" class="m4p-msg__close">' + icon('x', 18) + '</button>';
    if (title) {
      toast.querySelector('.m4p-msg__title').textContent = title;
    }
    toast.querySelector('.m4p-msg__text').innerHTML = message;
    var close = toast.querySelector('.m4p-msg__close');
    close.setAttribute('aria-label', closeLabel);
    close.setAttribute('title', closeLabel);
    return toast;
  }

  function startTimer(toast) {
    if (toast.m4pRemainingMs === undefined) {
      toast.m4pRemainingMs = DELAY_MS;
    }
    if (paused || toast.m4pTimer || toast.m4pAutohide === false) {
      return;
    }
    toast.m4pStartedAt = Date.now();
    toast.m4pTimer = window.setTimeout(function () { dismiss(toast); }, toast.m4pRemainingMs);
  }

  function stopTimer(toast) {
    if (!toast.m4pTimer) {
      return;
    }
    window.clearTimeout(toast.m4pTimer);
    toast.m4pTimer = null;
    toast.m4pRemainingMs = Math.max(1000, toast.m4pRemainingMs - (Date.now() - toast.m4pStartedAt));
  }

  function setPaused(state) {
    paused = state;
    getStack().querySelectorAll('.m4p-toast').forEach(state ? stopTimer : startTimer);
    // A toast removed under the pointer never fires mouseleave, so while paused the pointer is followed instead.
    document[state ? 'addEventListener' : 'removeEventListener']('pointermove', onPointerMove, { passive: true });
  }

  function onPointerMove() {
    if (refreshQueued) {
      return;
    }
    refreshQueued = true;
    window.requestAnimationFrame(function () {
      refreshQueued = false;
      refreshPause();
    });
  }

  function refreshPause() {
    var container = getStack();
    setPaused(container.contains(document.activeElement) || container.querySelector('.m4p-toast:hover') !== null);
  }

  /**
   * @param {HTMLElement} toast
   * @param {boolean} [fromKeyboard] focus moves on to the next toast instead of being dropped
   */
  function dismiss(toast, fromKeyboard) {
    if (!toast || !toast.isConnected || toast.classList.contains('is-leaving')) {
      return;
    }
    stopTimer(toast);
    var keepFocus = fromKeyboard && toast.contains(document.activeElement);
    var remove = function () {
      if (!toast.isConnected) {
        return;
      }
      toast.remove();
      if (keepFocus) {
        var next = getStack().querySelector('.m4p-toast .m4p-msg__close');
        if (next) {
          next.focus();
        }
      }
      window.requestAnimationFrame(refreshPause);
    };
    if (reducedMotion.matches) {
      remove();
      return;
    }
    toast.classList.add('is-leaving');
    toast.addEventListener('animationend', remove, { once: true });
    window.setTimeout(remove, 600);
  }

  function add(toast, autohide) {
    var container = getStack();
    toast.m4pAutohide = autohide !== false;
    container.appendChild(toast);
    var toasts = container.querySelectorAll('.m4p-toast:not(.is-leaving)');
    for (var i = 0; i < toasts.length - MAX_TOASTS; i++) {
      dismiss(toasts[i]);
    }
    startTimer(toast);
  }

  /**
   * Same shape as Theme.Toast.Instance, so useToast() callers keep working.
   *
   * @param {string} message HTML of the message
   * @param {{type?: string, title?: string, autohide?: boolean}} [options]
   */
  function create(message, options) {
    var opts = options || {};
    var toast = build(message, normaliseType(opts.type), opts.title);
    return {
      instance: null,
      element: toast,
      content: toast.querySelector('.m4p-msg__text'),
      show: function () { add(toast, opts.autohide); return true; },
      hide: function () { dismiss(toast); return true; },
      dispose: function () { dismiss(toast); return true; },
      remove: function () { toast.remove(); return true; },
      message: function (markup) {
        var text = toast.querySelector('.m4p-msg__text');
        if (markup) {
          text.innerHTML = markup;
        }
        return text.innerHTML;
      }
    };
  }

  // blockwishlist renders its own Vue toast; its text and type are shown here instead.
  function bridgeWishlistToast() {
    var observer = new MutationObserver(function (mutations) {
      mutations.forEach(function (mutation) {
        var el = mutation.target;
        if (!el.classList || !el.classList.contains('wishlist-toast') || !el.classList.contains('isActive')) {
          return;
        }
        if (mutation.oldValue && mutation.oldValue.indexOf('isActive') !== -1) {
          return;
        }
        var text = (el.querySelector('.wishlist-toast-text') || el).textContent.trim();
        if (text) {
          create(text.replace(/[&<>"]/g, function (c) { return '&#' + c.charCodeAt(0) + ';'; }), {
            type: el.classList.contains('error') ? 'danger' : 'success'
          }).show();
        }
      });
    });
    observer.observe(document.body, { subtree: true, attributes: true, attributeFilter: ['class'], attributeOldValue: true });
  }

  window.m4pToast = {
    create: create,
    show: function (message, options) { return create(message, options).show(); }
  };

  getStack().querySelectorAll('.m4p-toast').forEach(function (toast) { startTimer(toast); });
  bridgeWishlistToast();
})();
