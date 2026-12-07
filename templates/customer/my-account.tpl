{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *
 * Account dashboard (layout/account.css): a transfer still to pay, the last order with reorder and its planned
 * delivery, the orders before it. Data: $m4p_account (m4p_core); amounts net or gross by the customer's group.
 *}
{extends file='customer/page.tpl'}

{block name='page_title'}
  {l s='Good morning, %name%' sprintf=['%name%' => $customer.firstname] d='Shop.Theme.Customeraccount'}
{/block}

{block name='page_content'}
  {block name='display_customer_account_top'}
    {hook h='displayCustomerAccountTop'}
  {/block}

  {$dash = $m4p_account|default:[]}
  {if empty($dash.last)}
    {include file='components/empty-state.tpl'
      empty_icon='package'
      empty_title={l s='No orders yet' d='Shop.Theme.Global'}
      empty_text={l s='Orders you place will appear here, with invoices and the option to reorder.' d='Shop.Theme.Global'}
      empty_primary_url=$urls.pages.index
      empty_primary_label={l s='Go to the catalogue' d='Shop.Theme.Customeraccount'}
    }
  {else}
    {$dashLast = $dash.last}
    <div class="m4p-dash">
      {if !empty($dash.awaiting)}
        <div class="m4p-msg m4p-msg--warning" role="status">
          {include file='_partials/message-icon.tpl' type='warning'}
          <div class="m4p-msg__body">
            {* Net prices elsewhere on the page: the amount to transfer says it is gross. *}
            {capture assign='dashDue'}{$dash.awaiting.total|m4p_nbsp}{if isset($priceDisplay) && $priceDisplay == 1}&nbsp;{l s='gross' d='Shop.Theme.Catalog'}{/if}{/capture}
            <p class="m4p-msg__title">
              {if $dash.awaiting.is_last}
                {l s='Your last order is waiting for a transfer of %amount%' sprintf=['%amount%' => $dashDue] d='Shop.Theme.Customeraccount'}
              {else}
                {l s='Order %reference% is waiting for a transfer of %amount%' sprintf=['%reference%' => $dash.awaiting.reference, '%amount%' => $dashDue] d='Shop.Theme.Customeraccount'}
              {/if}
            </p>
            <p class="m4p-msg__text">{l s='We will send it once the transfer is booked.' d='Shop.Theme.Customeraccount'}</p>
            <a class="m4p-msg__action" href="{$dash.awaiting.details_url}">{l s='Show the transfer details' d='Shop.Theme.Customeraccount'}</a>
          </div>
        </div>
      {/if}

      <section class="m4p-dash__panel m4p-dash-last" aria-labelledby="m4p-dash-last-title">
        <div class="m4p-dash__head">
          <h2 class="m4p-dash__title" id="m4p-dash-last-title">{l s='Last order' d='Shop.Theme.Customeraccount'}</h2>
          <span class="m4p-label m4p-label--{$m4p_order_tones[$dashLast.state]|default:'neutral'}">{$dashLast.state_name}</span>
        </div>
        <p class="m4p-dash-last__meta m4p-meta">
          <a class="m4p-dash__ref" href="{$dashLast.details_url}">{$dashLast.reference}</a>
          <span class="m4p-meta__sep" aria-hidden="true">|</span><span>{$dashLast.date}</span>
          <span class="m4p-meta__sep" aria-hidden="true">|</span><span>{$dashLast.lines|m4p_units:{l s='item' d='Shop.Theme.Checkout'}}</span>
          <span class="m4p-meta__sep" aria-hidden="true">|</span><span><b>{$dashLast.total|m4p_nbsp}</b>{if $dash.net} <small>{l s='net' d='Shop.Theme.Customeraccount'}</small>{/if}</span>
        </p>
        {if !empty($dashLast.delivery_day)}
          <p class="m4p-dash-last__delivery">{include file='_partials/icon.tpl' icon='truck' icon_size=18}{l s='Planned delivery: %day%' sprintf=['%day%' => $dashLast.delivery_day] d='Shop.Theme.Customeraccount'}</p>
        {/if}
        <div class="m4p-dash-last__actions">
          {if $dashLast.reorder_url}
            <a class="btn btn-primary" href="{$dashLast.reorder_url}">{include file='_partials/icon.tpl' icon='repeat' icon_size=18}{l s='Order again' d='Shop.Theme.Customeraccount'}</a>
          {/if}
          <a class="m4p-dash__link" href="{$dashLast.details_url}">{l s='Details' d='Shop.Theme.Customeraccount'}</a>
        </div>
      </section>

      {if !empty($dash.previous)}
        <section class="m4p-dash__panel" aria-labelledby="m4p-dash-prev-title">
          <div class="m4p-dash__head">
            <h2 class="m4p-dash__title" id="m4p-dash-prev-title">{l s='Earlier orders' d='Shop.Theme.Customeraccount'}</h2>
            <a class="m4p-dash__link" href="{$urls.pages.history}">{l s='All orders' d='Shop.Theme.Customeraccount'}</a>
          </div>
          <table class="m4p-table m4p-orders-table">
            <thead>
              <tr>
                <th scope="col">{l s='Number' d='Shop.Theme.Checkout'}</th>
                <th scope="col">{l s='Date' d='Shop.Theme.Customeraccount'}</th>
                <th scope="col" class="m4p-table__num">{if $dash.net}{l s='Net' d='Shop.Theme.Customeraccount'}{else}{l s='Gross' d='Shop.Theme.Customeraccount'}{/if}</th>
                <th scope="col">{l s='Status' d='Shop.Theme.Customeraccount'}</th>
                <th scope="col"><span class="visually-hidden">{l s='Actions' d='Shop.Theme.Customeraccount'}</span></th>
              </tr>
            </thead>
            <tbody>
              {foreach $dash.previous as $dashOrder}
                <tr>
                  <td class="m4p-orders-table__ref"><a class="m4p-dash__ref" href="{$dashOrder.details_url}">{$dashOrder.reference}</a><small>{$dashOrder.lines|m4p_units:{l s='item' d='Shop.Theme.Checkout'}}</small></td>
                  <td class="m4p-orders-table__date">{$dashOrder.date}</td>
                  <td class="m4p-table__num m4p-orders-table__total">{$dashOrder.total|m4p_nbsp}</td>
                  <td class="m4p-orders-table__state"><span class="m4p-label m4p-label--{$m4p_order_tones[$dashOrder.state]|default:'neutral'}">{$dashOrder.state_name}</span></td>
                  <td class="m4p-orders-table__actions">
                    {if $dashOrder.invoice_url}
                      <a class="m4p-table__action" href="{$dashOrder.invoice_url}" aria-label="{l s='Invoice %reference% (PDF)' sprintf=['%reference%' => $dashOrder.reference] d='Shop.Theme.Customeraccount'}" title="{l s='Invoice %reference% (PDF)' sprintf=['%reference%' => $dashOrder.reference] d='Shop.Theme.Customeraccount'}">{include file='_partials/icon.tpl' icon='download' icon_size=18}</a>
                    {/if}
                    {if $dashOrder.reorder_url}
                      <a class="btn btn-outline-primary btn-sm m4p-orders-table__reorder" href="{$dashOrder.reorder_url}" aria-label="{l s='Order again' d='Shop.Theme.Customeraccount'}" title="{l s='Order again' d='Shop.Theme.Customeraccount'}">{include file='_partials/icon.tpl' icon='repeat' icon_size=16}<span class="m4p-orders-table__reorder-text">{l s='Order again' d='Shop.Theme.Customeraccount'}</span></a>
                    {/if}
                  </td>
                </tr>
              {/foreach}
            </tbody>
          </table>
        </section>
      {/if}
    </div>
  {/if}
{/block}

{block name='account_link'}{/block}
