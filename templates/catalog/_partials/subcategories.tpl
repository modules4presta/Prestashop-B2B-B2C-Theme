{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *
 * Subcategory tiles: icon (thumbnail or square cover), name and number of products, for the subcategories
 * m4p_core picks ($catView.tiles: the most products first).
 *
 * @param array $subcategories
 * @param array $catView m4p_core category data (tiles, icons, counts)
 * @param bool $photo the header has a photo, so the tiles overlap its lower edge
 *}
{$tileById = []}
{foreach from=$subcategories item=subcat}
  {$tileById[$subcat.id_category|default:$subcat.id|intval] = $subcat}
{/foreach}
{if !empty($catView.tiles)}
  <nav class="subcat-tiles{if !empty($photo)} subcat-tiles--over{/if}" aria-label="{l s='Subcategories' d='Shop.Theme.Catalog'}">
    <ul class="subcat-tiles__list">
      {foreach from=$catView.tiles item=subId}
        {if !isset($tileById[$subId])}{continue}{/if}
        {$subcat = $tileById[$subId]}
        {$subIcon = $catView.icons[$subId]|default:''}
        <li>
          <a class="subcat-tiles__tile" href="{$subcat.url}">
            {if $subIcon}
              <picture class="subcat-tiles__pic">
                {if !empty($catView.icons_webp[$subId])}<source srcset="{$catView.icons_webp[$subId]}" type="image/webp">{/if}
                <img class="subcat-tiles__img" src="{$subIcon}" alt="" width="64" height="64" loading="lazy">
              </picture>
            {/if}
            <span class="subcat-tiles__text">
              <b class="subcat-tiles__name">{$subcat.name|escape:'html':'UTF-8'}</b>
              {if isset($catView.counts[$subId])}
                <small class="subcat-tiles__count">{include file='_partials/product-count.tpl' count=$catView.counts[$subId]}</small>
              {/if}
            </span>
          </a>
        </li>
      {/foreach}
    </ul>
  </nav>
{/if}
