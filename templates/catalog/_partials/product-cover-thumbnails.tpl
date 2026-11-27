{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *}

{* Mosaic: the cover across the column, the next photos two in a row, the fifth tile opens the rest (desktop);
   phones swipe through every photo with a counter. A tile opens the zoom modal on its photo (custom.js). *}
<div class="product__images js-images-container">
  {if $product.images|@count > 0}
    {$galleryTotal = $product.images|@count}
    {$galleryCover = $product.default_image|default:$product.cover}
    {$galleryOrder = []}
    {foreach from=$product.images item=image key=key}{if $image.id_image == $galleryCover.id_image}{$galleryOrder[] = $key}{/if}{/foreach}
    {foreach from=$product.images item=image key=key}{if $image.id_image != $galleryCover.id_image}{$galleryOrder[] = $key}{/if}{/foreach}
    <div class="product__mosaic js-product-mosaic" data-total="{$galleryTotal}">
      {include file='catalog/_partials/product-flags.tpl' flags_promo_label=true}
      {foreach from=$galleryOrder item=key name=mosaic}
        {$image = $product.images[$key]}
        {$tileIndex = $smarty.foreach.mosaic.index}
        {$isFirst = $smarty.foreach.mosaic.first}
        <figure class="product__tile{if $tileIndex >= 5} product__tile--extra{/if}">
          <button
            class="product__tile-open"
            type="button"
            data-bs-toggle="modal"
            data-bs-target="#product-modal"
            data-m4p-slide="{$key}"
            {if $tileIndex == 4 && $galleryTotal > 5}
              aria-label="{l s='Show all photos (%count%)' sprintf=['%count%' => $galleryTotal] d='Shop.Theme.Catalog'}"
            {else}
              aria-label="{l s='Open photo %number% of %count%' sprintf=['%number%' => $tileIndex + 1, '%count%' => $galleryTotal] d='Shop.Theme.Catalog'}"
            {/if}
          >
            <picture>
              {if $isFirst}
                {if isset($image.bySize.product_main.sources.webp)}
                  <source srcset="{$image.bySize.default_xl.sources.webp} 400w, {$image.bySize.product_main.sources.webp} 720w, {$image.bySize.product_main_2x.sources.webp} 1440w" sizes="(min-width: 1320px) 740px, (min-width: 992px) 56vw, 86vw" type="image/webp">
                {/if}
                <img
                  srcset="{$image.bySize.default_xl.url} 400w, {$image.bySize.product_main.url} 720w, {$image.bySize.product_main_2x.url} 1440w"
                  sizes="(min-width: 1320px) 740px, (min-width: 992px) 56vw, 86vw"
                  src="{$image.bySize.product_main.url}"
                  width="{$image.bySize.product_main.width}"
                  height="{$image.bySize.product_main.height}"
                  fetchpriority="high"
                  alt="{$image.legend}"
                >
              {else}
                {if isset($image.bySize.product_main.sources.webp)}
                  <source srcset="{$image.bySize.default_xl.sources.webp} 400w, {$image.bySize.product_main.sources.webp} 720w" sizes="(min-width: 1320px) 365px, (min-width: 992px) 28vw, 86vw" type="image/webp">
                {/if}
                <img
                  srcset="{$image.bySize.default_xl.url} 400w, {$image.bySize.product_main.url} 720w"
                  sizes="(min-width: 1320px) 365px, (min-width: 992px) 28vw, 86vw"
                  src="{$image.bySize.default_xl.url}"
                  width="{$image.bySize.product_main.width}"
                  height="{$image.bySize.product_main.height}"
                  loading="lazy"
                  alt="{$image.legend}"
                >
              {/if}
            </picture>
            {if $tileIndex == 4 && $galleryTotal > 5}
              {$moreCount = $galleryTotal - 5}
              <span class="product__tile-more" aria-hidden="true">
                {if $moreCount == 1}{l s='+%count% photo' sprintf=['%count%' => $moreCount] d='Shop.Theme.Catalog'}
                {elseif $moreCount % 10 >= 2 && $moreCount % 10 <= 4 && ($moreCount % 100 < 12 || $moreCount % 100 > 14)}{l s='+%count% photos (2 to 4)' sprintf=['%count%' => $moreCount] d='Shop.Theme.Catalog'}
                {else}{l s='+%count% photos' sprintf=['%count%' => $moreCount] d='Shop.Theme.Catalog'}{/if}
              </span>
            {/if}
          </button>
        </figure>
      {/foreach}
    </div>
    {if $galleryTotal > 1}
      <span class="product__mosaic-count js-mosaic-count" aria-hidden="true">1 / {$galleryTotal}</span>
    {/if}
    {hook h='displayAfterProductThumbs' product=$product}
  {else}
    <div class="product__no-image">
      {include file='catalog/_partials/product-flags.tpl'}

      <picture>
        {if isset($urls.no_picture_image.bySize.default_xl.sources.avif)}
          <source 
            srcset="
              {$urls.no_picture_image.bySize.default_xl.sources.avif} 400w,
              {$urls.no_picture_image.bySize.product_main.sources.avif} 720w"
            sizes="(min-width: 992px) 50vw, (min-width: 360px) 33vw, 100vw"
            type="image/avif"
          >
        {/if}

        {if isset($urls.no_picture_image.bySize.default_xl.sources.webp)}
          <source 
            srcset="
              {$urls.no_picture_image.bySize.default_xl.sources.webp} 400w,
              {$urls.no_picture_image.bySize.product_main.sources.webp} 720w"
            sizes="(min-width: 992px) 50vw, (min-width: 360px) 33vw, 100vw"
            type="image/webp"
          >
        {/if}

        <img
          class="img-fluid"
          srcset="
            {$urls.no_picture_image.bySize.default_xl.url} 400w,
            {$urls.no_picture_image.bySize.product_main.url} 720w"
          sizes="(min-width: 992px) 50vw, (min-width: 360px) 33vw, 100vw"
          width="{$urls.no_picture_image.bySize.product_main.width}"
          height="{$urls.no_picture_image.bySize.product_main.height}"
          src="{$urls.no_picture_image.bySize.default_xl.url}" 
          loading="lazy"
          alt="{l s='No image available' d='Shop.Theme.Catalog'}"
          title="{l s='No image available' d='Shop.Theme.Catalog'}"
        >
      </picture>
    </div>
  {/if}

  {block name='product_images_modal'}
    {include file='catalog/_partials/product-images-modal.tpl'}
  {/block}
</div>
