{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *
 * Shown only on the product page: one tab of its "Matching products" section (catalog/product.tpl).
 *}
{if $products && $page.page_name == 'cart'}
  <section class="product-section container" aria-labelledby="cross-products-title" data-rail-scope>
    <div class="product-section__head">
      <h2 class="product-section__title" id="cross-products-title">{l s='Usually ordered together' d='Shop.Theme.Catalog'}</h2>
      {include file='components/rail-controls.tpl'}
    </div>
    {include file='catalog/_partials/product-rail.tpl' products=$products rail_label={l s='Usually ordered together' d='Shop.Theme.Catalog'}}
  </section>
{elseif $products}
  {include file='components/product-tabs-panel.tpl' tab_id='cross' tab_label={l s='Frequently bought together' d='Shop.Theme.Catalog'}}
{/if}
