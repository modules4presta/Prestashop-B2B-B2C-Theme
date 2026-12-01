{* One-page checkout form: customer + addresses in a single form.
   Rendered by OnePageCheckoutForm via RenderableProxy. Vars:
   - action: form action URL
   - errors: grouped errors by field
   - formFields: array of FormField DTOs (already ::toArray'd)
   - m4p_part: 'consents' renders only the consent checkboxes, for the summary column *}

{if ($m4p_part|default:'') == 'consents'}
  {if isset($customer) && $customer.is_logged}
    {$opcConsentSkip = ['use_same_address', 'optin', 'newsletter', 'alias']}
  {else}
    {$opcConsentSkip = ['use_same_address', 'optin', 'newsletter', 'alias', 'mailerlite_newsletter']}
  {/if}
  {foreach from=$formFields item=field key=field_name}
    {if $field.type == 'checkbox' && !($field_name|in_array:$opcConsentSkip) && $field_name|substr:0:8 != 'invoice_'}
      {include file='_partials/form-fields.tpl' field=$field errors=$errors}
    {/if}
  {/foreach}
{else}
<form
    id="opc-form"
    action="{$action}"
    method="POST"
    class="opc-form js-opc-form"
>
    {if $errors['']}
        <div class="alert alert-danger" role="alert">
            {include file='_partials/message-icon.tpl' type='danger'}
            <ul class="m4p-msg__body">
                {foreach from=$errors[''] item=error}
                    <li>{$error}</li>
                {/foreach}
            </ul>
        </div>
    {/if}

    <section class="opc-form-fields">
        {block name='form_fields'}
            {assign var=_address_field_names value=['firstname','lastname','company','vat_number','address1','address2','postcode','city','id_country','id_state','phone','phone_mobile','dni','other']}
            {* Module fields we always skip in the consents section.
               For guests we also add newsletter checkboxes (e.g. mailerlite_newsletter) —
               we don't want to pester logged-out customers about subscribing during checkout. *}
            {if isset($customer) && $customer.is_logged}
                {assign var=_skip_module_field_names value=['use_same_address','optin','newsletter','alias']}
            {else}
                {assign var=_skip_module_field_names value=['use_same_address','optin','newsletter','alias','mailerlite_newsletter']}
            {/if}
            {$opcLogged = isset($customer) && $customer.is_logged}
            {$opcFirm = $opcLogged && !empty($customer.company)}
            {$opcBillingError = false}
            {foreach $_address_field_names as $_name}
                {if !empty($errors[$_name])}{$opcBillingError = true}{/if}
            {/foreach}
            {$fv = []}
            {$opcFill = []}
            {foreach from=$formFields item=field key=field_name}
                {if $field_name|in_array:$_address_field_names}{$fv[$field_name] = $field.value}{/if}
                {if $field_name|substr:0:8 == 'invoice_'}{$opcFill[$field_name|substr:8] = $field.value}{/if}
            {/foreach}
            {* The module puts the cart address into the invoice_* (delivery) fields and leaves the billing fields
               empty. When the cart bills and delivers to the same saved address, the billing fields take it over:
               the summary shows it and the order keeps that address instead of saving a copy. *}
            {$opcSameCartAddress = $opcLogged && empty($fv.address1) && !empty($opcFill.address1)
                && $cart.id_address_invoice|default:0 && $cart.id_address_invoice == $cart.id_address_delivery}
            {$opcPrefillId = 0}
            {$opcPrefillAlias = ''}
            {if $opcSameCartAddress}
                {foreach $_address_field_names as $_name}
                    {if empty($fv[$_name]) && !empty($opcFill[$_name])}{$fv[$_name] = $opcFill[$_name]}{/if}
                {/foreach}
                {$opcPrefillId = $cart.id_address_invoice}
                {$opcPrefillAlias = $opcFill.alias|default:''}
            {elseif $opcLogged && empty($fv.address1) && !empty($customer.addresses)}
                {* A cart without an address yet: the billing data comes from the first address of the account *}
                {foreach $customer.addresses as $_addr}{$opcAddr = $_addr}{break}{/foreach}
                {foreach $_address_field_names as $_name}
                    {if empty($fv[$_name]) && !empty($opcAddr[$_name])}{$fv[$_name] = $opcAddr[$_name]}{/if}
                {/foreach}
                {$opcPrefillId = $opcAddr.id}
                {$opcPrefillAlias = $opcAddr.alias}
            {/if}
            {$opcPrefilled = $opcPrefillId > 0}

            {foreach from=$formFields item=field key=field_name}
                {if $field.type == 'hidden'}
                    {if $opcPrefilled && $field_name == 'id_address_invoice' && !$field.value}{$field['value'] = $opcPrefillId}{/if}
                    {include file='_partials/form-fields.tpl' field=$field}
                {elseif $field_name == 'email' && !$opcLogged}
                    {include file='_partials/form-fields.tpl' field=$field errors=$errors}
                {/if}
            {/foreach}

            {if $opcLogged && !empty($fv.address1)}
              {* Billing data saved on the account: a summary, the fields stay in the form behind "Change" *}
              <div class="opc-billing-summary" data-opc-billing-summary data-nip="{l s='Tax ID %nip%' d='Shop.Theme.Global'}" data-by="{l s='Ordered by: %name%' d='Shop.Theme.Checkout'}" data-email="{$customer.email}">
                {if !empty($fv.company)}<p class="opc-billing-summary__name">{$fv.company}</p>{/if}
                <p>
                  {if !empty($fv.vat_number)}{l s='Tax ID %nip%' sprintf=['%nip%' => $fv.vat_number] d='Shop.Theme.Global'} | {/if}{$fv.address1}{if !empty($fv.address2)} {$fv.address2}{/if}, {$fv.postcode} {$fv.city}
                </p>
                <p>
                  {l s='Ordered by: %name%' sprintf=['%name%' => "`$fv.firstname` `$fv.lastname`"|trim] d='Shop.Theme.Checkout'}, {$customer.email}{if !empty($fv.phone)}, {$fv.phone}{elseif !empty($fv.phone_mobile)}, {$fv.phone_mobile}{/if}
                </p>
              </div>
            {/if}

            {if $opcLogged && !empty($fv.address1)}
              <details class="opc-billing m4p-disclosure"{if $opcBillingError} open{/if}>
                <summary class="opc-billing__toggle">{l s='Change' d='Shop.Theme.Actions'}</summary>
                <div class="opc-billing__fields">
            {elseif !$opcLogged}
              <p class="opc-login-hint">
                {l s='Have an account?' d='Shop.Theme.Checkout'}
                <a href="{$urls.pages.authentication}?back=order" rel="nofollow">{l s='Sign in' d='Shop.Theme.Actions'}</a>
                {l s='– your data and addresses fill in by themselves.' d='Shop.Theme.Checkout'}
              </p>
            {/if}

            {* Billing fields in groups on a 12-column grid (design: checkout data edit E1) *}
            {$gF = 'checkout/_partials/opc-grid-field.tpl'}
            {if !$opcLogged}
              <p class="opc-g__t">{l s='Contact details' d='Shop.Theme.Checkout'}</p>
              <div class="opc-g">
                {include file=$gF name='firstname' span=4 cls='is-half'}
                {include file=$gF name='lastname' span=4 cls='is-half'}
                {include file=$gF name='phone' span=4}
                {include file=$gF name='phone_mobile' span=4}
              </div>
            {/if}
            {if !$opcFirm}
              {* Guests and private accounts: company invoice is optional, the company fields open with the tick (CSS :has) *}
              <label class="opc-checkbox-line opc-company-toggle" for="opc-company-toggle">
                <input type="checkbox" id="opc-company-toggle"{if !empty($fv.company) || !empty($fv.vat_number) || !empty($errors.company) || !empty($errors.vat_number)} checked{/if}>
                <span>{l s='I want a company invoice' d='Shop.Theme.Checkout'}</span>
              </label>
            {/if}
            {if isset($formFields.company) || isset($formFields.vat_number)}
              <div class="opc-company-field">
                {if $opcFirm}<p class="opc-g__t">{l s='Company' d='Shop.Theme.Checkout'}</p>{/if}
                <div class="opc-g">
                  {include file=$gF name='vat_number' span=12}
                  {include file=$gF name='company' span=12}
                </div>
              </div>
            {/if}
            <p class="opc-g__t">{l s='Invoice address' d='Shop.Theme.Checkout'}</p>
            <div class="opc-g">
              {include file=$gF name='address1' span=8}
              {include file=$gF name='address2' span=4}
              {include file=$gF name='postcode' span=3 cls='is-half'}
              {include file=$gF name='city' span=6 cls='is-half'}
              {include file=$gF name='id_country' span=3}
              {include file=$gF name='id_state' span=6}
              {include file=$gF name='dni' span=6}
              {include file=$gF name='other' span=12}
            </div>
            {if $opcLogged}
              <p class="opc-g__t">{l s='Ordering person' d='Shop.Theme.Checkout'}</p>
              <div class="opc-g">
                {include file=$gF name='firstname' span=4 cls='is-half'}
                {include file=$gF name='lastname' span=4 cls='is-half'}
                {include file=$gF name='phone' span=4}
                {include file=$gF name='phone_mobile' span=4}
                <div class="opc-g__c opc-g__c--8">
                  <div class="mb-3">
                    <label class="form-label" for="opc-login-email">{l s='Email' d='Shop.Forms.Labels'}</label>
                    <input class="form-control" id="opc-login-email" type="email" value="{$customer.email}" readonly aria-describedby="opc-login-email-note">
                    <small class="opc-g__note" id="opc-login-email-note">{l s='The account login – changed in the account details.' d='Shop.Theme.Checkout'}</small>
                  </div>
                </div>
              </div>
              {if !empty($fv.address1)}
              <div class="opc-billing__actions">
                <button type="button" class="btn btn-primary" data-opc-billing-save>{l s='Save the details' d='Shop.Theme.Checkout'}</button>
                <button type="button" class="btn btn-outline-primary" data-opc-billing-cancel>{l s='Cancel' d='Shop.Theme.Actions'}</button>
                <span class="opc-billing__note">{l s='The changes are saved in the account too, with the order.' d='Shop.Theme.Checkout'}</span>
              </div>
              {/if}
            {/if}

            {if $opcLogged && !empty($fv.address1)}
                </div>
              </details>
            {/if}


            {* Delivery address, its own numbered section at the end of the form. The `invoice_*` fields are the
               delivery address (OnePageCheckoutForm::submit()); use_same_address sends 1 unless the checkbox
               (value 0) is ticked. An account picks one of its saved addresses: the tile writes that address
               into the `invoice_*` fields and `id_address`, and m4p_core moves the cart onto it at once. *}
            {assign var=_has_invoice_fields value=false}
            {assign var=_use_same_value value=true}
            {foreach from=$formFields item=field key=field_name}
                {if $field_name == 'use_same_address'}
                    {assign var=_use_same_value value=($field.value || $opcPrefilled)}
                {/if}
                {if $field_name|substr:0:8 == 'invoice_' && $field.type != 'hidden'}
                    {assign var=_has_invoice_fields value=true}
                {/if}
            {/foreach}
            {$opcBillingId = $formFields.id_address_invoice.value|default:$opcPrefillId|intval}
            {$opcTiles = $opcLogged && !empty($customer.addresses)}
            {$opcDeliveryId = $opcBillingId}
            {if $opcTiles && $cart.id_address_delivery|default:0}
                {foreach $customer.addresses as $_addr}
                    {if $_addr.id == $cart.id_address_delivery}{$opcDeliveryId = $_addr.id}{/if}
                {/foreach}
            {/if}

            {if $_has_invoice_fields}
              <div class="opc-step opc-step--nested opc-delivery-address js-opc-delivery-address"
                   {if $opcTiles}data-select-url="{url entity='module' name='m4p_core' controller='checkoutaddress'}"{/if}>
                <header class="opc-step-header">
                    <span class="opc-step-badge"></span>
                    <div class="opc-step-headings">
                        <h3 class="opc-step-title">{l s='Delivery address' d='Shop.Theme.Checkout'}</h3>
                    </div>
                </header>

                <input type="hidden" name="use_same_address" value="1">
                <input type="hidden" name="id_address" value="{if $opcDeliveryId != $opcBillingId}{$opcDeliveryId}{/if}" class="js-opc-delivery-id">

                {if $opcTiles}
                    <div class="opc-addr-tiles" role="radiogroup" aria-label="{l s='Delivery address' d='Shop.Theme.Checkout'}">
                        {foreach $customer.addresses as $_addr}
                            <label class="opc-addr-tile">
                                <input type="radio" name="m4p_delivery_address" value="{$_addr.id}" class="js-opc-addr-tile"
                                       {if $_addr.id == $opcDeliveryId} checked{/if}
                                       data-billing="{if $_addr.id == $opcBillingId}1{else}0{/if}"
                                       {foreach ['firstname','lastname','company','address1','address2','postcode','city','id_country','id_state','phone','phone_mobile','other','alias'] as $_k}
                                           data-{$_k}="{$_addr[$_k]|default:''|escape:'html':'UTF-8'}"
                                       {/foreach}>
                                <span class="opc-addr-tile__body">
                                    <b class="opc-addr-tile__name">{$_addr.alias|escape:'html':'UTF-8'}</b>
                                    <small>
                                        {$_addr.address1|escape:'html':'UTF-8'}{if $_addr.address2} {$_addr.address2|escape:'html':'UTF-8'}{/if}, {$_addr.postcode|escape:'html':'UTF-8'} {$_addr.city|escape:'html':'UTF-8'}{if $_addr.id_country != $fv.id_country|default:$_addr.id_country}, {$_addr.country|escape:'html':'UTF-8'}{/if}{if $_addr.other} | {$_addr.other|escape:'html':'UTF-8'}{/if}
                                    </small>
                                </span>
                            </label>
                        {/foreach}
                    </div>
                    <button type="button" class="opc-addr-add js-opc-addr-add"{if !$_use_same_value && $opcDeliveryId == $opcBillingId} hidden{/if}>
                        {include file='_partials/icon.tpl' icon='plus' icon_size=16}
                        {l s='Add a delivery address' d='Shop.Theme.Checkout'}
                    </button>
                {/if}

                <div class="opc-shipping-toggle"{if $opcTiles} hidden{/if}>
                    <label class="opc-checkbox-line" for="opc_use_same_address">
                        <input
                            type="checkbox"
                            id="opc_use_same_address"
                            name="use_same_address"
                            value="0"
                            {if !$_use_same_value} checked{/if}
                        >
                        <span>{l s='Deliver to an address other than the invoice address' d='Shop.Theme.Checkout'}</span>
                    </label>
                </div>

                <div class="opc-shipping-fields js-opc-shipping-fields"{if $_use_same_value || ($opcTiles && $opcDeliveryId != $opcBillingId)} hidden{/if}>
                    {$opcShipGrid = ['invoice_firstname' => '4 is-half', 'invoice_lastname' => '4 is-half', 'invoice_phone' => 4, 'invoice_phone_mobile' => 4,
                        'invoice_address1' => 8, 'invoice_address2' => 4, 'invoice_postcode' => '3 is-half', 'invoice_city' => '6 is-half',
                        'invoice_id_country' => 3, 'invoice_id_state' => 6, 'invoice_dni' => 6, 'invoice_other' => 12, 'invoice_alias' => 12]}
                    <div class="opc-g">
                        {foreach $opcShipGrid as $_name => $_span}
                            {if isset($formFields[$_name]) && $formFields[$_name].type != 'hidden'
                                && ($_name != 'invoice_alias' || $opcLogged)}
                                {$_f = $formFields[$_name]}
                                {if $_name == 'invoice_alias'}{capture assign=_aliasLabel}{l s='Address name' d='Shop.Theme.Checkout'}{/capture}{$_f['label'] = $_aliasLabel}{/if}
                                <div class="opc-g__c opc-g__c--{$_span}">
                                    {include file='_partials/form-fields.tpl' field=$_f errors=$errors}
                                </div>
                            {/if}
                        {/foreach}
                        {foreach from=$formFields item=field key=field_name}
                            {if $field_name|substr:0:8 == 'invoice_' && $field.type != 'hidden' && !isset($opcShipGrid[$field_name])
                                && $field_name != 'invoice_company' && $field_name != 'invoice_vat_number'}
                                <div class="opc-g__c opc-g__c--12">
                                    {include file='_partials/form-fields.tpl' field=$field errors=$errors}
                                </div>
                            {/if}
                        {/foreach}
                    </div>
                    {if !$opcLogged && isset($formFields.invoice_alias) && $formFields.invoice_alias.type != 'hidden'}
                        <input type="hidden" name="invoice_alias" value="{if $formFields.invoice_alias.value}{$formFields.invoice_alias.value|escape:'html':'UTF-8'}{else}{l s='Delivery address' d='Shop.Theme.Checkout'}{/if}">
                    {/if}
                </div>
              </div>
            {else}
                <input type="hidden" name="use_same_address" value="1">
            {/if}

            {* Alias is required by OnePageCheckoutForm::validate() for guests but we don't
               render it in the UI — submit a default value so validation passes. *}
            <input type="hidden" name="alias" value="{if $opcPrefillAlias}{$opcPrefillAlias}{else}{l s='My Address' d='Shop.Theme.Checkout'}{/if}">
        {/block}
    </section>

    <button
        class="opc-form-submit-shadow d-none"
        type="submit"
        name="submitOnePageCheckout"
        value="1"
    >{l s='Save' d='Shop.Theme.Actions'}</button>
</form>
{/if}

{* Shipping-address toggle is bound from the parent template via a delegated handler
   (see `applyShippingToggle` in one-page-checkout.tpl) so it survives an AJAX refresh
   of the address form on country change. Don't bind directly here — inline scripts
   re-inserted via innerHTML do not re-execute, and the duplicate would also fire
   twice on every change. *}
