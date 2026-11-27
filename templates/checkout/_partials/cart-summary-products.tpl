{**
 * Copyright since 2007 PrestaShop SA and Contributors
 * PrestaShop is an International Registered Trademark & Property of PrestaShop SA
 *
 * NOTICE OF LICENSE
 *
 * This source file is subject to the Academic Free License 3.0 (AFL-3.0)
 * that is bundled with this package in the file LICENSE.md.
 * It is also available through the world-wide-web at this URL:
 * https://opensource.org/licenses/AFL-3.0
 * If you did not receive a copy of the license and are unable to
 * obtain it through the world-wide-web, please send an email
 * to license@prestashop.com so we can send you a copy immediately.
 *
 * DISCLAIMER
 *
 * Do not edit or add to this file if you wish to upgrade PrestaShop to newer
 * versions in the future. If you wish to customize PrestaShop for your
 * needs please refer to https://devdocs.prestashop.com/ for more information.
 *
 * @author    PrestaShop SA and Contributors <contact@prestashop.com>
 * @copyright Since 2007 PrestaShop SA and Contributors
 * @license   https://opensource.org/licenses/AFL-3.0 Academic Free License 3.0 (AFL-3.0)
 *}
{* Products of the checkout summary (layout/order-summary.css): three lines, the rest behind "Show the rest"; the
   wrapper keeps the class the cart refresh replaces. *}
{$sumShown = 3}
<div class="cart-summary-products js-cart-summary-products opc-ordsum__products">
  <p class="m4p-ordsum__title">{l s='Your order' d='Shop.Theme.Checkout'} <small>{$cart.products|count|m4p_units:{l s='item' d='Shop.Theme.Checkout'}}</small></p>
  <ul class="m4p-ordsum__items">
    {foreach from=$cart.products item=product name=sumLines}
      <li class="m4p-ordsum__item"{if $smarty.foreach.sumLines.iteration > $sumShown} hidden data-ordsum-more{/if}>
        {include file='checkout/_partials/cart-summary-product-line.tpl' product=$product}
      </li>
    {/foreach}
  </ul>
  <div class="opc-ordsum__links">
    {if $cart.products|count > $sumShown}
      <button type="button" class="opc-ordsum__link js-ordsum-more">{l s='Show the rest (%count%)' sprintf=['%count%' => $cart.products|count - $sumShown] d='Shop.Theme.Checkout'}</button>
    {/if}
    <a class="opc-ordsum__link" href="{url entity=cart params=['action' => 'show']}">{l s='Edit cart' d='Shop.Theme.Checkout'}</a>
  </div>
</div>
