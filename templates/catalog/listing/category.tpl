{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *}
{extends file='catalog/listing/product-list.tpl'}

{* Title lives full-width under the breadcrumb (see content_columns), not in the
   center column — so keep the in-column header block empty. *}
{block name='product_list_header'}{/block}

{* Render the category header (title + count + subcategories) full width, above
   the filters/products grid. Keeps #js-product-list-header intact so faceted
   AJAX (which targets it by id) still refreshes the product count. *}
{block name='content_columns'}
  <div class="columns-container container category-head-band">
    {include file='catalog/_partials/category-header.tpl' listing=$listing category=$category}
  </div>
  {$smarty.block.parent}
  {include file='catalog/_partials/category-footer.tpl' listing=$listing category=$category}
{/block}
