/**
 * Header shell: delivery countdown in the strip, account and cart popovers (bottom sheets on
 * phones), mini cart steppers, the compact row after scrolling and the phone drawer.
 * Loaded deferred outside the interaction-delayed bundle, so it cannot rely on jQuery or
 * window.prestashop being there yet.
 */
(function () {
  'use strict';

  var hd = document.getElementById('m4p-hd');
  if (!hd) {
    return;
  }

  var phone = window.matchMedia('(max-width: 719px)');
  var burger = hd.querySelector('.hd-burger');
  var drawer = document.getElementById('m4p-dw');
  var drawerScrim = hd.querySelector('.hd-dwscrim');
  var openId = null;

  function emit(name, detail) {
    document.dispatchEvent(new CustomEvent(name, { detail: detail }));
  }

  function controlOf(id) {
    return hd.querySelector('[aria-controls="' + id + '"]');
  }

  /* one layer at a time: account menu, mini cart or drawer */
  function closeLayer(returnFocus) {
    if (!openId) {
      return;
    }
    clearAdded();
    var id = openId;
    var panel = document.getElementById(id);
    var control = controlOf(id);
    openId = null;
    if (panel) {
      panel.hidden = true;
    }
    if (control) {
      control.setAttribute('aria-expanded', 'false');
    }
    if (id === 'm4p-dw' && drawerScrim) {
      drawerScrim.hidden = true;
      document.documentElement.classList.remove('m4p-scroll-lock');
    }
    if (returnFocus && control) {
      control.focus();
    }
  }

  function openPopover(id) {
    var panel = document.getElementById(id);
    var control = controlOf(id);
    if (!panel || !control) {
      return;
    }
    closeLayer(false);
    panel.hidden = false;
    control.setAttribute('aria-expanded', 'true');
    openId = id;
    emit('m4p:menu-open', { source: 'header' });
  }

  /* After "Add to cart" (m4p_core › Cart): the mini cart opens instead of the ps_shoppingcart window, with a short
     notice and the new line marked, and closes by itself unless the pointer or the focus is inside. The window comes
     after ps_shoppingcart has refreshed .blockcart, so the popover already holds the new line. */
  var addOpener = null;
  var added = false;
  var addTimer = 0;
  var holding = false;
  var CLOSE_AFTER = 4500;

  function clearAdded() {
    window.clearTimeout(addTimer);
    added = false;
    holding = false;
    var panel = document.getElementById('m4p-cartp');
    var notice = panel && panel.querySelector('.hd-mc-added');
    if (notice) {
      notice.remove();
    }
  }

  function scheduleClose() {
    window.clearTimeout(addTimer);
    addTimer = window.setTimeout(function () {
      if (added && !holding && openId === 'm4p-cartp') {
        closeLayer(false);
      }
    }, CLOSE_AFTER);
  }

  function showAdded(key) {
    var panel = document.getElementById('m4p-cartp');
    if (!panel) {
      return;
    }
    openPopover('m4p-cartp');
    added = true;
    var notice = document.createElement('p');
    notice.className = 'hd-mc-added';
    notice.setAttribute('role', 'status');
    notice.innerHTML = '<svg class="m4p-icon" width="18" height="18" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><use href="#i-circle-check"></use></svg>';
    notice.appendChild(document.createTextNode(hd.getAttribute('data-added-label') || ''));
    var title = panel.querySelector('.hd-pp-t');
    panel.insertBefore(notice, title ? title.nextSibling : panel.firstChild);
    var row = key ? panel.querySelector('.hd-mc-r[data-key="' + key + '"]') : null;
    if (row) {
      row.classList.add('is-new');
      row.scrollIntoView({ block: 'nearest' });
    }
    var count = hd.querySelector('.hd-cnt');
    if (count) {
      count.classList.add('is-bumped');
    }
    scheduleClose();
  }

  document.addEventListener('click', function (event) {
    var button = event.target.closest && event.target.closest('[data-button-action="add-to-cart"]');
    if (button) {
      addOpener = button;
    }
  }, true);

  document.addEventListener('show.bs.modal', function (event) {
    var modal = event.target;
    if ((hd.getAttribute('data-after-add') || 'minicart') !== 'minicart' || !modal || modal.id !== 'blockcart-modal') {
      return;
    }
    event.preventDefault();
    var key = modal.getAttribute('data-product-key');
    window.setTimeout(function () {
      modal.remove();
    });
    showAdded(key);
  });

  ['pointerover', 'focusin'].forEach(function (name) {
    hd.addEventListener(name, function (event) {
      if (added && event.target.closest('#m4p-cartp')) {
        holding = true;
        window.clearTimeout(addTimer);
      }
    });
  });
  ['pointerout', 'focusout'].forEach(function (name) {
    hd.addEventListener(name, function (event) {
      var panel = document.getElementById('m4p-cartp');
      if (!added || !panel || !event.target.closest('#m4p-cartp') || (event.relatedTarget && panel.contains(event.relatedTarget))) {
        return;
      }
      holding = false;
      scheduleClose();
    });
  });

  document.addEventListener('click', function (event) {
    var toggle = event.target.closest('.hd-pop > .hd-tool[aria-controls], .hd-pop > .hd-lang-b[aria-controls]');
    if (toggle && hd.contains(toggle)) {
      var id = toggle.getAttribute('aria-controls');
      if (openId === id) {
        closeLayer(false);
      } else {
        openPopover(id);
      }
      return;
    }
    var close = event.target.closest('.hd-pp-x');
    if (close && hd.contains(close)) {
      closeLayer(true);
    }
  });

  document.addEventListener('pointerdown', function (event) {
    if (!openId || openId === 'm4p-dw') {
      return;
    }
    var panel = document.getElementById(openId);
    var control = controlOf(openId);
    if ((panel && panel.contains(event.target)) || (control && control.contains(event.target))) {
      return;
    }
    closeLayer(false);
  });

  document.addEventListener('keydown', function (event) {
    if (event.key === 'Escape' && openId) {
      var opener = added && addOpener && document.contains(addOpener) ? addOpener : null;
      closeLayer(!opener);
      if (opener) {
        opener.focus();
      }
      return;
    }
    if (event.key === 'Tab' && openId === 'm4p-dw') {
      trapFocus(event);
    }
  });

  document.addEventListener('m4p:menu-open', function (event) {
    if (!event.detail || event.detail.source !== 'header') {
      closeLayer(false);
    }
  });

  /* phone strip: one line, the full sentence and the phone under a tap */
  (function stripToggle() {
    var toggle = hd.querySelector('.hd-cut-t');
    var panel = document.getElementById('m4p-cut-p');
    if (!toggle || !panel) {
      return;
    }
    function set(open) {
      panel.hidden = !open;
      toggle.setAttribute('aria-expanded', open ? 'true' : 'false');
    }
    toggle.addEventListener('click', function () {
      set(panel.hidden);
    });
    document.addEventListener('keydown', function (event) {
      if (event.key === 'Escape' && !panel.hidden) {
        set(false);
        toggle.focus();
      }
    });
  })();

  /* countdowns (header strip, cart): the server sends the deadline, the minutes run here */
  document.querySelectorAll('.hd-timer[data-m4p-deadline]').forEach(function countdown(timer) {
    var deadline = parseInt(timer.getAttribute('data-m4p-deadline'), 10);
    var skew = parseInt(timer.getAttribute('data-m4p-now'), 10) * 1000 - Date.now();
    var withHours = timer.getAttribute('data-m4p-left-hm');
    var minutesOnly = timer.getAttribute('data-m4p-left-m');

    function tick() {
      var left = deadline - (Date.now() + skew);
      if (left <= 0) {
        timer.hidden = true;
        return;
      }
      var minutes = Math.ceil(left / 60000);
      var hours = Math.floor(minutes / 60);
      var text = (hours > 0 ? withHours.replace('%hours%', hours) : minutesOnly).replace('%minutes%', minutes % 60);
      var parts = text.split(/\[\/?1\]/);
      var time = document.createElement('b');
      time.className = 'm4p-countdown__time';
      time.textContent = parts[1] || '';
      timer.replaceChildren(parts[0] || '', time, parts[2] || '');
      window.setTimeout(tick, (left % 60000) + 50);
    }

    tick();
  });

  /* mini cart steppers, through the standard cart controller */
  var pending = {};
  var restore = null;

  function cartPanelOpen() {
    return openId === 'm4p-cartp';
  }

  function rememberFocus() {
    var active = document.activeElement;
    var row = active && active.closest ? active.closest('.hd-mc-r') : null;
    if (!row) {
      return null;
    }
    var step = active.getAttribute('data-step');
    return { key: row.getAttribute('data-key'), step: step };
  }

  function showCartError(row, messages) {
    var list = row ? row.closest('.hd-mc') : null;
    if (!list) {
      return;
    }
    var box = list.querySelector('.hd-mc-err');
    if (!box) {
      box = document.createElement('div');
      box.className = 'm4p-msg m4p-msg--danger hd-mc-err';
      box.setAttribute('role', 'alert');
      box.innerHTML = '<svg class="m4p-icon m4p-msg__icon" width="20" height="20" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><use href="#i-circle-alert"></use></svg><p class="m4p-msg__body"></p>';
      list.insertBefore(box, list.querySelector('.hd-mc-l'));
    }
    box.querySelector('.m4p-msg__body').textContent = messages.join(' ');
  }

  function refreshCartManually() {
    var block = hd.querySelector('.blockcart');
    if (!block) {
      return;
    }
    fetch(block.getAttribute('data-refresh-url'), { method: 'POST', credentials: 'same-origin', headers: { Accept: 'application/json' } })
      .then(function (response) { return response.json(); })
      .then(function (data) {
        var holder = document.createElement('div');
        holder.innerHTML = data.preview;
        var fresh = holder.querySelector('.blockcart');
        var current = hd.querySelector('.blockcart');
        if (fresh && current) {
          current.replaceWith(fresh);
        }
      })
      .catch(function () {
        window.location.reload();
      });
  }

  function sendQuantity(box) {
    var input = box.querySelector('input');
    var row = box.closest('.hd-mc-r');
    var current = parseInt(box.getAttribute('data-qty'), 10) || 0;
    var target = Math.max(0, parseInt(input.value, 10) || 0);
    input.value = target;
    var delta = target - current;
    if (delta === 0) {
      return;
    }
    var body = new URLSearchParams({ ajax: '1', action: 'update' });
    var url = box.getAttribute('data-remove-url');
    if (target > 0) {
      url = box.getAttribute('data-update-url');
      body.append('qty', String(Math.abs(delta)));
      body.append('op', delta > 0 ? 'up' : 'down');
    }
    row.classList.add('is-busy');
    restore = rememberFocus();
    var before = hd.querySelector('.blockcart');

    fetch(url, { method: 'POST', body: body, credentials: 'same-origin', headers: { Accept: 'application/json' } })
      .then(function (response) { return response.json(); })
      .then(function (resp) {
        row.classList.remove('is-busy');
        if (resp.hasError) {
          input.value = current;
          showCartError(row, resp.errors || []);
          return;
        }
        box.setAttribute('data-qty', String(target));
        if (window.prestashop && typeof window.prestashop.emit === 'function') {
          window.prestashop.emit('updateCart', {
            reason: {
              idProduct: box.getAttribute('data-id-product'),
              idProductAttribute: box.getAttribute('data-id-product-attribute'),
              idCustomization: box.getAttribute('data-id-customization'),
              linkAction: target > 0 ? 'update' : 'remove-from-cart',
            },
            resp: resp,
          });
          // ps_shoppingcart.js sits in the delayed bundle; refresh here when it did not answer.
          window.setTimeout(function () {
            if (hd.querySelector('.blockcart') === before) {
              refreshCartManually();
            }
          }, 2000);
        } else {
          refreshCartManually();
        }
      })
      .catch(function () {
        row.classList.remove('is-busy');
        input.value = current;
        window.location.reload();
      });
  }

  function schedule(box) {
    var key = box.closest('.hd-mc-r').getAttribute('data-key');
    window.clearTimeout(pending[key]);
    pending[key] = window.setTimeout(function () { sendQuantity(box); }, 400);
  }

  hd.addEventListener('click', function (event) {
    var remove = event.target.closest('[data-mc-remove]');
    if (remove) {
      var line = remove.closest('.hd-mc-r').querySelector('.hd-qty');
      line.querySelector('input').value = 0;
      sendQuantity(line);
      return;
    }
    var step = event.target.closest('.hd-qty [data-step]');
    if (!step) {
      return;
    }
    var box = step.closest('.hd-qty');
    var input = box.querySelector('input');
    input.value = Math.max(0, (parseInt(input.value, 10) || 0) + parseInt(step.getAttribute('data-step'), 10));
    schedule(box);
  });

  hd.addEventListener('change', function (event) {
    var box = event.target.closest('.hd-qty');
    if (box) {
      schedule(box);
    }
  });

  hd.addEventListener('keydown', function (event) {
    if (event.key === 'Enter' && event.target.closest('.hd-qty input')) {
      event.preventDefault();
      sendQuantity(event.target.closest('.hd-qty'));
    }
  });

  /* ps_shoppingcart replaces .blockcart after every updateCart: keep the mini cart open and the focus in place */
  var tools = hd.querySelector('.hd-tools');
  if (tools && 'MutationObserver' in window) {
    new MutationObserver(function () {
      if (!cartPanelOpen()) {
        return;
      }
      var panel = document.getElementById('m4p-cartp');
      var control = controlOf('m4p-cartp');
      if (!panel || !panel.hidden) {
        return;
      }
      panel.hidden = false;
      control.setAttribute('aria-expanded', 'true');
      if (!restore) {
        return;
      }
      var row = panel.querySelector('.hd-mc-r[data-key="' + restore.key + '"]');
      var target = row ? row.querySelector(restore.step ? '[data-step="' + restore.step + '"]' : 'input') : panel.querySelector('.hd-pp-x');
      restore = null;
      if (target) {
        target.focus({ preventScroll: true });
      }
    }).observe(tools, { childList: true, subtree: true });
  }

  /* compact row after scrolling, phones only: on past 240 px, off under 140 px */
  (function compactMode() {
    if (!hd.hasAttribute('data-compact')) {
      return;
    }
    var compact = false;
    var shrink = 0;
    var cut = hd.querySelector('.hd-cut');
    var cats = hd.querySelector('.hd-cats');
    var catsToggle = hd.querySelector('[data-m4p-cats-toggle]');
    var search = hd.querySelector('.hd-srch');
    var searchToggle = hd.querySelector('.hd-srch-t');
    var lastY = window.scrollY;

    function collapsedHeight() {
      var catsHeight = cats && cats.offsetParent !== null ? cats.offsetHeight : 0;
      var searchHeight = search && searchToggle ? search.offsetHeight + 16 : 0;
      return (cut ? cut.offsetHeight : 0) + catsHeight + searchHeight + (phone.matches ? 4 : 16);
    }

    function foldSearch(fold) {
      if (searchToggle) {
        hd.classList.toggle('srch-off', fold);
        if (fold) {
          hd.classList.remove('srch-unfolding');
        }
      }
    }

    if (searchToggle) {
      searchToggle.addEventListener('click', function () {
        // The suggestion list is placed from the field's position, which is final once the 300 ms unfold ends;
        // a timer rather than transitionend, which never comes with reduced motion.
        hd.classList.add('srch-unfolding');
        window.setTimeout(function () {
          hd.classList.remove('srch-unfolding');
          emit('m4p:header-mode', { compact: compact });
        }, 320);
        foldSearch(false);
        var input = search.querySelector('input[type="search"], input[name="s"], input:not([type="hidden"])');
        if (input) {
          input.focus({ preventScroll: true });
        }
      });
    }

    function update() {
      // Collapsing shortens the header, and scroll anchoring moves scrollY by the same amount.
      var y = window.scrollY + (compact ? shrink : 0);
      var next = phone.matches && (compact ? y > 140 && window.scrollY > 0 : y > 240);
      var down = window.scrollY > lastY;
      lastY = window.scrollY;
      if (next === compact) {
        // An unfolded field folds up again on the next scroll down, unless it is in use.
        if (searchToggle && compact && down && !hd.classList.contains('srch-off') && !search.contains(document.activeElement)) {
          foldSearch(true);
        }
        return;
      }
      if (next) {
        shrink = collapsedHeight();
      }
      compact = next;
      if (!compact) {
        // Near the top the header grows back over the page instead of scroll anchoring holding the page in place.
        document.documentElement.style.overflowAnchor = 'none';
        window.setTimeout(function () { document.documentElement.style.overflowAnchor = ''; }, 400);
      }
      hd.classList.toggle('compact', compact);
      foldSearch(compact);
      if (!compact) {
        hd.classList.remove('cats-open');
        if (catsToggle) {
          catsToggle.setAttribute('aria-expanded', 'false');
        }
      }
      emit('m4p:header-mode', { compact: compact });
    }

    var queued = false;
    window.addEventListener('scroll', function () {
      if (queued) {
        return;
      }
      queued = true;
      window.requestAnimationFrame(function () {
        queued = false;
        update();
      });
    }, { passive: true });
    window.addEventListener('load', update);
    phone.addEventListener('change', update);
    update();
  })();

  /* phone drawer */
  if (!burger || !drawer) {
    return;
  }

  function visible(el) {
    return el.offsetParent !== null || el === document.activeElement;
  }

  function drawerFocusables() {
    var inside = Array.prototype.filter.call(
      drawer.querySelectorAll('a[href], button:not([disabled]), input:not([disabled]), [tabindex]:not([tabindex="-1"])'),
      visible
    );
    return [burger].concat(inside);
  }

  function trapFocus(event) {
    var items = drawerFocusables();
    var index = items.indexOf(document.activeElement);
    var next = event.shiftKey ? index - 1 : index + 1;
    if (index === -1) {
      next = event.shiftKey ? items.length - 1 : 0;
    }
    event.preventDefault();
    items[(next + items.length) % items.length].focus();
  }

  function showLevel(id) {
    var levels = drawer.querySelectorAll('.dw-lv');
    var target = null;
    Array.prototype.forEach.call(levels, function (level) {
      var match = level.getAttribute('data-lv') === id;
      level.hidden = !match;
      if (match) {
        target = level;
      }
    });
    drawer.scrollTop = 0;
    var first = target ? target.querySelector('button, a[href]') : null;
    if (first) {
      first.focus({ preventScroll: true });
    }
  }

  function sizeDrawer() {
    drawer.style.setProperty('--dwh', Math.max(320, window.innerHeight - hd.getBoundingClientRect().bottom) + 'px');
  }

  function openDrawer() {
    closeLayer(false);
    sizeDrawer();
    drawer.hidden = false;
    drawerScrim.hidden = false;
    document.documentElement.classList.add('m4p-scroll-lock');
    burger.setAttribute('aria-expanded', 'true');
    openId = 'm4p-dw';
    showLevel('root');
    emit('m4p:menu-open', { source: 'header' });
  }

  burger.addEventListener('click', function () {
    if (openId === 'm4p-dw') {
      closeLayer(true);
    } else {
      openDrawer();
    }
  });

  drawerScrim.addEventListener('click', function () {
    closeLayer(true);
  });

  drawer.addEventListener('click', function (event) {
    var down = event.target.closest('[data-dl]');
    if (down) {
      showLevel(down.getAttribute('data-dl'));
      return;
    }
    var back = event.target.closest('[data-back]');
    if (back) {
      showLevel(back.getAttribute('data-back') || 'root');
    }
  });

  document.addEventListener('m4p:header-resize', function () {
    if (openId === 'm4p-dw') {
      sizeDrawer();
    }
  });

  phone.addEventListener('change', function () {
    if (!phone.matches && openId === 'm4p-dw') {
      closeLayer(false);
    }
  });
})();

/* Footer link columns: open on wider screens, closed accordions on phones. */
(function () {
  'use strict';

  var columns = document.querySelectorAll('[data-fa-col]');
  if (!columns.length) {
    return;
  }

  var phone = window.matchMedia('(max-width: 719px)');

  function sync() {
    for (var i = 0; i < columns.length; i++) {
      columns[i].open = !phone.matches;
    }
  }

  for (var i = 0; i < columns.length; i++) {
    columns[i].querySelector('summary').addEventListener('click', function (event) {
      if (!phone.matches) {
        event.preventDefault();
      }
    });
  }
  sync();
  phone.addEventListener('change', sync);
})();

/* Product page content cards: open on wider screens, folding on phones from their own starting state. */
(function () {
  'use strict';

  var sections = document.querySelectorAll('[data-product-sec]');
  if (!sections.length) {
    return;
  }

  var phone = window.matchMedia('(max-width: 767px)');

  function sync() {
    for (var i = 0; i < sections.length; i++) {
      sections[i].open = !phone.matches || sections[i].hasAttribute('data-open');
    }
  }

  for (var i = 0; i < sections.length; i++) {
    sections[i].querySelector('summary').addEventListener('click', function (event) {
      if (!phone.matches) {
        event.preventDefault();
      }
    });
  }
  sync();
  phone.addEventListener('change', sync);
})();

/* Product page: a buy column taller than the window moves with the page until its end shows, then sticks. Here and
   not in the delayed bundle, so the column is placed before the first interaction. */
(function () {
  'use strict';

  var column = document.querySelector('#product .product__right');
  if (!column || !('ResizeObserver' in window)) {
    return;
  }

  function place() {
    var headerH = window.m4pHeader ? window.m4pHeader.height() : 0;
    var room = window.innerHeight - headerH - 32;
    var top = column.offsetHeight > room ? window.innerHeight - column.offsetHeight - 16 : headerH + 16;
    document.documentElement.style.setProperty('--pdp-sticky-top', top + 'px');
  }

  new ResizeObserver(place).observe(column);
  window.addEventListener('resize', place);
  document.addEventListener('m4p:header-resize', place);
  place();
})();

/* Contact widget (m4p_contactwidget): its button steps aside while it would cover an element from the widget's
   "Elements to avoid" setting (data-avoid), e.g. the buy box. The module script does the same once the delayed
   bundle loads; this covers the first screen before any interaction. */
(function () {
  'use strict';

  var root = document.getElementById('m4p-contact-widget');
  var selector = root && root.getAttribute('data-avoid');
  var button = root && root.querySelector('[data-m4p-contact-toggle]');
  if (!selector || !button) {
    return;
  }

  var frame = 0;

  function overlaps(a, b) {
    return b.width > 0 && b.height > 0 && b.left < a.right && b.right > a.left && b.top < a.bottom && b.bottom > a.top;
  }

  function check() {
    frame = 0;
    if (button.getAttribute('aria-expanded') === 'true') {
      return;
    }
    var own = button.getBoundingClientRect();
    var covered = false;
    try {
      covered = Array.prototype.some.call(document.querySelectorAll(selector), function (element) {
        return overlaps(own, element.getBoundingClientRect());
      });
    } catch (e) {
      return;
    }
    root.classList.toggle('is-yielding', covered);
  }

  function schedule() {
    if (!frame) {
      frame = window.requestAnimationFrame(check);
    }
  }

  window.addEventListener('scroll', schedule, { passive: true });
  window.addEventListener('resize', schedule);
  check();
})();

/* Account menu: open beside the page on wider screens, one folding button above it below 1024 px; the column's
   height goes to --acc-side-h for its sticky offset. */
(function () {
  'use strict';

  var nav = document.querySelector('[data-acc-nav]');
  if (!nav) {
    return;
  }

  var narrow = window.matchMedia('(max-width: 1023px)');

  function sync() {
    nav.open = !narrow.matches;
  }

  nav.querySelector('summary').addEventListener('click', function (event) {
    if (!narrow.matches) {
      event.preventDefault();
    }
  });
  sync();
  narrow.addEventListener('change', sync);

  var side = document.querySelector('[data-acc-side]');
  if (side && 'ResizeObserver' in window) {
    new ResizeObserver(function () {
      side.style.setProperty('--acc-side-h', side.offsetHeight + 'px');
    }).observe(side);
  }
})();
