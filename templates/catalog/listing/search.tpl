{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *
 * Search results in the category layout (filters on the left); without results the "nothing found" card
 * full width, with the most ordered products.
 *}
{extends file='catalog/listing/product-list.tpl'}

{block name='product_list'}
  {include file='catalog/_partials/products.tpl' listing=$listing}
{/block}

{block name='product_list_header'}{/block}

{block name='content_columns'}
  {if $listing.products|count}
    <div class="columns-container container category-head-band">
      <div id="js-product-list-header">
        <div class="category-head category-head--search">
          <h1 class="category-head__title">{l s='Results for "%search_term%"' sprintf=['%search_term%' => $search_string|htmlspecialchars] d='Shop.Theme.Catalog'}</h1>
          <p class="category-head__count">{include file='_partials/product-count.tpl' count=$listing.pagination.total_items}</p>
        </div>
      </div>
    </div>
    {$smarty.block.parent}
  {else}
    <div class="columns-container container">
      {if empty($search_string)}
        {include file='components/not-found-card.tpl'
          nf_icon='search'
          nf_title={l s='What are you looking for?' d='Shop.Theme.Catalog'}
          nf_text={l s='Type a product name, a reference (e.g. NB-4024) or the EAN code from the package.' d='Shop.Theme.Catalog'}
        }
      {else}
        {include file='components/not-found-card.tpl'
          nf_icon='search'
          nf_title={l s='We found no products for "%search_term%"' sprintf=['%search_term%' => $search_string] d='Shop.Theme.Catalog'}
          nf_text={l s='Check the spelling or type a reference (e.g. NB-4024) or the EAN code from the package.' d='Shop.Theme.Catalog'}
          nf_query=$search_string
        }
      {/if}
    </div>
  {/if}
{/block}
