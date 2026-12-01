{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *
 * Active filters as chips in the listing toolbar, with "Clear" for all of them.
 *}
{$componentName = 'active-filters'}

<div id="js-active-search-filters" class="{$componentName}">
  {if $activeFilters|count}
    <ul class="{$componentName}__list">
      {foreach from=$activeFilters item="filter"}
        {block name='active_filters_item'}
          <li class="{$componentName}__item">
            <span class="{$componentName}__chip">
              {$filter.label}
              <a
                class="{$componentName}__remove js-search-link"
                href="{$filter.nextEncodedFacetsURL}"
                rel="nofollow"
                aria-label="{l s='Remove %1$s filter: %2$s' d='Shop.Theme.Catalog' sprintf=[$filter.facetLabel|lower, $filter.label]}"
                title="{l s='Remove %1$s filter: %2$s' d='Shop.Theme.Catalog' sprintf=[$filter.facetLabel|lower, $filter.label]}"
              >
                {include file='_partials/icon.tpl' icon='x' icon_size=16}
              </a>
            </span>
          </li>
        {/block}
      {/foreach}
      {if !empty($clear_all_link)}
        <li class="{$componentName}__item">
          <button type="button" data-search-url="{$clear_all_link}" class="{$componentName}__clear js-search-filters-clear-all">{l s='Clear' d='Shop.Theme.Actions'}</button>
        </li>
      {/if}
    </ul>
  {/if}
</div>
