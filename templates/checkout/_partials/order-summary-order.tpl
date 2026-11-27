{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *
 * The amounts of a placed order ($m4p_order of m4p_core, as sum_order) in the order summary card, net or gross by the
 * customer's group: {include file='checkout/_partials/order-summary-order.tpl' sum_order=$m4p_order sum_title=… sum_lines=…}
 *}
{$oc = $sum_order}
{$ocNet = !empty($oc.net)}
{$ocRows = []}
{if $ocNet}
  {$ocRows[] = ['label' => {l s='Products, net' d='Shop.Theme.Checkout'}, 'value' => $oc.amounts.products]}
{else}
  {$ocRows[] = ['label' => {l s='Products' d='Shop.Theme.Checkout'}, 'value' => $oc.amounts.products]}
{/if}
{if !empty($oc.amounts.discount)}{$ocRows[] = ['label' => {l s='Discount' d='Shop.Theme.Checkout'}, 'value' => $oc.amounts.discount]}{/if}
{$ocRows[] = ['label' => {l s='Delivery cost' d='Shop.Theme.Checkout'}, 'value' => $oc.amounts.shipping]}
{if $ocNet}
  {$ocRows[] = ['label' => {l s='VAT' d='Shop.Theme.Checkout'}, 'value' => $oc.amounts.vat]}
  {$ocTotal = ['label' => {l s='Total gross' d='Shop.Theme.Checkout'}, 'value' => $oc.amounts.total, 'note' => '']}
{else}
  {$ocTotal = ['label' => {l s='Total' d='Shop.Theme.Checkout'}, 'value' => $oc.amounts.total, 'note' => {l s='incl. VAT %amount%' sprintf=['%amount%' => $oc.amounts.vat] d='Shop.Theme.Checkout'}]}
{/if}
{include file='checkout/_partials/order-summary-side.tpl' sum_title=$sum_title|default:'' sum_count=$sum_count|default:'' sum_lines=$sum_lines|default:[] sum_rows=$ocRows sum_total=$ocTotal sum_class=$sum_class|default:''}
