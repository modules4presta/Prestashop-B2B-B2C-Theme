{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *}
{block name='head_charset'}
  <meta charset="utf-8">
{/block}

{* Before any preload: media queries of preloads are matched against the viewport known at that point. *}
{block name='head_viewport'}
  <meta name="viewport" content="width=device-width, initial-scale=1">
{/block}

{block name='head_ie_compatibility'}
  <meta http-equiv="x-ua-compatible" content="ie=edge">
{/block}

{block name='head_seo'}
  {block name='head_preload'}
    {include file='_partials/preload.tpl'}
  {/block}

  <title>{block name='head_seo_title'}{$page.meta.title}{/block}</title>

  {block name='hook_after_title_tag'}
    {hook h='displayAfterTitleTag'}
  {/block}

  <meta name="description" content="{block name='head_seo_description'}{if $page.meta.description}{$page.meta.description}{else}{l s='%title% - see the best offer in our online shop. We provide top quality and fast delivery.' sprintf=['%title%' => $page.meta.title] d='Shop.Theme.Global'}{/if}{/block}">

  {if $page.meta.robots !== 'index'}
    <meta name="robots" content="{$page.meta.robots}">
  {/if}

  {if $page.canonical}
    <link rel="canonical" href="{$page.canonical}">
  {/if}

  {block name='head_hreflang'}
    {foreach from=$urls.alternative_langs item=pageUrl key=code}
      <link rel="alternate" href="{$pageUrl}" hreflang="{$code}">
    {/foreach}
  {/block}

  {block name='head_microdata'}
    {include file='_partials/microdata/head-jsonld.tpl'}
  {/block}

  {block name='head_microdata_special'}{/block}

  {block name='head_pagination_seo'}
    {include file='_partials/pagination-seo.tpl'}
  {/block}

  {block name='head_open_graph'}
    <meta property="og:title" content="{$page.meta.title}">
    <meta property="og:description" content="{$page.meta.description}">
    <meta property="og:url" content="{$urls.current_url}">
    <meta property="og:site_name" content="{$shop.name}">
    {if !isset($product) && $page.page_name != 'product'}<meta property="og:type" content="website">{/if}
  {/block}
{/block}

{block name='head_icons'}
  <link rel="icon" type="image/vnd.microsoft.icon" href="{$shop.favicon}?{$shop.favicon_update_time}">
  <link rel="shortcut icon" type="image/x-icon" href="{$shop.favicon}?{$shop.favicon_update_time}">
{/block}

{block name='stylesheets'}
  {* Preload the variable fonts (each covers ALL weights via the wght axis) so the
     swap repaint happens early — the home LCP element is TEXT, so LCP ≈ font
     arrival. latin + latin-ext (Polish diacritics live in latin-ext). *}
  {foreach ['onest-var-latin','onest-var-latin-ext','sora-var-latin','sora-var-latin-ext'] as $f}
    <link rel="preload" href="{$urls.theme_assets}fonts/vendor/{$f}.woff2" as="font" type="font/woff2" crossorigin>
  {/foreach}

  <style>
    {assign var="fontsCss" value=file_get_contents(_PS_THEME_DIR_|cat:'assets/css/custom/vendor/google-fonts.css')}
    {assign var="theme_fonts" value=$urls.theme_assets|cat:'fonts/'}
    {$fontsCss|replace:'../../../fonts/':$theme_fonts nofilter}
  </style>

  {include file='_partials/stylesheets.tpl' stylesheets=$stylesheets}
{/block}

{block name='javascript_head'}
  <script src="{$urls.theme_assets}js/load-css.js?v={filemtime(_PS_THEME_DIR_|cat:'assets/js/load-css.js')}" defer></script>
  <script src="{$urls.theme_assets}js/header-height.js?v={filemtime(_PS_THEME_DIR_|cat:'assets/js/header-height.js')}" defer></script>
  <script src="{$urls.theme_assets}js/header.js?v={filemtime(_PS_THEME_DIR_|cat:'assets/js/header.js')}" defer></script>
  <script src="{$urls.theme_assets}js/product-rail.js?v={filemtime(_PS_THEME_DIR_|cat:'assets/js/product-rail.js')}" defer></script>
  <script src="{$urls.theme_assets}js/toast.js?v={filemtime(_PS_THEME_DIR_|cat:'assets/js/toast.js')}" defer></script>
  {if $page.page_name == 'module-psgdpr-gdpr' && isset($psgdpr_front_controller)}
    <script src="{$urls.theme_assets}js/psgdpr-vars.js?v={filemtime(_PS_THEME_DIR_|cat:'assets/js/psgdpr-vars.js')}" data-front-controller="{$psgdpr_front_controller|escape:'html':'UTF-8'}" data-id-customer="{$psgdpr_id_customer|intval}" defer></script>
  {/if}
  {if $page.page_name == 'module-blockwishlist-lists'}
    <script src="{$urls.theme_assets}js/wishlist-account.js?v={filemtime(_PS_THEME_DIR_|cat:'assets/js/wishlist-account.js')}" defer></script>
  {/if}
  {include file='_partials/javascript.tpl' javascript=$javascript.head vars=$js_custom_vars}
{/block}

{block name='hook_header'}
  {$HOOK_HEADER nofilter}
{/block}

{block name='hook_extra'}{/block}
