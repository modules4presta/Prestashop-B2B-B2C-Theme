{extends file='catalog/listing/product-list.tpl'}

{block name='product_list_header'}{/block}

{block name='content_columns'}
  <div class="columns-container container category-head-band">
    <div id="js-product-list-header">
      {if $listing.pagination.items_shown_from == 1}
        <div class="category-head">
          <h1 class="category-head__title">{l s='Special offers' d='Shop.Theme.Catalog'}</h1>
          {if $listing.pagination.total_items > 0}
            <p class="category-head__count">{l s='%count% products found' sprintf=['%count%' => $listing.pagination.total_items] d='Shop.Theme.Catalog'}</p>
          {/if}
        </div>
      {/if}
    </div>
  </div>
  {$smarty.block.parent}
{/block}
