{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *
 * Bank wire details on the order confirmation (layout/order-confirmation.css). Details the module has no value for
 * (it sends "___________") are left out.
 *}
{$wireEmpty = '___________'}
<div class="m4p-oc-pay">
  <div class="m4p-oc-pay__head">
    <h2 class="m4p-oc__h2 m4p-oc-pay__title">{include file='_partials/icon.tpl' icon=$m4p_order.payment_icon|default:'landmark' icon_size=22}{l s='Bank transfer details' d='Shop.Theme.Checkout'}</h2>
    {if $status === 'ok'}<span class="m4p-label m4p-label--warning">{l s='Awaiting payment' d='Shop.Theme.Checkout'}</span>{/if}
  </div>
  {if $status === 'ok'}
    <dl class="m4p-oc-pay__list">
      <div><dt>{l s='Amount' d='Modules.Wirepayment.Shop'}</dt><dd><b class="m4p-oc-pay__amount">{$total}</b></dd></div>
      {if $bankwireOwner && $bankwireOwner != $wireEmpty}<div><dt>{l s='Recipient' d='Shop.Theme.Checkout'}</dt><dd>{$bankwireOwner}</dd></div>{/if}
      {if $bankwireDetails && $bankwireDetails != $wireEmpty}
        <div><dt>{l s='Account number' d='Shop.Theme.Checkout'}</dt><dd class="m4p-oc-pay__copy"><span class="m4p-oc-pay__mono" data-oc-copy-src>{$bankwireDetails nofilter}</span><button type="button" class="m4p-oc-pay__copy-btn" data-oc-copy data-delay-replay data-done="{l s='Copied' d='Shop.Theme.Checkout'}" aria-label="{l s='Copy the account number' d='Shop.Theme.Checkout'}">{include file='_partials/icon.tpl' icon='copy' icon_size=16}<span>{l s='Copy' d='Shop.Theme.Checkout'}</span></button></dd></div>
      {/if}
      {if $bankwireAddress && $bankwireAddress != $wireEmpty}<div><dt>{l s='Bank' d='Shop.Theme.Checkout'}</dt><dd>{$bankwireAddress nofilter}</dd></div>{/if}
      <div><dt>{l s='Transfer title' d='Shop.Theme.Checkout'}</dt><dd class="m4p-oc-pay__copy"><span class="m4p-oc-pay__mono" data-oc-copy-src>{$reference}</span><button type="button" class="m4p-oc-pay__copy-btn" data-oc-copy data-delay-replay data-done="{l s='Copied' d='Shop.Theme.Checkout'}" aria-label="{l s='Copy the transfer title' d='Shop.Theme.Checkout'}">{include file='_partials/icon.tpl' icon='copy' icon_size=16}<span>{l s='Copy' d='Shop.Theme.Checkout'}</span></button></dd></div>
    </dl>
    <p class="m4p-oc-pay__text">{l s='We plan the delivery once the payment is booked.' d='Shop.Theme.Checkout'}</p>
    {if !empty($m4p_order.weighed)}<p class="m4p-oc-pay__note">{l s='Products sold by weight are settled after weighing – the final amount will be on the invoice.' d='Shop.Theme.Checkout'}</p>{/if}
  {else}
    <div class="m4p-msg m4p-msg--warning" role="alert">{include file='_partials/message-icon.tpl' type='warning'}<p class="m4p-msg__body">{l s='We noticed a problem with your order. If you think this is an error, feel free to contact our [1]expert customer support team[/1].' d='Modules.Wirepayment.Shop' sprintf=['[1]' => "<a href='{$contact_url}'>", '[/1]' => '</a>']}</p></div>
  {/if}
</div>
