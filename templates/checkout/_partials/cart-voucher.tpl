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
{block name='cart_voucher'}
    {* Outer must carry .cart-voucher because PrestaShop's core updateCart handler
       replaces by that selector. Previously the wrapper was a separate <div class="block-promo">
       which got nested deeper on every refresh and pushed the voucher field down. *}
    <div class="block-promo cart-voucher js-cart-voucher" data-msg-success="{l s='Your cart has been updated.' d='Shop.Theme.Checkout'}" data-msg-error="{l s='Invalid discount code' d='Shop.Theme.Checkout'}">
            {if $cart.vouchers.added}
                {block name='cart_voucher_list'}
                    <ul class="promo-name mb-0 mt-2 list-unstyled">
                        {foreach from=$cart.vouchers.added item=voucher}
                            <li class="cart-summary-line">
                                {if isset($voucher.code) && $voucher.code !== ''}
                                    <a href="{$voucher.delete_url}" data-link-action="remove-voucher"
                                       aria-label="{l s='Delete' d='Shop.Theme.Actions'}">{include file='_partials/icon.tpl' icon='trash-2' icon_size=14}</a>
                                {/if}
                                <span class="label">{$voucher.name}</span>
                                <div class="pull-right">
                                    <span>{$voucher.reduction_formatted}</span>
                                </div>
                            </li>
                        {/foreach}
                    </ul>
                {/block}
            {/if}

            <div class="cart-voucher-area">

                <div class="promo-code" id="promo-code">

                    {block name='cart_voucher_notifications'}
                        <div class="m4p-msg m4p-msg--danger js-error" role="alert">
                            {include file='_partials/message-icon.tpl' type='danger'}
                            <p class="m4p-msg__body js-error-text"></p>
                        </div>
                    {/block}

                    {block name='cart_voucher_form'}
                        <form action="{$urls.pages.cart}" data-link-action="add-voucher" method="post" class="m4p-cart-code">
                            <input type="hidden" name="token" value="{$static_token}">
                            <input type="hidden" name="addDiscount" value="1">
                            <label class="visually-hidden" for="m4p-cart-code">{l s='Discount code' d='Shop.Theme.Checkout'}</label>
                            <input id="m4p-cart-code" class="form-control" type="text" name="discount_name" autocomplete="off"
                                   placeholder="{l s='Discount code' d='Shop.Theme.Checkout'}">
                            <button type="submit" class="btn btn-outline-primary">{l s='Apply' d='Shop.Theme.Checkout'}</button>
                        </form>
                    {/block}

                </div>

                {if $cart.discounts|count > 0}
                    <p class="block-promo promo-highlighted text-muted font-weight-bold mb-3">
                        {l s='Take advantage of our exclusive offers:' d='Shop.Theme.Actions'}
                    </p>
                    <ul class="js-discount promo-discounts text-muted">
                        {foreach from=$cart.discounts item=discount}
                            <li class="cart-summary-line">
                                <span class="label"><span
                                            class="code">{$discount.code}</span> - {$discount.name}</span>
                            </li>
                        {/foreach}
                    </ul>
                {/if}
            </div>
    </div>
{/block}
