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
{block name='cart_detailed_totals'}
<div class="cart-detailed-totals js-cart-detailed-totals">
  <dl class="m4p-cart-sum__rows">
    {if $cart.subtotals.products}
      <div class="m4p-cart-sum__row">
        <dt class="js-subtotal">{if isset($priceDisplay) && $priceDisplay == 1}{l s='Products, net' d='Shop.Theme.Checkout'}{else}{l s='Products' d='Shop.Theme.Checkout'}{/if}</dt>
        <dd>{$cart.subtotals.products.value}</dd>
      </div>
    {/if}
    {foreach from=$cart.vouchers.added item=voucher}
      <div class="m4p-cart-sum__row m4p-cart-sum__row--discount">
        <dt>
          {l s='Discount' d='Shop.Theme.Checkout'}
          <small>{if isset($voucher.code) && $voucher.code !== ''}{l s='code %code%' sprintf=['%code%' => $voucher.code] d='Shop.Theme.Checkout'}{else}{$voucher.name}{/if}</small>
        </dt>
        <dd>
          <span>{$voucher.reduction_formatted}</span>
          {if isset($voucher.code) && $voucher.code !== ''}
            <a class="m4p-cart-sum__del" href="{$voucher.delete_url}" data-link-action="remove-voucher"
               aria-label="{l s='Remove code %code%' sprintf=['%code%' => $voucher.code] d='Shop.Theme.Checkout'}" title="{l s='Delete' d='Shop.Theme.Actions'}">
              {include file='_partials/icon.tpl' icon='trash-2' icon_size=16}
            </a>
          {/if}
        </dd>
      </div>
    {/foreach}
    {if $cart.subtotals.tax || !empty($m4p_cart.vat)}
      <div class="m4p-cart-sum__row">
        <dt>{if isset($priceDisplay) && $priceDisplay == 1}{l s='VAT' d='Shop.Theme.Checkout'}{else}{l s='incl. VAT' d='Shop.Theme.Checkout'}{/if}</dt>
        <dd>{if $cart.subtotals.tax}{$cart.subtotals.tax.value}{else}{$m4p_cart.vat}{/if}</dd>
      </div>
    {/if}
    <div class="m4p-cart-sum__row m4p-cart-sum__row--total">
      <dt>{l s='Total, gross' d='Shop.Theme.Checkout'}</dt>
      <dd>{$cart.totals.total_including_tax.value|default:$cart.totals.total.value}</dd>
    </div>
  </dl>

  {hook h='displayCartAjaxInfo'}

  {if $cart.products}
    <details class="m4p-cart-sum__code m4p-disclosure">
      <summary class="m4p-cart-sum__code-t">
        {include file='_partials/icon.tpl' icon='plus' icon_size=16}{l s='Add a discount code' d='Shop.Theme.Checkout'}
      </summary>
      {block name='cart_voucher'}
        {include file='checkout/_partials/cart-voucher.tpl'}
      {/block}
    </details>
  {/if}
</div>
{/block}
