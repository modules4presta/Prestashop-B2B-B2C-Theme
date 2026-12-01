{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *
 * Shown only on the product page: one tab of its "Matching products" section (catalog/product.tpl).
 *}
{if $products}
  {include file='components/product-tabs-panel.tpl' tab_id='viewed' tab_label={l s='Recently viewed' d='Shop.Theme.Catalog'}}
{/if}
