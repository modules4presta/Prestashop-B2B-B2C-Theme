{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *
 * Order page of the account (layout/account.css): number, date, items and payment with the invoice and reorder,
 * the bank details while a transfer is still to be paid, the steps of the order, the products with the amounts, then
 * delivery, invoice and the messages about the order. Data: $order (core), $m4p_order and $m4p_order_transfer
 * (m4p_core). Guest tracking extends this page and keeps the core blocks it overrides.
 *}
{extends file='customer/page.tpl'}

{block name='page_title'}
  {l s='Order %reference%' sprintf=['%reference%' => $order.details.reference] d='Shop.Theme.Customeraccount'}
{/block}

{block name='page_content'}
  {$od = $m4p_order|default:[]}
  {$odUnitHead = {l s='Unit price' d='Shop.Theme.Customeraccount'}}
  {$odValueHead = {l s='Value' d='Shop.Theme.Customeraccount'}}
  {if !empty($od.net)}
    {$odUnitHead = {l s='Unit price, net' d='Shop.Theme.Customeraccount'}}
    {$odValueHead = {l s='Value, net' d='Shop.Theme.Customeraccount'}}
  {/if}
  <div class="m4p-od">
    {block name='order_infos'}
      <div class="m4p-od__head">
        <p class="m4p-od__meta m4p-meta">
          <span>{$od.date|default:$order.details.order_date}</span>
          <span class="m4p-meta__sep" aria-hidden="true">|</span><span>{$od.lines|default:$order.products|count|m4p_units:{l s='item' d='Shop.Theme.Checkout'}}</span>
          <span class="m4p-meta__sep" aria-hidden="true">|</span><span class="m4p-orders-table__method">{include file='_partials/icon.tpl' icon=$od.payment_icon|default:'credit-card' icon_size=18}{$order.details.payment}</span>
        </p>
        {if $order.details.invoice_url || $order.details.reorder_url}
          <div class="m4p-od__actions">
            {if $order.details.invoice_url}
              <a class="btn btn-outline-primary" href="{$order.details.invoice_url}">{include file='_partials/icon.tpl' icon='download' icon_size=18}{l s='Invoice PDF' d='Shop.Theme.Customeraccount'}</a>
            {/if}
            {if $order.details.reorder_url}
              <a class="btn btn-primary" href="{$order.details.reorder_url}">{include file='_partials/icon.tpl' icon='repeat' icon_size=18}{l s='Order again' d='Shop.Theme.Customeraccount'}</a>
            {/if}
          </div>
        {/if}
      </div>
    {/block}

    {if !empty($m4p_order_transfer)}
      <section class="m4p-oc__card m4p-oc__card--pay">{$m4p_order_transfer nofilter}</section>
    {/if}

    {block name='order_status'}
      {if !empty($od.steps)}
        <section class="m4p-dash__panel" aria-label="{l s='Order status' d='Shop.Theme.Customeraccount'}">
          <ol class="m4p-oc-steps m4p-od__steps">
            {foreach $od.steps as $odStep}
              <li class="is-{$odStep.state}"{if $odStep.state == 'now'} aria-current="step"{/if}>
                <b>{if $odStep.key == 'received'}{l s='Received' d='Shop.Theme.Checkout'}{elseif $odStep.key == 'paid'}{l s='Paid' d='Shop.Theme.Checkout'}{elseif $odStep.key == 'shipped'}{l s='On the way' d='Shop.Theme.Checkout'}{elseif $odStep.key == 'delivered'}{l s='Delivered' d='Shop.Theme.Checkout'}{elseif $odStep.key == 'delivered_paid'}{l s='Delivered and paid' d='Shop.Theme.Checkout'}{else}{l s='Cancelled' d='Shop.Theme.Customeraccount'}{/if}</b>
                <span>{$odStep.date}</span>
              </li>
            {/foreach}
          </ol>
        </section>
      {/if}
    {/block}

    {block name='order_products'}
      <section class="m4p-dash__panel m4p-od-lines" aria-labelledby="m4p-od-lines-title">
        <h2 class="m4p-dash__title" id="m4p-od-lines-title">{l s='Products' d='Shop.Theme.Checkout'}</h2>
        <table class="m4p-table m4p-od-lines__table">
          <thead>
            <tr>
              <th scope="col">{l s='Product' d='Shop.Theme.Customeraccount'}</th>
              <th scope="col" class="m4p-table__num">{l s='Quantity' d='Shop.Theme.Customeraccount'}</th>
              <th scope="col" class="m4p-table__num">{$odUnitHead}</th>
              <th scope="col" class="m4p-table__num">{$odValueHead}</th>
            </tr>
          </thead>
          <tbody>
            {foreach $od.lines|default:[] as $odLine}
              <tr>
                <td class="m4p-od-lines__product">
                  <span class="m4p-od-lines__item">
                  <span class="m4p-ordsum__image">
                    {if $odLine.image}
                      <picture>
                        {if $odLine.image_webp}<source srcset="{$odLine.image_webp}" type="image/webp">{/if}
                        <img src="{$odLine.image}" alt="" width="44" height="44" loading="lazy">
                      </picture>
                    {/if}
                  </span>
                  <span class="m4p-od-lines__name">{$odLine.name|m4p_nbsp|escape:'html':'UTF-8'}{if $odLine.reference}<small class="m4p-od-lines__ref">{$odLine.reference|escape:'html':'UTF-8'}</small>{/if}</span>
                  </span>
                </td>
                <td class="m4p-table__num m4p-od-lines__qty" data-label="{l s='Quantity' d='Shop.Theme.Customeraccount'}">{$odLine.quantity|m4p_units:$odLine.unit}</td>
                <td class="m4p-table__num m4p-od-lines__unit" data-label="{$odUnitHead}">{$odLine.unit_price|m4p_nbsp}</td>
                <td class="m4p-table__num m4p-od-lines__value" data-label="{$odValueHead}">{$odLine.value|m4p_nbsp}</td>
              </tr>
            {/foreach}
          </tbody>
        </table>
        {if !empty($od.amounts)}
          {include file='checkout/_partials/order-summary-order.tpl' sum_order=$od sum_class='m4p-ordsum--amounts'}
        {/if}
        {if !empty($od.weighed)}
          <p class="m4p-od__note">{l s='Products sold by weight are settled after weighing – the final amount will be on the invoice.' d='Shop.Theme.Checkout'}</p>
        {/if}
      </section>
    {/block}

    <div class="m4p-od__panels">
      {block name='order_carriers'}
        {if !$order.details.is_virtual}
          <section class="m4p-dash__panel" aria-labelledby="m4p-od-delivery-title">
            <h2 class="m4p-dash__title" id="m4p-od-delivery-title">{l s='Delivery' d='Shop.Theme.Checkout'}</h2>
            <p class="m4p-od__text">
              <span class="m4p-orders-table__method">{include file='_partials/icon.tpl' icon=$od.carrier_icon|default:'truck' icon_size=18}{$od.carrier|default:$order.carrier.name}</span>
              <span>{$od.delivery_name|default:''}</span>
              <span>{$od.delivery_address|default:''}</span>
            </p>
            {if !empty($od.tracking)}
              <p class="m4p-od__text">
                <span class="m4p-od__muted">{l s='Tracking number' d='Shop.Theme.Customeraccount'}</span>
                <span class="m4p-od-lines__ref">{$od.tracking.number|escape:'html':'UTF-8'}</span>
                {if $od.tracking.url}<a class="m4p-dash__link" href="{$od.tracking.url|escape:'html':'UTF-8'}" target="_blank" rel="noopener">{l s='Track the shipment' d='Shop.Theme.Customeraccount'}</a>{/if}
              </p>
            {/if}
          </section>
        {/if}
      {/block}

      {block name='order_addresses'}
        <section class="m4p-dash__panel" aria-labelledby="m4p-od-invoice-title">
          <h2 class="m4p-dash__title" id="m4p-od-invoice-title">{l s='Invoice' d='Shop.Theme.Checkout'}</h2>
          <p class="m4p-od__text">
            <span>{$od.invoice_name|default:''}</span>
            {if !empty($od.vat_number)}<span>{l s='Tax ID %number%' sprintf=['%number%' => $od.vat_number] d='Shop.Theme.Checkout'}</span>{/if}
            <span>{$od.invoice_address|default:''}</span>
          </p>
        </section>
      {/block}

      {block name='order_messages'}
        {include file='customer/_partials/order-messages.tpl'}
      {/block}
    </div>

    {capture name='displayOrderDetail'}{hook h='displayOrderDetail'}{/capture}
    {if $smarty.capture.displayOrderDetail}
      {$smarty.capture.displayOrderDetail nofilter}
    {/if}
  </div>
{/block}
