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
{block name='cart_detailed_product'}
  <div class="cart-overview js-cart"
       data-refresh-url="{url entity='cart' params=['ajax' => true, 'action' => 'refresh']}">
    {if $cart.products}
      <div class="m4p-cart-table">
        <div class="m4p-cart-table__head">
          <input type="checkbox" class="m4p-check" id="m4p-check-all" data-m4p-check-all aria-label="{l s='Select all items' d='Shop.Theme.Checkout'}">
          <label class="m4p-cart-table__all" for="m4p-check-all" aria-hidden="true">{l s='Select all' d='Shop.Theme.Checkout'}</label>
          <div class="m4p-cart-table__cols" aria-hidden="true">
            <span>{l s='Product' d='Shop.Theme.Catalog'}</span>
            <span>{l s='Price and quantity' d='Shop.Theme.Checkout'}</span>
            <span>{if isset($priceDisplay) && $priceDisplay == 1}{l s='Net value' d='Shop.Theme.Checkout'}{else}{l s='Gross value' d='Shop.Theme.Checkout'}{/if}</span>
          </div>
          <div class="m4p-cart-table__sel" data-m4p-cart-sel hidden>
            <span data-m4p-sel-count data-label="{l s='Selected: %count%' d='Shop.Theme.Checkout'}"></span>
            {if $customer.is_logged}
              <button type="button" class="m4p-cart-tools__link" data-m4p-sel-list>
                {include file='_partials/icon.tpl' icon='heart' icon_size=16}{l s='Save as a list' d='Shop.Theme.Checkout'}
              </button>
            {/if}
            <button type="button" class="m4p-cart-tools__link m4p-cart-tools__link--danger" data-m4p-sel-delete>
              {include file='_partials/icon.tpl' icon='trash-2' icon_size=16}{l s='Delete' d='Shop.Theme.Actions'}
            </button>
          </div>
        </div>
        <ul class="m4p-cart-lines js-cart-list">
          {foreach from=$cart.products item=product}
            <li class="m4p-cart-line cart-item js-cart-item">
              {block name='cart_detailed_product_line'}
                {include file='checkout/_partials/cart-detailed-product-line.tpl' product=$product}
              {/block}
            </li>
          {/foreach}
        </ul>
      </div>
    {else}
      {include file='checkout/_partials/cart-empty-state.tpl'}
    {/if}
  </div>
{/block}
