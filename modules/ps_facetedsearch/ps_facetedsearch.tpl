{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *}

{if isset($listing.rendered_facets) && !empty($listing.rendered_facets)}
  <div id="search_filters_wrapper" class="ps-facetedsearch d-none d-md-block left-block">
    <div id="_desktop_faceted">
      {$listing.rendered_facets nofilter}
    </div>
  </div>

  <div class="ps-facetedsearch ps-facetedsearch--mobile offcanvas offcanvas-start" tabindex="-1" id="offcanvas-faceted" aria-labelledby="faceted-offcanvas-label">
    <div class="offcanvas-header drawer-header">
      <span class="drawer-title" id="faceted-offcanvas-label">{l s='Filters' d='Shop.Theme.Catalog'}</span>
      <button type="button" class="drawer-close" data-bs-dismiss="offcanvas" aria-label="{l s='Close' d='Shop.Theme.Global'}">
        {include file='_partials/icon.tpl' icon='x' icon_size=22}
      </button>
    </div>
    <div class="offcanvas-body" id="_mobile_faceted-container">
      <div id="_mobile_faceted"></div>
    </div>
    <div class="offcanvas-footer">
      <button type="button" class="btn btn-primary" data-bs-dismiss="offcanvas">
        {l s='Show' d='Shop.Theme.Catalog'} <span data-facet-results>{include file='_partials/product-count.tpl' count=$listing.pagination.total_items}</span>
      </button>
    </div>
  </div>
{/if}
