{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *
 * Listing toolbar: count (category and search pages show it next to the title and keep it hidden here), active filters,
 * sorting, products per page, view switch and (phones) the filter button;
 * under it the guest line about net prices. The faceted search re-renders the whole #js-product-list-top.
 *}
<div id="js-product-list-top">
  <div class="listing-toolbar">
    <div class="listing-toolbar__left">
      {* Hidden next to a title with the count: the filter drawer button still reads it after each filter. *}
      <span class="listing-toolbar__count"{if $page.page_name == 'category' || $page.page_name == 'search'} hidden{/if}>{include file='_partials/product-count.tpl' count=$listing.pagination.total_items}</span>
      {if !empty($listing.rendered_active_filters)}
        {$listing.rendered_active_filters nofilter}
      {/if}
    </div>

    <div class="listing-toolbar__right">
      {block name='sort_by'}
        {include file='catalog/_partials/sort-orders.tpl' sort_orders=$listing.sort_orders}
      {/block}

      {include file='catalog/_partials/per-page.tpl' per_page_mode='dropdown'}

      <div class="listing-toolbar__view" role="group" aria-label="{l s='View mode' d='Shop.Theme.Global'}">
        <button type="button" class="listing-toolbar__view-btn js-view-btn is-active" data-view="grid" aria-pressed="true" aria-label="{l s='Grid view' d='Shop.Theme.Global'}" title="{l s='Grid view' d='Shop.Theme.Global'}">
          {include file='_partials/icon.tpl' icon='layout-grid' icon_size=18}
        </button>
        <button type="button" class="listing-toolbar__view-btn js-view-btn" data-view="list" aria-pressed="false" aria-label="{l s='List view' d='Shop.Theme.Global'}" title="{l s='List view' d='Shop.Theme.Global'}">
          {include file='_partials/icon.tpl' icon='list' icon_size=18}
        </button>
      </div>

      {if !empty($listing.rendered_facets)}
        <button
          id="search_filter_toggler"
          class="listing-toolbar__filter-btn js-search-toggler"
          type="button"
          data-bs-toggle="offcanvas"
          data-bs-target="#offcanvas-faceted"
        >
          {include file='_partials/icon.tpl' icon='list-filter' icon_size=18}{l s='Filters' d='Shop.Theme.Catalog'}
        </button>
      {/if}
    </div>
  </div>

  {if !$customer.is_logged && !($m4p_shop.b2c|default:false)}
    <div class="listing-guest" data-m4p-dismiss="listing-guest" hidden>
      <p class="listing-guest__text"><b>{l s='Net prices are shown after signing in.' d='Shop.Theme.Catalog'}</b> {l s='A company account is opened with a NIP; once verified, the company price list is shown.' d='Shop.Theme.Catalog'}</p>
      <a class="btn btn-primary btn-sm listing-guest__btn" href="{$urls.pages.register}">{l s='Open a company account' d='Shop.Theme.Catalog'}</a>
      <button type="button" class="listing-guest__x" data-m4p-dismiss-close aria-label="{l s='Close the note about prices' d='Shop.Theme.Catalog'}" title="{l s='Close' d='Shop.Theme.Global'}">
        {include file='_partials/icon.tpl' icon='x' icon_size=18}
      </button>
    </div>
  {/if}
</div>
