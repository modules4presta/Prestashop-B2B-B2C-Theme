{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *
 * Featured row of the home page (layout/product-rails.css). The text tile from m4p_core (Home page: Featured) opens
 * the row on computers and stands above it on phones.
 *}
{$fTile = $m4p_featured_tile|default:[]}
<section class="product-section container{if $fTile} product-section--tile{/if}" aria-labelledby="featured-products-title" data-rail-scope>
  <div class="product-section__head">
    <h2 class="product-section__title" id="featured-products-title">{l s='Featured' d='Shop.Theme.Catalog'}</h2>
    <a class="product-section__all" href="{$allProductsLink}">
      {l s='View all' d='Shop.Theme.Catalog'}
      {include file='_partials/icon.tpl' icon='arrow-right' icon_size=16}
    </a>
    {include file='components/rail-controls.tpl'}
  </div>
  {if $fTile}
    <div class="product-section__body">
      <div class="product-tile">
        <div class="product-tile__text">
          {if $fTile.kicker}<p class="product-tile__kicker">{$fTile.kicker|escape:'html':'UTF-8'}</p>{/if}
          {if $fTile.title}<p class="product-tile__title">{$fTile.title|escape:'html':'UTF-8'}</p>{/if}
          {if $fTile.text}<p class="product-tile__desc">{$fTile.text|escape:'html':'UTF-8'|nl2br nofilter}</p>{/if}
        </div>
        {if $fTile.link_text}
          <a class="product-tile__link" href="{$fTile.link_url|default:$allProductsLink|escape:'html':'UTF-8'}">
            {$fTile.link_text|escape:'html':'UTF-8'}
            {include file='_partials/icon.tpl' icon='arrow-right' icon_size=16}
          </a>
        {/if}
      </div>
      {include file='catalog/_partials/product-rail.tpl' products=$products rail_label={l s='Featured' d='Shop.Theme.Catalog'}}
    </div>
  {else}
    {include file='catalog/_partials/product-rail.tpl' products=$products rail_label={l s='Featured' d='Shop.Theme.Catalog'}}
  {/if}
</section>
