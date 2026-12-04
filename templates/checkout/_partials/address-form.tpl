{extends file='customer/_partials/address-form.tpl'}

{block name='form_field'}
  {if $field.name eq "alias" and $customer.is_guest}
    {* we don't ask for alias here if customer is not registered *}
  {elseif ($field.name eq "company" or $field.name eq "vat_number") and $type eq "delivery" and isset($use_same_address) and !$use_same_address}
    {* B2B: firma i NIP nie sa potrzebne w osobnym adresie dostawy *}
  {else}
    {* Billing address: company and tax ID are required in a B2B shop and for a company customer, optional for a consumer. *}
    {if ($field.name eq "company" or $field.name eq "vat_number") and (!($m4p_shop.b2c|default:false) or !empty($customer.company))}
      {$field['required'] = true}
    {/if}
    {$smarty.block.parent}
  {/if}
{/block}

{block name="address_form_url"}
<form
        method="POST"
        action="{url entity='order' params=['id_address' => $id_address]}"
        data-id-address="{$id_address}"
        data-refresh-url="{url entity='order' params=['ajax' => 1, 'action' => 'addressForm']}"
>
  {/block}

{block name='form_fields' append}
  <input type="hidden" name="saveAddress" value="{$type}">
  {if $type === "delivery"}
    <div class="form-group row">
      <div class="col-md-9 col-md-offset-3">
        <span class="custom-checkbox">
            <input name="use_same_address" id="use_same_address" type="checkbox" value="1" {if $use_same_address} checked {/if}>
            <span>{include file='_partials/icon.tpl' icon='check' icon_size=16 icon_class='checkbox-checked'}</span>
            <label for="use_same_address">{l s='Use this address for invoice too' d='Shop.Theme.Checkout'}</label>
        </span>
      </div>
    </div>
  {/if}
{/block}

{block name='form_buttons'}
  {if !$form_has_continue_button}
    <button type="submit" class="btn btn-primary pull-xs-right">{l s='Save' d='Shop.Theme.Actions'}</button>
    <a class="js-cancel-address cancel-address pull-xs-right" href="?cancelAddress={$type}">{l s='Cancel' d='Shop.Theme.Actions'}</a>
  {else}
    <form>
      <button type="submit" class="continue btn btn-primary btn-block btn-lg" name="confirm-addresses" value="1">
          {l s='Continue' d='Shop.Theme.Actions'}
      </button>
      {if $customer.addresses|count > 0}
        <a class="js-cancel-address cancel-address pull-xs-right" href="?cancelAddress={$type}">{l s='Cancel' d='Shop.Theme.Actions'}</a>
      {/if}
    </form>
  {/if}
{/block}
