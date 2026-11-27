/**
 * Shopping lists of the account (modules/blockwishlist/views/templates/pages/lists.tpl): tabs, the sum of the checked
 * products, quantities and removals saved to the blockwishlist action controller, list dialogs, and the checked
 * products sent to the core cart one after another. Texts come from data-* of .m4p-wl. Loaded deferred on that page only.
 */
(function () {
  'use strict';

  var root = document.querySelector('.m4p-wl');
  if (!root) {
    return;
  }

  var actionUrl = root.dataset.actionUrl;
  var money = new Intl.NumberFormat(root.dataset.locale || document.documentElement.lang || undefined, {
    style: 'currency',
    currency: root.dataset.currency || 'PLN',
    useGrouping: 'always',
  });
  var saveTimers = new WeakMap();

  function text(key, values) {
    var out = root.dataset[key] || '';
    Object.keys(values || {}).forEach(function (name) {
      out = out.split('%' + name + '%').join(values[name]);
    });
    return out;
  }

  function post(url, data) {
    return fetch(url, {
      method: 'POST',
      headers: { Accept: 'application/json' },
      credentials: 'same-origin',
      body: new URLSearchParams(data),
    }).then(function (response) {
      if (!response.ok) {
        throw new Error(String(response.status));
      }
      return response.json();
    });
  }

  function wishlistAction(action, params) {
    var data = { action: action };
    Object.keys(params).forEach(function (name) { data['params[' + name + ']'] = params[name]; });
    return post(actionUrl, data).then(function (resp) {
      if (!resp || !resp.success) {
        throw new Error((resp && resp.message) || '');
      }
      return resp;
    });
  }

  function rowQuantity(row) {
    var input = row.querySelector('[data-m4p-wl-qty]');
    var min = Number(input.getAttribute('min')) || 1;
    var n = parseInt(String(input.value).replace(/[^\d]/g, ''), 10);
    return n > 0 ? Math.max(n, min) : min;
  }

  function rowParams(panel, row) {
    return {
      idWishList: panel.dataset.listId,
      id_product: row.dataset.idProduct,
      id_product_attribute: row.dataset.idProductAttribute,
    };
  }

  function showRowMessage(row, message) {
    var note = row.querySelector('[data-m4p-wl-row-msg]');
    note.textContent = message;
    note.hidden = message === '';
    row.classList.toggle('has-error', message !== '');
  }

  function updatePanel(panel) {
    var rows = Array.prototype.slice.call(panel.querySelectorAll('.m4p-wl__row'));
    var count = panel.querySelector('[data-m4p-wl-count]');
    if (!count) {
      return;
    }
    var sum = 0;
    var approx = false;
    var checked = 0;
    rows.forEach(function (row) {
      var quantity = rowQuantity(row);
      var amount = Number(row.dataset.stepAmount) * quantity;
      var estimated = row.dataset.estimated === '1';
      row.querySelector('[data-m4p-wl-value]').textContent = (estimated ? text('msgApprox') + ' ' : '') + money.format(amount);
      if (row.querySelector('[data-m4p-wl-check]').checked) {
        checked += 1;
        sum += amount;
        approx = approx || estimated;
      }
    });
    count.textContent = text('msgSelected', { selected: checked, total: rows.length });
    panel.querySelector('[data-m4p-wl-total]').textContent = (approx ? text('msgApprox') + ' ' : '') + money.format(sum) + ' ' + root.dataset.tax;
    panel.querySelector('[data-m4p-wl-add]').disabled = checked === 0;
  }

  /* blockwishlist 3.0.2 cannot save a quantity (WishList::updateProduct builds a broken WHERE): m4p_core sets it. */
  function saveQuantity(panel, row) {
    clearTimeout(saveTimers.get(row));
    saveTimers.set(row, setTimeout(function () {
      post(root.dataset.quantityUrl, {
        token: root.dataset.token,
        id_wishlist: panel.dataset.listId,
        id_product: row.dataset.idProduct,
        id_product_attribute: row.dataset.idProductAttribute,
        quantity: rowQuantity(row),
      }).then(function (resp) {
        showRowMessage(row, resp && resp.success ? '' : text('msgSaveError'));
      }, function () {
        showRowMessage(row, text('msgSaveError'));
      });
    }, 400));
  }

  function selectTab(tab) {
    var tabs = root.querySelectorAll('.m4p-wl__tab');
    tabs.forEach(function (other) {
      var on = other === tab;
      other.setAttribute('aria-selected', String(on));
      other.tabIndex = on ? 0 : -1;
      document.getElementById(other.getAttribute('aria-controls')).hidden = !on;
      var note = root.querySelector('[data-list-note="' + other.dataset.listId + '"]');
      if (note) {
        note.hidden = !on;
      }
    });
  }

  function currentPanel() {
    return root.querySelector('.m4p-wl__panel:not([hidden])');
  }

  /* Rename, delete and create change the tabs and the counts: the page is read again and the lists swapped in. */
  function rowKey(panel, row) {
    return panel.dataset.listId + '-' + row.dataset.idProduct + '-' + row.dataset.idProductAttribute;
  }

  function reloadLists(selectId) {
    var unchecked = [];
    root.querySelectorAll('.m4p-wl__row').forEach(function (row) {
      if (!row.querySelector('[data-m4p-wl-check]').checked) {
        unchecked.push(rowKey(row.closest('.m4p-wl__panel'), row));
      }
    });
    return fetch(window.location.href.split('#')[0], { credentials: 'same-origin' })
      .then(function (response) { return response.text(); })
      .then(function (html) {
        var page = new DOMParser().parseFromString(html, 'text/html');
        var fresh = page.querySelector('.m4p-wl');
        if (!fresh) {
          window.location.reload();
          return;
        }
        root.replaceChildren.apply(root, Array.prototype.slice.call(fresh.childNodes));
        var head = page.querySelector('.m4p-acc-head');
        var oldHead = document.querySelector('.m4p-acc-head');
        if (head && oldHead) {
          oldHead.replaceWith(head);
        }
        root.querySelectorAll('.m4p-wl__row').forEach(function (row) {
          if (unchecked.indexOf(rowKey(row.closest('.m4p-wl__panel'), row)) !== -1) {
            row.querySelector('[data-m4p-wl-check]').checked = false;
          }
        });
        init(selectId);
      });
  }

  /* One product of a row to the core cart; resolves with the cart response, or null with the reason in the row. */
  function addToCart(row) {
    return post(root.dataset.cartUrl, {
      token: root.dataset.token,
      id_product: row.dataset.idProduct,
      id_product_attribute: row.dataset.idProductAttribute,
      qty: rowQuantity(row),
      add: 1,
      action: 'update',
      ajax: 1,
    }).then(function (resp) {
      if (resp.hasError || resp.success === false) {
        var errors = resp.errors || [];
        showRowMessage(row, (Array.isArray(errors) ? errors.join(' ') : String(errors)) || text('msgAddError'));
        return null;
      }
      showRowMessage(row, '');
      return resp;
    }, function () {
      showRowMessage(row, text('msgAddError'));
      return null;
    });
  }

  function cartUpdated(resp) {
    if (resp && window.prestashop) {
      window.prestashop.emit('updateCart', { reason: { linkAction: 'm4p-wishlist-add' }, resp: resp });
    }
  }

  function showResult(status, message, withLink) {
    status.replaceChildren(message);
    if (withLink) {
      var link = document.createElement('a');
      link.href = root.dataset.cartUrl + (root.dataset.cartUrl.indexOf('?') === -1 ? '?' : '&') + 'action=show';
      link.textContent = text('msgCart');
      status.append(' ', link);
    }
  }

  function addOne(row, button) {
    var panel = row.closest('.m4p-wl__panel');
    button.disabled = true;
    button.setAttribute('aria-busy', 'true');
    return addToCart(row).then(function (resp) {
      cartUpdated(resp);
      if (resp) {
        showResult(panel.querySelector('[data-m4p-wl-status]'), text('msgAdded', { count: row.querySelector('.m4p-wl__name').firstChild.textContent.trim() }), true);
      }
      button.removeAttribute('aria-busy');
      button.disabled = false;
    });
  }

  function addSelected(panel, button) {
    var rows = Array.prototype.slice.call(panel.querySelectorAll('.m4p-wl__row')).filter(function (row) {
      return row.querySelector('[data-m4p-wl-check]').checked;
    });
    var status = panel.querySelector('[data-m4p-wl-status]');
    var done = 0;
    var last = null;
    button.disabled = true;
    button.setAttribute('aria-busy', 'true');
    status.textContent = text('msgAdding', { done: 0, total: rows.length });

    return rows.reduce(function (chain, row) {
      return chain.then(function () {
        return addToCart(row).then(function (resp) {
          if (resp) {
            last = resp;
            done += 1;
            row.querySelector('[data-m4p-wl-check]').checked = false;
          }
          status.textContent = text('msgAdding', { done: done, total: rows.length });
        });
      });
    }, Promise.resolve()).then(function () {
      cartUpdated(last);
      showResult(status, done === rows.length
        ? text('msgAdded', { count: done })
        : text('msgAddedPart', { done: done, total: rows.length }), done > 0);
      button.removeAttribute('aria-busy');
      updatePanel(panel);
    });
  }

  function openDialog(kind) {
    var dialog = root.querySelector('[data-m4p-wl-dialog="' + kind + '"]');
    var form = dialog.querySelector('form');
    var panel = currentPanel();
    var error = form.querySelector('[data-m4p-wl-form-error]');
    error.hidden = true;
    form.reset();
    if (kind === 'rename' && panel) {
      form.elements.name.value = panel.dataset.listName;
    }
    if (kind === 'delete' && panel) {
      form.querySelector('[data-m4p-wl-confirm]').textContent = form.dataset.msgConfirm.split('%name%').join(panel.dataset.listName);
    }
    dialog.dataset.listId = panel ? panel.dataset.listId : '';
    dialog.showModal();
  }

  function submitDialog(form) {
    var dialog = form.closest('dialog');
    var kind = form.dataset.m4pWlForm;
    var id = dialog.dataset.listId;
    var name = form.elements.name ? form.elements.name.value.trim() : '';
    var job;
    if (kind === 'create') {
      job = wishlistAction('createNewWishList', { name: name }).then(function (resp) { return resp.datas && resp.datas.id_wishlist; });
    } else if (kind === 'rename') {
      job = wishlistAction('renameWishList', { idWishList: id, name: name }).then(function () { return id; });
    } else {
      job = wishlistAction('deleteWishList', { idWishList: id }).then(function () { return null; });
    }
    var submit = form.querySelector('[type="submit"]');
    submit.disabled = true;
    job.then(function (selectId) {
      dialog.close();
      return reloadLists(selectId);
    }).catch(function (err) {
      var error = form.querySelector('[data-m4p-wl-form-error]');
      error.textContent = (err && err.message) || text('msgSaveError');
      error.hidden = false;
    }).then(function () { submit.disabled = false; });
  }

  function init(selectId) {
    var wanted = selectId || (window.location.hash.match(/^#list-(\d+)$/) || [])[1];
    var tab = wanted ? root.querySelector('.m4p-wl__tab[data-list-id="' + wanted + '"]') : null;
    if (tab) {
      selectTab(tab);
    }
    root.querySelectorAll('.m4p-wl__panel').forEach(updatePanel);
    root.dispatchEvent(new CustomEvent('m4p-wl:render'));
  }

  function step(button) {
    var group = button.closest('.m4p-wl__qty');
    var input = group.querySelector('[data-m4p-wl-qty]');
    var min = Number(input.getAttribute('min')) || 1;
    var next = Math.max(min, rowQuantity(input.closest('.m4p-wl__row')) + Number(button.dataset.m4pWlStep));
    input.value = String(next);
    group.querySelector('[data-m4p-wl-step="-1"]').disabled = next <= min;
    input.dispatchEvent(new Event('change', { bubbles: true }));
  }

  root.addEventListener('click', function (event) {
    var stepper = event.target.closest('[data-m4p-wl-step]');
    if (stepper) {
      if (!stepper.disabled) {
        step(stepper);
      }
      return;
    }
    var tab = event.target.closest('.m4p-wl__tab');
    if (tab) {
      selectTab(tab);
      return;
    }
    var open = event.target.closest('[data-m4p-wl-dialog-open]');
    if (open) {
      openDialog(open.dataset.m4pWlDialogOpen);
      return;
    }
    var close = event.target.closest('[data-m4p-wl-dialog-close]');
    if (close) {
      close.closest('dialog').close();
      return;
    }
    var addRow = event.target.closest('[data-m4p-wl-add-one]');
    if (addRow) {
      if (!addRow.disabled) {
        addOne(addRow.closest('.m4p-wl__row'), addRow);
      }
      return;
    }
    var add = event.target.closest('[data-m4p-wl-add]');
    if (add && !add.disabled) {
      addSelected(add.closest('.m4p-wl__panel'), add);
      return;
    }
    var remove = event.target.closest('[data-m4p-wl-remove]');
    if (remove) {
      var panel = remove.closest('.m4p-wl__panel');
      var row = remove.closest('.m4p-wl__row');
      remove.disabled = true;
      wishlistAction('deleteProductFromWishList', rowParams(panel, row))
        .then(function () { return reloadLists(panel.dataset.listId); })
        .catch(function () {
          remove.disabled = false;
          showRowMessage(row, text('msgSaveError'));
        });
    }
  });

  /* The page-level "New list" button sits in the page header, outside .m4p-wl. */
  document.addEventListener('click', function (event) {
    var open = event.target.closest('.m4p-acc-head [data-m4p-wl-dialog-open]');
    if (open) {
      openDialog(open.dataset.m4pWlDialogOpen);
    }
  });

  root.addEventListener('keydown', function (event) {
    var tab = event.target.closest('.m4p-wl__tab');
    if (!tab || (event.key !== 'ArrowRight' && event.key !== 'ArrowLeft')) {
      return;
    }
    var tabs = Array.prototype.slice.call(root.querySelectorAll('.m4p-wl__tab'));
    var next = tabs[(tabs.indexOf(tab) + (event.key === 'ArrowRight' ? 1 : tabs.length - 1)) % tabs.length];
    selectTab(next);
    next.focus();
    event.preventDefault();
  });

  root.addEventListener('change', function (event) {
    var panel = event.target.closest('.m4p-wl__panel');
    if (!panel) {
      return;
    }
    if (event.target.matches('[data-m4p-wl-qty]')) {
      saveQuantity(panel, event.target.closest('.m4p-wl__row'));
    }
    updatePanel(panel);
  });

  root.addEventListener('input', function (event) {
    if (event.target.matches('[data-m4p-wl-qty]')) {
      updatePanel(event.target.closest('.m4p-wl__panel'));
    }
  });

  root.addEventListener('submit', function (event) {
    var form = event.target.closest('[data-m4p-wl-form]');
    if (form) {
      event.preventDefault();
      submitDialog(form);
    }
  });

  /* Floating buttons (contact widget) are lifted above the bar of the open list whenever the bar reaches their
     corner, stuck to the bottom or standing at the end of the list: html.m4p-lift-floating and --m4p-floating-lift.
     The bar is watched in the bottom band of the viewport the button occupies, without a scroll listener. */
  var STEPS = Array.from({ length: 51 }, function (_, i) { return i / 50; });
  var GAP_PX = 16;

  function watchBar() {
    var fab = document.querySelector('#m4p-contact-widget .m4p-contact-widget__fab');
    if (!fab || !('IntersectionObserver' in window) || !('ResizeObserver' in window)) {
      return;
    }
    var html = document.documentElement;
    var lift = 0;
    var watcher = null;
    var sizes = new ResizeObserver(function () { place(); });

    /* Layout position (offsets leave out the translate of the lift, also mid-transition); the widget is fixed. */
    function fabBox() {
      var top = 0;
      var left = 0;
      for (var node = fab; node; node = node.offsetParent) {
        top += node.offsetTop;
        left += node.offsetLeft;
      }
      return { top: top, bottom: top + fab.offsetHeight, left: left, right: left + fab.offsetWidth };
    }

    function setLift(value) {
      lift = Math.max(0, Math.round(value));
      html.classList.toggle('m4p-lift-floating', lift > 0);
      html.style.setProperty('--m4p-floating-lift', lift + 'px');
    }

    function fromBox(bar) {
      var own = fabBox();
      var overlaps = bar.width > 0 && bar.left < own.right && bar.right > own.left && bar.top < own.bottom && bar.bottom > own.top - GAP_PX;
      setLift(overlaps ? own.bottom - bar.top + GAP_PX : 0);
    }

    function place() {
      var panel = currentPanel();
      var bar = panel && panel.querySelector('.m4p-wl__bar');
      if (bar) {
        fromBox(bar.getBoundingClientRect());
      } else {
        setLift(0);
      }
    }

    function observe() {
      if (watcher) {
        watcher.disconnect();
      }
      sizes.disconnect();
      var band = Math.max(0, window.innerHeight - fabBox().top + GAP_PX);
      watcher = new IntersectionObserver(function (entries) {
        entries.forEach(function (entry) {
          if (entry.target.closest('.m4p-wl__panel') === currentPanel()) {
            if (entry.isIntersecting) {
              fromBox(entry.boundingClientRect);
            } else {
              setLift(0);
            }
          }
        });
      }, { rootMargin: '-' + Math.max(0, window.innerHeight - band) + 'px 0px 0px 0px', threshold: STEPS });
      root.querySelectorAll('.m4p-wl__bar').forEach(function (bar) {
        watcher.observe(bar);
        sizes.observe(bar);
      });
      place();
    }

    root.addEventListener('m4p-wl:render', observe);
    root.addEventListener('click', function (event) {
      if (event.target.closest('.m4p-wl__tab')) {
        place();
      }
    });
    window.addEventListener('resize', observe);
    observe();
  }

  init();
  watchBar();
})();
