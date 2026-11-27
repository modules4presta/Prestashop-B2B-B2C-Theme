{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *
 * One price in the price display of the customer (net or gross), per sale unit, with the price of one pack of a
 * product sold by weight and the lowest price of the last 30 days during a discount. Visitors of a B2B shop get the
 * login card instead.
 *}
{$pdp = $pdp|default:$m4p_product|default:[]}
{if $product.show_price}
  {if $m4p_shop.prices|default:$customer.is_logged}
  <div class="product__prices js-product-prices">
    {block name='product_price'}
      <p class="product__price-main">
        {capture name='custom_price'}{hook h='displayProductPriceBlock' product=$product type='custom_price' hook_origin='product_sheet'}{/capture}
        <b class="product__price">{if !empty($smarty.capture.custom_price)}{$smarty.capture.custom_price nofilter}{else}{$product.price}{/if}</b>
        <small class="product__price-unit">{if !empty($pdp.unit)}/ {$pdp.unit} {/if}{if isset($priceDisplay) && $priceDisplay == 1}{l s='netto' d='Shop.Theme.Catalog'}{else}{l s='brutto' d='Shop.Theme.Catalog'}{/if}</small>
        {if $product.has_discount}
          <span class="product__price-off">{if $product.discount_type === 'percentage'}−{$product.discount_percentage_absolute}{else}−{$product.discount_to_display}{/if}</span>
        {/if}
      </p>

      {if !empty($pdp.estimate)}
        <p class="product__price-note">{l s='approx. %price% per pack' sprintf=['%price%' => $pdp.estimate] d='Shop.Theme.Catalog'}</p>
      {elseif $displayUnitPrice}
        <p class="product__price-note">{$product.unit_price_full}</p>
      {/if}

      {block name='product_pack_price'}
        {if $displayPackPrice}
          <p class="product__price-note">{l s='%price% is charged separately' d='Shop.Theme.Catalog' sprintf=['%price%' => $noPackPrice]}</p>
        {/if}
      {/block}

      {capture name='price_notes'}{hook h='displayProductPriceBlock' product=$product type="old_price"}{hook h='displayProductPriceBlock' product=$product type="price"}{hook h='displayProductPriceBlock' product=$product type="after_price"}{/capture}
      {if $smarty.capture.price_notes|trim != ''}
        <p class="product__price-note">{$smarty.capture.price_notes nofilter}</p>
      {/if}

      {block name='product_ecotax'}
        {if $product.ecotax.amount > 0}
          <p class="product__price-note">
            {l s='Including %amount% for ecotax' d='Shop.Theme.Catalog' sprintf=['%amount%' => $product.ecotax.value]}
            {if $product.has_discount}{l s='(not impacted by the discount)' d='Shop.Theme.Catalog'}{/if}
          </p>
        {/if}
      {/block}

      {block name='product_without_taxes'}{/block}
    {/block}

    {hook h='displayProductPriceBlock' product=$product type="weight" hook_origin='product_sheet'}
  </div>
  {else}
  <div class="product__guest js-product-prices">
    <p class="product__guest-title">{include file='_partials/icon.tpl' icon='lock' icon_size=18}<b>{l s='Net prices after logging in' d='Shop.Theme.Catalog'}</b></p>
    <p>{if !empty($pdp.guest_text)}{$pdp.guest_text}{else}{l s='The shop sells to companies. An account is opened with a tax number; once it is verified, the company price list, quantity prices and delivery dates are shown.' d='Shop.Theme.Catalog'}{/if}</p>
    <div class="product__guest-actions">
      <a class="btn btn-primary" href="{$urls.pages.authentication}?back={$urls.current_url|urlencode}">{l s='Log in' d='Shop.Theme.Actions'}</a>
      <a class="btn btn-outline-primary" href="{$urls.pages.register}">{l s='Open a company account' d='Shop.Theme.Catalog'}</a>
    </div>
  </div>
  {/if}
{/if}
