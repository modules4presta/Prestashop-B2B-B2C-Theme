{**
 * Copyright since 2007 PrestaShop SA and Contributors
 * PrestaShop is an International Registered Trademark & Property of PrestaShop SA
 *
 * NOTICE OF LICENSE
 *
 * This source file is subject to the Academic Free License 3.0 (AFL-3.0)
 * that is bundled with this package in the file LICENSE.md.
 * It is also available through the world-wide-web at this URL:
 * https://opensource.org/licenses/AFL-3.0
 * If you did not receive a copy of the license and are unable to
 * obtain it through the world-wide-web, please send an email
 * to license@prestashop.com so we can send you a copy immediately.
 *
 * @author    PrestaShop SA <contact@prestashop.com>
 * @copyright Since 2007 PrestaShop SA and Contributors
 * @license   https://opensource.org/licenses/AFL-3.0 Academic Free License 3.0 (AFL-3.0)
 *}
{$componentName = 'search-filters'}

{if $displayedFacets|count}
  <div id="search-filters" class="{$componentName}" role="region" aria-label="{l s='Product filters' d='Shop.Theme.Global'}">
    {block name='facets_title'}
      <div class="{$componentName}__header d-none d-md-flex">
        <p class="left-block__title">{l s='Filters' d='Shop.Theme.Actions'}</p>
        {block name='facets_clearall_button'}
          {if $activeFilters|count}
            <button
              type="button"
              data-search-url="{$clear_all_link}"
              class="{$componentName}__clear-all js-search-filters-clear-all"
            >{l s='Clear' d='Shop.Theme.Actions'}</button>
          {/if}
        {/block}
      </div>
    {/block}

    {* Active filters are chips in the listing toolbar (active-filters.tpl). *}
    {* ps_facetedsearch 5 (PrestaShop 9.2) renders the facets before the page variables ($page, $customer, $m4p_shop) are assigned. *}
    {$facetContext = Context::getContext()}
    {$facetPage = $page.page_name|default:$facetContext->controller->php_self|default:''}
    {if isset($m4p_shop.prices)}
      {$facetGuest = !$m4p_shop.prices}
    {elseif Module::isEnabled('m4p_core') && Module::getInstanceByName('m4p_core')}
      {$facetGuest = !M4pCoreShopMode::showsPrices($facetContext)}
    {else}
      {$facetGuest = !$facetContext->customer->isLogged()}
    {/if}
    {$facetDay = $m4p_header.delivery_day_short|default:''}

    <div class="{$componentName}__groups">
      {foreach from=$displayedFacets item="facet" name="facets"}
        {* The category tree covers the category facet on category pages. *}
        {if $facet.type == 'category' && $facetPage == 'category'}{continue}{/if}
        {assign var=_expand_id value=10|mt_rand:100000}

        {if $facet.type == 'availability'}
          {$stockFilter = null}
          {foreach from=$facet.filters item="filter"}
            {if $filter.displayed && ($filter.value == 2 || ($filter.value == 1 && !$stockFilter))}{$stockFilter = $filter}{/if}
          {/foreach}
          {if $stockFilter}
            <div class="{$componentName}__toggle facet-availability" data-type="availability">
              <input
                class="form-check-input"
                id="facet_input_{$_expand_id}_stock"
                data-search-url="{$stockFilter.nextEncodedFacetsURL}"
                type="checkbox"
                {if $stockFilter.active}checked{/if}
              >
              <label class="{$componentName}__toggle-label" for="facet_input_{$_expand_id}_stock">
                {if $facetDay}{l s='Only available on %day%' sprintf=['%day%' => $facetDay] d='Shop.Theme.Catalog'}{else}{$stockFilter.label}{/if}
              </label>
            </div>
          {/if}
          {continue}
        {/if}

        {if $facet.type == 'price' && $facetGuest}
          <p class="{$componentName}__note">{l s='The price filter is available after signing in to a company account.' d='Shop.Theme.Catalog'}</p>
          {continue}
        {/if}

        {$facetShown = 0}
        {foreach from=$facet.filters item="filter"}{if $filter.displayed}{$facetShown = $facetShown + 1}{/if}{/foreach}
        {$facetLimit = 5}
        <details class="{$componentName}__group m4p-disclosure" data-type="{$facet.type}" data-name="{$facet.label}" open>
          <summary class="{$componentName}__summary">
            {if $facet.type == 'category' && $facetPage == 'search'}{l s='Categories in the results' d='Shop.Theme.Catalog'}{else}{$facet.label}{/if}
            {include file='_partials/icon.tpl' icon='chevron-down' icon_size=16 icon_class="{$componentName}__chev"}
          </summary>

          <div id="facet_{$_expand_id}" class="{$componentName}__body"{if $facetShown > $facetLimit} data-facet-limit="{$facetLimit}" data-facet-empty="{l s='No %facet% matches this search.' sprintf=['%facet%' => $facet.label|lower] d='Shop.Theme.Catalog'}"{/if}>
            {if $facetShown > $facetLimit && in_array($facet.widgetType, ['radio', 'checkbox'])}
              <label class="{$componentName}__search">
                {include file='_partials/icon.tpl' icon='search' icon_size=16}
                <input type="search" data-facet-search placeholder="{l s='Search: %facet%' sprintf=['%facet%' => $facet.label|lower] d='Shop.Theme.Catalog'}" aria-label="{l s='Search: %facet%' sprintf=['%facet%' => $facet.label|lower] d='Shop.Theme.Catalog'}">
              </label>
            {/if}
            {if in_array($facet.widgetType, ['radio', 'checkbox'])}
              {block name='facet_item_other'}
                <ul class="{$componentName}__items" data-scroll-panel>
                  {foreach from=$facet.filters key=filter_key item="filter"}
                    {assign var="isColorOrTexture" value=(isset($filter.properties.color) || isset($filter.properties.texture))}

                    {if !$filter.displayed}
                      {continue}
                    {/if}

                    <li>
                      <div class="{$componentName}__item facet-label{if $filter.active} active {/if}">
                        {if $facet.multipleSelectionAllowed}
                          <div class="{$componentName}__form-check{if $isColorOrTexture} {$componentName}__form-check--color{/if} form-check">
                            <input
                              class="form-check-input{if $isColorOrTexture} d-none{/if}"
                              id="facet_input_{$_expand_id}_{$filter_key}"
                              data-search-url="{$filter.nextEncodedFacetsURL}"
                              type="checkbox"
                              {if $filter.active }checked{/if}
                            >

                            <label
                              class="{$componentName}__form-label form-check-label"
                              for="facet_input_{$_expand_id}_{$filter_key}"
                              data-ps-ref="color-label"
                            >
                              {if isset($filter.properties.color)}
                                <span 
                                  class="color color-sm{if $filter.active } active{/if}" 
                                  style="background-color:{$filter.properties.color}"
                                  role="checkbox"
                                  aria-checked="{if $filter.active}true{else}false{/if}"
                                  tabindex="0"
                                  aria-labelledby="facet_label_{$_expand_id}_{$filter_key}"
                                ></span>

                                <span class="{$componentName}__color-label" id="facet_label_{$_expand_id}_{$filter_key}">
                                  {$filter.label}
                                  {if $filter.magnitude and $show_quantities}
                                    <span class="{$componentName}__magnitude">
                                      <span aria-hidden="true">{$filter.magnitude}</span><span class="visually-hidden">{include file='_partials/product-count.tpl' count=$filter.magnitude}</span>
                                    </span>
                                  {/if}
                                </span>
                              {elseif isset($filter.properties.texture)}
                                <span
                                  class="color color-sm{if $filter.active } active{/if}"
                                  style="background-image:url({$filter.properties.texture})"
                                  role="checkbox"
                                  aria-checked="{if $filter.active}true{else}false{/if}"
                                  tabindex="0"
                                  aria-labelledby="facet_label_{$_expand_id}_{$filter_key}"
                                ></span>

                                <span class="{$componentName}__color-label" id="facet_label_{$_expand_id}_{$filter_key}">
                                  {$filter.label}
                                  {if $filter.magnitude and $show_quantities}
                                    <span class="{$componentName}__magnitude">
                                      <span aria-hidden="true">{$filter.magnitude}</span><span class="visually-hidden">{include file='_partials/product-count.tpl' count=$filter.magnitude}</span>
                                    </span>
                                  {/if}
                                </span>
                              {else}
                                <a
                                  href="{$filter.nextEncodedFacetsURL}"
                                  class="{$componentName}__link search-link js-search-link"
                                  rel="nofollow"
                                  tabindex="-1"
                                >
                                  {$filter.label}
                                  {if $filter.magnitude and $show_quantities}
                                    <span class="{$componentName}__magnitude">
                                      <span aria-hidden="true">{$filter.magnitude}</span><span class="visually-hidden">{include file='_partials/product-count.tpl' count=$filter.magnitude}</span>
                                    </span>
                                  {/if}
                                </a>
                              {/if}
                            </label>
                          </div>
                        {else}
                          <div class="{$componentName}__form-check form-check">
                            <input
                              class="form-check-input"
                              id="facet_input_{$_expand_id}_{$filter_key}"
                              data-search-url="{$filter.nextEncodedFacetsURL}"
                              type="radio"
                              name="filter {$facet.label}"
                              {if $filter.active }checked{/if}
                            >

                            <label class="{$componentName}__form-label form-check-label" for="facet_input_{$_expand_id}_{$filter_key}">
                              <a
                                href="{$filter.nextEncodedFacetsURL}"
                                class="{$componentName}__link search-link js-search-link"
                                rel="nofollow"
                                tabindex="-1"
                              >
                                {$filter.label}
                                {if $filter.magnitude and $show_quantities}
                                  <span class="{$componentName}__magnitude">
                                    <span aria-hidden="true">{$filter.magnitude}</span><span class="visually-hidden">{include file='_partials/product-count.tpl' count=$filter.magnitude}</span>
                                  </span>
                                {/if}
                              </a>
                            </label>
                          </div>
                        {/if}
                      </div>
                    </li>
                  {/foreach}
                </ul>
              {/block}
            {elseif $facet.widgetType == 'dropdown'}
              {block name='facet_item_dropdown'}
                <ul class="accordion-body">
                  <li>
                    <div class="{$componentName}__item facet-dropdown dropdown">
                      <button class="{$componentName}__dropdown-toggle btn btn-outline-tertiary dropdown-toggle" type="button" data-bs-toggle="dropdown" aria-expanded="false">
                        {assign var="active_found" value=false}

                        {foreach from=$facet.filters item="filter"}
                          {if $filter.active}
                            {$filter.label}
                            {if $filter.magnitude and $show_quantities}
                              <span class="{$componentName}__magnitude">
                                <span aria-hidden="true">{$filter.magnitude}</span><span class="visually-hidden">{include file='_partials/product-count.tpl' count=$filter.magnitude}</span>
                              </span>
                            {/if}
                            {$active_found = true}
                          {/if}
                        {/foreach}

                        {if !$active_found}
                          {l s='(No option selected)' d='Shop.Theme.Global'}
                        {/if}
                      </button>

                      <div class="{$componentName}__dropdown-menu dropdown-menu dropdown-menu-start">
                        {foreach from=$facet.filters item="filter"}
                          {if !$filter.active}
                            <a
                              rel="nofollow"
                              href="{$filter.nextEncodedFacetsURL}"
                              class="dropdown-item select-list js-search-link"
                            >
                              {$filter.label}
                              {if $filter.magnitude and $show_quantities}
                                <span class="{$componentName}__magnitude">
                                  <span aria-hidden="true">{$filter.magnitude}</span><span class="visually-hidden">{include file='_partials/product-count.tpl' count=$filter.magnitude}</span>
                                </span>
                              {/if}
                            </a>
                          {/if}
                        {/foreach}
                      </div>
                    </div>
                  </li>
                </ul>
              {/block}
            {elseif $facet.widgetType == 'slider'}
              {block name='facet_item_slider'}
                {foreach from=$facet.filters item="filter"}
                  <div class="{$componentName}__slider-container accordion-body js-faceted-filter-slider">
                    <div
                      class="{$componentName}__slider js-faceted-slider-container"
                      data-slider-min="{$facet.properties.min}"
                      data-slider-max="{$facet.properties.max}"
                      data-slider-id="{$_expand_id}"
                      data-slider-values="{$filter.value|@json_encode}"
                      data-slider-unit="{$facet.properties.unit}"
                      {if isset($facet.properties.specifications.currencyCode) && $facet.properties.specifications.currencyCode != ''}
                        data-slider-currency="{$facet.properties.specifications.currencyCode}"
                      {/if}
                      data-slider-label="{$facet.label}"
                      data-slider-specifications="{$facet.properties.specifications|@json_encode}"
                      data-slider-encoded-url="{$filter.nextEncodedFacetsURL}"
                      data-slider-direction="{$language.is_rtl}"
                    ></div>

                    <div class="{$componentName}__slider-values js-faceted-values"></div>

                    <div class="{$componentName}__price-inputs">
                      <span class="{$componentName}__price-field">
                        <input
                          type="number"
                          step="any"
                          inputmode="decimal"
                          class="{$componentName}__price-input js-faceted-price-min"
                          aria-label="{l s='Minimum price' d='Shop.Theme.Global'}"
                        >
                        <span class="{$componentName}__price-unit" aria-hidden="true">{$facet.properties.unit}</span>
                      </span>
                      <span class="{$componentName}__price-field">
                        <input
                          type="number"
                          step="any"
                          inputmode="decimal"
                          class="{$componentName}__price-input js-faceted-price-max"
                          aria-label="{l s='Maximum price' d='Shop.Theme.Global'}"
                        >
                        <span class="{$componentName}__price-unit" aria-hidden="true">{$facet.properties.unit}</span>
                      </span>
                    </div>

                    <input
                      type="hidden"
                      class="form-range-start js-faceted-slider js-faceted-slider-start"
                      id="slider-range_{$_expand_id}-start"
                    >
                    <input
                      type="hidden"
                      class="form-range-start js-faceted-slider js-faceted-slider-end"
                      id="slider-range_{$_expand_id}-end"
                    >
                  </div>
                {/foreach}
              {/block}
            {/if}
            {if $facetShown > $facetLimit && in_array($facet.widgetType, ['radio', 'checkbox'])}
              <button type="button" class="{$componentName}__more" data-facet-more>{l s='Show all (%count%)' sprintf=['%count%' => $facetShown] d='Shop.Theme.Catalog'}</button>
              <button type="button" class="{$componentName}__more {$componentName}__less" data-facet-less>{l s='Show less' d='Shop.Theme.Catalog'}</button>
            {/if}
          </div>
        </details>
      {/foreach}
    </div>
  </div>
{/if}
