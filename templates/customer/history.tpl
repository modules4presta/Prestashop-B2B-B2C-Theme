{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *
 * Order list (layout/account.css): search by order number or product, the status filter and the orders table.
 * Data: $m4p_history (m4p_core). Up to one page of orders the list is "live" and custom.js filters the rows in place;
 * otherwise, and without scripts, the form and the filter links reload the page with ?status=&q=&page=.
 *}
{extends 'customer/page.tpl'}

{block name='page_title'}
  {l s='Orders' d='Shop.Theme.Customeraccount'}
{/block}

{block name='page_content'}
  {$hist = $m4p_history|default:[]}
  {if empty($hist.count)}
    {include file='components/empty-state.tpl'
      empty_icon='package'
      empty_title={l s='No orders yet' d='Shop.Theme.Global'}
      empty_text={l s='Orders you place will appear here, with invoices and the option to reorder.' d='Shop.Theme.Global'}
      empty_primary_url=$urls.pages.index
      empty_primary_label={l s='Go to the catalogue' d='Shop.Theme.Customeraccount'}
    }
  {else}
    {$histBase = $urls.pages.history}
    {$histQuery = $hist.query|escape:'url'}
    {$histFilters = ['' => {l s='All' d='Shop.Theme.Customeraccount'}, 'progress' => {l s='In progress' d='Shop.Theme.Customeraccount'}, 'pay' => {l s='To pay' d='Shop.Theme.Customeraccount'}]}
    {$histOrder = {l s='order' d='Shop.Theme.Customeraccount'}}
    {capture name='histForms'}{1|m4p_units:$histOrder}|{2|m4p_units:$histOrder}|{5|m4p_units:$histOrder}{/capture}
    {capture name='histNoneSearch'}{l s='No orders match "%query%".' sprintf=['%query%' => '%query%'] d='Shop.Theme.Customeraccount'}{/capture}
    <div class="m4p-orders"{if $hist.live} data-orders-live{/if}>
      <form class="m4p-orders__bar" method="get" action="{$histBase}" role="search" data-orders-form>
        <input type="hidden" name="status" value="{$hist.status}" data-orders-status-input>
        <label class="m4p-orders__search">
          {include file='_partials/icon.tpl' icon='search' icon_size=18}
          <span class="visually-hidden">{l s='Search orders' d='Shop.Theme.Customeraccount'}</span>
          <input type="search" name="q" value="{$hist.query|escape:'html':'UTF-8'}" maxlength="64" autocomplete="off" placeholder="{l s='Number, product or product code' d='Shop.Theme.Customeraccount'}" data-orders-q>
        </label>
        <button class="visually-hidden" type="submit">{l s='Search orders' d='Shop.Theme.Customeraccount'}</button>
        <nav class="m4p-segmented m4p-orders__seg" aria-label="{l s='Order status' d='Shop.Theme.Customeraccount'}">
          {foreach $histFilters as $histKey => $histLabel}
            <a class="m4p-segmented__option" href="{$histBase}{if $histKey || $histQuery}?{if $histKey}status={$histKey}{/if}{if $histKey && $histQuery}&amp;{/if}{if $histQuery}q={$histQuery}{/if}{/if}" data-orders-status="{$histKey}"{if $hist.status == $histKey} aria-current="page"{/if}>{$histLabel}</a>
          {/foreach}
        </nav>
      </form>

      <div class="m4p-orders__none" data-orders-none
        data-text-pay="{l s='No orders to pay.' d='Shop.Theme.Customeraccount'}"
        data-text-progress="{l s='No orders in progress.' d='Shop.Theme.Customeraccount'}"
        data-text-search="{$smarty.capture.histNoneSearch|escape:'html':'UTF-8'}"{if $hist.matching} hidden{/if}>
        <p class="m4p-orders__none-text" data-orders-none-text>
          {if $hist.query}{l s='No orders match "%query%".' sprintf=['%query%' => $hist.query|htmlspecialchars] d='Shop.Theme.Customeraccount'}{elseif $hist.status == 'pay'}{l s='No orders to pay.' d='Shop.Theme.Customeraccount'}{elseif $hist.status == 'progress'}{l s='No orders in progress.' d='Shop.Theme.Customeraccount'}{/if}
        </p>
        <a class="btn btn-outline-primary btn-sm" href="{$histBase}" data-orders-clear>{l s='Show all orders' d='Shop.Theme.Customeraccount'}</a>
      </div>

      <table class="m4p-table m4p-orders-table m4p-orders-table--full" data-orders-table{if !$hist.matching} hidden{/if}>
        <thead>
          <tr>
            <th scope="col">{l s='Number' d='Shop.Theme.Checkout'}</th>
            <th scope="col">{l s='Date' d='Shop.Theme.Customeraccount'}</th>
            <th scope="col" class="m4p-table__num">{if $hist.net}{l s='Net' d='Shop.Theme.Customeraccount'}{else}{l s='Gross' d='Shop.Theme.Customeraccount'}{/if}</th>
            <th scope="col" class="m4p-orders-table__payment">{l s='Payment' d='Shop.Theme.Customeraccount'}</th>
            <th scope="col">{l s='Status' d='Shop.Theme.Customeraccount'}</th>
            <th scope="col"><span class="visually-hidden">{l s='Actions' d='Shop.Theme.Customeraccount'}</span></th>
          </tr>
        </thead>
        <tbody>
          {$histFirst = true}
          {foreach $hist.orders as $histRow}
            <tr data-order-row data-groups="{$histRow.groups_attr}" data-search="{$histRow.search|escape:'html':'UTF-8'}"{if !$histRow.match} hidden{elseif $histFirst} class="is-first"{$histFirst = false}{/if}>
              <td class="m4p-orders-table__ref"><a class="m4p-dash__ref" href="{$histRow.details_url}">{$histRow.reference}</a><small>{$histRow.lines|m4p_units:{l s='item' d='Shop.Theme.Checkout'}}</small></td>
              <td class="m4p-orders-table__date">{$histRow.date}</td>
              <td class="m4p-table__num m4p-orders-table__total">{$histRow.total|m4p_nbsp}</td>
              <td class="m4p-orders-table__payment"><span class="m4p-orders-table__method">{include file='_partials/icon.tpl' icon=$histRow.payment_icon icon_size=18}{$histRow.payment}</span>{if $histRow.transfer_url}<a class="m4p-dash__link m4p-orders-table__transfer m4p-orders-table__transfer--pay" href="{$histRow.transfer_url}">{l s='Transfer details' d='Shop.Theme.Customeraccount'}</a>{/if}</td>
              <td class="m4p-orders-table__state"><span class="m4p-label m4p-label--{$m4p_order_tones[$histRow.state]|default:'neutral'}">{$histRow.state_name}</span></td>
              <td class="m4p-orders-table__actions">
                {if $histRow.transfer_url}
                  <a class="m4p-dash__link m4p-orders-table__transfer m4p-orders-table__transfer--act" href="{$histRow.transfer_url}">{l s='Transfer details' d='Shop.Theme.Customeraccount'}</a>
                {/if}
                {if $histRow.invoice_url}
                  <a class="m4p-table__action m4p-orders-table__invoice" href="{$histRow.invoice_url}" aria-label="{l s='Invoice %reference% (PDF)' sprintf=['%reference%' => $histRow.reference] d='Shop.Theme.Customeraccount'}" title="{l s='Invoice %reference% (PDF)' sprintf=['%reference%' => $histRow.reference] d='Shop.Theme.Customeraccount'}">{include file='_partials/icon.tpl' icon='download' icon_size=18}</a>
                {/if}
                {if $histRow.reorder_url}
                  <a class="btn btn-outline-primary btn-sm m4p-orders-table__reorder" href="{$histRow.reorder_url}" aria-label="{l s='Order again' d='Shop.Theme.Customeraccount'}" title="{l s='Order again' d='Shop.Theme.Customeraccount'}">{include file='_partials/icon.tpl' icon='repeat' icon_size=16}<span class="m4p-orders-table__reorder-text">{l s='Order again' d='Shop.Theme.Customeraccount'}</span></a>
                {/if}
              </td>
            </tr>
          {/foreach}
        </tbody>
      </table>

      <p class="m4p-orders__count" data-orders-count data-forms="{$smarty.capture.histForms|regex_replace:'/\d+\s/':''}"{if !$hist.matching} hidden{/if}>{$hist.matching|m4p_units:$histOrder}</p>

      {if $hist.pages > 1}
        <nav class="m4p-orders-pagination" aria-label="{l s='Order pages' d='Shop.Theme.Customeraccount'}">
          <ul class="pagination">
            {for $histPage = 1 to $hist.pages}
              <li class="page-item{if $histPage == $hist.page} active{/if}">
                <a class="page-link" href="{$histBase}?page={$histPage}{if $hist.status}&amp;status={$hist.status}{/if}{if $histQuery}&amp;q={$histQuery}{/if}"{if $histPage == $hist.page} aria-current="page"{/if} aria-label="{l s='Page %number%' sprintf=['%number%' => $histPage] d='Shop.Theme.Customeraccount'}">{$histPage}</a>
              </li>
            {/for}
          </ul>
        </nav>
      {/if}
    </div>
  {/if}
{/block}
