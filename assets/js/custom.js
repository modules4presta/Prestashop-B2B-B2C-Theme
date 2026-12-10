/**
 * SVG icon from the theme sprite (templates/_partials/icons-sprite.tpl), for markup built in JS.
 * The slug must exist in the sprite – docs/icons.md lists them.
 */
window.m4pIcon = function (slug, size) {
  var px = size || 20;
  return '<svg class="m4p-icon" width="' + px + '" height="' + px + '" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><use href="#i-' + slug + '"></use></svg>';
};

/**
 * blockwishlist renders its button with Vue and a Material Icons glyph (U+E87D in the list,
 * U+E87E not yet). The theme has no icon font: the glyph is hidden, a sprite heart is added
 * next to it and the state moves to .is-in-wishlist. Vue swaps the glyph in place, so an
 * observer keeps the class in sync.
 */
(function () {
  'use strict';

  var IN_LIST = '\ue87d';

  function sync(button) {
    var glyph = button.querySelector('i.material-icons');
    if (!glyph) { return; }
    if (!button.querySelector(':scope > .m4p-icon')) {
      button.insertAdjacentHTML('beforeend', window.m4pIcon('heart', 16));
    }
    button.classList.toggle('is-in-wishlist', glyph.textContent.trim() === IN_LIST);
  }

  function syncAll() {
    var buttons = document.querySelectorAll('.wishlist-button-add');
    for (var i = 0; i < buttons.length; i++) { sync(buttons[i]); }
  }

  var scheduled = false;
  new MutationObserver(function () {
    if (scheduled) { return; }
    scheduled = true;
    window.requestAnimationFrame(function () { scheduled = false; syncAll(); });
  }).observe(document.body, { childList: true, subtree: true, characterData: true });
  syncAll();
})();

/**
 * Theme override entry point — auto-loaded by PrestaShop FrontController
 * (registerJavascript 'theme-custom', /assets/js/custom.js, priority 1000).
 *
 * Homepage product carousels
 * --------------------------------------------------------------------------
 * Turns each homepage product section (Nowości / Polecane …) into a
 * horizontal, Netflix-style carousel: the existing `.products` row is made
 * horizontally scrollable via CSS and this script only ADDS prev/next arrow
 * buttons as an overlay and wires the scrolling.
 *
 * It never touches PrestaShop markup, classes or behaviour — add-to-cart,
 * quantity steppers, wishlist and links keep working exactly as before.
 */
(function () {
  'use strict';

  var ARROW_SVG = {
    prev: '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.4" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><polyline points="15 18 9 12 15 6"></polyline></svg>',
    next: '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.4" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><polyline points="9 18 15 12 9 6"></polyline></svg>'
  };

  function rafThrottle(fn) {
    var ticking = false;
    return function () {
      if (ticking) { return; }
      ticking = true;
      window.requestAnimationFrame(function () {
        ticking = false;
        fn();
      });
    };
  }

  function makeArrow(kind) {
    var btn = document.createElement('button');
    btn.type = 'button';
    btn.className = 'rail-controls__button products-carousel__arrow products-carousel__arrow--' + kind + ' is-hidden';
    btn.setAttribute('aria-label', kind === 'prev' ? 'Poprzednie produkty' : 'Następne produkty');
    btn.innerHTML = ARROW_SVG[kind];
    return btn;
  }

  function setupCarousel(listEl) {
    var track = listEl.querySelector('.products');
    if (!track) { return; }

    // Arrows live in the section header (top-right), next to the title.
    var section = listEl.closest('.module-products') || listEl;
    if (section.dataset.carousel === '1') { return; }
    section.dataset.carousel = '1';

    var prev = makeArrow('prev');
    var next = makeArrow('next');

    // Group arrows and title in a single header container for perfect alignment
    var title = section.querySelector('.section-title, h2');
    if (title) {
      // Create header wrapper
      var headerContainer = document.createElement('div');
      headerContainer.className = 'products-carousel__header d-flex justify-content-between align-items-center mb-0';
      
      // Insert wrapper right before title
      title.parentNode.insertBefore(headerContainer, title);
      
      // Move title into wrapper
      headerContainer.appendChild(title);
      title.style.margin = '0'; // neutralize original margins
      
      // Create arrow wrapper
      var arrowGroup = document.createElement('div');
      arrowGroup.className = 'products-carousel__arrows d-flex gap-2';
      arrowGroup.appendChild(prev);
      arrowGroup.appendChild(next);
      
      // Add arrows next to title
      headerContainer.appendChild(arrowGroup);
    } else {
      // Fallback if no title exists
      var arrowGroup = document.createElement('div');
      arrowGroup.className = 'products-carousel__arrows d-flex justify-content-end gap-2 mb-3';
      arrowGroup.appendChild(prev);
      arrowGroup.appendChild(next);
      section.insertBefore(arrowGroup, section.firstChild);
    }

    function update() {
      var maxScroll = track.scrollWidth - track.clientWidth;
      // Ignore sub-pixel / rounding overflow (~1-4px from padding & flex math)
      // so a row that effectively fits doesn't show a "dead" arrow that only
      // nudges a couple of pixels.
      var overflowing = maxScroll > 16;
      prev.classList.toggle('is-hidden', !overflowing || track.scrollLeft <= 2);
      next.classList.toggle('is-hidden', !overflowing || track.scrollLeft >= maxScroll - 2);
    }

    function step(direction) {
      var amount = Math.max(track.clientWidth * 0.85, 220);
      track.scrollBy({ left: direction * amount, behavior: 'smooth' });
    }

    prev.addEventListener('click', function () { step(-1); });
    next.addEventListener('click', function () { step(1); });
    // One shared rAF-throttled updater. Direct update() from every img 'load'
    // event interleaved geometry reads with class writes across carousels and
    // forced synchronous reflows during initial page load.
    var scheduleUpdate = rafThrottle(update);
    track.addEventListener('scroll', scheduleUpdate, { passive: true });
    window.addEventListener('resize', scheduleUpdate);

    // images may change layout width once decoded → recompute arrow state
    var imgs = track.querySelectorAll('img');
    for (var i = 0; i < imgs.length; i++) {
      if (!imgs[i].complete) {
        imgs[i].addEventListener('load', scheduleUpdate, { once: true });
      }
    }

    update();
  }

  /**
   * Bootstrap 5 sets aria-hidden="true" on the modal while the close button
   * still holds focus, which trips a Chrome a11y warning. Drop focus from any
   * descendant just before the modal hides so focus never sits inside an
   * aria-hidden subtree. Runs on any page that has the zoom modal.
   */
  function fixZoomModalA11y() {
    var modal = document.getElementById('product-modal');
    if (!modal) { return; }
    modal.addEventListener('hide.bs.modal', function () {
      var active = document.activeElement;
      if (active && modal.contains(active) && typeof active.blur === 'function') {
        active.blur();
      }
    });
  }

  function init() {
    fixZoomModalA11y();

    // Home rows, product page sections, and cart cross-selling
    // share the same markup and carousel behaviour.
    // Allow it to run on any page.
    var lists = document.querySelectorAll('.module-products__list');
    for (var i = 0; i < lists.length; i++) {
      setupCarousel(lists[i]);
    }
  }

  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', init);
  } else {
    init();
  }
})();

/**
 * Faceted price slider — two editable min/max inputs.
 * The ps_facetedsearch slider only applies on drag; these boxes let the user
 * type a custom range. On commit we reproduce the module's own search: build
 * the "q" param (label-unit-min-max) from the slider's data-slider-encoded-url
 * and emit Theme.events.updateFacets, exactly like the drag handler does.
 */
(function () {
  'use strict';

  function num(v) {
    var n = parseFloat(String(v).replace(/[^\d.-]/g, ''));
    return isNaN(n) ? null : n;
  }

  function applyPrice(sliderEl, lo, hi) {
    if (!window.prestashop || !window.Theme || !window.Theme.events) { return; }
    var enc = sliderEl.dataset.sliderEncodedUrl || '';
    var qIdx = enc.indexOf('?');
    var base = qIdx >= 0 ? enc.slice(0, qIdx) : enc;
    var params = new URLSearchParams(qIdx >= 0 ? enc.slice(qIdx + 1) : '');
    var q = params.get('q') || '';
    q = (q ? q + '/' : '') + [sliderEl.dataset.sliderLabel, sliderEl.dataset.sliderUnit, lo, hi].join('-');
    params.set('q', q);
    window.prestashop.emit(window.Theme.events.updateFacets, base + '?' + params.toString());
  }

  function wire(root) {
    var containers = (root || document).querySelectorAll('.js-faceted-filter-slider');
    Array.prototype.forEach.call(containers, function (container) {
      try {
        if (container.dataset.priceWired) { return; }
        var sliderEl = container.querySelector('.js-faceted-slider-container');
        var minI = container.querySelector('.js-faceted-price-min');
        var maxI = container.querySelector('.js-faceted-price-max');
        if (!sliderEl || !minI || !maxI) { return; }
        container.dataset.priceWired = '1';

        var sMin = num(sliderEl.dataset.sliderMin);
        var sMax = num(sliderEl.dataset.sliderMax);

        function fmt(x) { return Math.round(x * 100) / 100; } // keep up to 2 decimals
        function fill(lo, hi) { minI.value = fmt(lo); maxI.value = fmt(hi); }

        var slider = sliderEl.noUiSlider;
        if (slider) {
          var v = slider.get();
          fill(parseFloat(v[0]), parseFloat(v[1]));
          slider.on('update', function (values) { fill(parseFloat(values[0]), parseFloat(values[1])); });
        } else {
          var vals = null;
          try { vals = JSON.parse(sliderEl.dataset.sliderValues); } catch (e) { /* noop */ }
          if (vals && vals.length === 2) { fill(vals[0], vals[1]); }
          else if (sMin !== null) { fill(sMin, sMax); }
        }

        function commit() {
          var lo = num(minI.value); var hi = num(maxI.value);
          if (lo === null) { lo = sMin; }
          if (hi === null) { hi = sMax; }
          if (sMin !== null) {
            lo = Math.max(sMin, Math.min(lo, sMax));
            hi = Math.max(sMin, Math.min(hi, sMax));
          }
          if (lo > hi) { var t = lo; lo = hi; hi = t; }
          fill(lo, hi);
          applyPrice(sliderEl, lo, hi);
        }

        [minI, maxI].forEach(function (inp) {
          inp.addEventListener('change', commit);
          inp.addEventListener('keydown', function (e) {
            if (e.key === 'Enter') { e.preventDefault(); commit(); }
          });
        });
      } catch (e) { /* never break the panel */ }
    });
  }

  function initAll() { wire(document); }

  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', initAll);
  } else {
    initAll();
  }

  // Re-wire after the faceted AJAX re-renders the sidebar.
  if (window.prestashop && typeof window.prestashop.on === 'function' && window.Theme && window.Theme.events) {
    [window.Theme.events.updateFacets, window.Theme.events.updateProductList].forEach(function (ev) {
      if (!ev) { return; }
      try { window.prestashop.on(ev, function () { setTimeout(initAll, 0); }); } catch (e) { /* noop */ }
    });
  }
})();

/**
 * Reviews pagination — jump back to the top of the reviews after a page change.
 * The productcomments module swaps the list in place via AJAX (no event), so we
 * flag a pagination click and scroll once the list actually re-renders. We don't
 * touch the vendored module JS; this only observes its output.
 */
(function () {
  'use strict';

  function initReviewsPaginationScroll() {
    var list = document.getElementById('product-comments-list');
    var pagination = document.getElementById('product-comments-list-pagination');
    if (!list || !pagination) { return; }

    function scrollToReviewsTop() {
      var anchor = document.querySelector('.reviews-summary')
        || document.querySelector('.product-comments-wrapper')
        || list;
      var top = anchor.getBoundingClientRect().top + window.pageYOffset - 90;
      window.scrollTo({ top: Math.max(0, top), behavior: 'smooth' });
    }

    var pendingScroll = false;
    pagination.addEventListener('click', function (e) {
      if (e.target.closest('li')) { pendingScroll = true; }
    });

    // The list content is replaced on every page load (incl. the first). Only
    // scroll when a pagination click triggered the re-render.
    var observer = new MutationObserver(function () {
      if (!pendingScroll) { return; }
      pendingScroll = false;
      window.requestAnimationFrame(scrollToReviewsTop);
    });
    observer.observe(list, { childList: true });
  }

  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', initReviewsPaginationScroll);
  } else {
    initReviewsPaginationScroll();
  }
})();

/**
 * Smart Sticky Sidebar for Cart
 * --------------------------------------------------------------------------
 * Calculates height of the right column and sets top dynamically so the
 * column is fully accessible whether it's shorter or taller than viewport.
 */
(function() {
  'use strict';

  let stickyObserver = null;

  function initStickySidebar() {
    const stickyContainer = document.querySelector('#cart .cart-grid-right, .opc-side');
    
    if (!stickyContainer) return;
    
    if (stickyObserver) {
      stickyObserver.disconnect();
    }
    
    // Prevent stretching to parent height so sticky actually works
    stickyContainer.style.alignSelf = 'flex-start';
    stickyContainer.style.position = 'sticky';

    function updateStickyTop() {
      // Stick to the top just below the (sticky) header, and give the sidebar its
      // OWN scroll: cap its height to the viewport so a long summary scrolls
      // inside the column instead of running down the whole page.
      const headerHeight = (window.m4pHeader ? window.m4pHeader.height() : 100) + 24;
      stickyContainer.style.top = headerHeight + 'px';
      stickyContainer.style.maxHeight = 'calc(100vh - ' + (headerHeight + 20) + 'px)';
      stickyContainer.style.overflowY = 'auto';
    }

    stickyObserver = new ResizeObserver(() => {
      requestAnimationFrame(updateStickyTop);
    });
    
    stickyObserver.observe(stickyContainer);
    stickyObserver.observe(document.body);

    updateStickyTop();
  }

  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', initStickySidebar);
  } else {
    initStickySidebar();
  }
  
  if (typeof prestashop !== 'undefined') {
    prestashop.on('updatedCart', function() {
      setTimeout(initStickySidebar, 100);
    });
  }
})();



/**
 * Wishlist proxy — the custom heart button (.js-wishlist-action) forwards its
 * click to the real (visually hidden) ps_wishlist button. Replaces an inline
 * onclick handler that lived in product-add-to-cart.tpl.
 */
(function () {
  'use strict';

  function triggerWishlist() {
    var real = document.querySelector('.wishlist-button-add') || document.querySelector('.wishlist-button');
    if (real) { real.click(); }
  }

  document.addEventListener('click', function (e) {
    if (e.target.closest('.js-wishlist-action')) { triggerWishlist(); }
  });

  document.addEventListener('keydown', function (e) {
    if ((e.key === 'Enter' || e.key === ' ' || e.code === 'Space') && e.target.closest('.js-wishlist-action')) {
      e.preventDefault();
      triggerWishlist();
    }
  });
})();

/**
 * Review-summary bars — apply the data-driven fill width from data-percent
 * (kept out of the template so no inline style= lives in the .tpl).
 */
(function () {
  'use strict';

  function applyRatingBars() {
    var fills = document.querySelectorAll('.js-rs-fill');
    for (var i = 0; i < fills.length; i++) {
      var pct = parseFloat(fills[i].getAttribute('data-percent')) || 0;
      fills[i].style.width = Math.max(0, Math.min(100, pct)) + '%';
    }
  }

  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', applyRatingBars);
  } else {
    applyRatingBars();
  }
})();
function showGlobalToast(msg, type) {
    window.m4pToast.show(msg, { type: type || 'danger' });
}

$(document).ajaxComplete(function(event, xhr, settings) {
    var isDiscount = (settings.url && settings.url.indexOf('addDiscount=1') !== -1) || 
                     (settings.data && typeof settings.data === 'string' && settings.data.indexOf('addDiscount=1') !== -1);
    if (isDiscount) {
        setTimeout(function() {
            var promoError = document.querySelector('.promo-code .js-error:not(.d-none), .block-promo .js-error:not(.d-none)');
            if (promoError && promoError.textContent.trim().length > 0 && promoError.style.display !== 'none') {
                if (typeof showGlobalToast !== 'undefined') showGlobalToast(promoError.textContent.trim(), 'danger');
                promoError.style.display = 'none';
                promoError.classList.add('d-none');
            } else {
                var successMsg = 'Koszyk zaktualizowany!';
                var errorMsg = 'Nieprawidłowy kod rabatowy';
                var voucherBlock = document.querySelector('.cart-voucher');
                if (voucherBlock) {
                    successMsg = voucherBlock.dataset.msgSuccess || successMsg;
                    errorMsg = voucherBlock.dataset.msgError || errorMsg;
                }
                
                try {
                    var response = JSON.parse(xhr.responseText);
                    if (response.hasError || (response.errors && response.errors.length > 0)) {
                        var errors = response.errors || [];
                        var msg = Array.isArray(errors) ? errors[0] : (typeof errors === 'string' ? errors : errorMsg);
                        if (typeof showGlobalToast !== 'undefined') showGlobalToast(msg, 'danger');
                    } else {
                        if (typeof showGlobalToast !== 'undefined') showGlobalToast(successMsg, 'success');
                    }
                } catch (e) {
                    if (typeof showGlobalToast !== 'undefined') showGlobalToast(successMsg, 'success');
                }
            }
        }, 150);
    }
});

/**
 * Cart page (≤991px): move each line's unit price under the product title/size
 * instead of leaving it under the image in the actions row. Restores it to the
 * actions row on desktop. Single element (no duplicated markup).
 */
(function () {
  'use strict';
  var CART_BP = 767;

  function relocateCartUnitPrices() {
    if (!document.body || document.body.id !== 'cart') return;
    var mobile = window.innerWidth <= CART_BP;
    var lines = document.querySelectorAll('.product-line-grid');
    for (var i = 0; i < lines.length; i++) {
      var line = lines[i];
      var unit = line.querySelector('.unit-price');
      if (!unit) continue;
      var titleCol = line.querySelector('.product-line-grid-body .col:not(.product-image)');
      var actionsRow = line.querySelector('.product-line-grid-right > .row');
      if (mobile && titleCol && unit.parentNode !== titleCol) {
        unit.setAttribute('data-moved-under-title', '1');
        titleCol.appendChild(unit);
      } else if (!mobile && unit.getAttribute('data-moved-under-title') && actionsRow) {
        actionsRow.insertBefore(unit, actionsRow.firstChild);
        unit.removeAttribute('data-moved-under-title');
      }
    }
  }

  var raf;
  function onResize() { cancelAnimationFrame(raf); raf = requestAnimationFrame(relocateCartUnitPrices); }

  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', relocateCartUnitPrices);
  } else {
    relocateCartUnitPrices();
  }
  window.addEventListener('resize', onResize);
  if (typeof prestashop !== 'undefined') {
    prestashop.on('updatedCart', function () { setTimeout(relocateCartUnitPrices, 60); });
  }
})();

/* The empty cart of the consumer view has no summary or tools; the first product added from its featured
   row reloads the page into the full cart. */
(function () {
  if (!document.querySelector('.m4p-cart--bare') || typeof prestashop === 'undefined') {
    return;
  }
  prestashop.on('updatedCart', function () { window.location.reload(); });
})();

/**
 * Blockwishlist product cards are rendered by the module's Vue bundle with its
 * own `.wishlist-product*` markup. Re-shape that DOM after Vue renders so the
 * cards inherit the exact product-card styling used by homepage/listing cards.
 */
(function () {
  'use strict';

  function makeEl(tag, className) {
    var el = document.createElement(tag);
    if (className) el.className = className;
    return el;
  }

  function parseMoney(text) {
    var normalized = String(text || '').replace(/\s/g, '').replace(',', '.');
    var match = normalized.match(/-?\d+(?:\.\d+)?/);
    return match ? parseFloat(match[0]) : null;
  }

  function formatMoney(value, sourceText) {
    if (!isFinite(value)) return '';
    var currency = String(sourceText || '').replace(/[\d\s,.]/g, '').trim() || 'zł';
    return value.toFixed(2).replace('.', ',') + '\u00a0' + currency;
  }

  // The combinations text is built from the shop's live translations
  // (attribute group labels + quantity label), so its wording and the
  // number of "group : value" segments change with the storefront
  // language/config. blockwishlist never exposes the real attribute color
  // (hex) to this markup, only translated text, so we can't reliably tell
  // which segment is "color" without guessing by label/word — which breaks
  // for any language or custom attribute group name we didn't anticipate.
  // Strip the trailing quantity segment and show the rest verbatim instead
  // of fabricating a swatch color.
  function extractVariantLabel(attributesText) {
    var text = String(attributesText || '').replace(/-?\s*[^-:]+:\s*\d+\s*$/, '').trim();
    text = text.replace(/-\s*$/, '').trim();
    return text || null;
  }

  function replaceImageType(url, imageType) {
    return String(url || '').replace(/\/(\d+)-[^/]+\//, '/$1-' + imageType + '/');
  }

  function normalizeWishlistImage(imageEl) {
    if (!imageEl || !imageEl.src) return;
    var source = imageEl.currentSrc || imageEl.src;
    var defaultSm = replaceImageType(source, 'default_sm');
    var defaultMd = replaceImageType(source, 'default_md');
    var defaultLg = replaceImageType(source, 'default_lg');

    imageEl.src = defaultMd;
    imageEl.srcset = defaultSm + ' 216w, ' + defaultMd + ' 261w, ' + defaultLg + ' 336w';
    imageEl.sizes = '(min-width: 992px) 25vw, (min-width: 360px) 50vw, 100vw';
    imageEl.width = 261;
    imageEl.height = 261;
    imageEl.loading = 'lazy';
  }

  function createQuantityButton(productName, quantity) {
    var wrap = makeEl('div', 'quantity-button js-quantity-button');
    var group = makeEl('div', 'quantity-button__group input-group');
    var dec = makeEl('button', 'btn decrement btn-square-icon js-decrement-button');
    var inc = makeEl('button', 'btn increment btn-square-icon js-increment-button');
    var input = makeEl('input', 'form-control');

    dec.type = 'button';
    dec.disabled = true;
    dec.setAttribute('aria-label', 'Decrease quantity of ' + productName);
    dec.innerHTML = window.m4pIcon('minus', 18);

    input.type = 'text';
    input.inputMode = 'numeric';
    input.pattern = '[0-9]+';
    input.name = 'qty';
    input.value = quantity || '1';
    input.min = '1';
    input.setAttribute('aria-label', 'Change quantity of ' + productName);

    inc.type = 'button';
    inc.setAttribute('aria-label', 'Increase quantity of ' + productName);
    inc.innerHTML = window.m4pIcon('plus', 18);

    group.appendChild(dec);
    group.appendChild(input);
    group.appendChild(inc);
    wrap.appendChild(group);
    return wrap;
  }

  function enhanceWishlistProduct(card) {
    if (card.dataset.m4pProductMiniature === '1') return;

    var originalLink = card.querySelector(':scope > .wishlist-product-link');
    var image = card.querySelector('.wishlist-product-image');
    var imageEl = image ? image.querySelector('img') : null;
    var right = card.querySelector('.wishlist-product-right');
    var titleEl = card.querySelector('.wishlist-product-title');
    var priceEl = card.querySelector('.wishlist-product-price');
    var oldPriceEl = card.querySelector('.wishlist-product-price-promo');
    var combinations = card.querySelector('.wishlist-product-combinations');
    var combinationsText = card.querySelector('.wishlist-product-combinations-text');
    var bottomActions = card.querySelector(':scope > .wishlist-product-bottom');
    var addButton = card.querySelector('.wishlist-product-addtocart');
    var removeButton = card.querySelector(':scope > .wishlist-product-bottom .wishlist-button-add');
    var href = originalLink ? originalLink.getAttribute('href') : '#';
    var title = titleEl ? titleEl.textContent.trim() : '';
    // Quantity is always the last "label : number" segment, whatever the
    // shop language calls it (Ilość/Quantity/Menge/...), so match the
    // trailing number instead of a hardcoded label.
    var quantityMatch = combinationsText ? combinationsText.textContent.match(/:\s*(\d+)\s*$/) : null;
    var quantity = quantityMatch ? quantityMatch[1] : '1';

    if (!image || !right || !bottomActions || !addButton) return;

    card.dataset.m4pProductMiniature = '1';
    card.classList.add('product-miniature', 'js-product-miniature');

    var inner = makeEl('div', 'product-miniature__inner');
    var top = makeEl('div', 'product-miniature__top');
    var bottom = makeEl('div', 'product-miniature__bottom');
    var infos = makeEl('div', 'product-miniature__infos');
    var actions = makeEl('div', 'product-miniature__actions');

    var imageContainer = image;
    imageContainer.classList.add('product-miniature__image-container', 'thumbnail-container');
    if (imageEl) {
      normalizeWishlistImage(imageEl);
      imageEl.classList.add('product-miniature__image');
    }

    var imageLink = makeEl('a', 'product-miniature__image-link outline outline--rounded');
    imageLink.href = href;
    imageLink.appendChild(imageContainer);
    top.appendChild(imageLink);

    if (removeButton) {
      removeButton.classList.add('wishlist-button-add--remove');
      var removeSlot = makeEl('div', 'product-miniature__wishlist-slot');
      removeSlot.appendChild(removeButton);
      top.appendChild(removeSlot);
    }

    var brandPlaceholder = makeEl('div', 'product-miniature__brand-placeholder');
    infos.appendChild(brandPlaceholder);

    var titleLink = makeEl('a', 'product-miniature__title');
    titleLink.href = href;
    titleLink.textContent = title;
    titleLink.setAttribute('aria-label', 'View product ' + title);
    infos.appendChild(titleLink);

    var variantsPlaceholder = makeEl('div', 'product-miniature__variants-placeholder');
    var variantLabel = extractVariantLabel(combinationsText ? combinationsText.textContent : '');
    if (variantLabel) {
      var variants = makeEl('div', 'product-miniature__variants');
      var tag = makeEl('a', 'product-miniature__variant-tag');
      tag.href = href;
      tag.title = variantLabel;
      tag.textContent = variantLabel;
      tag.setAttribute('aria-label', variantLabel + ' - ' + title);
      variants.appendChild(tag);
      variantsPlaceholder.appendChild(variants);
    }
    infos.appendChild(variantsPlaceholder);

    var prices = makeEl('div', 'product-miniature__prices');
    var priceBox = makeEl('div', 'product-miniature__price product-miniature__price--b2b');
    var mainLine = makeEl('span', 'product-miniature__line product-miniature__line--main');
    var mainPrice = makeEl('span', 'product-miniature__price-main');
    var tagGross = makeEl('span', 'product-miniature__price-tag');
    var currentPriceText = priceEl ? priceEl.childNodes[priceEl.childNodes.length - 1].textContent.trim() : '';
    var oldPriceText = oldPriceEl ? oldPriceEl.textContent.trim() : '';

    mainPrice.textContent = currentPriceText || (priceEl ? priceEl.textContent.trim() : '');
    tagGross.textContent = 'brutto';
    mainLine.appendChild(mainPrice);
    mainLine.appendChild(tagGross);
    if (oldPriceText) {
      var oldGross = makeEl('span', 'product__b2b-old');
      oldGross.textContent = oldPriceText;
      mainLine.appendChild(oldGross);
    }

    var secondaryLine = makeEl('span', 'product-miniature__line product-miniature__line--secondary');
    var grossValue = parseMoney(mainPrice.textContent);
    var oldGrossValue = parseMoney(oldPriceText);
    if (grossValue) {
      var netPrice = makeEl('span', 'product-miniature__price-secondary');
      var tagNet = makeEl('span', 'product-miniature__price-tag');
      netPrice.textContent = formatMoney(grossValue / 1.23, mainPrice.textContent);
      tagNet.textContent = 'netto';
      secondaryLine.appendChild(netPrice);
      secondaryLine.appendChild(tagNet);
      if (oldGrossValue) {
        var oldNet = makeEl('span', 'product__b2b-old');
        oldNet.textContent = formatMoney(oldGrossValue / 1.23, oldPriceText);
        secondaryLine.appendChild(oldNet);
      }
    }

    priceBox.appendChild(mainLine);
    priceBox.appendChild(secondaryLine);
    prices.appendChild(priceBox);
    infos.appendChild(prices);

    var status = makeEl('div', 'product-miniature__status-omnibus');
    var availability = card.querySelector('.wishlist-product-availability-responsive')
      || card.querySelector('.wishlist-product-availability');
    if (availability && availability.textContent.trim()) {
      var available = makeEl('span', 'product-miniature__available');
      // The module marks the stock state with a Material Icons ligature
      // (<i>block</i> / <i>warning</i>). The theme's subsetted icon font has no
      // ligature table, so that word renders as literal text next to the label.
      // Drop the glyph and carry its meaning over as a modifier class — the dot
      // in front of the label is coloured from it.
      var availabilityCopy = availability.cloneNode(true);
      var glyph = availabilityCopy.querySelector('.material-icons');
      var state = glyph ? glyph.textContent.trim() : '';
      if (glyph) glyph.remove();
      available.textContent = availabilityCopy.textContent.trim();
      if (state === 'block' || state === 'remove_shopping_cart') {
        available.classList.add('product-miniature__available--out-of-stock');
      } else if (state === 'warning' || state === 'error') {
        available.classList.add('product-miniature__available--low-stock');
      }
      status.appendChild(available);
    }
    infos.appendChild(status);

    // Vue already rendered this button with the shop's translated label
    // (addToCart/customizeText prop) — keep that text instead of hardcoding it.
    var addButtonLabel = addButton.textContent.trim();
    var form = makeEl('form', 'product-miniature__form');
    form.action = href;
    form.method = 'post';
    form.addEventListener('submit', function (event) { event.preventDefault(); });
    addButton.type = 'button';
    addButton.classList.add('product-miniature__add', 'btn-primary');
    addButton.innerHTML = window.m4pIcon('shopping-cart', 16) + '<span class="product-miniature__add-text"></span>';
    addButton.querySelector('.product-miniature__add-text').textContent = addButtonLabel;
    form.appendChild(createQuantityButton(title, quantity));
    form.appendChild(addButton);
    actions.appendChild(form);

    bottom.appendChild(infos);
    bottom.appendChild(actions);
    inner.appendChild(top);
    inner.appendChild(bottom);

    card.textContent = '';
    card.appendChild(inner);

    // The module prints the stock line twice — in the right column and inside
    // the image tile. The second copy travelled with the image into the rebuilt
    // card and sat on top of the photo; its state is already carried by the
    // status line above. Runs here, after the tree is reattached, so the moved
    // subtrees are actually reachable from the card.
    var strayAvailability = card.querySelectorAll('.wishlist-product-availability');
    for (var a = 0; a < strayAvailability.length; a++) {
      strayAvailability[a].remove();
    }

    if (originalLink) originalLink.remove();
    if (right) right.remove();
    if (priceEl) priceEl.remove();
    if (combinations) combinations.remove();
    if (bottomActions) bottomActions.remove();
  }

  function enhanceWishlistProducts() {
    var cards = document.querySelectorAll('.wishlist-products-container .wishlist-product:not([data-m4p-product-miniature="1"])');
    for (var i = 0; i < cards.length; i++) {
      enhanceWishlistProduct(cards[i]);
    }
  }

  var observing = false;

  function isWishlistPage() {
    // The container alone is not a reliable test: the Vue app replaces it while
    // mounting, so it can be missing exactly when this runs.
    return document.querySelector('.wishlist-products-container')
      || location.pathname.indexOf('blockwishlist') !== -1
      || location.search.indexOf('blockwishlist') !== -1;
  }

  function initWishlistProducts() {
    enhanceWishlistProducts();
    if (observing || !document.body || !isWishlistPage()) return;
    observing = true;

    // Watch the body, not the container: mounting the Vue app REPLACES
    // .wishlist-products-container, so an observer bound to it (and any flag
    // stored on it) dies with the old element and the re-rendered cards keep
    // the module's raw markup the theme does not style.
    // setTimeout, not requestAnimationFrame: rAF never fires while the tab is
    // in the background, which left the cards unstyled when the page was opened
    // in a background tab.
    var pendingPass = false;
    var observer = new MutationObserver(function () {
      if (pendingPass) return;
      pendingPass = true;
      setTimeout(function () {
        pendingPass = false;
        enhanceWishlistProducts();
      }, 0);
    });
    observer.observe(document.body, { childList: true, subtree: true });
  }

  // Run straight away — the container is server-rendered, and the products are
  // picked up by the observer whenever Vue gets around to rendering them. The
  // DOMContentLoaded branch alone was unreliable: delay-load.js masks
  // readyState as "loading" and re-dispatches the event itself, and that
  // dispatch can happen before this file registers its listener, leaving the
  // cards in the module's raw markup that the theme does not style.
  initWishlistProducts();
  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', initWishlistProducts);
  }
})();

/**
 * Home hero slider — start auto-rotation only after the first user
 * interaction. A carousel cycling from page load keeps painting new large
 * images, which pushes the LCP timestamp to the latest rotation (Lighthouse
 * "element render delay"). slider.tpl opts in via data-cycle-on-interaction
 * instead of data-bs-ride.
 */
(function () {
  'use strict';

  var slider = document.querySelector('#ps_imageslider[data-cycle-on-interaction]');
  if (!slider) {
    return;
  }

  var events = ['mousemove', 'touchstart', 'keydown', 'wheel', 'scroll'];

  function start() {
    events.forEach(function (name) {
      window.removeEventListener(name, start);
    });
    var $ = window.jQuery;
    if ($ && $.fn && $.fn.carousel) {
      $(slider).carousel('cycle');
    }
  }

  // Bundle itself may be delayed until first interaction (delay-load.js) —
  // in that case the interaction already happened.
  if (window.m4pInteracted) {
    start();
    return;
  }

  events.forEach(function (name) {
    window.addEventListener(name, start, { passive: true });
  });
})();

/**
 * Dynamic Tab Title — changes the document title when the tab loses focus.
 * Text is set in m4p_core, section "Browser tab"; empty keeps the page title.
 */
(function () {
  'use strict';

  var blurTitle = window.m4pTabBlurTitle;
  if (!blurTitle) {
    return;
  }
  var originalTitle = document.title;

  document.addEventListener('visibilitychange', function () {
    if (document.hidden) {
      // Refresh originalTitle just in case it was changed dynamically while visible
      if (document.title !== blurTitle) {
        originalTitle = document.title;
      }
      document.title = blurTitle;
    } else {
      document.title = originalTitle;
    }
  });
})();

/**
 * Quantity stepper (listing cards + product page).
 *
 * Two bugs in one: the core theme's binder (`bs()`) is only wired to the
 * updatedCart / quickviewOpened events in this build, so a card's + and −
 * never do anything; and the template renders the − button `disabled`
 * whenever value <= min (i.e. always, cards start at 1) with nothing to
 * clear it later. So we step the value ourselves and keep both buttons'
 * disabled state in sync.
 *
 * Cart lines (`data-update-url`) are left alone: there the core owns both the
 * AJAX update and the disabled attribute it toggles around the spinner.
 */
(function () {
  'use strict';

  var GROUP = '.quantity-button__group';

  function readValue(input, min) {
    var n = Number(String(input.value).replace(/[^\d]/g, ''));
    return isFinite(n) && n > 0 ? n : min;
  }

  function syncGroup(group) {
    var input = group.querySelector('input');
    if (!input || input.hasAttribute('data-update-url')) { return; }

    var dec = group.querySelector('.js-decrement-button');
    var inc = group.querySelector('.js-increment-button');
    var min = Number(input.getAttribute('min')) || 1;
    var maxAttr = Number(input.getAttribute('max'));
    var value = readValue(input, min);

    if (dec) { dec.disabled = value <= min; }
    if (inc) { inc.disabled = maxAttr > 0 && value >= maxAttr; }
  }

  function syncAll() {
    document.querySelectorAll(GROUP).forEach(syncGroup);
  }

  function step(group, delta, before) {
    var input = group.querySelector('input');
    var min = Number(input.getAttribute('min')) || 1;
    var maxAttr = Number(input.getAttribute('max'));

    // `before` is snapshotted in the capture phase, i.e. before the core
    // theme's own handler (bound straight to the button) can run. If the value
    // moved by the time this fires, the core is active on this page and
    // already did the work — stepping again would count by two.
    setTimeout(function () {
      var after = readValue(input, min);
      if (after === before) {
        var next = Math.max(before + delta, min);
        if (maxAttr > 0) { next = Math.min(next, maxAttr); }
        if (next !== before) {
          input.value = String(next);
          input.dispatchEvent(new Event('change', { bubbles: true }));
        }
      }
      syncGroup(group);
    }, 0);
  }

  // Capture phase on purpose — see step().
  document.addEventListener('click', function (e) {
    var btn = e.target.closest('.js-decrement-button, .js-increment-button');
    if (!btn || btn.disabled) { return; }

    var group = btn.closest(GROUP);
    if (!group) { return; }

    var input = group.querySelector('input');
    if (!input || input.hasAttribute('data-update-url')) { return; }

    var min = Number(input.getAttribute('min')) || 1;
    step(group, btn.classList.contains('js-increment-button') ? 1 : -1, readValue(input, min));
  }, true);

  document.addEventListener('input', function (e) {
    if (e.target.matches(GROUP + ' input')) {
      var group = e.target.closest(GROUP);
      if (group) { syncGroup(group); }
    }
  });

  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', syncAll);
  } else {
    syncAll();
  }

  // Faceted search / pagination swap the grid — re-sync the fresh markup.
  if (window.prestashop && typeof window.prestashop.on === 'function' && window.Theme && window.Theme.events) {
    [window.Theme.events.updateProductList, window.Theme.events.updateCart].forEach(function (ev) {
      if (!ev) { return; }
      try { window.prestashop.on(ev, function () { setTimeout(syncAll, 0); }); } catch (err) { /* noop */ }
    });
  }
})();

/**
 * Document table of contents: marks the section that crosses the reading line
 * under the sticky header and closes the mobile bar after a jump.
 */
(function () {
  'use strict';

  function initDocToc() {
    var doc = document.querySelector('.js-doc');
    if (!doc || !('IntersectionObserver' in window)) { return; }

    var content = doc.querySelector('.doc__content');
    var headings = Array.prototype.slice.call(doc.querySelectorAll('.doc__content h2[id]'));
    var links = Array.prototype.slice.call(doc.querySelectorAll('.doc-toc__link'));
    var bar = doc.querySelector('.js-doc-toc-bar');
    var current = doc.querySelector('.js-doc-toc-current');
    var indicator = doc.querySelector('.js-doc-toc-indicator');
    if (!headings.length) { return; }

    var observers = [];
    var locked = false;
    var activeId = null;

    /**
     * Moves the single indicator bar onto the active link with a composited
     * transform, so it slides between links instead of jumping. The first
     * placement happens before the transition is enabled.
     */
    function placeIndicator() {
      if (!indicator) { return; }
      var link = indicator.parentNode.querySelector('.doc-toc__link[aria-current="true"]');
      if (!link || !link.offsetHeight) { return; }
      var box = link.getBoundingClientRect();
      var top = box.top - indicator.parentNode.getBoundingClientRect().top;
      indicator.style.transform = 'translateY(' + top + 'px) scaleY(' + box.height + ')';
      if (!indicator.classList.contains('is-ready')) {
        indicator.getBoundingClientRect();
        indicator.classList.add('is-ready');
      }
    }

    function activate(id) {
      if (id === activeId) { return; }
      activeId = id;
      links.forEach(function (link) {
        if (link.getAttribute('href') === '#' + id) {
          link.setAttribute('aria-current', 'true');
          if (current) {
            current.textContent = Array.prototype.map.call(link.children, function (el) { return el.textContent.trim(); }).join(' ');
          }
        } else {
          link.removeAttribute('aria-current');
        }
      });
      placeIndicator();
    }

    function readingLine() {
      var top = window.m4pHeader ? window.m4pHeader.height() : 0;
      if (bar && bar.offsetParent) { top += bar.getBoundingClientRect().height; }

      return Math.round(top + (window.innerHeight - top) * 0.25);
    }

    /**
     * The active section is the last one whose heading has passed the reading
     * line. Once the end of the document is on screen, the short closing
     * sections can no longer reach that line, so the last visible heading wins.
     */
    function sync() {
      if (locked) { return; }
      var last = content.lastElementChild;
      var limit = last && last.getBoundingClientRect().bottom <= window.innerHeight ? window.innerHeight : readingLine();
      var active = headings[0];
      for (var i = 0; i < headings.length; i++) {
        if (headings[i].getBoundingClientRect().top > limit) { break; }
        active = headings[i];
      }
      activate(active.id);
    }

    function observe() {
      observers.forEach(function (observer) { observer.disconnect(); });
      var line = readingLine();
      var band = new IntersectionObserver(sync, {
        rootMargin: -line + 'px 0px ' + -(window.innerHeight - line - 1) + 'px 0px'
      });
      // Every block is observed, not only headings: a fast scroll can carry a heading
      // across the 1px band between two frames, but some block always lands on it.
      Array.prototype.forEach.call(content.children, function (block) { band.observe(block); });
      var end = new IntersectionObserver(sync, { threshold: 1 });
      if (content.lastElementChild) { end.observe(content.lastElementChild); }
      observers = [band, end];
    }

    var pending = false;
    function reobserve() {
      if (pending) { return; }
      pending = true;
      window.requestAnimationFrame(function () {
        pending = false;
        observe();
        sync();
        placeIndicator();
      });
    }

    document.addEventListener('m4p:header-resize', reobserve);
    window.addEventListener('resize', reobserve, { passive: true });

    doc.addEventListener('click', function (event) {
      var link = event.target.closest('.doc-toc__link');
      if (!link) { return; }
      if (bar) { bar.open = false; }

      activate(link.getAttribute('href').slice(1));
      locked = true;
      var release = function () {
        locked = false;
        window.removeEventListener('scrollend', release);
      };
      window.addEventListener('scrollend', release);
      window.setTimeout(release, 1000);
    });

    observe();
    sync();
  }

  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', initDocToc);
  } else {
    initDocToc();
  }
})();

/**
 * Product gallery mosaic: a tile opens the zoom modal on its own photo, and on phones, where the tiles are a
 * swiped row, the counter follows the photo in view.
 */
(function () {
  'use strict';

  document.addEventListener('show.bs.modal', function (event) {
    var modal = event.target;
    var tile = event.relatedTarget;
    if (!modal || modal.id !== 'product-modal' || !tile || !tile.hasAttribute('data-m4p-slide')) {
      return;
    }
    var index = parseInt(tile.getAttribute('data-m4p-slide'), 10);
    var items = modal.querySelectorAll('.carousel-item');
    for (var i = 0; i < items.length; i++) {
      items[i].classList.toggle('active', i === index);
    }
  });

  function watchCount(mosaic) {
    var counter = mosaic.parentNode.querySelector('.js-mosaic-count');
    var tiles = mosaic.querySelectorAll('.product__tile');
    if (!counter || !('IntersectionObserver' in window)) {
      return;
    }
    var observer = new IntersectionObserver(function (entries) {
      entries.forEach(function (entry) {
        if (entry.isIntersecting) {
          counter.textContent = (Array.prototype.indexOf.call(tiles, entry.target) + 1) + ' / ' + tiles.length;
        }
      });
    }, { root: mosaic, threshold: 0.6 });
    Array.prototype.forEach.call(tiles, function (tile) { observer.observe(tile); });
  }

  function init() {
    Array.prototype.forEach.call(document.querySelectorAll('.js-product-mosaic'), watchCount);
  }

  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', init);
  } else {
    init();
  }
})();

/* Rows that scroll sideways ([data-scroll-row]): the hidden side fades, the vertical wheel moves the row
   until its end, then the page scrolls. */
(function () {
  function fade(row) {
    var max = row.scrollWidth - row.clientWidth;
    row.classList.toggle('is-faded-l', row.scrollLeft > 1);
    row.classList.toggle('is-faded-r', row.scrollLeft < max - 1);
  }

  function watch(row) {
    var frame = 0;
    var update = function () {
      cancelAnimationFrame(frame);
      frame = requestAnimationFrame(function () { fade(row); });
    };
    row.addEventListener('scroll', update, { passive: true });
    row.addEventListener('wheel', function (event) {
      if (!event.deltaY || Math.abs(event.deltaX) > Math.abs(event.deltaY)) {
        return;
      }
      var max = row.scrollWidth - row.clientWidth;
      var atEnd = event.deltaY > 0 ? row.scrollLeft >= max - 1 : row.scrollLeft <= 0;
      if (max > 0 && !atEnd) {
        event.preventDefault();
        row.scrollLeft += event.deltaY;
      }
    }, { passive: false });
    if ('ResizeObserver' in window) {
      new ResizeObserver(update).observe(row);
    }
    fade(row);
  }

  function init() {
    Array.prototype.forEach.call(document.querySelectorAll('[data-scroll-row]'), watch);
  }

  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', init);
  } else {
    init();
  }
})();


/* Panels that scroll inside ([data-scroll-panel], e.g. the mini cart list): the edge with more content behind
   it fades. The mini cart comes back from the server after every cart update, so new panels are picked up. */
(function () {
  var watched = typeof WeakSet === 'function' ? new WeakSet() : null;
  var resize = 'ResizeObserver' in window ? new ResizeObserver(function (entries) {
    entries.forEach(function (entry) { fade(entry.target); });
  }) : null;

  function fade(panel) {
    var max = panel.scrollHeight - panel.clientHeight;
    // A column-reverse panel (it opens at its end) counts scrollTop from 0 at the bottom down to -max at the top.
    var top = getComputedStyle(panel).flexDirection === 'column-reverse' ? max + panel.scrollTop : panel.scrollTop;
    panel.classList.toggle('is-faded-top', top > 1);
    panel.classList.toggle('is-faded-bottom', max > 1 && top < max - 1);
  }

  function pickUp() {
    Array.prototype.forEach.call(document.querySelectorAll('[data-scroll-panel]'), function (panel) {
      if (watched && watched.has(panel)) {
        return;
      }
      if (watched) {
        watched.add(panel);
      }
      if (resize) {
        resize.observe(panel);
      }
      fade(panel);
    });
  }

  var frame = 0;
  document.addEventListener('scroll', function (event) {
    var panel = event.target;
    if (!panel.matches || !panel.matches('[data-scroll-panel]')) {
      return;
    }
    cancelAnimationFrame(frame);
    frame = requestAnimationFrame(function () { fade(panel); });
  }, { capture: true, passive: true });

  if ('MutationObserver' in window) {
    var queued = 0;
    new MutationObserver(function () {
      if (!queued) {
        queued = requestAnimationFrame(function () { queued = 0; pickUp(); });
      }
    }).observe(document.body, { childList: true, subtree: true });
  }

  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', pickUp);
  } else {
    pickUp();
  }
})();

/* Cart toolbar: "Add a product" suggests from m4p_searchsuggest and adds one pack through the cart
   controller; a reference or EAN without a suggestion, and the "Paste a list" rows, go through the
   m4p_addtocartfromfile import endpoint. */
(function () {
  var tools = document.querySelector('[data-m4p-cart-tools]');
  if (!tools || !window.prestashop) {
    return;
  }

  var input = tools.querySelector('[data-m4p-cart-add]');
  var list = tools.querySelector('#m4p-cart-add-list');
  var note = tools.querySelector('[data-m4p-cart-add-msg]');
  var suggestUrl = tools.getAttribute('data-suggest-url');
  var importUrl = tools.getAttribute('data-import-url');
  var items = [];
  var active = -1;
  var timer = 0;
  var request = 0;

  function say(target, text, isError) {
    target.textContent = text;
    target.classList.toggle('is-error', !!isError);
  }

  function refreshCart(resp) {
    window.prestashop.emit('updateCart', { reason: { linkAction: 'refresh' }, resp: resp || { cart: window.prestashop.cart } });
  }

  function importRows(rows) {
    return fetch(importUrl, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json', Accept: 'application/json' },
      credentials: 'same-origin',
      body: JSON.stringify({ token: window.prestashop.static_token, rows: rows }),
    }).then(function (response) { return response.json(); });
  }

  function isEan(value) {
    return /^\d{8,14}$/.test(value);
  }

  function rowFor(code, quantity) {
    return isEan(code) ? ['', code, String(quantity)] : [code, '', String(quantity)];
  }

  function close() {
    list.hidden = true;
    input.setAttribute('aria-expanded', 'false');
    input.removeAttribute('aria-activedescendant');
    active = -1;
  }

  function mark(index) {
    active = index;
    Array.prototype.forEach.call(list.children, function (option, i) {
      option.setAttribute('aria-selected', String(i === index));
    });
    if (index >= 0) {
      input.setAttribute('aria-activedescendant', list.children[index].id);
      list.children[index].scrollIntoView({ block: 'nearest' });
    }
  }

  function render(products) {
    items = products;
    list.replaceChildren();
    products.forEach(function (product, i) {
      var option = document.createElement('li');
      option.id = 'm4p-cart-add-o' + i;
      option.setAttribute('role', 'option');
      option.setAttribute('aria-selected', 'false');
      var img = document.createElement('img');
      img.src = product.image || '';
      img.alt = '';
      img.width = 40;
      img.height = 40;
      var text = document.createElement('span');
      var name = document.createElement('b');
      name.textContent = product.name;
      var meta = document.createElement('small');
      meta.textContent = [product.reference, product.pack].filter(Boolean).join(' | ');
      text.append(name, meta);
      option.append(img, text);
      list.append(option);
    });
    list.hidden = products.length === 0;
    input.setAttribute('aria-expanded', String(products.length > 0));
    mark(products.length ? 0 : -1);
  }

  function suggest() {
    var query = input.value.trim();
    var ticket = ++request;
    if (query.length < 2) {
      render([]);
      return;
    }
    fetch(suggestUrl + (suggestUrl.indexOf('?') === -1 ? '?' : '&') + 'q=' + encodeURIComponent(query), { credentials: 'same-origin' })
      .then(function (response) { return response.json(); })
      .then(function (data) {
        if (ticket === request) {
          render(data.products || []);
        }
      })
      .catch(function () { render([]); });
  }

  function addProduct(product) {
    var body = new URLSearchParams({
      add: '1',
      action: 'update',
      ajax: '1',
      qty: '1',
      id_product: String(product.id),
      id_product_attribute: String(product.id_attribute || 0),
      token: window.prestashop.static_token,
    });
    fetch(window.prestashop.urls.pages.cart, {
      method: 'POST',
      headers: { Accept: 'application/json' },
      credentials: 'same-origin',
      body: body,
    })
      .then(function (response) { return response.json(); })
      .then(function (resp) {
        if (resp.hasError) {
          say(note, (resp.errors || []).join(' ') || tools.getAttribute('data-msg-error'), true);
          return;
        }
        window.prestashop.emit('updateCart', {
          reason: { idProduct: product.id, idProductAttribute: product.id_attribute || 0, linkAction: 'add-to-cart' },
          resp: resp,
        });
        say(note, tools.getAttribute('data-msg-added').replace('%name%', product.name));
        input.value = '';
        close();
      })
      .catch(function () { say(note, tools.getAttribute('data-msg-error'), true); });
  }

  function addCode(code) {
    importRows([rowFor(code, 1)])
      .then(function (data) {
        var row = (data.results || [])[0];
        if (row && (row.status === 'imported' || row.status === 'reduced')) {
          refreshCart();
          say(note, tools.getAttribute('data-msg-added').replace('%name%', code));
          input.value = '';
          close();
          return;
        }
        say(note, tools.getAttribute('data-msg-missing'), true);
      })
      .catch(function () { say(note, tools.getAttribute('data-msg-error'), true); });
  }

  input.addEventListener('input', function () {
    say(note, '');
    window.clearTimeout(timer);
    timer = window.setTimeout(suggest, 200);
  });

  input.addEventListener('keydown', function (event) {
    if (event.key === 'ArrowDown' || event.key === 'ArrowUp') {
      if (!items.length) {
        return;
      }
      event.preventDefault();
      mark((active + (event.key === 'ArrowDown' ? 1 : items.length - 1)) % items.length);
    } else if (event.key === 'Enter') {
      event.preventDefault();
      if (active >= 0 && items[active] && !list.hidden) {
        addProduct(items[active]);
      } else if (input.value.trim()) {
        addCode(input.value.trim());
      }
    } else if (event.key === 'Escape' && !list.hidden) {
      event.preventDefault();
      close();
    }
  });

  input.addEventListener('blur', function () { window.setTimeout(close, 150); });

  list.addEventListener('mousedown', function (event) {
    var option = event.target.closest('[role="option"]');
    if (option) {
      event.preventDefault();
      addProduct(items[Array.prototype.indexOf.call(list.children, option)]);
    }
  });

  /* Paste a list */
  var dialog = document.querySelector('[data-m4p-paste]');
  if (!dialog) {
    return;
  }
  var rows = dialog.querySelector('[data-m4p-paste-rows]');
  var rowTemplate = dialog.querySelector('[data-m4p-paste-row]');
  var message = dialog.querySelector('[data-m4p-paste-msg]');
  var lookups = {};

  function addRow(code, quantity) {
    var row = rowTemplate.content.firstElementChild.cloneNode(true);
    row.querySelector('[data-m4p-paste-ref]').value = code || '';
    row.querySelector('[data-m4p-paste-qty]').value = quantity || 1;
    rows.append(row);
    if (code) {
      lookup(row);
    }
    return row;
  }

  function lookup(row) {
    var code = row.querySelector('[data-m4p-paste-ref]').value.trim();
    var cell = row.querySelector('[data-m4p-paste-name]');
    cell.textContent = '';
    if (code.length < 2) {
      return;
    }
    (lookups[code] = lookups[code] || fetch(suggestUrl + (suggestUrl.indexOf('?') === -1 ? '?' : '&') + 'q=' + encodeURIComponent(code), { credentials: 'same-origin' })
      .then(function (response) { return response.json(); }))
      .then(function (data) {
        var products = data.products || [];
        var match = products.filter(function (product) {
          return (product.reference || '').toLowerCase() === code.toLowerCase();
        })[0] || (isEan(code) && products.length === 1 ? products[0] : null);
        cell.textContent = match ? match.name : '';
      })
      .catch(function () {});
  }

  function parse(text) {
    return text.split(/\r?\n/).map(function (line) {
      var parts = line.trim().split(/[\t;,]+|\s+/).filter(Boolean);
      return parts.length ? [parts[0], parseInt(parts[1], 10) > 0 ? parseInt(parts[1], 10) : 1] : null;
    }).filter(Boolean);
  }

  function open() {
    rows.replaceChildren();
    say(message, '');
    for (var i = 0; i < 4; i++) {
      addRow();
    }
    dialog.showModal();
    rows.querySelector('[data-m4p-paste-ref]').focus();
  }

  document.addEventListener('click', function (event) {
    if (event.target.closest('[data-m4p-paste-open]')) {
      open();
    }
  });

  dialog.addEventListener('click', function (event) {
    if (event.target === dialog || event.target.closest('[data-m4p-paste-close]')) {
      dialog.close();
    } else if (event.target.closest('[data-m4p-paste-add]')) {
      addRow().querySelector('[data-m4p-paste-ref]').focus();
    } else if (event.target.closest('[data-m4p-paste-rm]')) {
      event.target.closest('tr').remove();
      if (!rows.children.length) {
        addRow();
      }
    } else if (event.target.closest('[data-m4p-paste-step]')) {
      var step = event.target.closest('[data-m4p-paste-step]');
      var qty = step.parentNode.querySelector('[data-m4p-paste-qty]');
      qty.value = Math.max(1, (parseInt(qty.value, 10) || 1) + parseInt(step.getAttribute('data-m4p-paste-step'), 10));
    } else if (event.target.closest('[data-m4p-paste-submit]')) {
      submit();
    }
  });

  /* another page script cancels Escape before the dialog sees it */
  dialog.addEventListener('keydown', function (event) {
    if (event.key === 'Escape') {
      event.stopPropagation();
      dialog.close();
    }
  }, true);

  rows.addEventListener('paste', function (event) {
    var field = event.target.closest('[data-m4p-paste-ref]');
    var text = (event.clipboardData || window.clipboardData).getData('text');
    if (!field || !/[\n\t;]/.test(text)) {
      return;
    }
    event.preventDefault();
    var parsed = parse(text);
    var row = field.closest('tr');
    parsed.forEach(function (entry, i) {
      var target = i === 0 ? row : null;
      if (!target) {
        var empty = Array.prototype.filter.call(rows.children, function (r) {
          return r.compareDocumentPosition(row) & Node.DOCUMENT_POSITION_PRECEDING && !r.querySelector('[data-m4p-paste-ref]').value;
        })[0];
        target = empty || addRow();
      }
      target.querySelector('[data-m4p-paste-ref]').value = entry[0];
      target.querySelector('[data-m4p-paste-qty]').value = entry[1];
      lookup(target);
    });
  });

  rows.addEventListener('input', function (event) {
    if (event.target.closest('[data-m4p-paste-ref]')) {
      var row = event.target.closest('tr');
      window.clearTimeout(row.m4pLookup);
      row.m4pLookup = window.setTimeout(function () { lookup(row); }, 300);
    }
  });

  function submit() {
    var entries = Array.prototype.map.call(rows.children, function (row) {
      return [row.querySelector('[data-m4p-paste-ref]').value.trim(), parseInt(row.querySelector('[data-m4p-paste-qty]').value, 10) || 0];
    }).filter(function (entry) { return entry[0]; });
    if (!entries.length) {
      say(message, message.getAttribute('data-empty'), true);
      return;
    }
    importRows(entries.map(function (entry) { return rowFor(entry[0], entry[1]); }))
      .then(function (data) {
        var results = data.results || [];
        var added = results.filter(function (r) { return r.status === 'imported' || r.status === 'reduced'; });
        var failed = results.filter(function (r) { return r.status !== 'imported' && r.status !== 'reduced'; });
        if (added.length) {
          refreshCart();
        }
        if (!failed.length) {
          dialog.close();
          say(note, message.getAttribute('data-added').replace('%count%', added.length));
          return;
        }
        Array.prototype.slice.call(rows.children).forEach(function (row) {
          var code = row.querySelector('[data-m4p-paste-ref]').value.trim();
          if (added.some(function (r) { return r.label === code; })) {
            row.remove();
          }
        });
        say(message, (added.length ? message.getAttribute('data-added').replace('%count%', added.length) + ' ' : '')
          + message.getAttribute('data-failed').replace('%rows%', failed.map(function (r) { return r.label; }).join(', ')), true);
      })
      .catch(function () { say(message, tools.getAttribute('data-msg-error'), true); });
  }
})();

/* Cart selection: ticked lines are removed together or saved as a new shopping list (blockwishlist);
   "Save the cart as a list" saves every line. The table is redrawn by the core cart refresh, so the
   listeners sit on the document. */
(function () {
  var lists = document.querySelector('[data-m4p-cart-lists]');
  if (!document.querySelector('.js-cart') || !window.prestashop) {
    return;
  }

  function checks() {
    return Array.prototype.slice.call(document.querySelectorAll('[data-m4p-line-check]:not(:disabled)'));
  }

  function sync() {
    var all = checks();
    var ticked = all.filter(function (box) { return box.checked; });
    var head = document.querySelector('[data-m4p-check-all]');
    var bar = document.querySelector('[data-m4p-cart-sel]');
    if (head) {
      head.checked = ticked.length > 0 && ticked.length === all.length;
      head.indeterminate = ticked.length > 0 && ticked.length < all.length;
    }
    if (bar) {
      bar.hidden = ticked.length === 0;
      bar.parentNode.classList.toggle('has-selection', ticked.length > 0);
      var count = bar.querySelector('[data-m4p-sel-count]');
      count.textContent = count.getAttribute('data-label').replace('%count%', ticked.length);
    }
    return ticked;
  }

  function lines(boxes) {
    return boxes.map(function (box) {
      return {
        id: box.getAttribute('data-id-product'),
        attribute: box.getAttribute('data-id-product-attribute'),
        quantity: box.getAttribute('data-quantity'),
        remove: box.getAttribute('data-remove-url'),
      };
    });
  }

  function post(url, data) {
    return fetch(url, {
      method: 'POST',
      headers: { Accept: 'application/json' },
      credentials: 'same-origin',
      body: new URLSearchParams(data),
    }).then(function (response) { return response.json(); });
  }

  function say(text, link) {
    var note = document.querySelector('[data-m4p-cart-lists-msg]');
    if (!note) {
      return;
    }
    note.replaceChildren(text);
    if (link) {
      var a = document.createElement('a');
      a.href = link;
      a.textContent = lists.getAttribute('data-msg-open');
      note.append(' ', a);
    }
  }

  function removeLines(items) {
    var last = null;
    return items.reduce(function (chain, item) {
      return chain.then(function () {
        return post(item.remove, { ajax: '1', action: 'update' }).then(function (resp) { last = resp; });
      });
    }, Promise.resolve()).then(function () {
      if (last) {
        window.prestashop.emit('updateCart', { reason: { linkAction: 'delete-from-cart' }, resp: last });
      }
    });
  }

  function saveAsList(items) {
    var url = lists.getAttribute('data-action-url');
    var name = lists.getAttribute('data-list-name');
    return post(url, { action: 'createNewWishList', 'params[name]': name })
      .then(function (created) {
        if (!created.success) {
          throw new Error(created.message || '');
        }
        var id = created.datas.id_wishlist;
        return items.reduce(function (chain, item) {
          return chain.then(function () {
            return post(url, {
              action: 'addProductToWishList',
              'params[id_product]': item.id,
              'params[idWishList]': id,
              'params[id_product_attribute]': item.attribute,
              'params[quantity]': item.quantity,
            });
          });
        }, Promise.resolve()).then(function () {
          return { url: lists.getAttribute('data-lists-url') + '#list-' + id };
        });
      })
      .then(function (link) {
        say(lists.getAttribute('data-msg-saved').replace('%name%', name), link && link.url);
      })
      .catch(function () { say(lists.getAttribute('data-msg-error')); });
  }

  document.addEventListener('change', function (event) {
    if (event.target.matches('[data-m4p-check-all]')) {
      var on = event.target.checked;
      checks().forEach(function (box) { box.checked = on; });
      sync();
    } else if (event.target.matches('[data-m4p-line-check]')) {
      sync();
    }
  });

  document.addEventListener('click', function (event) {
    var button = event.target.closest('[data-m4p-sel-delete], [data-m4p-sel-list], [data-m4p-cart-save]');
    if (!button || button.disabled) {
      return;
    }
    var items = button.matches('[data-m4p-cart-save]')
      ? lines(checks())
      : lines(checks().filter(function (box) { return box.checked; }));
    if (!items.length) {
      return;
    }
    button.disabled = true;
    var job = button.matches('[data-m4p-sel-delete]') ? removeLines(items) : saveAsList(items);
    job.then(function () { button.disabled = false; }, function () { button.disabled = false; });
  });
})();

/* Shopping list page: the blockwishlist Vue sort menu ships Bootstrap 4 markup (data-toggle). It gets the
   classes and the Bootstrap 5 toggle of the listing sort menu (.products__sort-dropdown), again after every
   Vue redraw. */
(function () {
  var first = document.querySelector('.wishlist-products-container');
  if (!first) {
    return;
  }
  /* Vue replaces the container when it mounts, so the watch sits on its parent */
  var host = first.parentNode;

  /* changes a class only when needed, so the class observer below does not loop */
  function set(el, name, on) {
    if (el.classList.contains(name) !== on) {
      el.classList.toggle(name, on);
    }
  }

  function enhance() {
    var root = host.querySelector('.wishlist-products-container');
    var order = root && root.querySelector('.products-sort-order');
    var button = order && order.querySelector('.select-title');
    if (!button) {
      return;
    }
    var label = root.querySelector('.sort-by-row .sort-by');
    if (label) {
      set(label, 'products__sort-label', true);
    }
    set(order, 'products__sort-dropdown', true);
    set(button, 'products__sort-dropdown-button', true);
    if (button.getAttribute('data-bs-toggle') !== 'dropdown') {
      button.setAttribute('type', 'button');
      button.setAttribute('data-bs-toggle', 'dropdown');
      button.setAttribute('data-bs-display', 'static');
      button.removeAttribute('data-toggle');
    }
    var current = button.textContent.replace(/[\ue000-\uf8ff]/g, '').trim();
    var menu = order.querySelector('.dropdown-menu');
    if (menu && !menu.hasAttribute('role')) {
      menu.setAttribute('role', 'menu');
    }
    order.querySelectorAll('.select-list').forEach(function (item) {
      set(item, 'dropdown-item', true);
      set(item, 'current', item.textContent.trim() === current);
      if (!item.hasAttribute('role')) {
        item.setAttribute('role', 'menuitem');
        item.setAttribute('tabindex', '0');
      }
    });
  }

  new MutationObserver(enhance).observe(host, { childList: true, subtree: true, characterData: true, attributes: true, attributeFilter: ['class'] });
  enhance();

  host.addEventListener('keydown', function (event) {
    var item = event.target.closest('.products-sort-order .select-list');
    if (item && (event.key === 'Enter' || event.key === ' ')) {
      event.preventDefault();
      item.click();
    }
  });
})();

/**
 * Review window (productcomments, W2): the live average of the criteria, topic starts inserted into the text, the
 * field errors before the theme script posts the form, and the average on the "thank you" window.
 */
(function () {
  'use strict';

  var form = document.querySelector('[data-rv-form]');
  if (!form) { return; }

  var locale = document.documentElement.lang || undefined;

  function average() {
    var values = [];
    form.querySelectorAll('.rv-rate').forEach(function (group) {
      var checked = group.querySelector('input:checked');
      if (checked) { values.push(Number(checked.value)); }
    });
    if (!values.length) { return 0; }
    return values.reduce(function (a, b) { return a + b; }, 0) / values.length;
  }

  function showAverage() {
    var avg = average();
    var text = avg ? avg.toLocaleString(locale, { minimumFractionDigits: 1, maximumFractionDigits: 1 }) : '–';
    form.querySelectorAll('[data-rv-avg]').forEach(function (el) { el.textContent = text; });
  }

  function fieldValid(field) {
    var name = field.getAttribute('data-rv-field');
    if (name === 'rating') {
      return Array.prototype.every.call(field.querySelectorAll('.rv-rate'), function (group) {
        return !!group.querySelector('input:checked');
      });
    }
    var input = field.querySelector('input, textarea');
    return !input || input.value.trim() !== '';
  }

  function mark(field) {
    var ok = fieldValid(field);
    field.classList.toggle('is-err', !ok);
    field.querySelectorAll('input:not([type=radio]), textarea').forEach(function (input) {
      input.setAttribute('aria-invalid', String(!ok));
    });
    return ok;
  }

  form.addEventListener('change', function (event) {
    if (event.target.type !== 'radio') { return; }
    showAverage();
    var field = event.target.closest('[data-rv-field]');
    if (field.classList.contains('is-err')) { mark(field); }
  });

  form.addEventListener('input', function (event) {
    var field = event.target.closest('[data-rv-field].is-err');
    if (field) { mark(field); }
  });

  form.addEventListener('click', function (event) {
    var chip = event.target.closest('[data-rv-chip]');
    if (!chip) { return; }
    var text = form.querySelector('textarea[name=comment_content]');
    text.value = (text.value.trim() ? text.value.replace(/\s+$/, '') + '\n' : '') + chip.getAttribute('data-rv-chip');
    text.focus();
    text.setSelectionRange(text.value.length, text.value.length);
    var field = text.closest('[data-rv-field].is-err');
    if (field) { mark(field); }
  });

  // Capture phase: runs before the theme's submit handler, which posts only a valid form.
  document.addEventListener('submit', function (event) {
    if (event.target !== form) { return; }
    var invalid = Array.prototype.filter.call(form.querySelectorAll('[data-rv-field]'), function (field) { return !mark(field); });
    if (invalid.length) {
      event.preventDefault();
      event.stopImmediatePropagation();
      var first = invalid[0].querySelector('input:not([type=radio]), textarea') || invalid[0].querySelector('input[type=radio]');
      if (first) { first.focus(); }
      return;
    }
    var done = document.querySelector('[data-rv-done-stars]');
    var stars = done && done.querySelector('.m4p-stars');
    if (stars) {
      var grade = Math.round(average());
      stars.setAttribute('data-grade', String(grade));
      stars.setAttribute('aria-label', done.getAttribute('data-rv-label').replace('%grade%', String(grade)));
    }
  }, true);

  form.addEventListener('reset', function () {
    setTimeout(function () {
      showAverage();
      form.querySelectorAll('[data-rv-field]').forEach(function (field) { field.classList.remove('is-err'); });
    }, 0);
  });
})();

/**
 * Order confirmation: "Copy" next to the account number and the transfer title.
 */
(function () {
  'use strict';

  document.addEventListener('click', function (event) {
    var button = event.target.closest('[data-oc-copy]');
    if (!button || !navigator.clipboard) { return; }
    var source = button.parentElement.querySelector('[data-oc-copy-src]');
    navigator.clipboard.writeText(source.textContent.replace(/\s+/g, '')).then(function () {
      button.querySelector('span').textContent = button.getAttribute('data-done');
    });
  });
})();

/* Checkout company data: "Save the details" closes the edit and refreshes the summary from the fields
   (they are sent with the order); "Cancel" puts the values back. The form is redrawn by the module, so the
   listener sits on the document. */
(function () {
  function field(form, name) {
    var input = form.querySelector('[name="' + name + '"]');
    return input ? input.value.trim() : '';
  }

  /* a country change reloads the address form; the edit that was open opens again */
  var reopen = false;
  document.addEventListener('change', function (event) {
    if (event.target.matches('.opc-billing select[name="id_country"]')) {
      reopen = true;
    }
  });
  new MutationObserver(function () {
    var details = reopen && document.querySelector('.opc-billing:not([open])');
    if (details) {
      reopen = false;
      details.open = true;
    }
  }).observe(document.body, { childList: true, subtree: true });

  document.addEventListener('click', function (event) {
    var save = event.target.closest('[data-opc-billing-save]');
    var cancel = event.target.closest('[data-opc-billing-cancel]');
    if (!save && !cancel) {
      return;
    }
    var details = event.target.closest('.opc-billing');
    var form = event.target.closest('form');
    if (!details || !form) {
      return;
    }
    if (cancel) {
      details.querySelectorAll('input, select').forEach(function (input) {
        if (input.type !== 'checkbox' && input.type !== 'radio') {
          input.value = input.defaultValue;
        }
      });
      details.open = false;
      return;
    }
    var summary = form.querySelector('[data-opc-billing-summary]');
    if (summary) {
      var nip = field(form, 'vat_number');
      var street = [field(form, 'address1'), field(form, 'address2')].filter(Boolean).join(' ');
      var place = [field(form, 'postcode'), field(form, 'city')].filter(Boolean).join(' ');
      var name = [field(form, 'firstname'), field(form, 'lastname')].filter(Boolean).join(' ');
      var lines = [
        field(form, 'company'),
        (nip ? summary.getAttribute('data-nip').replace('%nip%', nip) + ' | ' : '') + [street, place].filter(Boolean).join(', '),
        [summary.getAttribute('data-by').replace('%name%', name), summary.getAttribute('data-email'), field(form, 'phone') || field(form, 'phone_mobile')].filter(Boolean).join(', '),
      ];
      summary.replaceChildren();
      lines.forEach(function (text, i) {
        if (!text) {
          return;
        }
        var p = document.createElement('p');
        if (i === 0) {
          p.className = 'opc-billing-summary__name';
        }
        p.textContent = text;
        summary.append(p);
      });
    }
    details.querySelectorAll('input').forEach(function (input) {
      input.defaultValue = input.value;
    });
    details.open = false;
    details.querySelector('summary').focus();
  });
})();

/* Order list in the account (customer/history.tpl): up to one page of orders the status filter and the search work
   on the rows in place and keep the address in step; without this the links and the form reload the page. */
(function () {
  'use strict';

  var root = document.querySelector('[data-orders-live]');
  if (!root) {
    return;
  }

  var rows = Array.prototype.slice.call(root.querySelectorAll('[data-order-row]'));
  var form = root.querySelector('[data-orders-form]');
  var query = root.querySelector('[data-orders-q]');
  var statusInput = root.querySelector('[data-orders-status-input]');
  var links = Array.prototype.slice.call(root.querySelectorAll('[data-orders-status]'));
  var table = root.querySelector('[data-orders-table]');
  var none = root.querySelector('[data-orders-none]');
  var noneText = root.querySelector('[data-orders-none-text]');
  var count = root.querySelector('[data-orders-count]');
  var forms = (count.getAttribute('data-forms') || '').split('|');

  function word(n) {
    var mod10 = n % 10;
    var mod100 = n % 100;
    if (n === 1) {
      return forms[0];
    }
    return mod10 >= 2 && mod10 <= 4 && (mod100 < 12 || mod100 > 14) ? forms[1] : forms[2];
  }

  function syncAddress(status, text) {
    var url = new URL(window.location.href);
    url.searchParams.delete('page');
    if (status) { url.searchParams.set('status', status); } else { url.searchParams.delete('status'); }
    if (text) { url.searchParams.set('q', text); } else { url.searchParams.delete('q'); }
    window.history.replaceState(null, '', url.toString());
  }

  function apply() {
    var status = statusInput.value;
    var text = query.value.trim();
    var needle = text.toLowerCase();
    var shown = 0;

    rows.forEach(function (row) {
      var groups = ' ' + row.getAttribute('data-groups') + ' ';
      var match = (!status || groups.indexOf(' ' + status + ' ') !== -1)
        && (!needle || row.getAttribute('data-search').indexOf(needle) !== -1);
      row.hidden = !match;
      row.classList.toggle('is-first', match && shown === 0);
      if (match) {
        shown++;
      }
    });

    table.hidden = shown === 0;
    count.hidden = shown === 0;
    none.hidden = shown > 0;
    count.textContent = shown + ' ' + word(shown);
    if (!shown) {
      noneText.textContent = needle
        ? none.getAttribute('data-text-search').replace('%query%', text)
        : none.getAttribute('data-text-' + status) || '';
    }
    links.forEach(function (link) {
      if (link.getAttribute('data-orders-status') === status) {
        link.setAttribute('aria-current', 'page');
      } else {
        link.removeAttribute('aria-current');
      }
    });
    syncAddress(status, text);
  }

  links.forEach(function (link) {
    link.addEventListener('click', function (event) {
      event.preventDefault();
      statusInput.value = link.getAttribute('data-orders-status');
      apply();
    });
  });
  query.addEventListener('input', apply);
  form.addEventListener('submit', function (event) {
    event.preventDefault();
    apply();
  });
  root.querySelector('[data-orders-clear]').addEventListener('click', function (event) {
    event.preventDefault();
    statusInput.value = '';
    query.value = '';
    apply();
    query.focus();
  });
})();

// Contact page: "Ask for a call" opens the panel of the contact widget (m4p_contactwidget); the attachment field
// shows the name of the chosen file.
(function () {
  document.addEventListener('click', function (event) {
    if (!event.target.closest('[data-m4p-ct-callback]')) { return; }
    var toggle = document.querySelector('[data-m4p-contact-toggle]');
    if (!toggle) { return; }
    // after this click: the widget closes its panel on a click outside it
    window.setTimeout(function () { toggle.click(); }, 0);
  });

  document.addEventListener('change', function (event) {
    var input = event.target.closest('[data-m4p-cf-file]');
    if (!input) { return; }
    var name = input.closest('label').querySelector('[data-m4p-cf-file-name]');
    if (name) { name.textContent = input.files && input.files.length ? input.files[0].name : name.getAttribute('data-empty'); }
  });
})();

/* Copy buttons of the account (discount codes, API key): data-m4p-acc-copy holds the text; the label in
   [data-m4p-acc-copy-label] reads data-m4p-acc-copied and the button has .is-done for two seconds. The part with the
   label (.m4p-tk__act) changes its width smoothly: measured before and after, animated, then left to its content. */
(function () {
  'use strict';

  var RESET_MS = 2000;
  var reducedMotion = window.matchMedia('(prefers-reduced-motion: reduce)');

  function resize(part, change) {
    if (!part || reducedMotion.matches) {
      change();
      return;
    }
    var from = part.getBoundingClientRect().width;
    change();
    part.style.width = '';
    var to = part.getBoundingClientRect().width;
    if (Math.abs(to - from) < 1) { return; }
    part.style.width = from + 'px';
    void part.offsetWidth;
    part.style.width = to + 'px';
    part.addEventListener('transitionend', function done(event) {
      if (event.propertyName !== 'width') { return; }
      part.removeEventListener('transitionend', done);
      part.style.width = '';
    });
  }

  function setState(button, label, copied) {
    resize(button.querySelector('.m4p-tk__act'), function () {
      label.textContent = copied ? button.getAttribute('data-m4p-acc-copied') : label.getAttribute('data-default');
      button.classList.toggle('is-done', copied);
    });
  }

  document.addEventListener('click', function (event) {
    var button = event.target.closest('[data-m4p-acc-copy]');
    if (!button || !navigator.clipboard) { return; }
    navigator.clipboard.writeText(button.getAttribute('data-m4p-acc-copy')).then(function () {
      var label = button.querySelector('[data-m4p-acc-copy-label]');
      if (!label) { return; }
      if (!label.hasAttribute('data-default')) { label.setAttribute('data-default', label.textContent); }
      setState(button, label, true);
      window.clearTimeout(button.m4pCopyTimer);
      button.m4pCopyTimer = window.setTimeout(function () { setState(button, label, false); }, RESET_MS);
    }, function () { /* the code stays visible to copy by hand */ });
  });
})();

/* blockwishlist opens its windows (sign in, add to a list, new list…) by toggling .show from Vue only. While one is
   open the page under it stays put, the focus moves into the window and Tab stays there, Esc closes it and the
   focus goes back to the control that opened it. */
(function () {
  var open = null;
  var opener = null;
  var FOCUSABLE = 'a[href], button:not([disabled]), input:not([disabled]):not([type="hidden"]), select, textarea, [tabindex]:not([tabindex="-1"])';

  function focusables(modal) {
    return Array.prototype.filter.call(modal.querySelectorAll(FOCUSABLE), function (el) { return el.offsetParent !== null; });
  }

  function opened(modal) {
    open = modal;
    opener = document.activeElement;
    document.documentElement.classList.add('m4p-scroll-lock');
    var first = focusables(modal)[0];
    if (first) {
      first.focus({ preventScroll: true });
    }
  }

  function closed() {
    open = null;
    document.documentElement.classList.remove('m4p-scroll-lock');
    if (opener && document.contains(opener)) {
      opener.focus({ preventScroll: true });
    }
    opener = null;
  }

  new MutationObserver(function (records) {
    records.forEach(function (record) {
      var modal = record.target;
      if (!modal.classList || !modal.classList.contains('wishlist-modal')) {
        return;
      }
      var shown = modal.classList.contains('show');
      if (shown && open !== modal) {
        opened(modal);
      } else if (!shown && open === modal) {
        closed();
      }
    });
  }).observe(document.body, { subtree: true, attributes: true, attributeFilter: ['class'] });

  document.addEventListener('keydown', function (event) {
    if (!open) {
      return;
    }
    if (event.key === 'Escape') {
      var close = open.querySelector('.btn-close, .modal-cancel');
      if (close) {
        event.preventDefault();
        close.click();
      }
      return;
    }
    if (event.key !== 'Tab') {
      return;
    }
    var items = focusables(open);
    if (!items.length) {
      return;
    }
    var index = items.indexOf(document.activeElement);
    var next = index === -1 ? 0 : (index + (event.shiftKey ? -1 : 1) + items.length) % items.length;
    event.preventDefault();
    items[next].focus();
  });
})();

/* "Show less" folds an unfolded filter group back to its first options ("show all" is listing-extras.ts). */
document.addEventListener('click', function (event) {
  var less = event.target.closest && event.target.closest('[data-facet-less]');
  if (!less) {
    return;
  }
  var body = less.closest('[data-facet-limit]');
  if (!body) {
    return;
  }
  body.classList.remove('is-all');
  var more = body.querySelector('[data-facet-more]');
  if (more) {
    more.hidden = false;
  }
  var items = body.querySelector('.search-filters__items');
  if (items) {
    items.scrollTop = 0;
  }
  (body.closest('details') || body).scrollIntoView({ block: 'nearest' });
});

/**
 * .m4p-select: a pick in the dropdown sets the hidden native <select> and fires its change event,
 * which the core listens to (variant refresh). The core redraws the variants after the refresh.
 */
(function () {
  'use strict';

  document.addEventListener('click', function (e) {
    var option = e.target.closest('.js-m4p-select-option');
    if (!option) { return; }
    var root = option.closest('.m4p-select');
    var select = root && root.querySelector('.js-m4p-select-native');
    if (!select) { return; }

    root.querySelectorAll('.js-m4p-select-option').forEach(function (item) {
      var picked = item === option;
      item.classList.toggle('current', picked);
      item.setAttribute('aria-checked', picked ? 'true' : 'false');
    });
    root.querySelector('.m4p-select__value').textContent = option.textContent.trim();
    root.querySelector('.m4p-select__button').focus();
    if (select.value === option.dataset.value) { return; }
    select.value = option.dataset.value;
    select.dispatchEvent(new Event('change', { bubbles: true }));
  });
})();
