{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *
 * Cash on delivery on the order confirmation (layout/order-confirmation.css).
 *}
<div class="m4p-oc-pay" id="ps_cashondelivery-displayOrderConfirmation">
  <div class="m4p-oc-pay__head">
    <h2 class="m4p-oc__h2 m4p-oc-pay__title">{include file='_partials/icon.tpl' icon=$m4p_order.payment_icon|default:'hand-coins' icon_size=22}{l s='Payment on delivery' d='Shop.Theme.Checkout'}</h2>
  </div>
  <p class="m4p-oc-pay__text">{l s='You pay the driver when the goods are delivered.' d='Shop.Theme.Checkout'}</p>
  {if !empty($m4p_order.weighed)}<p class="m4p-oc-pay__note">{l s='Products sold by weight are settled after weighing – the final amount will be on the invoice.' d='Shop.Theme.Checkout'}</p>{/if}
</div>
