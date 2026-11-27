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
{$lineView = $m4p_cart.lines[$product.id_product]|default:[]}
{$lineUnit = $lineView.unit|default:''}
{$linePack = $lineView.pack|default:''}
{$lineByWeight = !empty($lineView.weighed) && $product.weight > 0}
<div class="m4p-cart-line__grid">
  <input type="checkbox" class="m4p-check m4p-cart-line__check" data-m4p-line-check
         data-id-product="{$product.id_product|intval}" data-id-product-attribute="{$product.id_product_attribute|intval}"
         data-quantity="{$product.quantity|intval}" data-remove-url="{$product.remove_from_cart_url}"
         aria-label="{l s='Select %product%' sprintf=['%product%' => $product.name] d='Shop.Theme.Checkout'}"{if !empty($product.is_gift)} disabled{/if}>
  <a class="m4p-cart-line__img" href="{$product.url}" tabindex="-1" aria-hidden="true">
    {if $product.default_image}
      <picture>
        {if !empty($product.default_image.small.sources.webp)}<source srcset="{$product.default_image.small.sources.webp}" type="image/webp">{/if}
        <img src="{$product.default_image.bySize.cart_default.url}" alt="" width="64" height="64" loading="lazy">
      </picture>
    {else}
      <img src="{$urls.no_picture_image.bySize.small_default.url}" alt="" width="64" height="64" loading="lazy">
    {/if}
  </a>

  <div class="m4p-cart-line__info">
    <a class="m4p-cart-line__name" href="{$product.url}" data-id_customization="{$product.id_customization|intval}">{$product.name}</a>
    {if $product.reference || $linePack}
      <p class="m4p-cart-line__meta">
        {if $product.reference}<span class="m4p-cart-line__ref">{$product.reference}</span>{/if}
        {if $linePack}<span>{$linePack}</span>{/if}
      </p>
    {/if}
    {foreach from=$product.attributes key="attribute" item="value"}
      <p class="m4p-cart-line__attr">{$attribute}: {$value}</p>
    {/foreach}
    {if is_array($product.customizations) && $product.customizations|count}
                    {block name='cart_detailed_product_line_customization'}
                        {foreach from=$product.customizations item="customization"}
                            <a href="#" data-bs-toggle="modal"
                               data-bs-target="#product-customizations-modal-{$customization.id_customization}"
                               class="product-line-info-secondary text-muted">{l s='Product customization' d='Shop.Theme.Catalog'}
                                {include file='_partials/icon.tpl' icon='external-link' icon_size=16}</a>
                            <div class="modal fade customization-modal js-customization-modal"
                                 id="product-customizations-modal-{$customization.id_customization}" tabindex="-1"
                                 role="dialog"
                                 aria-hidden="true">
                                <div class="modal-dialog" role="document">
                                    <div class="modal-content">
                                        <div class="modal-header">
                                            <span class="modal-title">{l s='Product customization' d='Shop.Theme.Catalog'}</span>
                                            <button type="button" class="close" data-bs-dismiss="modal" aria-label="{l s='Close' d='Shop.Theme.Global'}">
                                                <span aria-hidden="true">&times;</span>
                                            </button>
                                        </div>
                                        <div class="modal-body">
                                            {foreach from=$customization.fields item="field"}
                                                <div class="product-customization-line row">
                                                    <div class="col-sm-3 col-xs-4 label">
                                                        {$field.label}
                                                    </div>
                                                    <div class="col-sm-9 col-xs-8 value">
                                                        {if $field.type == 'text'}
                                                            {if (int)$field.id_module}
                                                                {$field.text nofilter}
                                                            {else}
                                                                {$field.text}
                                                            {/if}
                                                        {elseif $field.type == 'image'}
                                                            <a href="{$field.image.large.url}" target="_blank"><img
                                                                        class="img-fluid"
                                                                        src="{$field.image.small.url}"
                                                                        loading="lazy"></a>
                                                        {/if}
                                                    </div>
                                                </div>
                                            {/foreach}
                                        </div>
                                    </div>
                                </div>
                            </div>
                        {/foreach}
                    {/block}
                {/if}
    {block name='hook_cart_extra_product_actions'}
      {hook h='displayCartExtraProductActions' product=$product}
    {/block}
  </div>

  <div class="m4p-cart-line__buy">
    <p class="m4p-cart-line__price">
      <span class="value">{$product.price}{if $lineUnit} / {$lineUnit}{/if}</span>
      {if $product.has_discount}
        <span class="m4p-cart-line__badge">{if $product.discount_type === 'percentage'}-{$product.discount_percentage_absolute}{else}-{$product.discount_to_display}{/if}</span>
      {/if}
    </p>
    {if $product.has_discount}
      {hook h='displayProductPriceBlock' product=$product type='old_price'}
      {hook h='displayProductPriceBlock' product=$product type='after_price'}
    {/if}
    <div class="m4p-cart-line__qty">
      {if !empty($product.is_gift)}
        <span class="gift-quantity">{$product.quantity}</span>
      {else}
        <div class="quantity-button js-quantity-button">
          {include file='components/qty-input.tpl'
            attributes=[
              "class"=>"js-cart-line-product-quantity form-control mw-100",
              "name"=>"product-quantity-spin",
              "data-update-url"=>"{$product.update_quantity_url}",
              "data-product-id"=>"{$product.id_product}",
              "value"=>"{$product.quantity}",
              "min"=>"{$product.minimal_quantity}",
              "max"=>"{if !$product.allow_oosp && $product.stock_quantity > 0}{$product.stock_quantity}{else}1000000{/if}"
            ]
          }
        </div>
      {/if}
      {if $lineUnit && !$lineByWeight}<span class="m4p-cart-line__unit">{$lineUnit}</span>{/if}
    </div>
  </div>

  <div class="m4p-cart-line__total">
    <strong>{if !empty($product.is_gift)}{l s='Gift' d='Shop.Theme.Checkout'}{else}{$product.total}{/if}</strong>
    {if $lineByWeight}
      <span>{l s='approx. %weight% kg' sprintf=['%weight%' => ($product.weight * $product.quantity)|string_format:'%.1f'|replace:'.':','] d='Shop.Theme.Checkout'}</span>
    {/if}
  </div>

  <div class="m4p-cart-line__del">
    {if empty($product.is_gift)}
      <a class="remove-from-cart" rel="nofollow" href="{$product.remove_from_cart_url}"
         data-link-action="delete-from-cart"
         data-id-product="{$product.id_product|escape:'javascript'}"
         data-id-product-attribute="{$product.id_product_attribute|escape:'javascript'}"
         data-id-customization="{$product.id_customization|default|escape:'javascript'}"
         aria-label="{l s='Remove %product%' sprintf=['%product%' => $product.name] d='Shop.Theme.Checkout'}"
         title="{l s='Delete' d='Shop.Theme.Actions'}">
        {include file='_partials/icon.tpl' icon='trash-2' icon_size=18}
      </a>
    {/if}
  </div>
</div>
