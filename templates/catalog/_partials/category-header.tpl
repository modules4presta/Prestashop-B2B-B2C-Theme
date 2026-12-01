{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *
 * Category header: the cover photo (when m4p_core finds it wide enough) behind the title, count and
 * description, and the subcategory tiles (the ones m4p_core picks) overlapping its lower edge; without a photo a
 * plain header.
 *}
<div id="js-product-list-header">
  {if $listing.pagination.items_shown_from == 1}
    {$catView = $m4p_category|default:[]}
    {$catHero = $catView.hero|default:''}
    <div class="category-head{if $catHero} category-head--photo{/if}">
      {if $catHero}
        {$catImg = $catView.hero_image|default:[]}
        {if $catImg}
          {* The photo covers a box at least 300 px tall, so on phones it is drawn wider than the screen. *}
          <img class="category-head__img" src="{$catImg.src|escape:'html':'UTF-8'}" srcset="{$catImg.srcset|escape:'html':'UTF-8'}"
               sizes="(min-width: 1360px) 1320px, max(100vw, {(300 * $catImg.width / $catImg.height)|string_format:'%d'}px)"
               width="{$catImg.width|intval}" height="{$catImg.height|intval}" alt="" fetchpriority="high">
        {else}
          <img class="category-head__img" src="{$catHero}" alt="" fetchpriority="high">
        {/if}
      {/if}
      <div class="category-head__text">
        <h1 class="category-head__title">{$category.name}</h1>
        {if $listing.pagination.total_items > 0}
          <p class="category-head__count">{include file='_partials/product-count.tpl' count=$listing.pagination.total_items}</p>
        {/if}
        {if !empty($category.description)}
          <div class="category-head__lead">{$category.description nofilter}</div>
        {/if}
      </div>
    </div>

    {if isset($subcategories) && !empty($catView.tiles)}
      {include file='catalog/_partials/subcategories.tpl' subcategories=$subcategories catView=$catView photo=(bool) $catHero}
    {/if}
  {/if}
</div>
