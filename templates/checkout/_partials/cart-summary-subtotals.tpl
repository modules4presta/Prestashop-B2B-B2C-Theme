{**
 * 2007-2017 PrestaShop
 *
 * NOTICE OF LICENSE
 *
 * This source file is subject to the Open Software License (OSL 3.0)
 * that is bundled with this package in the file LICENSE.txt.
 * It is also available through the world-wide-web at this URL:
 * http://opensource.org/licenses/osl-3.0.php
 * If you did not receive a copy of the license and are unable to
 * obtain it through the world-wide-web, please send an email
 * to license@prestashop.com so we can send you a copy immediately.
 *
 * DISCLAIMER
 *
 * Do not edit or add to this file if you wish to upgrade PrestaShop to newer
 * versions in the future. If you wish to customize PrestaShop for your
 * needs please refer to http://www.prestashop.com for more information.
 *
 * @author    PrestaShop SA <contact@prestashop.com>
 * @copyright 2007-2017 PrestaShop SA
 * @license   http://opensource.org/licenses/osl-3.0.php Open Software License (OSL 3.0)
 * International Registered Trademark & Property of PrestaShop SA
 *}
{* Amounts before the total: products, discount with its codes, delivery (net or gross by the customer's group). *}
{$sumNet = isset($priceDisplay) && $priceDisplay == 1}
<div class="cart-summary-subtotals-container js-cart-summary-subtotals-container">
  <dl class="m4p-ordsum__totals">
    <div class="m4p-ordsum__row"><dt>{if $sumNet}{l s='Products, net' d='Shop.Theme.Checkout'}{else}{l s='Products' d='Shop.Theme.Checkout'}{/if}</dt><dd>{$cart.subtotals.products.value}</dd></div>
    {if !empty($cart.subtotals.discounts) && $cart.subtotals.discounts.amount}
      <div class="m4p-ordsum__row m4p-ordsum__row--discount">
        <dt>{l s='Discount' d='Shop.Theme.Checkout'}{foreach $cart.vouchers.added as $sumVoucher}<small>{$sumVoucher.name|escape:'html':'UTF-8'}</small>{/foreach}</dt>
        <dd>-&nbsp;{$cart.subtotals.discounts.value}</dd>
      </div>
    {/if}
    {if !empty($cart.subtotals.shipping)}
      <div class="m4p-ordsum__row"><dt>{l s='Delivery' d='Shop.Theme.Checkout'}</dt><dd>{$cart.subtotals.shipping.value}</dd></div>
    {/if}
    {if !empty($cart.subtotals.gift_wrapping) && $cart.subtotals.gift_wrapping.amount}
      <div class="m4p-ordsum__row"><dt>{$cart.subtotals.gift_wrapping.label}</dt><dd>{$cart.subtotals.gift_wrapping.value}</dd></div>
    {/if}
  </dl>
</div>
