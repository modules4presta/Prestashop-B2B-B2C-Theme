/* Extracted OPC JS */

/* The consents stand in the summary column, outside #opc-form: their ticked boxes join the form data. */
function m4pAppendConsents(fd) {
    document.querySelectorAll('.js-opc-consents input[type=checkbox]:checked').forEach(function(box) {
        if (box.name) fd.set(box.name, box.value || '1');
    });
}

/* Order message: the customer's order number (PO) of a company goes first, on its own line; a saved message that
   starts with it gives the number back to its field. */
function m4pOrderMessage(textarea) {
    var po = document.querySelector('.js-opc-po');
    var text = textarea.value.trim();
    if (!po || !po.value.trim()) return text;
    return po.dataset.prefix + po.value.trim() + (text ? '\n' + text : '');
}

(function() {
    'use strict';
    var po = document.querySelector('.js-opc-po');
    var textarea = document.getElementById('delivery_message');
    if (!po || !textarea || textarea.value.indexOf(po.dataset.prefix) !== 0) return;
    var lines = textarea.value.split('\n');
    po.value = lines.shift().slice(po.dataset.prefix.length).trim();
    textarea.value = lines.join('\n');
})();


(function() {
    'use strict';
    var list = document.querySelector('.js-delivery-options-list');
    if (!list) return;

    function syncState() {
        var inputs = list.querySelectorAll('.js-delivery-option-input');
        inputs.forEach(function(input) {
            var label = input.closest('.js-delivery-option');
            if (label) label.classList.toggle('is-selected', input.checked);
        });
        // toggle per-carrier extra content
        var extras = document.querySelectorAll('.js-carrier-extra-content[data-carrier-id]');
        var checked = list.querySelector('.js-delivery-option-input:checked');
        var activeId = checked ? checked.value : null;
        extras.forEach(function(ex) {
            ex.style.display = (ex.getAttribute('data-carrier-id') === activeId) ? '' : 'none';
        });
    }

    list.addEventListener('change', function(e) {
        if (e.target && e.target.matches('.js-delivery-option-input')) {
            syncState();
            refreshSummaryForCarrier(e.target);
        }
    });

    // Save the carrier on the cart, then let PrestaShop's standard updateCart event
    // do the DOM refresh. Core handler reads `.js-cart` data-refresh-url, fetches the
    // partials and replaces them itself — no point reimplementing it here.
    var pendingRequest = null;
    function refreshSummaryForCarrier(radio) {
        var cfg = (window.ps_onepagecheckout && window.ps_onepagecheckout.urls) || {};
        var url = cfg.setCarrier;
        if (!url) return;

        var token = (window.prestashop && (window.prestashop.static_token || window.prestashop.token)) || '';
        var fd = new FormData();
        fd.set(radio.name, radio.value);
        if (token) {
            fd.set('token', token);
            fd.set('static_token', token);
        }
        // Help backend resolve the shipping zone when the cart has no address yet.
        var countryEl = document.querySelector('#opc-form [name="id_country"]');
        if (countryEl && countryEl.value) {
            fd.set('id_country', countryEl.value);
        }

        if (pendingRequest && pendingRequest.abort) pendingRequest.abort();
        var ctrl = (typeof AbortController === 'function') ? new AbortController() : null;
        pendingRequest = ctrl;

        fetch(url, {
            method: 'POST',
            body: fd,
            credentials: 'same-origin',
            signal: ctrl ? ctrl.signal : undefined
        }).then(function(resp) { return resp.json(); }).then(function(data) {
            if (!data || !data.success) return;

            // Refresh payment methods — backend re-rendered the partial against the new
            // cart state (carriers can filter out payment options like cash on delivery).
            if (data.payment_options_html) {
                var paymentOptionsEl = document.querySelector('.js-opc-payment-options');
                if (paymentOptionsEl) {
                    var prevSelected = paymentOptionsEl.querySelector('input[name="payment-option"]:checked');
                    var prevId = prevSelected ? prevSelected.id : null;
                    paymentOptionsEl.outerHTML = data.payment_options_html;
                    // Restore previously selected radio if it still exists in the new list.
                    if (prevId) {
                        var stillThere = document.getElementById(prevId);
                        if (stillThere && stillThere.name === 'payment-option') {
                            stillThere.checked = true;
                            stillThere.dispatchEvent(new Event('change', {bubbles: true}));
                        }
                    }
                }
            }

            if (window.prestashop && typeof window.prestashop.emit === 'function') {
                window.prestashop.emit('updateCart', {reason: {}, resp: {}});
            }
        }).catch(function(err) {
            if (err && err.name === 'AbortError') return;
            console.warn('[OPC-CARRIER] save failed', err);
        });
    }

    // initial sync
    syncState();
})();



(function() {
    'use strict';

    function syncPaymentSelected(payments) {
        payments.forEach(function(input) {
            var label = input.closest('.opc-option');
            if (label) label.classList.toggle('is-selected', input.checked);
        });
    }

    function syncPaymentExtras(payments) {
        // For every payment, the optional description / form lives in siblings whose
        // ids are derived from the option id (see opc-payment-options.tpl):
        //   #{id}-additional-information   and   #pay-with-{id}-form
        // Belt-and-suspenders: also set inline style.display so other CSS can't
        // accidentally override the hidden state (some payment modules inject extra
        // markup with their own display rules).
        payments.forEach(function(input) {
            var info = document.getElementById(input.id + '-additional-information');
            var form = document.getElementById('pay-with-' + input.id + '-form');
            var visible = !!input.checked;
            if (info) {
                info.classList.toggle('ps-hidden', !visible);
                info.style.display = visible ? '' : 'none';
            }
            if (form) {
                form.classList.toggle('ps-hidden', !visible);
                form.style.display = visible ? '' : 'none';
            }
        });
    }

    function bindPaymentInputs() {
        var payments = document.querySelectorAll('#checkout-one-page input[name="payment-option"]');
        if (!payments.length) return;
        payments.forEach(function(input) {
            if (input.dataset.opcPaymentBound === '1') return;
            input.dataset.opcPaymentBound = '1';
            input.addEventListener('change', function() {
                syncPaymentSelected(payments);
                syncPaymentExtras(payments);
            });
        });
        syncPaymentSelected(payments);
        syncPaymentExtras(payments);
    }

    // Re-bind whenever .js-opc-payment-options is replaced (after a SetCarrier refresh).
    var observer = new MutationObserver(function(mutations) {
        for (var i = 0; i < mutations.length; i++) {
            for (var j = 0; j < mutations[i].addedNodes.length; j++) {
                var node = mutations[i].addedNodes[j];
                if (node.nodeType === 1 && node.classList && node.classList.contains('js-opc-payment-options')) {
                    bindPaymentInputs();
                    return;
                }
            }
        }
    });
    observer.observe(document.body, {childList: true, subtree: true});

    bindPaymentInputs();
})();



(function() {
    'use strict';
    var deliveryList = document.querySelector('.js-delivery-options-list');
    if (!deliveryList) return;

    function getPaymentSection() {
        return document.querySelector('.js-opc-payment-options');
    }

    function hasCarrier() {
        return !!deliveryList.querySelector('.js-delivery-option-input:checked');
    }

    function ensureBanner(paymentSection) {
        var parent = paymentSection.parentNode;
        var banner = parent.querySelector('.js-opc-payment-locked-banner');
        if (!banner) {
            banner = document.createElement('div');
            banner.className = 'm4p-msg m4p-msg--warning js-opc-payment-locked-banner';
            banner.setAttribute('role', 'status');
            banner.innerHTML = '<svg class="m4p-icon m4p-msg__icon" width="20" height="20" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><use href="#i-triangle-alert"></use></svg><p class="m4p-msg__body"></p>';
            banner.querySelector('.m4p-msg__body').textContent = (window.opcTranslations && window.opcTranslations.msglockbanner) || 'Najpierw wybierz metodę dostawy, aby zobaczyć dostępne metody płatności.';
            parent.insertBefore(banner, paymentSection);
        }
        return banner;
    }

    function applyLockState() {
        var paymentSection = getPaymentSection();
        if (!paymentSection) return;
        var locked = !hasCarrier();
        paymentSection.classList.toggle('is-carrier-pending', locked);
        var banner = paymentSection.parentNode.querySelector('.js-opc-payment-locked-banner');
        if (locked) {
            ensureBanner(paymentSection);
            paymentSection.querySelectorAll('input[name="payment-option"]').forEach(function(r) {
                r.checked = false;
                r.disabled = true;
            });
        } else {
            if (banner) banner.remove();
            paymentSection.querySelectorAll('input[name="payment-option"]').forEach(function(r) {
                r.disabled = false;
            });
        }
    }

    deliveryList.addEventListener('change', function(e) {
        if (e.target && e.target.matches('.js-delivery-option-input')) {
            // Defer so refreshSummaryForCarrier (which re-renders payment options) runs first.
            setTimeout(applyLockState, 0);
        }
    });

    // Re-apply after the payment-options partial gets replaced by the carrier-change handler.
    var observer = new MutationObserver(function(mutations) {
        for (var i = 0; i < mutations.length; i++) {
            for (var j = 0; j < mutations[i].addedNodes.length; j++) {
                var node = mutations[i].addedNodes[j];
                if (node.nodeType === 1 && (node.classList && node.classList.contains('js-opc-payment-options'))) {
                    applyLockState();
                    return;
                }
            }
        }
    });
    observer.observe(document.body, {childList: true, subtree: true});

    applyLockState();
})();



(function() {
    'use strict';
    var select = document.querySelector('.js-opc-address-select');
    if (!select) return;

    var FIELDS = ['firstname','lastname','company','vat_number','address1','address2','postcode','city','phone','phone_mobile','id_country','id_state','dni','other'];

    function findInput(fieldName) {
        var patterns = [
            '[name="' + fieldName + '"]',
            '[name$="[' + fieldName + ']"]',
            '[name*="' + fieldName + '"]'
        ];
        for (var i = 0; i < patterns.length; i++) {
            var el = document.querySelector('#opc-form ' + patterns[i]) || document.querySelector(patterns[i]);
            if (el) return el;
        }
        return null;
    }

    var autoFilling = false;

    function setValue(el, value) {
        if (!el) return;
        if (el.tagName === 'SELECT') {
            for (var i = 0; i < el.options.length; i++) {
                if (el.options[i].value === String(value)) {
                    el.selectedIndex = i;
                    el.dispatchEvent(new Event('change', { bubbles: true }));
                    return;
                }
            }
        } else {
            el.value = value;
            el.dispatchEvent(new Event('input', { bubbles: true }));
            el.dispatchEvent(new Event('change', { bubbles: true }));
        }
    }

    function fillFromOption(option) {
        if (!option) return;
        autoFilling = true;
        FIELDS.forEach(function(field) {
            var value = option.dataset[field] || '';
            var input = findInput(field);
            if (input !== null) setValue(input, value);
        });
        autoFilling = false;
    }

    select.addEventListener('change', function() {
        var option = select.options[select.selectedIndex];
        if (option && option.value) fillFromOption(option);
    });

    // Clear dropdown selection when user manually edits any address field,
    // so the selection no longer claims to match the typed-in values.
    var form = document.getElementById('opc-form');
    if (form) {
        form.addEventListener('input', function(e) {
            if (autoFilling) return;
            if (e.target && e.target.closest('#opc-form') && select.value) {
                select.value = '';
            }
        });
    }
})();



(function() {
    'use strict';

    var PL_COUNTRY_VALUES = null;

    function isPlSelected(countrySelect) {
        if (!countrySelect || !countrySelect.value) return false;
        if (PL_COUNTRY_VALUES === null) {
            PL_COUNTRY_VALUES = new Set();
            // Heuristic: scan the country select once and remember whichever option
            // whose label matches Poland. PS exposes labels in the active language so
            // we accept either "Polska" or "Poland".
            Array.prototype.forEach.call(countrySelect.options, function(opt) {
                var label = (opt.textContent || '').trim().toLowerCase();
                if (label === 'polska' || label === 'poland') {
                    PL_COUNTRY_VALUES.add(String(opt.value));
                }
            });
        }
        return PL_COUNTRY_VALUES.has(String(countrySelect.value));
    }

    function getPostcodeContext(postcodeInput) {
        // Find the country select that governs this postcode (invoice_postcode → invoice_id_country, postcode → id_country).
        var isInvoice = postcodeInput.name === 'invoice_postcode';
        var selector = isInvoice ? '[name="invoice_id_country"]' : '[name="id_country"]';
        return document.querySelector('#opc-form ' + selector);
    }

    function applyPostcodeAttrs(input, countrySelect) {
        if (!input) return;
        if (isPlSelected(countrySelect)) {
            input.setAttribute('inputmode', 'numeric');
            input.setAttribute('maxlength', '6');
            input.setAttribute('autocomplete', 'postal-code');
            input.dataset.opcPostcodeFormat = 'pl';
        } else {
            // Other countries: drop the PL-specific constraints. Backend still validates
            // against Country::zip_code_format on submit so invalid postcodes are rejected.
            input.removeAttribute('inputmode');
            input.removeAttribute('maxlength');
            input.setAttribute('autocomplete', 'postal-code');
            input.dataset.opcPostcodeFormat = 'other';
        }
    }

    function formatPolishPostcode(raw) {
        var digits = (raw || '').replace(/\D/g, '').slice(0, 5);
        if (digits.length <= 2) return digits;
        return digits.slice(0, 2) + '-' + digits.slice(2);
    }

    function isPostcodeInput(el) {
        return el && el.tagName === 'INPUT' && typeof el.name === 'string' && /(^|_)postcode$/.test(el.name);
    }

    function refreshAllPostcodeAttrs() {
        document.querySelectorAll('#opc-form input').forEach(function(el) {
            if (!isPostcodeInput(el)) return;
            applyPostcodeAttrs(el, getPostcodeContext(el));
        });
    }

    // Initial pass on page load.
    refreshAllPostcodeAttrs();

    // Live formatting — only auto-insert hyphen for PL.
    document.addEventListener('input', function(e) {
        var t = e.target;
        if (!isPostcodeInput(t)) return;
        if (!t.closest('#opc-form')) return;
        var country = getPostcodeContext(t);
        applyPostcodeAttrs(t, country);
        if (!isPlSelected(country)) return; // permissive for non-PL — let user type freely

        var cursorAtEnd = (t.selectionStart === t.value.length);
        var formatted = formatPolishPostcode(t.value);
        if (formatted !== t.value) {
            t.value = formatted;
            if (cursorAtEnd) {
                try { t.setSelectionRange(formatted.length, formatted.length); } catch (e) {}
            }
        }
    });

    // Keypress filter — block non-digits only for PL.
    document.addEventListener('keypress', function(e) {
        var t = e.target;
        if (!isPostcodeInput(t)) return;
        if (!t.closest('#opc-form')) return;
        if (e.ctrlKey || e.metaKey || e.altKey) return;
        if (!isPlSelected(getPostcodeContext(t))) return;
        if (e.key && e.key.length === 1 && !/[0-9-]/.test(e.key)) {
            e.preventDefault();
        }
    });

    // ---- Country change → refresh address form from backend ----

    var URL = (window.ps_onepagecheckout && ps_onepagecheckout.urls && ps_onepagecheckout.urls.addressForm) || '';
    var SERVER_MANAGED = new Set(['id_country', 'invoice_id_country', 'id_state', 'invoice_id_state', 'use_same_address']);
    var pendingCountryRequest = null;

    function preserveFormValues() {
        var preserved = {};
        document.querySelectorAll('#opc-form input, #opc-form select, #opc-form textarea').forEach(function(el) {
            var name = el.name;
            if (!name || SERVER_MANAGED.has(name)) return;
            if (el.type === 'hidden' || el.type === 'submit' || el.type === 'button') return;
            if (el.type === 'checkbox' || el.type === 'radio') {
                preserved[name] = preserved[name] || [];
                if (el.checked) preserved[name].push(el.value);
                return;
            }
            preserved[name] = el.value;
        });
        return preserved;
    }

    function restoreFormValues(preserved) {
        Object.keys(preserved).forEach(function(name) {
            var val = preserved[name];
            var els = document.querySelectorAll('#opc-form [name="' + name + '"]');
            els.forEach(function(el) {
                if (el.type === 'checkbox' || el.type === 'radio') {
                    el.checked = Array.isArray(val) && val.indexOf(el.value) !== -1;
                } else {
                    el.value = val;
                }
            });
        });
    }

    function refreshAddressFormFromBackend() {
        if (!URL) return;
        var form = document.getElementById('opc-form');
        if (!form) return;

        var deliveryCountry = form.querySelector('[name="id_country"]');
        var invoiceCountry = form.querySelector('[name="invoice_id_country"]');
        var useSame = form.querySelector('[name="use_same_address"]:checked')
            || form.querySelector('input[name="use_same_address"][type="hidden"]');

        var fd = new FormData();
        if (deliveryCountry) fd.set('id_country', deliveryCountry.value);
        if (invoiceCountry) fd.set('invoice_id_country', invoiceCountry.value);
        if (useSame) fd.set('use_same_address', useSame.value);

        var token = (window.prestashop && (prestashop.static_token || prestashop.token)) || '';
        if (token) {
            fd.set('token', token);
            fd.set('static_token', token);
        }

        if (pendingCountryRequest && pendingCountryRequest.abort) pendingCountryRequest.abort();
        var ctrl = (typeof AbortController === 'function') ? new AbortController() : null;
        pendingCountryRequest = ctrl;

        var preserved = preserveFormValues();

        fetch(URL, {
            method: 'POST',
            body: fd,
            credentials: 'same-origin',
            signal: ctrl ? ctrl.signal : undefined
        }).then(function(r) { return r.json(); }).then(function(data) {
            if (!data || typeof data.address_form !== 'string') return;

            // Backend returns the FULL form HTML (#opc-form ...). Parse and lift just the
            // inner content so we can swap it in without nesting <form> tags.
            var doc = new DOMParser().parseFromString(data.address_form, 'text/html');
            var newForm = doc.getElementById('opc-form');
            if (!newForm) return;

            form.innerHTML = newForm.innerHTML;

            // Restore user-typed values (non-server-managed fields).
            restoreFormValues(preserved);

            // Postcode attrs need re-applying against the new country.
            refreshAllPostcodeAttrs();

            // Rebind the shipping-address toggle — inline scripts inserted via innerHTML
            // are NOT executed by the browser, so the original toggle handler is dead.
            // Use a delegated handler at body level so this survives any subsequent
            // re-render too.
            applyShippingToggle();
            refreshDeliveryOptions();
        }).catch(function(err) {
            if (err && err.name === 'AbortError') return;
            console.warn('[OPC] address form refresh failed:', err);
        });
    }

    // The address form request stores the delivery country (m4p_core), so the page now lists the carriers of
    // that country. The list keeps its element (listeners are bound to it); the checked carrier is saved again,
    // which refreshes the payment methods and the summary.
    function refreshDeliveryOptions() {
        var list = document.querySelector('.js-delivery-options-list');
        if (!list) return;
        fetch(window.location.href, {credentials: 'same-origin'}).then(function(r) { return r.text(); }).then(function(html) {
            var fresh = new DOMParser().parseFromString(html, 'text/html').querySelector('.js-delivery-options-list');
            if (!fresh) return;
            list.innerHTML = fresh.innerHTML;
            var checked = list.querySelector('.js-delivery-option-input:checked') || list.querySelector('.js-delivery-option-input');
            if (!checked) return;
            checked.checked = true;
            checked.dispatchEvent(new Event('change', {bubbles: true}));
        }).catch(function(err) {
            console.warn('[OPC] delivery options refresh failed:', err);
        });
    }

    window.m4pCheckout = window.m4pCheckout || {};
    window.m4pCheckout.refreshDeliveryOptions = refreshDeliveryOptions;

    // Delegated change handler: any country change inside #opc-form triggers refresh.
    document.addEventListener('change', function(e) {
        var t = e.target;
        if (!t || !t.name) return;
        if (t.name !== 'id_country' && t.name !== 'invoice_id_country') return;
        if (!t.closest('#opc-form')) return;
        refreshAddressFormFromBackend();
    });

    // ---- Shipping-address toggle (delegated so it survives form re-render) ----

    function applyShippingToggle() {
        var checkbox = document.getElementById('opc_use_same_address');
        var section = document.querySelector('.js-opc-shipping-fields');
        if (!checkbox || !section) return;
        var sameAddress = !checkbox.checked;
        section.hidden = sameAddress;
        section.querySelectorAll('input, select, textarea').forEach(function(el) {
            if (sameAddress) {
                if (el.required) {
                    el.dataset.opcShipReq = '1';
                    el.required = false;
                }
            } else if (el.dataset.opcShipReq === '1') {
                el.required = true;
            }
        });
    }

    document.addEventListener('change', function(e) {
        if (e.target && e.target.id === 'opc_use_same_address') {
            applyShippingToggle();
        }
    });
    applyShippingToggle();
})();



(function() {
    'use strict';
    var btn = document.getElementById('js-opc-place-order');
    var opcForm = document.getElementById('opc-form');
    var errorBox = document.querySelector('.js-opc-cta-error');
    var note = document.querySelector('.js-opc-cta-note');
    if (!opcForm) return;

    // SAFETY NET: catch every way a payment form can be submitted.
    // (1) native `submit` event from a real submit button click
    // (2) programmatic form.submit() — does NOT fire the submit event in HTML spec
    // For (2) we monkey-patch HTMLFormElement.prototype.submit on payment forms.
    function isPaymentFormAction(action) {
        return /\/module\/[^/]+\/(payment|validation)/.test(action || '');
    }

    // Everything that stops the order, in the order of the page: fields of the form (empty or in a wrong format),
    // delivery, parcel locker, payment, required consents. `lines` is the list shown under the order button.
    function isShown(el) {
        if (!el || el.disabled || el.type === 'hidden') return false;
        if (el.offsetParent === null) return false;
        return !el.closest('.js-payment-option-form.ps-hidden, .ps-hidden, [hidden]');
    }

    function fieldIssue(field) {
        if (field.required && !(field.value || '').trim()) return 'missing';
        return field.checkValidity() ? '' : 'invalid';
    }

    function invalidFields() {
        return Array.prototype.filter.call(opcForm.querySelectorAll('input, select, textarea'), function(field) {
            return field.type !== 'checkbox' && field.type !== 'radio' && isShown(field) && fieldIssue(field) !== '';
        });
    }

    function uncheckedConsents(targetPaymentForm) {
        var boxes = Array.prototype.slice.call(document.querySelectorAll('input[name^="conditions_to_approve["], .js-opc-consents input[type=checkbox][required]'));
        // P24: only the regulation checkbox of the chosen payment method counts
        if (targetPaymentForm) {
            var p24Accept = targetPaymentForm.querySelector('input[name="p24_regulation_accept"]');
            if (p24Accept) boxes.push(p24Accept);
        }
        return boxes.filter(function(box) { return isShown(box) && !box.checked; });
    }

    function noteText(key) {
        return (note && note.dataset['msg' + key]) || '';
    }

    function collectProblems(targetPaymentForm) {
        var problems = {lines: [], fields: invalidFields(), consents: [], target: null};
        if (problems.fields.length) {
            problems.lines.push(noteText('Fields').replace('%count%', problems.fields.length));
            problems.target = problems.target || {type: 'field', el: problems.fields[0]};
        }
        var deliveryRadio = document.querySelector('input[name^="delivery_option["]:checked');
        if (!deliveryRadio) {
            problems.lines.push(noteText('Delivery'));
            problems.target = problems.target || {type: 'section', el: document.querySelector('.js-delivery-options-list')};
        } else {
            // inpostshipping: the hidden `inpost_locker[<carrier_id>]` stays empty until a locker is picked
            var carrierId = (deliveryRadio.value || '').replace(/,$/, '');
            var locker = carrierId ? document.querySelector('input[name="inpost_locker[' + carrierId + ']"]') : null;
            if (locker && !(locker.value || '').trim()) {
                problems.lines.push(noteText('Locker'));
                problems.target = problems.target || {type: 'section', el: document.querySelector('.js-inpost-shipping-choose-machine')};
            }
        }
        if (!document.querySelector('input[name="payment-option"]:checked')) {
            problems.lines.push(noteText('Payment'));
            problems.target = problems.target || {type: 'section', el: document.querySelector('.js-opc-payment-options')};
        }
        problems.consents = uncheckedConsents(targetPaymentForm);
        if (problems.consents.length) {
            problems.lines.push(noteText('Consents'));
            problems.target = problems.target || {type: 'consent', el: problems.consents[0]};
        }
        return problems;
    }

    // "Fill in this field" under an empty field; a wrong format gets its own line unless a module already
    // explains it under the field (VAT number: setCustomValidity plus its own message).
    function fieldMessage(field) {
        if (fieldIssue(field) === 'missing') return noteText('Required');
        if (field.validity.customError) return '';
        if (field.validity.typeMismatch && field.type === 'email') return noteText('Email');
        return noteText('Invalid');
    }

    function fieldErrorAnchor(field) {
        return field.closest('.input-group') || field;
    }

    function setFieldError(field, text) {
        var anchor = fieldErrorAnchor(field);
        var next = anchor.nextElementSibling;
        var element = next && next.classList.contains('js-opc-field-error') ? next : null;
        field.classList.toggle('is-invalid', text !== null);
        if (text === null || text === '') {
            if (element) element.remove();
            if (text === null) field.removeAttribute('aria-invalid');
            return;
        }
        field.setAttribute('aria-invalid', 'true');
        if (!element) {
            element = document.createElement('p');
            element.className = 'invalid-feedback d-block opc-field-error js-opc-field-error';
            element.id = 'opc-error-' + (field.id || field.name);
            anchor.insertAdjacentElement('afterend', element);
            var described = (field.getAttribute('aria-describedby') || '').split(' ').filter(Boolean);
            if (described.indexOf(element.id) === -1) field.setAttribute('aria-describedby', described.concat(element.id).join(' '));
        }
        element.textContent = text;
    }

    function markProblems(problems) {
        problems.fields.forEach(function(field) { setFieldError(field, fieldMessage(field)); });
        problems.consents.forEach(function(box) {
            var wrap = box.closest('.form-check, li, label');
            if (wrap) wrap.classList.add('has-error');
        });
    }

    // After a refused click the marks follow the customer's corrections: a fixed field loses its message.
    function unmarkFixed() {
        opcForm.querySelectorAll('.js-opc-field-error').forEach(function(element) {
            var field = element.previousElementSibling && element.previousElementSibling.matches('input, select, textarea')
                ? element.previousElementSibling
                : element.previousElementSibling && element.previousElementSibling.querySelector('input, select, textarea');
            if (!field || !isShown(field)) { element.remove(); return; }
            if (fieldIssue(field) === '') setFieldError(field, null);
            else element.textContent = fieldMessage(field) || element.textContent;
        });
        opcForm.querySelectorAll('.is-invalid').forEach(function(field) {
            if (!field.validity.customError && fieldIssue(field) === '') setFieldError(field, null);
        });
        document.querySelectorAll('.js-opc-consents .has-error, #conditions-to-approve .has-error').forEach(function(wrap) {
            var box = wrap.querySelector('input[type=checkbox]');
            if (!box || box.checked) wrap.classList.remove('has-error');
        });
    }

    // Under the button: before the first click only the reminder about the consents, after a refused click the
    // list of everything still missing, in red, until it is empty.
    function renderNote(problems) {
        if (!note) return;
        var lines = attempted ? problems.lines : (problems.consents.length ? [noteText('Consents')] : []);
        note.replaceChildren.apply(note, lines.map(function(text) {
            var line = document.createElement('span');
            line.className = 'opc-ordsum__note-line';
            line.textContent = text;
            return line;
        }));
        note.hidden = lines.length === 0;
        note.classList.toggle('is-error', attempted && lines.length > 0);
        if (!lines.length) attempted = false;
    }

    function revealTarget(target) {
        if (!target || !target.el) return;
        if (target.type === 'consent') {
            highlightAndScrollTo(target.el);
        } else {
            try { target.el.scrollIntoView({behavior: 'smooth', block: 'center'}); } catch (e) {}
        }
        if (target.type === 'field' || target.type === 'consent') {
            try { target.el.focus({preventScroll: true}); } catch (e) { target.el.focus(); }
        }
    }

    function highlightAndScrollTo(input) {
        var wrap = input.closest('.form-group') || input.closest('li') || input.closest('label') || input.parentElement;
        if (wrap) {
            wrap.classList.add('has-error', 'js-opc-shake');
            setTimeout(function() { wrap.classList.remove('js-opc-shake'); }, 600);
        }
        try { input.scrollIntoView({behavior: 'smooth', block: 'center'}); } catch (e) {}
    }

    function buildOpcFormData() {
        var fd2 = new FormData(opcForm);
        fd2.set('submitOnePageCheckout', '1');
        var del = document.querySelector('input[name^="delivery_option["]:checked');
        if (del) fd2.set(del.name, del.value);
        var msgEl = document.getElementById('delivery_message');
        if (msgEl) fd2.set('delivery_message', m4pOrderMessage(msgEl));
        m4pAppendConsents(fd2);
        var gdpr = document.querySelector('input[name="psgdpr"]');
        if (gdpr && gdpr.checked) fd2.set('psgdpr', '1');
        var cp = document.querySelector('input[name="customer_privacy"]');
        if (cp && cp.checked) fd2.set('customer_privacy', '1');
        document.querySelectorAll('input[name^="conditions_to_approve["]:checked').forEach(function(c) {
            fd2.set(c.name, c.value || '1');
        });
        // Carrier-extra-content inputs (e.g. inpostshipping: inpost_locker[X], inpost_phone, inpost_email)
        // live OUTSIDE #opc-form and are required for the carrier module's server-side validation.
        appendCarrierExtraInputs(fd2);
        return fd2;
    }

    function appendCarrierExtraInputs(fd) {
        document.querySelectorAll('input[name^="inpost_"], select[name^="inpost_"], textarea[name^="inpost_"]').forEach(function(input) {
            if (input.disabled) return;
            if ((input.type === 'checkbox' || input.type === 'radio') && !input.checked) return;
            fd.set(input.name, input.value);
        });
    }

    function runOpcSaveThen(form, nativeSubmitFn) {
        console.log('[OPC-INTERCEPT] running OPC save before payment submit, form action=', form.getAttribute('action'));
        fetch(opcForm.action, {
            method: 'POST',
            body: buildOpcFormData(),
            credentials: 'same-origin'
        }).then(function(resp) {
            console.log('[OPC-INTERCEPT] OPC save response status=', resp.status, 'redirected=', resp.redirected);
            form.dataset.opcSaved = '1';
            nativeSubmitFn.call(form);
        }).catch(function(err) {
            console.error('[OPC-INTERCEPT] OPC save failed, submitting payment anyway:', err);
            form.dataset.opcSaved = '1';
            nativeSubmitFn.call(form);
        });
    }

    var BTN_SELECTORS = [
        '#js-opc-place-order',
        '.js-payment-confirmation button',
        '#payment-confirmation button',
        'button[name="submitOnePageCheckout"]',
        'button[type="submit"][form="opc-form"]'
    ];

    function setButtonsEnabled(enabled) {
        BTN_SELECTORS.forEach(function(sel) {
            document.querySelectorAll(sel).forEach(function(b) {
                b.disabled = !enabled;
                b.classList.toggle('disabled', !enabled);
            });
        });
    }

    function clearStaleOpcSavedFlag() {
        document.querySelectorAll('form').forEach(function(f) {
            if (isPaymentFormAction(f.getAttribute('action'))) {
                delete f.dataset.opcSaved;
            }
        });
    }

    function findActivePaymentForm() {
        var paymentRadio = document.querySelector('input[name="payment-option"]:checked');
        if (!paymentRadio) return null;
        var pf = document.querySelector('#pay-with-' + CSS.escape(paymentRadio.id) + '-form form');
        if (!pf) pf = document.getElementById('payment-' + paymentRadio.id + '-form');
        return (pf && isPaymentFormAction(pf.getAttribute('action'))) ? pf : null;
    }

    function setErrorText(text) {
        if (!errorBox) return;
        var body = errorBox.querySelector('.m4p-msg__body') || errorBox;
        body.textContent = text || '';
        errorBox.hidden = !text;
    }

    var attempted = false;
    var sending = false;

    // Live pass on every change: the button stays clickable (a click says what is missing), the note and the
    // marks follow the corrections.
    function updateButtonStateLive() {
        if (sending) return;
        setButtonsEnabled(true);
        if (attempted) unmarkFixed();
        renderNote(collectProblems(findActivePaymentForm()));
        clearStaleOpcSavedFlag();
    }

    function validateBeforePaymentSubmit(form) {
        var problems = collectProblems(form);
        if (!problems.lines.length) {
            renderNote(problems);
            return true;
        }
        attempted = true;
        markProblems(problems);
        renderNote(problems);
        revealTarget(problems.target);
        return false;
    }


    // Native submit event handler (capture, before any other listener)
    document.addEventListener('submit', function(ev) {
        var form = ev.target;
        if (!form || form.tagName !== 'FORM') return;
        if (!isPaymentFormAction(form.getAttribute('action'))) return;
        if (form.dataset.opcSaved === '1') return;

        ev.preventDefault();
        ev.stopPropagation();

        if (!validateBeforePaymentSubmit(form)) return;
        runOpcSaveThen(form, HTMLFormElement.prototype.submit);
    }, true);

    // Monkey-patch programmatic form.submit() — HTML spec says it doesn't fire submit event
    var nativeFormSubmit = HTMLFormElement.prototype.submit;
    HTMLFormElement.prototype.submit = function() {
        if (isPaymentFormAction(this.getAttribute('action')) && this.dataset.opcSaved !== '1') {
            if (!validateBeforePaymentSubmit(this)) return;
            runOpcSaveThen(this, nativeFormSubmit);
            return;
        }
        return nativeFormSubmit.apply(this, arguments);
    };

    console.log('[OPC-INTERCEPT] payment form intercept armed');

    // Live revalidation — on every change/input in the checkout, recheck and enable/disable the button.
    document.addEventListener('change', updateButtonStateLive, true);
    document.addEventListener('input', updateButtonStateLive, true);

    // Initial pass on page load.
    if (document.readyState === 'loading') {
        document.addEventListener('DOMContentLoaded', updateButtonStateLive);
    } else {
        updateButtonStateLive();
    }

    if (!btn) return;

    function showError(msg) {
        if (errorBox) {
            setErrorText(msg);
            errorBox.classList.remove('js-opc-hint'); // hard error, not soft hint
        }
        
        var notifContainer = document.getElementById('notifications');
        if (!notifContainer) {
            notifContainer = document.createElement('div');
            notifContainer.id = 'notifications';
            document.body.appendChild(notifContainer);
        }
        var innerContainer = notifContainer.querySelector('.container');
        if (!innerContainer) {
            innerContainer = document.createElement('div');
            innerContainer.className = 'container';
            notifContainer.appendChild(innerContainer);
        }
        var alertHtml = '<div class="alert alert-danger alert-dismissible" role="alert" tabindex="0">' +
            msg +
            '<button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>' +
            '</div>';
        innerContainer.insertAdjacentHTML('afterbegin', alertHtml);
        
        var newAlert = innerContainer.firstElementChild;
        setTimeout(function() {
            if (newAlert && newAlert.parentNode) {
                newAlert.parentNode.removeChild(newAlert);
            }
        }, 6000);
    }
    function clearError() {
        if (errorBox) {
            setErrorText('');
            errorBox.classList.remove('js-opc-hint');
        }
    }

    function findSelectedPaymentForm(paymentRadio) {
        var optionId = paymentRadio.id;
        var f = document.querySelector('#pay-with-' + CSS.escape(optionId) + '-form form');
        if (f) return f;
        f = document.getElementById('payment-' + optionId + '-form');
        if (f) return f;
        var btn = document.getElementById('pay-with-' + optionId);
        if (btn) return btn.closest('form');
        return null;
    }

    // Sending state: the button keeps its place, shows a spinner and says the order is on its way.
    var label = btn.querySelector('.opc-cta-label');
    var idleLabel = label ? label.textContent : '';
    function setSending(on) {
        sending = on;
        btn.disabled = on;
        btn.classList.toggle('is-loading', on);
        btn.setAttribute('aria-busy', on ? 'true' : 'false');
        if (label) label.textContent = on ? (btn.dataset.msgSending || idleLabel) : idleLabel;
    }

    btn.addEventListener('click', function() {
        clearError();
        var paymentRadio = document.querySelector('input[name="payment-option"]:checked');
        if (!validateBeforePaymentSubmit(paymentRadio ? findSelectedPaymentForm(paymentRadio) : null)) {
            return;
        }
        var deliveryRadio = document.querySelector('input[name^="delivery_option["]:checked');

        // Consent checkboxes live outside #opc-form, so FormData(opcForm) wouldn't pick
        // them up; collect them here to copy the checked ones into the OPC POST below.
        var consentInputs = [].concat(
            Array.prototype.slice.call(document.querySelectorAll('input[name^="conditions_to_approve["]')),
            Array.prototype.slice.call(document.querySelectorAll('input[name="psgdpr"]')),
            Array.prototype.slice.call(document.querySelectorAll('input[name="customer_privacy"]'))
        );

        setSending(true);

        var fd = new FormData(opcForm);
        fd.set('submitOnePageCheckout', '1');
        fd.set(deliveryRadio.name, deliveryRadio.value);

        var msg = document.getElementById('delivery_message');
        if (msg) fd.set('delivery_message', m4pOrderMessage(msg));
        m4pAppendConsents(fd);

        var recyclable = document.getElementById('input_recyclable');
        if (recyclable && recyclable.checked) fd.set('recyclable', '1');

        var gift = document.getElementById('input_gift');
        if (gift && gift.checked) {
            fd.set('gift', '1');
            var giftMsg = document.getElementById('gift_message');
            if (giftMsg) fd.set('gift_message', giftMsg.value);
        }

        // Copy any checked consent checkbox (terms, GDPR, etc.) into the OPC form data.
        // (consentInputs collected above; they live outside #opc-form so FormData(opcForm)
        // wouldn't pick them up.)
        for (var j = 0; j < consentInputs.length; j++) {
            if (consentInputs[j].checked) {
                fd.set(consentInputs[j].name, consentInputs[j].value || '1');
            }
        }

        // Carrier-extra-content (inpostshipping locker, inpost_phone, inpost_email itp.).
        appendCarrierExtraInputs(fd);

        fetch(opcForm.action, {
            method: 'POST',
            body: fd,
            credentials: 'same-origin',
            headers: {'X-Requested-With': 'XMLHttpRequest'}
        }).then(function(response) {
            if (response.status >= 500) {
                setSending(false);
                return response.text().then(function(body) {
                    console.error('OPC 500 response body:', body);
                    var snippet = (body || '').replace(/<[^>]+>/g, ' ').replace(/\s+/g, ' ').trim().slice(0, 300);
                    showError(((window.opcTranslations && window.opcTranslations.msgservererror) || 'Błąd serwera') + ' (' + response.status + '): ' + (snippet || (window.opcTranslations && window.opcTranslations.msgconsoleerror) || 'brak treści. Otwórz konsolę przeglądarki (F12) i zobacz pełny błąd.'));
                });
            }

            // PS only redirects (302) on successful save. response.redirected === true means
            // fetch followed a 3xx — cart state is now committed, safe to submit payment.
            // response.redirected === false on 200 means OrderController re-rendered the page
            // (validation failure or silent error) — DO NOT submit payment in that case.
            if (response.redirected) {
                var paymentForm = findSelectedPaymentForm(paymentRadio);
                if (paymentForm) {
                    // OPC was just saved successfully — flag so the monkey-patched submit()
                    // and the global submit interceptor skip their `runOpcSaveThen` re-save.
                    // Without this flag the second save re-runs OnePageCheckoutForm::submit()
                    // which (because the form has no id_address_invoice/id_address yet) CREATES
                    // A NEW ADDRESS. cart->id_address_delivery flips to the new id, the package
                    // list keys change, and setDeliveryOption falls back to the wrong carrier.
                    paymentForm.dataset.opcSaved = '1';
                    paymentForm.submit();
                } else {
                    setSending(false);
                    showError(btn.dataset.msgPayform || (window.opcTranslations && window.opcTranslations.msgpayform) || 'Nie znaleziono formularza płatności.');
                }
                return;
            }

            return response.text().then(function(html) {
                var doc = new DOMParser().parseFromString(html, 'text/html');
                var errors = [];
                function pushErr(text) {
                    var t = (text || '').trim().replace(/\s+/g, ' ');
                    if (t && errors.indexOf(t) === -1) errors.push(t);
                }

                doc.querySelectorAll('.js-opc-validation-errors li').forEach(function(li) { pushErr(li.textContent); });
                doc.querySelectorAll('.has-error .help-block li, .m4p-field-error li').forEach(function(li) { pushErr(li.textContent); });
                doc.querySelectorAll('#opc-form > .alert.alert-danger li').forEach(function(li) { pushErr(li.textContent); });
                doc.querySelectorAll('#opc-form .alert.alert-danger').forEach(function(el) {
                    if (el.querySelector('li')) return;
                    pushErr(el.textContent);
                });
                doc.querySelectorAll('.form-control-error').forEach(function(el) { pushErr(el.textContent); });

                setSending(false);

                // 200 without redirect = save did NOT succeed. Show whatever error we found,
                // otherwise a generic message. Do NOT submit the payment form — cart isn't
                // properly committed yet and ps_wirepayment/ps_cashondelivery will reject.
                if (errors.length > 0) {
                    showError(errors.join(' • '));
                } else {
                    console.warn('OPC save returned 200 without redirect and no parseable errors. Response body:');
                    console.warn(html);
                    showError((window.opcTranslations && window.opcTranslations.msgsaveerror) || 'Nie udało się zapisać zamówienia. Sprawdź pola formularza lub spróbuj ponownie.');
                }

                // Highlight fields the backend flagged as invalid.
                doc.querySelectorAll('.has-error [name]').forEach(function(srcEl) {
                    var liveEl = opcForm.querySelector('[name="' + srcEl.getAttribute('name') + '"]');
                    if (liveEl && liveEl.closest('.form-group')) {
                        liveEl.closest('.form-group').classList.add('has-error');
                    }
                });
            });
        }).catch(function(err) {
            setSending(false);
            console.error('OPC submit error:', err);
            showError(btn.dataset.msgError || (window.opcTranslations && window.opcTranslations.msgerror) || 'Wystąpił błąd. Spróbuj ponownie.');
        });
    });
})();



// Delivery address tiles of an account: a tile fills the delivery (invoice_*) fields and moves the cart onto
// that address, so carriers and prices follow it; "Add a delivery address" opens the empty fields.
(function() {
    'use strict';
    var FIELDS = ['firstname', 'lastname', 'company', 'address1', 'address2', 'postcode', 'city', 'id_country', 'id_state', 'phone', 'phone_mobile', 'other', 'alias'];
    var pending = null;

    function parts() {
        var section = document.querySelector('.js-opc-delivery-address');
        if (!section) return null;
        return {
            section: section,
            toggle: document.getElementById('opc_use_same_address'),
            fields: section.querySelector('.js-opc-shipping-fields'),
            id: section.querySelector('.js-opc-delivery-id'),
            add: section.querySelector('.js-opc-addr-add')
        };
    }

    // The toggle's own handler sets the required flags of the delivery fields.
    function setDifferentAddress(p, different) {
        if (!p.toggle || p.toggle.checked === different) return;
        p.toggle.checked = different;
        p.toggle.dispatchEvent(new Event('change', {bubbles: true}));
    }

    // a new address starts in the country of the invoice address
    function fill(p, tile) {
        var billingCountry = document.querySelector('#opc-form [name="id_country"]');
        FIELDS.forEach(function(name) {
            var input = p.section.querySelector('[name="invoice_' + name + '"]');
            if (!input) return;
            if (tile) {
                input.value = tile.dataset[name] || '';
            } else {
                input.value = name === 'id_country' && billingCountry ? billingCountry.value : '';
            }
        });
    }

    function moveCart(p, tile) {
        var url = p.section.dataset.selectUrl;
        if (!url || !window.prestashop) return;
        var billing = document.querySelector('#opc-form [name="id_address_invoice"]');
        if (pending && pending.abort) pending.abort();
        pending = typeof AbortController === 'function' ? new AbortController() : null;
        fetch(url, {
            method: 'POST',
            credentials: 'same-origin',
            headers: {Accept: 'application/json'},
            body: new URLSearchParams({
                token: window.prestashop.static_token || '',
                id_address: tile.value,
                id_address_invoice: billing ? billing.value : '0'
            }),
            signal: pending ? pending.signal : undefined
        }).then(function(r) { return r.json(); }).then(function(data) {
            if (data && data.success && window.m4pCheckout && window.m4pCheckout.refreshDeliveryOptions) {
                window.m4pCheckout.refreshDeliveryOptions();
            }
        }).catch(function(err) {
            if (err && err.name === 'AbortError') return;
            console.warn('[OPC] delivery address change failed:', err);
        });
    }

    document.addEventListener('change', function(e) {
        if (!e.target.matches('.js-opc-addr-tile')) return;
        var p = parts();
        if (!p) return;
        var isBilling = e.target.dataset.billing === '1';
        setDifferentAddress(p, !isBilling);
        fill(p, isBilling ? null : e.target);
        if (p.id) p.id.value = isBilling ? '' : e.target.value;
        if (p.fields) p.fields.hidden = true;
        if (p.add) p.add.hidden = false;
        moveCart(p, e.target);
    });

    document.addEventListener('click', function(e) {
        var button = e.target.closest('.js-opc-addr-add');
        if (!button) return;
        var p = parts();
        if (!p) return;
        p.section.querySelectorAll('.js-opc-addr-tile').forEach(function(tile) { tile.checked = false; });
        fill(p, null);
        if (p.id) p.id.value = '';
        setDifferentAddress(p, true);
        if (p.fields) p.fields.hidden = false;
        button.hidden = true;
        var first = p.fields && p.fields.querySelector('input:not([type=hidden])');
        if (first) first.focus();
    });
})();


// Summary column: "Show the rest" of the products.
(function() {
    'use strict';
    document.addEventListener('click', function(e) {
        var more = e.target.closest('.js-ordsum-more');
        if (!more) return;
        more.closest('.js-cart-summary-products').querySelectorAll('[data-ordsum-more]').forEach(function(item) { item.hidden = false; });
        more.remove();
    });
})();
