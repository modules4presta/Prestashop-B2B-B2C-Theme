{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *
 * Listing pagination: the range shown, the pages and (on product lists) the number per page.
 *}
{$componentName = 'pagination'}

<nav class="{$componentName}__container" aria-label="{l s='Products pagination' d='Shop.Theme.Catalog'}">
  <p class="{$componentName}__number">
    {block name='pagination_summary'}
      {capture assign='paginationTotal'}{include file='_partials/product-count.tpl' count=$pagination.total_items}{/capture}
      {l s='%from%–%to% of %total%' d='Shop.Theme.Catalog' sprintf=['%from%' => $pagination.items_shown_from, '%to%' => $pagination.items_shown_to, '%total%' => $paginationTotal|trim]}
    {/block}
  </p>

  <div class="{$componentName}__nav">
    {block name='pagination_page_list'}
      {if $pagination.should_be_displayed}
        <ul class="{$componentName}">
          {foreach from=$pagination.pages item="page" name="paginationLoop"}
            {if $page@iteration === 1}
              <li class="page-item">
                <button data-ps-data="{$page.url}"
                  class="page-link previous {['disabled' => !$page.clickable, 'js-pager-link' => $page.clickable]|classnames}"
                  {if !$page.clickable}aria-disabled="true" disabled{/if}
                  aria-label="{l s='Go to previous page' d='Shop.Theme.Actions'}"
                  title="{l s='Go to previous page' d='Shop.Theme.Actions'}"
                >
                  {include file='_partials/icon.tpl' icon='chevron-left' icon_size=16}
                </button>
              </li>

              {if $page.type === 'previous'}
                {continue}
              {/if}
            {/if}

            {if $page.type === 'spacer'}
              <li class="page-item disabled">
                <span class="page-link" aria-hidden="true">&hellip;</span>
              </li>
            {elseif $page.type != "prev" && $page.type != "next"}
              <li class="page-item{if $page.current} active{/if}">
                <button data-ps-data="{$page.url}"
                  class="page-link {['js-pager-link' => $page.clickable]|classnames}"
                  {if !$page.clickable}aria-disabled="true"{/if}
                  {if $page.current}aria-current="page"{/if}
                  aria-label="{l s='Go to page %page%' sprintf=['%page%' => $page.page] d='Shop.Theme.Actions'}"
                >
                  {$page.page}
                </button>
              </li>
            {/if}

            {if $smarty.foreach.paginationLoop.last}
              <li class="page-item">
                <button data-ps-data="{$page.url}"
                  class="page-link next {['disabled' => !$page.clickable, 'js-pager-link' => $page.clickable]|classnames}"
                  {if !$page.clickable}aria-disabled="true" disabled{/if}
                  aria-label="{l s='Go to next page' d='Shop.Theme.Actions'}"
                  title="{l s='Go to next page' d='Shop.Theme.Actions'}"
                >
                  {include file='_partials/icon.tpl' icon='chevron-right' icon_size=16}
                </button>
              </li>
            {/if}
          {/foreach}
        </ul>
      {/if}
    {/block}
  </div>

  {if !empty($m4p_listing.per_page_options) && !empty($listing.current_url)}
    {$perPageBase = $listing.current_url|regex_replace:'/([?&])(resultsPerPage|page)=[^&]*&?/':'$1'|regex_replace:'/[?&]$/':''}
    {$perPageJoin = '?'}
    {if $perPageBase|regex_replace:'/^[^?]*$/':'' != ''}{$perPageJoin = '&'}{/if}
    <div class="{$componentName}__per-page">
      <label class="{$componentName}__per-page-label" for="per_page_button">{l s='Per page' d='Shop.Theme.Catalog'}</label>
      <div class="products__sort-dropdown {$componentName}__per-page-dd dropup">
        <button class="products__sort-dropdown-button" type="button" id="per_page_button" data-bs-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
          <span class="products__sort-dropdown-label">{$m4p_listing.per_page}</span>
          {include file='_partials/icon.tpl' icon='chevron-down' icon_size=16 icon_class='products__sort-chev'}
        </button>
        <div class="dropdown-menu dropdown-menu-end" role="menu" aria-labelledby="per_page_button">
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
</nav>
