{$themeDir = _PS_THEME_DIR_}
{$preloadFilePath = "`$themeDir`assets/preload.html"}
{$assetsUrl = $urls.theme_assets}

{if file_exists($preloadFilePath)}
  {capture name="preloadBlock"}{include file=$preloadFilePath}{/capture}
  {$smarty.capture.preloadBlock|replace:'href="../':"href=\"$assetsUrl" nofilter}
{/if}

{if $page.page_name == 'product'}
  {* The first mosaic tile (catalog/_partials/product-cover-thumbnails.tpl): keep imagesrcset and imagesizes in sync. *}
  {$lcpImage = $product.default_image|default:$product.cover}
  {if isset($lcpImage.bySize.product_main.sources.webp)}
    <link rel="preload" as="image" type="image/webp" imagesrcset="{$lcpImage.bySize.default_xl.sources.webp} 400w, {$lcpImage.bySize.product_main.sources.webp} 720w, {$lcpImage.bySize.product_main_2x.sources.webp} 1440w" imagesizes="(min-width: 1320px) 740px, (min-width: 992px) 56vw, 86vw" fetchpriority="high">
  {/if}
{/if}
