{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *}
{$pdp = $pdp|default:$m4p_product|default:[]}
<section class="product__discounts js-product-discounts"
  {if !$product.show_price || !$product.quantity_discounts|count}
    hidden
  {/if}
>
  {if $product.quantity_discounts}
    {block name='product_discount_table'}
      <ul class="product__tiers">
        {foreach from=$product.quantity_discounts item='quantity_discount'}
          <li class="product__tier" data-discount-type="{$quantity_discount.reduction_type}" data-discount="{$quantity_discount.real_value}" data-discount-quantity="{$quantity_discount.quantity}">
            <span>{if !empty($pdp.unit)}{l s='From %quantity%' sprintf=['%quantity%' => $quantity_discount.quantity|m4p_units:$pdp.unit:'from'] d='Shop.Theme.Catalog'}{else}{l s='From %quantity%' sprintf=['%quantity%' => $quantity_discount.quantity] d='Shop.Theme.Catalog'}{/if}</span>
            <b>{$quantity_discount.discount}</b>
            <span class="product__tier-save">{$quantity_discount.save}</span>
          </li>
        {/foreach}
      </ul>
    {/block}
  {/if}
</section>
