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
{block name='cart_detailed_actions'}
  <div class="checkout cart-detailed-actions js-cart-detailed-actions">
    {if $cart.minimalPurchaseRequired}
      <div class="m4p-msg m4p-msg--warning" role="status">
        {include file='_partials/message-icon.tpl' type='warning'}
        <p class="m4p-msg__body">{$cart.minimalPurchaseRequired}</p>
      </div>
      <div class="text-xs-center">
        <button type="button" class="btn btn-primary btn-lg btn-block disabled" disabled>{l s='Go to order' d='Shop.Theme.Checkout'}</button>
      </div>
    {elseif empty($cart.products) }
      <div class="text-xs-center">
        <button type="button" class="btn btn-primary btn-lg btn-block disabled" disabled>{l s='Go to order' d='Shop.Theme.Checkout'}</button>
      </div>
    {else}
      <div class="text-xs-center">
        <a href="{$urls.pages.cart}?action=show&checkout" class="btn btn-primary btn-lg btn-block">{l s='Go to order' d='Shop.Theme.Checkout'}</a>
        {hook h='displayExpressCheckout'}
      </div>
    {/if}
  </div>
{/block}
