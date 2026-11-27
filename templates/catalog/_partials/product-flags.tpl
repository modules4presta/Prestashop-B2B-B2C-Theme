{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *
 * flags_promo_label (product gallery): the discount flag reads "Promotion" and the out-of-stock flag is left out –
 * the buy box next to it shows the percentage and the stock.
 *}
{$flagsNewPrice = !empty($product.m4p_reorder.ordered_price)}
{if !empty($product.flags) || $flagsNewPrice}
  {block name='product_flags'}
    <ul class="product-flags js-product-flags">
      {if $flagsNewPrice}<li class="badge m4p-new-price">{l s='New price' d='Shop.Theme.Catalog'}</li>{/if}
      {foreach from=$product.flags item=flag}
        {if !empty($flags_promo_label) && in_array($flag.type, ['out_of_stock', 'out-of-stock'])}{continue}{/if}
        <li class="badge {$flag.type}">{if $flag.type == 'discount' && (!$m4p_shop.prices|default:$customer.is_logged || !empty($flags_promo_label))}{l s='Promotion' d='Shop.Theme.Catalog'}{elseif $flag.type == 'new'}{l s='New arrival' d='Shop.Theme.Catalog'}{elseif $flag.type == 'discount'}{$flag.label|replace:'-':'−'}{else}{$flag.label}{/if}</li>
      {/foreach}
      {* End of the discount, set by sections that list promotions (m4p_dealofday) *}
      {if !empty($product.m4p_deal_ends)}<li class="product-flags__ends m4p-label m4p-label--warning">{$product.m4p_deal_ends}</li>{/if}
    </ul>
  {/block}
{/if}
