{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *
 * Number of products per page: a dropdown next to sorting (per_page_mode 'dropdown')
 * or a group at the end of the sort menu, shown on phones instead (per_page_mode 'menu').
 *}
{if !empty($m4p_listing.per_page_options) && !empty($listing.current_url) && $listing.pagination.total_items > $m4p_listing.per_page_options[0]}
  {$perPageBase = $listing.current_url|regex_replace:'/([?&])(resultsPerPage|page)=[^&]*&?/':'$1'|regex_replace:'/[?&]$/':''}
  {$perPageJoin = '?'}
  {if $perPageBase|regex_replace:'/^[^?]*$/':'' != ''}{$perPageJoin = '&'}{/if}

  {if $per_page_mode == 'menu'}
    <div class="products__per-page-menu" role="group" aria-labelledby="per_page_menu_title">
      <p class="products__per-page-menu-title" id="per_page_menu_title">{l s='Per page' d='Shop.Theme.Catalog'}</p>
      <div class="products__per-page-menu-options">
        {foreach $m4p_listing.per_page_options as $perPage}
          <a rel="nofollow" role="menuitem" href="{$perPageBase}{$perPageJoin}resultsPerPage={$perPage}" class="dropdown-item products__per-page-chip js-search-link{if $perPage == $m4p_listing.per_page} current{/if}"{if $perPage == $m4p_listing.per_page} aria-current="true"{/if}>{$perPage}</a>
        {/foreach}
      </div>
    </div>
  {else}
    <div class="listing-toolbar__per-page">
      <label class="products__sort-label" for="per_page_button">{l s='Per page' d='Shop.Theme.Catalog'}</label>
      <div class="products__sort-dropdown">
        <button class="products__sort-dropdown-button" type="button" id="per_page_button" data-bs-toggle="dropdown" data-bs-display="static" aria-haspopup="true" aria-expanded="false">
          <span class="products__sort-dropdown-label">{$m4p_listing.per_page}</span>
          {include file='_partials/icon.tpl' icon='chevron-down' icon_size=16 icon_class='products__sort-chev'}
        </button>
        <div class="dropdown-menu" role="menu" aria-labelledby="per_page_button">
          {foreach $m4p_listing.per_page_options as $perPage}
            <a rel="nofollow" role="menuitem" href="{$perPageBase}{$perPageJoin}resultsPerPage={$perPage}" class="dropdown-item js-search-link{if $perPage == $m4p_listing.per_page} current{/if}"{if $perPage == $m4p_listing.per_page} aria-current="true"{/if}>
              {$perPage}
              {include file='_partials/icon.tpl' icon='check' icon_size=16 icon_class='products__sort-check'}
            </a>
          {/foreach}
        </div>
      </div>
    </div>
  {/if}
{/if}
