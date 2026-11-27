{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *
 * One source of the "Matching products" section of the product page (catalog/product.tpl), a rail of product cards.
 *}
<div class="product-tabs__panel" data-product-tab="{$tab_id}" data-rail-tab="pdp-tab-{$tab_id}">
  {include file='catalog/_partials/product-rail.tpl' products=$products rail_label=$tab_label}
</div>
