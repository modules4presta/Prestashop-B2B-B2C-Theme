{* One-page checkout — modern 2-column layout (steps left, sticky summary right).
   Vars: opc_form, hookDisplayBeforeCarrier/After, delivery_options, delivery_option, selected_delivery_option,
         payment_options, conditions_to_approve, validation_errors, recyclable, recyclablePackAllowed,
         delivery_message, gift, is_virtual_cart *}

<section class="one-page-checkout" id="checkout-one-page">
    {if $validation_errors}
        <div class="m4p-msg m4p-msg--danger" role="alert">
            {include file='_partials/message-icon.tpl' type='danger'}
            <ul class="m4p-msg__body js-opc-validation-errors">
                {foreach from=$validation_errors item=section}
                    {if is_array($section)}
                        {foreach from=$section item=fieldError}
                            {if is_array($fieldError)}
                                {foreach from=$fieldError item=msg}
                                    <li>{$msg}</li>
                                {/foreach}
                            {else}
                                <li>{$fieldError}</li>
                            {/if}
                        {/foreach}
                    {else}
                        <li>{$section}</li>
                    {/if}
                {/foreach}
            </ul>
        </div>
    {/if}

    <div class="opc-layout">

        {* ============ LEFT: STEPS ============ *}
        <div class="opc-main">

            {* Step 1 — Customer + addresses (always visible, editable) *}
            <section class="opc-step">
                <header class="opc-step-header">
                    <span class="opc-step-badge"></span>
                    <div class="opc-step-headings">
                        <h3 class="opc-step-title">
                            {if isset($customer) && $customer.is_logged && $customer.company}
                                {l s='Company details' d='Shop.Theme.Checkout'}
                            {else}
                                {l s='Your details' d='Shop.Theme.Checkout'}
                            {/if}
                        </h3>
                    </div>
                </header>
                <div class="opc-step-body">

                    {hook h='displayPersonalInformationTop'}

                    {* Address switcher — only for logged-in users with saved addresses *}
                    {if isset($customer) && $customer.is_logged && isset($customer.addresses) && $customer.addresses|count}
                        <div class="opc-address-switcher">
                            <label for="opc-address-select" class="opc-label">
                                {include file='_partials/icon.tpl' icon='contact-round' icon_size=15}
                                {l s='Use saved address' d='Shop.Theme.Checkout'}
                            </label>
                            <select id="opc-address-select" class="opc-select js-opc-address-select">
                                <option value="">{l s='-- Enter a new address --' d='Shop.Theme.Checkout'}</option>
                                {foreach from=$customer.addresses item=_addr}
                                    <option
                                        value="{$_addr.id}"
                                        {if $_addr.id == ($cart.id_address_delivery|default:0)} selected{/if}
                                        data-firstname="{$_addr.firstname|escape:'htmlall':'UTF-8'}"
                                        data-lastname="{$_addr.lastname|escape:'htmlall':'UTF-8'}"
                                        data-company="{if isset($_addr.company)}{$_addr.company|escape:'htmlall':'UTF-8'}{/if}"
                                        data-vat_number="{if isset($_addr.vat_number)}{$_addr.vat_number|escape:'htmlall':'UTF-8'}{/if}"
                                        data-address1="{$_addr.address1|escape:'htmlall':'UTF-8'}"
                                        data-address2="{if isset($_addr.address2)}{$_addr.address2|escape:'htmlall':'UTF-8'}{/if}"
                                        data-postcode="{$_addr.postcode|escape:'htmlall':'UTF-8'}"
                                        data-city="{$_addr.city|escape:'htmlall':'UTF-8'}"
                                        data-phone="{if isset($_addr.phone)}{$_addr.phone|escape:'htmlall':'UTF-8'}{/if}"
                                        data-phone_mobile="{if isset($_addr.phone_mobile)}{$_addr.phone_mobile|escape:'htmlall':'UTF-8'}{/if}"
                                        data-id_country="{if isset($_addr.id_country)}{$_addr.id_country}{/if}"
                                        data-id_state="{if isset($_addr.id_state)}{$_addr.id_state}{/if}"
                                        data-dni="{if isset($_addr.dni)}{$_addr.dni|escape:'htmlall':'UTF-8'}{/if}"
                                        data-other="{if isset($_addr.other)}{$_addr.other|escape:'htmlall':'UTF-8'}{/if}"
                                    >{if $_addr.alias}{$_addr.alias}: {/if}{$_addr.address1}{if $_addr.city}, {$_addr.city}{/if}</option>
                                {/foreach}
                            </select>
                        </div>
                    {/if}

                    {$opc_form->render() nofilter}
                </div>
            </section>

            {* Step 2 — Delivery *}
            {if !$is_virtual_cart}
            <section class="opc-step">
                <header class="opc-step-header">
                    <span class="opc-step-badge"></span>
                    <div class="opc-step-headings">
                        <h3 class="opc-step-title">{l s='Shipping method' d='Shop.Theme.Checkout'}</h3>
                        <p class="opc-step-subtitle">{l s='Choose how you want your order delivered.' d='Shop.Theme.Checkout'}</p>
                    </div>
                </header>
                <div class="opc-step-body">
                    <div id="hook-display-before-carrier">{$hookDisplayBeforeCarrier nofilter}</div>

                    {if $delivery_options|count}
                        {assign var=_opc_id_addr value=$cart.id_address_delivery|default:0}
                        <div class="m4pcc-delivery-wrapper opc-options js-delivery-options-list">

                            {* LEFT: regular carriers *}
                            <div class="m4pcc-global-col">
                                {* <div class="m4pcc-col-heading">{l s='Delivery method' d='Shop.Theme.Checkout'}</div> *}
                                {foreach from=$delivery_options item=carrier key=carrier_id}
                                    {if !isset($m4pcc_country_carrier_map) || !isset($m4pcc_country_carrier_map[$carrier.id])}
                                        <label class="opc-option js-delivery-option" for="delivery_option_{$carrier.id}">
                                            <input class="opc-option-input js-delivery-option-input" type="radio"
                                                name="delivery_option[{$_opc_id_addr}]"
                                                id="delivery_option_{$carrier.id}"
                                                value="{$carrier_id}"
                                                {if $delivery_option == $carrier_id} checked{/if}>
                                            <span class="opc-option-check">{include file='_partials/icon.tpl' icon='check' icon_size=13}</span>
                                            {if !empty($m4p_methods.carriers[$carrier.id])}<span class="opc-option-icon">{include file='_partials/icon.tpl' icon=$m4p_methods.carriers[$carrier.id] icon_size=20}</span>{elseif $carrier.logo}<img class="opc-option-logo" src="{$carrier.logo}" alt="{$carrier.name}" loading="lazy"/>{/if}
                                            <span class="opc-option-body">
                                                <span class="opc-option-title">{$carrier.name}</span>
                                                {if $carrier.delay}<span class="opc-option-meta">{$carrier.delay}</span>{/if}
                                            </span>
                                            <span class="opc-option-price">{$carrier.price}</span>
                                        </label>
                                        {if isset($carrier.extraContent) && trim($carrier.extraContent)}
                                            <div class="opc-option-extra js-carrier-extra-content" data-carrier-id="{$carrier_id}"{if $delivery_option != $carrier_id} style="display:none;"{/if}>
                                                {$carrier.extraContent nofilter}
                                            </div>
                                        {/if}
                                    {/if}
                                {/foreach}
                            </div>

                            {* RIGHT: country carriers (created by m4pcountrycarrier factory) — only render if any exist *}
                            {assign var=_has_country_carriers value=false}
                            {if isset($m4pcc_country_carrier_map)}
                                {foreach from=$delivery_options item=carrier key=carrier_id}
                                    {if isset($m4pcc_country_carrier_map[$carrier.id])}
                                        {assign var=_has_country_carriers value=true}
                                    {/if}
                                {/foreach}
                            {/if}

                            {if $_has_country_carriers}
                                <div class="m4pcc-country-col">
                                    <div class="m4pcc-col-heading">{l s='Domestic delivery' d='Shop.Theme.Checkout'}</div>
                                    {foreach from=$delivery_options item=carrier key=carrier_id}
                                        {if isset($m4pcc_country_carrier_map[$carrier.id])}
                                            <label class="opc-option js-delivery-option" for="delivery_option_{$carrier.id}">
                                                <input class="opc-option-input js-delivery-option-input" type="radio"
                                                    name="delivery_option[{$_opc_id_addr}]"
                                                    id="delivery_option_{$carrier.id}"
                                                    value="{$carrier_id}"
                                                    {if $delivery_option == $carrier_id} checked{/if}>
                                                <span class="opc-option-check">{include file='_partials/icon.tpl' icon='check' icon_size=13}</span>
                                                {if !empty($m4p_methods.carriers[$carrier.id])}<span class="opc-option-icon">{include file='_partials/icon.tpl' icon=$m4p_methods.carriers[$carrier.id] icon_size=20}</span>{elseif $carrier.logo}<img class="opc-option-logo" src="{$carrier.logo}" alt="{$carrier.name}" loading="lazy"/>{/if}
                                                <span class="opc-option-body">
                                                    <span class="opc-option-title">{$carrier.name}</span>
                                                    {if $carrier.delay}<span class="opc-option-meta">{$carrier.delay}</span>{/if}
                                                </span>
                                                <span class="opc-option-price">{$carrier.price}</span>
                                            </label>
                                            {if isset($carrier.extraContent) && trim($carrier.extraContent)}
                                                <div class="opc-option-extra js-carrier-extra-content" data-carrier-id="{$carrier_id}"{if $delivery_option != $carrier_id} style="display:none;"{/if}>
                                                    {$carrier.extraContent nofilter}
                                                </div>
                                            {/if}
                                        {/if}
                                    {/foreach}
                                </div>
                            {/if}

                        </div>{* /.m4pcc-delivery-wrapper *}
                    {else}
                        <div class="m4p-msg m4p-msg--danger" role="alert">{include file='_partials/message-icon.tpl' type='danger'}<p class="m4p-msg__body">{l s='Unfortunately, there are no carriers available for your delivery address.' d='Shop.Theme.Checkout'}</p></div>
                    {/if}

                    <div id="hook-display-after-carrier">{$hookDisplayAfterCarrier nofilter}</div>
                    <div id="extra_carrier"></div>
                </div>
            </section>
            {/if}

            {* Step 3 — Payment *}
            <section class="opc-step">
                <header class="opc-step-header">
                    <span class="opc-step-badge"></span>
                    <div class="opc-step-headings">
                        <h3 class="opc-step-title">{l s='Payment method' d='Shop.Theme.Checkout'}</h3>
                        <p class="opc-step-subtitle">{l s='How would you like to pay?' d='Shop.Theme.Checkout'}</p>
                    </div>
                </header>
                <div class="opc-step-body">
                    {hook h='displayPaymentTop'}

                    {include file='checkout/_partials/opc-payment-options.tpl' payment_options=$payment_options}
                </div>
            </section>

            {* Step 5 — Notes: the customer's order number (companies) goes into the order message as its first line *}
            <section class="opc-step opc-notes">
                <header class="opc-step-header">
                    <span class="opc-step-badge"></span>
                    <div class="opc-step-headings">
                        <h3 class="opc-step-title">{l s='Notes' d='Shop.Theme.Checkout'}</h3>
                    </div>
                </header>
                <div class="opc-step-body opc-notes__body">
                    {if isset($customer) && $customer.is_logged && $customer.company}
                        <div class="opc-notes__po">
                            <label for="opc-po" class="form-label">{l s='Order number (PO)' d='Shop.Theme.Checkout'}</label>
                            <input type="text" id="opc-po" class="form-control js-opc-po" maxlength="64" autocomplete="off"
                                   placeholder="{l s='For example BPL/2026/112' d='Shop.Theme.Checkout'}"
                                   data-prefix="{l s='Customer order number (PO):' d='Shop.Theme.Checkout'} ">
                        </div>
                    {/if}
                    <div class="opc-notes__msg">
                        <label for="delivery_message" class="form-label">{l s='Notes to the order' d='Shop.Theme.Checkout'}</label>
                        <textarea
                            rows="2"
                            id="delivery_message"
                            class="form-control"
                            name="delivery_message"
                            placeholder="{l s='For example: call 15 minutes before the delivery' d='Shop.Theme.Checkout'}"
                        >{if isset($delivery_message)}{$delivery_message}{/if}</textarea>
                    </div>
                    {if $recyclablePackAllowed}
                        <label class="opc-checkbox-line" for="input_recyclable">
                            <input type="checkbox" id="input_recyclable" name="recyclable" value="1" {if $recyclable} checked {/if}>
                            <span>{l s='I would like to receive my order in recycled packaging.' d='Shop.Theme.Checkout'}</span>
                        </label>
                    {/if}

                    {if $gift.allowed}
                        <label class="opc-checkbox-line" for="input_gift">
                            <input class="js-gift-checkbox" id="input_gift" name="gift" type="checkbox" value="1" {if $gift.isGift}checked="checked"{/if}>
                            <span>{l s='I would like my order to be gift-wrapped.' d='Shop.Theme.Checkout'}</span>
                        </label>
                        {if $gift.isGift}
                            <textarea rows="2" id="gift_message" class="opc-textarea" name="gift_message" placeholder="{l s='Gift note' d='Shop.Theme.Checkout'}">{$gift.message}</textarea>
                        {/if}
                    {/if}
                </div>
            </section>
        </div>

        {* ============ RIGHT: STICKY SUMMARY + CONFIRM ============ *}
        <aside class="opc-side">
            <div class="opc-side-sticky">

                {* Order summary (layout/order-summary.css), the consents of the form and the order button in one card *}
                <section class="m4p-ordsum opc-ordsum" aria-label="{l s='Your order' d='Shop.Theme.Checkout'}">
                    {include file='checkout/_partials/cart-summary.tpl' cart=$cart}

                    <div class="opc-ordsum__consents opc-module-consents js-opc-consents">
                        {$opc_form->render(['m4p_part' => 'consents']) nofilter}
                        {if $conditions_to_approve|count}
                            <form id="conditions-to-approve" class="js-conditions-to-approve" method="GET">
                                <ul>
                                    {foreach from=$conditions_to_approve item=condition key=condition_name}
                                        <li>
                                            <label class="opc-checkbox-line" for="conditions_to_approve[{$condition_name}]">
                                                <input
                                                    id="conditions_to_approve[{$condition_name}]"
                                                    name="conditions_to_approve[{$condition_name}]"
                                                    required
                                                    type="checkbox"
                                                    value="1"
                                                >
                                                <span class="js-terms">{$condition nofilter}</span>
                                            </label>
                                        </li>
                                    {/foreach}
                                </ul>
                            </form>
                        {/if}
                    </div>

                    {hook h='displayCheckoutBeforeConfirmation'}

                    {* not #payment-confirmation: the core checkout script would disable this button until the consents are ticked *}
                    <div class="opc-confirmation">
                        <button type="button" id="js-opc-place-order" class="opc-cta"
                            data-msg-delivery="{l s='Choose a delivery method.' d='Shop.Theme.Checkout'}"
                            data-msg-payment="{l s='Choose a payment method.' d='Shop.Theme.Checkout'}"
                            data-msg-conditions="{l s='Tick all required consents and terms.' d='Shop.Theme.Checkout'}"
                            data-msg-payform="{l s='The payment form was not found.' d='Shop.Theme.Checkout'}"
                            data-msg-error="{l s='Saving the data failed. Try again.' d='Shop.Theme.Checkout'}"
                            data-msg-sending="{l s='Sending the order…' d='Shop.Theme.Checkout'}">
                            {include file='_partials/icon.tpl' icon='lock' icon_size=16}
                            <span class="opc-cta-label">{l s='Order with obligation to pay' d='Shop.Theme.Checkout'}</span>
                        </button>
                        <p class="opc-ordsum__note js-opc-cta-note" role="status" aria-live="polite" hidden
                            data-msg-fields="{l s='Fill in the marked fields: %count%.' d='Shop.Theme.Checkout'}"
                            data-msg-delivery="{l s='Choose a delivery method.' d='Shop.Theme.Checkout'}"
                            data-msg-locker="{l s='Choose a parcel locker.' d='Shop.Theme.Checkout'}"
                            data-msg-payment="{l s='Choose a payment method.' d='Shop.Theme.Checkout'}"
                            data-msg-consents="{l s='Tick the required consents to place the order.' d='Shop.Theme.Checkout'}"
                            data-msg-required="{l s='Fill in this field' d='Shop.Theme.Checkout'}"
                            data-msg-email="{l s='Enter a valid e-mail address' d='Shop.Theme.Checkout'}"
                            data-msg-invalid="{l s='Check the format of this field' d='Shop.Theme.Checkout'}"></p>
                        <div class="js-opc-cta-error opc-cta-error m4p-msg m4p-msg--danger" role="alert" hidden>{include file='_partials/message-icon.tpl' type='danger'}<p class="m4p-msg__body"></p></div>
                    </div>

                    {hook h='displayPaymentByBinaries'}
                </section>

            </div>
        </aside>

    </div>
</section>

{* Delivery options — sync selected class + toggle extra content *}

{* Payment options — sync .is-selected on the label and toggle additional-information /
   payment form visibility per selection. We can't rely on PS core's payment-option JS here:
   it's bound to the original DOM, but our SetCarrier handler swaps .js-opc-payment-options
   via outerHTML, leaving the new inputs without listeners. Re-bind on every render. *}

{* Block payment selection until a carrier is picked. Without this users can choose a
   payment option from the unfiltered initial list — the carrier-aware filter only
   runs after SetCarrier responds, which is too late if they've already clicked. *}

{* Address selector auto-fill *}

{* Country-aware address refresh + postcode formatting.

   - On `id_country` / `invoice_id_country` change, POST to OPC AddressForm endpoint
     so the backend rebuilds field rules for the new country (state options change,
     postcode requirement flips, etc.). We then swap the form's inner HTML with the
     re-rendered fields, preserving any user-typed values for non-server-managed
     fields.
   - Postcode auto-format is country-conditional: only PL gets the `NN-NNN` insert.
     For everything else we leave the field permissive — backend validates against
     Country::zip_code_format anyway. *}

{* Place-order flow: save customer+address+delivery via opc-form, then submit selected payment form. *}


{* OPC JS Translations & Script *}
<div id="opc-translations" style="display:none;" 
    data-msglockbanner="{l s='Choose a delivery method first to see the available payment methods.' d='Shop.Theme.Checkout'}" data-msgrequiredfield="{l s='Fill in the required field: ' d='Shop.Theme.Checkout'}" data-msgdelivery="{l s='Choose a delivery method.' d='Shop.Theme.Checkout'}" data-msginpostlocker="{l s='Choose an InPost parcel locker.' d='Shop.Theme.Checkout'}" data-msgpayment="{l s='Choose a payment method.' d='Shop.Theme.Checkout'}" data-msgp24="{l s='Accept the Przelewy24 terms in the chosen payment method.' d='Shop.Theme.Checkout'}" data-msggdpr="{l s='Accept the GDPR consent.' d='Shop.Theme.Checkout'}" data-msgprivacy="{l s='Accept the privacy policy.' d='Shop.Theme.Checkout'}" data-msgterms="{l s='Tick the terms and conditions of the shop.' d='Shop.Theme.Checkout'}" data-msgconsents="{l s='Tick all required consents.' d='Shop.Theme.Checkout'}" data-msgfillall="{l s='Fill in every required field.' d='Shop.Theme.Checkout'}" data-msgservererror="{l s='Server error' d='Shop.Theme.Checkout'}" data-msgconsoleerror="{l s='no content. Open the browser console (F12) for the full error.' d='Shop.Theme.Checkout'}" data-msgpayform="{l s='The payment form was not found.' d='Shop.Theme.Checkout'}" data-msgsaveerror="{l s='The order could not be saved. Check the form fields or try again.' d='Shop.Theme.Checkout'}" data-msgerror="{l s='Something went wrong. Try again.' d='Shop.Theme.Checkout'}">
</div>
<script>
  window.opcTranslations = document.getElementById('opc-translations').dataset;
</script>
<script src="{$urls.theme_assets}js/custom/checkout.js" defer></script>
