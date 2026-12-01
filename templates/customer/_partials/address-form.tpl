{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *
 * Shared by the account's address page and the checkout (checkout/_partials/address-form.tpl extends it). On the
 * account page (also when the country change reloads the form) the fields sit in a grid (layout/account.css), and
 * company and tax ID are required for a company account and left out for a private one, as in the checkout.
 *}
{block name='address_form'}
  <div class="js-address-form">
    {include file='_partials/form-errors.tpl' errors=$errors['']}

    {block name='address_form_url'}
    <form
      method="POST"
      action="{url entity='address' params=['id_address' => $id_address]}"
      data-id-address="{$id_address}"
      data-refresh-url="{url entity='address' params=['ajax' => 1, 'action' => 'addressForm', 'id_address' => $id_address]}"
      data-ps-action="form-validation"
    >
    {/block}

      {block name='address_form_fields'}
        {$addrAccount = $page.page_name == 'address'}
        {$addrCompany = !empty($customer.company)}
        <section class="form-fields{if $addrAccount} m4p-addr-form{/if}">
          {block name='form_fields'}
            {foreach from=$formFields item="field"}
              {block name='form_field'}
                {$addrFirm = $field.name == 'company' || $field.name == 'vat_number'}
                {if $addrAccount && $addrFirm && !$addrCompany}
                {elseif $addrAccount && $field.type != 'hidden'}
                  {if $addrFirm}{$field['required'] = true}{/if}
                  {if $field.name == 'alias'}{$field['label'] = {l s='Address name' d='Shop.Theme.Customeraccount'}}{/if}
                  <div class="m4p-addr-form__f m4p-addr-form__f--{$field.name}">{form_field field=$field}</div>
                {else}
                  {form_field field=$field}
                {/if}
              {/block}
            {/foreach}
          {/block}
        </section>
      {/block}

      {block name='form_buttons'}
        <footer class="buttons-wrapper buttons-wrapper--end{if $page.page_name == 'address'} m4p-addr-form__foot{/if}">
          <input type="hidden" name="submitAddress" value="1">
          {if $page.page_name == 'address'}<a class="btn btn-link" href="{$urls.pages.addresses}">{l s='Cancel' d='Shop.Theme.Actions'}</a>{/if}
          <button class="btn btn-primary form-control-submit" type="submit" data-ps-action="form-validation-submit">
            {if $page.page_name == 'address'}{l s='Save address' d='Shop.Theme.Customeraccount'}{else}{l s='Save' d='Shop.Theme.Actions'}{/if}
          </button>
        </footer>
      {/block}
    </form>
  </div>
{/block}
