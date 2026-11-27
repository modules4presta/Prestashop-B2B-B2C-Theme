{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *}
{extends file=$layout}

{block name='head' append}
  <meta property="og:type" content="product">
  <meta content="{$product.url}">

  {if $product.cover}
    <meta property="og:image" content="{$product.cover.large.url}">
  {/if}

  {if $product.show_price}
    <meta property="product:pretax_price:amount" content="{$product.price_tax_exc}">
    <meta property="product:pretax_price:currency" content="{$currency.iso_code}">
    <meta property="product:price:amount" content="{$product.price_amount}">
    <meta property="product:price:currency" content="{$currency.iso_code}">
  {/if}
  {if isset($product.weight) && ($product.weight != 0)}
  <meta property="product:weight:value" content="{$product.weight}">
  <meta property="product:weight:units" content="{$product.weight_unit}">
  {/if}
{/block}

{block name='head_microdata_special'}
  {include file='_partials/microdata/product-jsonld.tpl'}
{/block}

{block name='content'}
  {* FIRST PART - PHOTO, NAME, PRICES, ADD TO CART*}
  <div class="product__container product-container js-product-container" data-ps-ref="product-container">
    <div class="product__left">
      {block name='product_cover_thumbnails'}
        {include file='catalog/_partials/product-cover-thumbnails.tpl'}
      {/block}
    </div>

    {$pdp = $m4p_product|default:[]}
    <div class="product__right" data-ps-ref="product-right" tabindex="-1">
      <div class="product__head">
        {block name='product_manufacturer'}
          {if !empty($product_manufacturer->name) && !empty($product_manufacturer->url)}
            <a class="product__manufacturer" href="{$product_manufacturer->url}" aria-label="{l s='Product brand: %brand_name%' sprintf=['%brand_name%' => $product_manufacturer->name] d='Shop.Theme.Catalog'}">{$product_manufacturer->name}</a>
          {/if}
        {/block}

        {block name='product_header'}
          <h1 class="product__name">{block name='page_title'}{$product.name}{/block}</h1>
        {/block}

        {if !empty($product.reference_to_display) || !empty($pdp.origin)}
          <p class="product__meta">
            {if !empty($product.reference_to_display)}<span class="product__reference">{$product.reference_to_display}</span>{/if}
            {if !empty($pdp.origin)}<span class="product__origin">{include file='_partials/icon.tpl' icon='map-pin' icon_size=14}{$pdp.origin}</span>{/if}
          </p>
        {/if}

      </div>

      {if !empty($pdp.facts)}
        <ul class="product__facts">
          {foreach from=$pdp.facts item=fact}
            <li>
              {include file='_partials/icon.tpl' icon=$fact.icon icon_size=22}
              <span><small>{$fact.label}</small><b>{$fact.value}</b></span>
            </li>
          {/foreach}
        </ul>
      {/if}

      <div class="product__buy">
        {block name='product_prices'}
          {include file='catalog/_partials/product-prices.tpl' pdp=$pdp}
        {/block}

        {block name='product_description_short'}
        {/block}

        {block name='product_customization'}
          {if $product.is_customizable && count($product.customizations.fields)}
            {include file='catalog/_partials/product-customization.tpl' customizations=$product.customizations}
          {/if}
        {/block}

        <div class="product__actions js-product-actions">
          {block name='product_buy'}
            <form action="{$urls.pages.cart}" method="post" id="add-to-cart-or-refresh">
              <input type="hidden" name="token" value="{$static_token}">
              <input type="hidden" name="id_product" value="{$product.id}" id="product_page_product_id">
              <input type="hidden" name="id_customization" value="{$product.id_customization}" id="product_customization_id" class="js-product-customization-id">
              {* without the script the form posts on its own: "add" makes the cart controller add the product *}
              <input type="hidden" name="add" value="1">

              {block name='product_variants'}
                {include file='catalog/_partials/product-variants.tpl'}
              {/block}

              {block name='product_pack'}
                {include file='catalog/_partials/product-pack.tpl'}
              {/block}

              {block name='product_discounts'}
                {include file='catalog/_partials/product-discounts.tpl' pdp=$pdp}
              {/block}

              {block name='product_add_to_cart'}
                {include file='catalog/_partials/product-add-to-cart.tpl' pdp=$pdp}
              {/block}

              {block name='product_additional_info'}
                {include file='catalog/_partials/product-additional-info.tpl'}
              {/block}

              {hook h='displayReassurance'}

              {block name='product_out_of_stock'}
                {hook h='actionProductOutOfStock' product=$product}
              {/block}

              {block name='product_refresh'}{/block}
            </form>
          {/block}
        </div>

        {if !$configuration.is_catalog}
          <div class="product__extra">
            <div class="product__hidden-actions">
              {hook h='displayProductActions' product=$product}
            </div>
            <button class="product__extra-link js-wishlist-action" type="button">
              {include file='_partials/icon.tpl' icon='list' icon_size=16}{l s='Add to a shopping list' d='Shop.Theme.Actions'}
            </button>
            {if !empty($m4p_header.delivery_day) && !empty($m4p_header.cutoff) && ($product.quantity > 0 || $product.allow_oosp)}
              <p class="product__delivery">
                {include file='_partials/icon.tpl' icon='truck' icon_size=16}
                <span>{l s='Delivery' d='Shop.Theme.Catalog'} <b>{$m4p_header.delivery_day_short}</b> {l s='for orders by %time%' sprintf=['%time%' => $m4p_header.cutoff] d='Shop.Theme.Catalog'}</span>
              </p>
            {/if}
          </div>
        {/if}
      </div>

      {block name='product_help_box'}
        {hook h='displayProductHelpBox'}
      {/block}
    </div>

    {* Content sections: one card each, under the gallery on desktop (grid row 2), after the buy column on phones. *}
    <div class="product__sections js-product-sections">
      {block name='product_description'}
        {if $product.description}
          {capture name='product_desc'}<div class="product__description rich-text">{$product.description nofilter}</div>{/capture}
          {include file='catalog/_partials/product-section.tpl' sec_id='description' sec_title={l s='Opis' d='Shop.Theme.Catalog'} sec_open=true sec_body=$smarty.capture.product_desc}
        {/if}
      {/block}

      {$pdpComposition = $m4p_product.composition|default:[]}
      {if !empty($pdpComposition.ingredients.value) || !empty($pdpComposition.allergens.items) || !empty($pdpComposition.free_from.value)}
        {capture name='product_composition'}{include file='catalog/_partials/product-composition.tpl' composition=$pdpComposition}{/capture}
        {include file='catalog/_partials/product-section.tpl' sec_id='composition' sec_title={l s='Composition and allergens' d='Shop.Theme.Catalog'} sec_open=empty($product.description) sec_body=$smarty.capture.product_composition}
      {/if}

      {if !empty($m4p_product.nutrition.rows)}
        {capture name='product_nutrition'}{include file='catalog/_partials/product-nutrition.tpl' nutrition=$m4p_product.nutrition}{/capture}
        {include file='catalog/_partials/product-section.tpl' sec_id='nutrition' sec_title={l s='Nutrition facts' d='Shop.Theme.Catalog'} sec_open=false sec_body=$smarty.capture.product_nutrition}
      {/if}

      {capture name='product_specs'}{block name='product_details'}{include file='catalog/_partials/product-details.tpl'}{/block}{/capture}
      {if $smarty.capture.product_specs|strpos:'details__item ' !== false}
        {include file='catalog/_partials/product-section.tpl' sec_id='specs' sec_title={l s='Logistics' d='Shop.Theme.Catalog'} sec_open=false sec_body=$smarty.capture.product_specs}
      {/if}

      {foreach from=$product.extraContent item=extra key=extraKey}
        {include file='catalog/_partials/product-section.tpl' sec_id="extra-{$extraKey}" sec_title=$extra.title sec_open=false sec_body=$extra.content sec_attr=$extra.attr}
      {/foreach}

      {block name='product_attachments'}
        {if $product.attachments}
          {capture name='product_files'}
            <ul class="product__files">
              {foreach from=$product.attachments item=attachment}
                <li>
                  {$fileKb = max(1, ceil($attachment.file_size / 1024))}
                  <a class="product__file" href="{url entity='attachment' params=['id_attachment' => $attachment.id_attachment]}" download>
                    {include file='_partials/icon.tpl' icon='file-text' icon_size=22 icon_class='product__file-icon'}
                    <span class="product__file-name">{$attachment.name}<small>{$attachment.file_name|pathinfo:4|upper}, {if $fileKb < 1024}{$fileKb} KB{else}{($fileKb / 1024)|string_format:'%.1f'|replace:'.':','} MB{/if}</small></span>
                    {include file='_partials/icon.tpl' icon='download' icon_size=16}
                  </a>
                </li>
              {/foreach}
            </ul>
          {/capture}
          {include file='catalog/_partials/product-section.tpl' sec_id='files' sec_title={l s='Pliki do pobrania' d='Shop.Theme.Catalog'} sec_open=false sec_body=$smarty.capture.product_files}
        {/if}
      {/block}

      {capture name='product_reviews'}{block name='product_comments'}{hook h='displayFooterProduct' product=$product category=$category mod='productcomments'}{/block}{/capture}
      {if $smarty.capture.product_reviews|trim}
        {capture name='product_reviews_title'}{l s='Opinie' d='Shop.Theme.Catalog'}{if !empty($product.productComments.nbComments)} <small class="product-sec__count">({$product.productComments.nbComments})</small>{/if}{/capture}
        {include file='catalog/_partials/product-section.tpl' sec_id='reviews' sec_title=$smarty.capture.product_reviews_title sec_open=false sec_body=$smarty.capture.product_reviews}
      {/if}
    </div>
  </div>
  {* END OF FIRST PART *}

  {block name='product_accessories'}
    {if $accessories}
      {include file='catalog/_partials/product-accessories.tpl'}
    {/if}
  {/block}

  {block name='product_footer'}
    {* One "Matching products" section: each source module renders one tab panel; a source without products has no tab. *}
    {capture name='tab_cross'}{hook h='displayFooterProduct' product=$product category=$category mod='ps_crossselling'}{/capture}
    {capture name='tab_category'}{hook h='displayFooterProduct' product=$product category=$category mod='ps_categoryproducts'}{/capture}
    {capture name='tab_viewed'}{hook h='displayFooterProduct' product=$product category=$category mod='ps_viewedproduct'}{/capture}
    {$matchTabs = []}
    {if $smarty.capture.tab_cross|trim}{$matchTabs[] = ['id' => 'cross', 'label' => {l s='Frequently bought together' d='Shop.Theme.Catalog'}, 'html' => $smarty.capture.tab_cross]}{/if}
    {if $smarty.capture.tab_category|trim}{$matchTabs[] = ['id' => 'category', 'label' => {l s='From this category' d='Shop.Theme.Catalog'}, 'html' => $smarty.capture.tab_category]}{/if}
    {if $smarty.capture.tab_viewed|trim}{$matchTabs[] = ['id' => 'viewed', 'label' => {l s='Recently viewed' d='Shop.Theme.Catalog'}, 'html' => $smarty.capture.tab_viewed]}{/if}
    {if $matchTabs}
      <section class="product-tabs" aria-label="{l s='Matching products' d='Shop.Theme.Catalog'}" data-rail-scope>
        {foreach from=$matchTabs item=tab name=matchTabs}
          <input class="product-tabs__input" type="radio" name="product-tabs" id="pdp-tab-{$tab.id}"{if $smarty.foreach.matchTabs.first} checked{/if}>
        {/foreach}
        <div class="product-tabs__head">
          <div class="product-tabs__tabs">
            {foreach from=$matchTabs item=tab}
              <label class="product-tabs__tab" for="pdp-tab-{$tab.id}">{$tab.label}</label>
            {/foreach}
            <span class="rail-tabs__ind" aria-hidden="true"></span>
          </div>
          {include file='components/rail-controls.tpl'}
        </div>
        {foreach from=$matchTabs item=tab}{$tab.html nofilter}{/foreach}
      </section>
    {/if}

    {hook h='displayFooterProduct' product=$product category=$category excl='productcomments,ps_crossselling,ps_categoryproducts,ps_viewedproduct'}
  {/block}

  {block name='page_footer_container'}
    {block name='page_footer'}
    {/block}
  {/block}
{/block}
