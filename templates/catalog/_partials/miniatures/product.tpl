{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *}
{$componentName = 'product-miniature'}
{* m4p_reorder (m4p_homeintro): the quantity of the customer's last order, the price then and a substitute *}
{$cardReorder = []}
{if !empty($product.m4p_reorder)}{$cardReorder = $product.m4p_reorder}{/if}

{block name='product_miniature_item'}
  <article class="{$componentName} js-{$componentName}" data-id-product="{$product.id_product}"
    data-id-product-attribute="{$product.id_product_attribute}">
    <div class="{$componentName}__inner">
      {block name='product_miniature_top'}
        <div class="{$componentName}__top">
          {include file='catalog/_partials/product-flags.tpl'}

          {include file='catalog/_partials/miniatures/product-image.tpl'}

          {* Quickview removed on request *}
        </div>
      {/block}

      {block name='product_miniature_bottom'}
        <div class="{$componentName}__bottom">
          <div class="{$componentName}__infos">
            {* Wishlist hook placed here so it doesn't break the parent's CSS Grid *}
            {hook h='displayProductPriceBlock' product=$product type="before_price"}
            {* Dummy target for blockwishlist JS which appends the button to .thumbnail-container *}
            <div class="thumbnail-container product-miniature__wishlist-slot" style="display: contents;"></div>
            {block name='product_name'}
              {$cardOrigin = ''}
              {$cardPack = ''}
              {$cardUnit = ''}
              {foreach from=$product.features item=feature}
                {$featureName = $feature.name|lower}
                {if in_array($featureName, ['pochodzenie', 'origin'])}{$cardOrigin = $feature.value}{/if}
                {if in_array($featureName, ['opakowanie', 'packaging'])}{$cardPack = $feature.value}{/if}
                {if in_array($featureName, ['jednostka', 'unit'])}{$cardUnit = $feature.value}{/if}
              {/foreach}
              {if $product.reference || $cardOrigin}
                <p class="{$componentName}__meta">
                  {if $product.reference}<span class="{$componentName}__reference">{$product.reference}</span>{/if}
                  {if $cardOrigin}
                    <span class="{$componentName}__origin">{include file='_partials/icon.tpl' icon='map-pin' icon_size=14}{$cardOrigin}</span>
                  {/if}
                </p>
              {/if}
              {* a number keeps its unit on the same line ("125&nbsp;g", "24&nbsp;mies.") *}
              <a class="{$componentName}__title" href="{$product.url}">{$product.name|escape:'html':'UTF-8'|regex_replace:'/(\d) (?=\p{L}{1,4}\b)/u':'$1&nbsp;' nofilter}</a>
              {if $cardPack}
                <p class="{$componentName}__pack">{$cardPack}</p>
              {/if}
            {/block}

            {block name='product_variants'}
              {if $product.main_variants}
                <div class="product-miniature__variants-placeholder">
                  <div class="{$componentName}__variants">
                    {include file='catalog/_partials/variant-links.tpl' variants=$product.main_variants}
                  </div>
                </div>
              {/if}
            {/block}

            {if $product.show_price && $m4p_shop.prices|default:$customer.is_logged}
              <div class="{$componentName}__prices">
                {block name='product_price'}
                  {capture name='custom_price'}{hook h='displayProductPriceBlock' product=$product type='custom_price' hook_origin='products_list'}{/capture}
                  {if '' !== $smarty.capture.custom_price}
                    {$smarty.capture.custom_price nofilter}
                  {else}
                    <p class="{$componentName}__price" aria-label="{l s='Price' d='Shop.Theme.Catalog'}">
                      <b class="{$componentName}__price-main">{$product.price}</b>
                      <span class="{$componentName}__price-unit">{if isset($priceDisplay) && $priceDisplay == 1}{l s='net' d='Shop.Theme.Catalog'}{else}{l s='gross' d='Shop.Theme.Catalog'}{/if}{if $cardUnit} / {$cardUnit}{/if}</span>
                    </p>
                  {/if}

                  {if $cardUnit == 'kg' && $product.weight > 0}
                    {$cardEstimate = ($product.price_amount * $product.weight)|string_format:'%.0f'}
                    <p class="{$componentName}__price-note">{l s='per pack approx. %amount% %currency%, settled after weighing' sprintf=['%amount%' => $cardEstimate, '%currency%' => $currency.sign] d='Shop.Theme.Catalog'}</p>
                  {elseif $product.unit_price}
                    <p class="{$componentName}__price-note">{$product.unit_price}/{$product.unity}</p>
                  {/if}

                  {hook h='displayProductPriceBlock' product=$product type='unit_price'}
                  {hook h='displayProductPriceBlock' product=$product type='weight'}
                {/block}

                {block name='product_discount_price'}
                  {if $product.has_discount}
                    {hook h='displayProductPriceBlock' product=$product type="old_price"}
                    {hook h='displayProductPriceBlock' product=$product type='after_price'}
                  {/if}
                {/block}

                {if $cardReorder}
                  {if $cardReorder.ordered_price}
                    <p class="{$componentName}__price-note">{l s='Price at the last order: %price%' sprintf=['%price%' => $cardReorder.ordered_price] d='Shop.Theme.Catalog'}</p>
                  {/if}
                  <p class="{$componentName}__last">
                    {include file='_partials/icon.tpl' icon='rotate-ccw' icon_size=14}
                    {if $cardUnit}
                      {l s='Last time: %quantity% × %unit%' sprintf=['%quantity%' => $cardReorder.quantity, '%unit%' => $cardUnit] d='Shop.Theme.Catalog'}
                    {else}
                      {l s='Last time: %quantity%' sprintf=['%quantity%' => $cardReorder.quantity] d='Shop.Theme.Catalog'}
                    {/if}
                  </p>
                {/if}
              </div>
            {/if}

            {block name='product_reviews'}
              {* Reviews hidden on product cards as requested *}
            {/block}
          </div>

          <div class="{$componentName}__actions">
            {if $product.add_to_cart_url && $m4p_shop.prices|default:$customer.is_logged}
              <form class="{$componentName}__form" action="{$urls.pages.cart}" method="post">
                <input type="hidden" value="{$product.id_product}" name="id_product">
                {if $product.id_product_attribute}<input type="hidden" value="{$product.id_product_attribute}" name="id_product_attribute">{/if}
                <input type="hidden" name="token" value="{$static_token}">
                {* without the script the form posts on its own: "add" makes the cart controller add the product *}
                <input type="hidden" name="add" value="1">

                <div class="quantity-button js-quantity-button">
                  {include file='components/qty-input.tpl'
                                attributes=[
                                  "id" => "quantity_wanted_{$product.id_product}",
                  "value" => "{if $cardReorder}{$cardReorder.quantity}{else}{$product.quantity_wanted}{/if}",
                  "min" => "{$product.quantity_required}"
                  ]
                  }
                </div>

                <button data-button-action="add-to-cart" data-delay-replay class="product-miniature__add btn btn-primary"
                  aria-label="{l s='Add %product_name% to cart' sprintf=['%product_name%' => $product.name] d='Shop.Theme.Actions'}"
                  data-ps-ref="add-to-cart">
                  {include file='_partials/icon.tpl' icon='shopping-cart' icon_size=16}
                  <span class="product-miniature__add-text">{l s='Add' d='Shop.Theme.Actions'}</span>
                </button>
              </form>
            {elseif $cardReorder && $cardReorder.substitute}
              <a href="{$cardReorder.substitute.url}" class="product-miniature__add product-miniature__substitute btn btn-outline-primary">
                <span class="product-miniature__add-text">{l s='Substitute: %product_name%' sprintf=['%product_name%' => $cardReorder.substitute.name] d='Shop.Theme.Catalog'}</span>
              </a>
            {elseif $m4p_shop.prices|default:$customer.is_logged}
              {* Logged in but product unavailable → offer availability notification *}
              <a href="{$product.url}" class="product-miniature__add btn btn-primary"
                aria-label="{l s='Notify me when %product_name% is available' sprintf=['%product_name%' => $product.name] d='Shop.Theme.Actions'}">
                <span class="product-miniature__add-text">{l s='Notify me when available' d='Shop.Theme.Actions'}</span>
              </a>
            {else}
              <p class="{$componentName}__locked">
                {include file='_partials/icon.tpl' icon='lock' icon_size=16}
                {l s='Price after logging in' d='Shop.Theme.Catalog'}
              </p>
              <a href="{$urls.pages.authentication}?back={$product.url|escape:'url'}" class="{$componentName}__login btn btn-outline-primary" rel="nofollow">
                {l s='Log in' d='Shop.Theme.Actions'}
              </a>
            {/if}
          </div>
        </div>
      {/block}
    </div>
  </article>
{/block}