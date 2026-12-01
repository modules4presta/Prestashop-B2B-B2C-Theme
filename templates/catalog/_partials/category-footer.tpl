{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *
 * Category text and questions, on the first page of the list without filters only.
 *}
<div id="js-product-list-footer">
  {$footerFiltered = ($listing.rendered_active_filters|default:'')|regex_replace:'/^.*active-filters__chip.*$/s':'1' == '1'}
  {if $listing.pagination.items_shown_from == 1 && !$footerFiltered}
    {capture assign='categoryFaq'}{hook h='displayM4pCategoryFaq' id_category=$category.id}{/capture}
    {if !empty($category.additional_description) || $categoryFaq|trim}
      <section class="category-seo" aria-label="{l s='About the category' d='Shop.Theme.Catalog'}">
        <div class="category-seo__inner container">
          {if !empty($category.additional_description)}
            <div class="category-seo__text rich-text">{$category.additional_description nofilter}</div>
          {/if}
          {$categoryFaq nofilter}
        </div>
      </section>
    {/if}
  {/if}
</div>
