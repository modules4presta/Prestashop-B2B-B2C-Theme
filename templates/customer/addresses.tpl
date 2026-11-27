{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *
 * Addresses of the account (layout/account.css): table A with the name, the recipient, the address and the phone,
 * edit and delete as icon buttons; delete asks in the page (<details>, works without scripts).
 *}
{extends 'customer/page.tpl'}

{block name='page_header_container'}
  <div class="m4p-acc-head">
    <h1 class="page-title-section">{l s='Addresses' d='Shop.Theme.Customeraccount'}</h1>
    {if $customer.addresses}
      <a class="btn btn-outline-primary btn-sm" href="{$urls.pages.address}" data-link-action="add-address">{include file='_partials/icon.tpl' icon='map-pin-plus' icon_size=16}{l s='Add address' d='Shop.Theme.Customeraccount'}</a>
    {/if}
  </div>
{/block}

{block name='page_content'}
  {if !$customer.addresses}
    {include file='components/empty-state.tpl'
      empty_icon='map-pin'
      empty_title={l s='You have no address yet' d='Shop.Theme.Customeraccount'}
      empty_text={l s='Add the address for deliveries and invoices – the checkout fills it in for you.' d='Shop.Theme.Customeraccount'}
      empty_primary_url=$urls.pages.address
      empty_primary_label={l s='Add address' d='Shop.Theme.Customeraccount'}
      empty_primary_icon='map-pin-plus'
    }
  {else}
    <div class="m4p-dash__panel m4p-addr">
      <table class="m4p-table m4p-addr__table">
        <thead>
          <tr>
            <th scope="col">{l s='Address name' d='Shop.Theme.Customeraccount'}</th>
            <th scope="col">{l s='Recipient' d='Shop.Theme.Customeraccount'}</th>
            <th scope="col">{l s='Address' d='Shop.Theme.Customeraccount'}</th>
            <th scope="col">{l s='Phone' d='Shop.Theme.Customeraccount'}</th>
            <th scope="col"><span class="visually-hidden">{l s='Actions' d='Shop.Theme.Customeraccount'}</span></th>
          </tr>
        </thead>
        <tbody>
          {foreach $customer.addresses as $address}
            {block name='customer_address'}
              <tr id="address-{$address.id}" data-id-address="{$address.id}">
                <td class="m4p-addr__alias" data-label="{l s='Address name' d='Shop.Theme.Customeraccount'}"><b>{$address.alias}</b></td>
                <td class="m4p-addr__who" data-label="{l s='Recipient' d='Shop.Theme.Customeraccount'}">
                  <span class="m4p-addr__val">
                    {if $address.company}<span>{$address.company}</span>{/if}
                    <span>{$address.firstname} {$address.lastname}</span>
                    {if $address.vat_number}<small>{l s='Tax ID %number%' sprintf=['%number%' => $address.vat_number] d='Shop.Theme.Checkout'}</small>{/if}
                  </span>
                </td>
                <td class="m4p-addr__lines" data-label="{l s='Address' d='Shop.Theme.Customeraccount'}">
                  <span class="m4p-addr__val">
                    <span>{$address.address1}{if $address.address2} {$address.address2}{/if}</span>
                    <span>{$address.postcode} {$address.city}</span>
                    <small>{$address.country}</small>
                  </span>
                </td>
                <td class="m4p-addr__phone" data-label="{l s='Phone' d='Shop.Theme.Customeraccount'}">{$address.phone|default:$address.phone_mobile|default:'–'}</td>
                <td class="m4p-addr__actions">
                  <a class="m4p-table__action" href="{url entity=address id=$address.id}" data-link-action="edit-address" aria-label="{l s='Edit the address %name%' sprintf=['%name%' => $address.alias] d='Shop.Theme.Customeraccount'}" title="{l s='Edit the address %name%' sprintf=['%name%' => $address.alias] d='Shop.Theme.Customeraccount'}">{include file='_partials/icon.tpl' icon='pencil' icon_size=18}</a>
                  <details class="m4p-addr__del">
                    <summary class="m4p-table__action" aria-label="{l s='Delete the address %name%' sprintf=['%name%' => $address.alias] d='Shop.Theme.Customeraccount'}" title="{l s='Delete the address %name%' sprintf=['%name%' => $address.alias] d='Shop.Theme.Customeraccount'}">{include file='_partials/icon.tpl' icon='trash-2' icon_size=18}</summary>
                    <div class="m4p-addr__confirm" role="group" aria-label="{l s='Delete the address %name%' sprintf=['%name%' => $address.alias] d='Shop.Theme.Customeraccount'}">
                      <p>{l s='Delete the address "%name%"?' sprintf=['%name%' => $address.alias] d='Shop.Theme.Customeraccount'}</p>
                      <a class="btn btn-danger btn-sm m4p-addr__confirm-yes" href="{url entity=address id=$address.id params=['delete' => 1, 'token' => $token]}" data-link-action="delete-address">{l s='Delete' d='Shop.Theme.Customeraccount'}</a>
                    </div>
                  </details>
                </td>
              </tr>
            {/block}
          {/foreach}
        </tbody>
      </table>
    </div>
  {/if}
{/block}
