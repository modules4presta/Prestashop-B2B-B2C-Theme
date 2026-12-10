{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *}
{* The module script keys on .opc-address-item, .js-opc-address-radio, .form-check-label, .opc-address-card__actions and the data attributes *}
{$_type = ($prefix == 'invoice_') ? 'invoice' : 'delivery'}
{$_modal = ($prefix == 'invoice_') ? '#modal-invoice' : '#modal-delivery'}
<div class="m4p-opc-addr">
  {assign var="_selected_address" value=$selected_address|intval}
  {assign var="_address_count" value=$customer.addresses|count}
  {foreach from=$customer.addresses item="address"}
    {assign var="_address_id" value=$address.id|default:$address.id_address|intval}
    {assign var="is_address_selected" value=$_address_id === $_selected_address || ($_selected_address === 0 && $_address_count === 1 && $address@first)}
    <div class="opc-address-item{if $is_address_selected} selected{/if}" role="button" data-id-address="{$_address_id}">
      <input
        type="radio"
        class="form-check-input js-opc-address-radio"
        name="id_address_{$_type}"
        id="opc-address-{$_type}-{$_address_id}"
        value="{$_address_id}"
        {if $is_address_selected}checked{/if}
        aria-label="{l s='Select address: %alias%' sprintf=['%alias%' => $address.alias] d='Modules.Onepagecheckout.Shop'}"
        aria-describedby="opc-address-details-{$_type}-{$_address_id}"
      >
      <div class="m4p-opc-addr__body">
        <label class="form-check-label" for="opc-address-{$_type}-{$_address_id}">{$address.alias}</label>
        <p class="m4p-opc-addr__text" id="opc-address-details-{$_type}-{$_address_id}">
          {$address.firstname} {$address.lastname}, {$address.address1}{if $address.address2} {$address.address2}{/if}, {$address.postcode} {$address.city}
        </p>
      </div>
      <div class="opc-address-card__actions">
        <button
          type="button"
          class="m4p-opc-addr__act"
          data-bs-toggle="modal"
          data-bs-target="{$_modal}"
          data-type="edit"
          data-id_address="{$_address_id}"
          data-alias="{$address.alias|escape:'html':'UTF-8'}"
          data-firstname="{$address.firstname|escape:'html':'UTF-8'}"
          data-lastname="{$address.lastname|escape:'html':'UTF-8'}"
          data-company="{$address.company|escape:'html':'UTF-8'}"
          data-vat_number="{$address.vat_number|escape:'html':'UTF-8'}"
          data-address1="{$address.address1|escape:'html':'UTF-8'}"
          data-address2="{$address.address2|escape:'html':'UTF-8'}"
          data-city="{$address.city|escape:'html':'UTF-8'}"
          data-postcode="{$address.postcode|escape:'html':'UTF-8'}"
          data-id_state="{$address.id_state}"
          data-id_country="{$address.id_country}"
          data-phone="{$address.phone|escape:'html':'UTF-8'}"
          data-address="{$address|@json_encode|escape:'htmlall':'UTF-8'}"
          aria-label="{l s='Edit' d='Modules.Onepagecheckout.Shop'}: {$address.alias|escape:'html':'UTF-8'}"
          title="{l s='Edit' d='Modules.Onepagecheckout.Shop'}"
        >{include file='_partials/icon.tpl' icon='pencil' icon_size=16}</button>
        <button
          type="button"
          class="m4p-opc-addr__act m4p-opc-addr__act--danger js-delete-address"
          data-id-address="{$_address_id}"
          data-address-type="{$_type}"
          data-confirm-message="{l s='Are you sure you want to delete this address?' d='Modules.Onepagecheckout.Shop'}"
          aria-label="{l s='Delete' d='Modules.Onepagecheckout.Shop'}: {$address.alias|escape:'html':'UTF-8'}"
          title="{l s='Delete' d='Modules.Onepagecheckout.Shop'}"
        >{include file='_partials/icon.tpl' icon='trash-2' icon_size=16}</button>
      </div>
    </div>
  {/foreach}

  {if $customer.addresses|count > 0}
    <div class="opc-address-item m4p-opc-addr__new" role="button" data-bs-toggle="modal" data-type="create" data-bs-target="{$_modal}">
      <input
        type="radio"
        class="form-check-input js-opc-address-radio visually-hidden"
        name="id_address_{$_type}"
        id="opc-new-{$_type}-address"
        value="new_address"
      >
      {include file='_partials/icon.tpl' icon='plus' icon_size=16}
      <label class="form-check-label" for="opc-new-{$_type}-address">
        {if $_type == 'invoice'}{l s='Add a billing address' d='Shop.Theme.Checkout'}{else}{l s='Add a delivery address' d='Shop.Theme.Checkout'}{/if}
      </label>
    </div>
  {/if}
</div>
