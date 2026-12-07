{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *}
<label class="products__sort-label" for="sort_dropdown_button">{l s='Sort' d='Shop.Theme.Catalog'}</label>

<div class="products__sort-dropdown">
  <button
    class="products__sort-dropdown-button"
    type="button"
    id="sort_dropdown_button"
    rel="nofollow"
    data-bs-toggle="dropdown"
    data-bs-display="static"
    aria-haspopup="true"
    aria-expanded="false">
    <span class="products__sort-dropdown-label">{if $listing.sort_selected}{$listing.sort_selected}{else}{l s='Choose' d='Shop.Theme.Actions'}{/if}</span>
    {include file='_partials/icon.tpl' icon='chevron-down' icon_size=16 icon_class='products__sort-chev'}
  </button>

  <div class="dropdown-menu" role="menu" aria-labelledby="sort_dropdown_button">
    {foreach from=$listing.sort_orders item=sort_order}
      <a
        rel="nofollow"
        href="{$sort_order.url}"
        aria-label="{l s='Sort products by: %sort_order%' sprintf=['%sort_order%' => $sort_order.label] d='Shop.Theme.Global'}"
        role="menuitem"
        {if $sort_order.current}aria-current="true"{/if}
        class="dropdown-item {['current' => $sort_order.current, 'js-search-link' => true]|classnames}"
      >
        {$sort_order.label}
        {include file='_partials/icon.tpl' icon='check' icon_size=16 icon_class='products__sort-check'}
      </a>
    {/foreach}
    {include file='catalog/_partials/per-page.tpl' per_page_mode='menu'}
  </div>
</div>
