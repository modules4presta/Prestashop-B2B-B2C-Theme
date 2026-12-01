{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *}
<div class="product-rail" data-rail>
  <div class="product-rail__track" role="list" aria-label="{$rail_label}">
    {foreach from=$products item='product' key='position'}
      <div class="product-rail__item" role="listitem">
        {include file='catalog/_partials/miniatures/product.tpl' product=$product position=$position}
      </div>
    {/foreach}
  </div>
</div>
