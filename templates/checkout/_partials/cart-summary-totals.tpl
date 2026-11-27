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
{* VAT and the amount to pay: a net view lists the VAT on its own row, a gross view puts it under the total. *}
{$sumNet = isset($priceDisplay) && $priceDisplay == 1}
{$sumGross = $cart.totals.total_including_tax.value|default:$cart.totals.total.value}
<div class="cart-summary-totals js-cart-summary-totals">
  {block name='cart_summary_total'}
  <dl class="m4p-ordsum__totals m4p-ordsum__totals--end">
    {if $sumNet}
      {if !empty($m4p_cart.vat)}<div class="m4p-ordsum__row"><dt>{l s='VAT' d='Shop.Theme.Checkout'}</dt><dd>{$m4p_cart.vat}</dd></div>{/if}
      <div class="m4p-ordsum__row m4p-ordsum__row--total"><dt>{l s='To pay, gross' d='Shop.Theme.Checkout'}</dt><dd>{$sumGross}</dd></div>
    {else}
      <div class="m4p-ordsum__row m4p-ordsum__row--total">
        <dt>{l s='To pay' d='Shop.Theme.Checkout'}</dt>
        <dd>{$sumGross}{if !empty($m4p_cart.vat)}<small>{l s='incl. VAT %amount%' sprintf=['%amount%' => $m4p_cart.vat] d='Shop.Theme.Checkout'}</small>{/if}</dd>
      </div>
    {/if}
  </dl>
  {/block}
  {hook h='displayCartAjaxInfo'}
</div>
