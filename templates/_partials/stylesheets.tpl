{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *}
{* Inlined before the async bundle, so the bundle overrides it once loaded. *}
<style>
  {file_get_contents(_PS_THEME_DIR_|cat:'assets/css/custom/tokens.css') nofilter}
  {file_get_contents(_PS_THEME_DIR_|cat:'assets/css/critical-root.css') nofilter}
  body {
    margin: 0;
    font-family: var(--font-body);
    font-size: var(--fs-16);
    line-height: var(--lh-relaxed);
    color: var(--text);
    background-color: var(--bg);
  }
  h1, h2, h3, h4, h5, h6, .h1, .h2, .h3, .h4, .h5, .h6 {
    font-family: var(--font-display);
  }

  {if $page.page_name == 'index'}
    {file_get_contents(_PS_THEME_DIR_|cat:'assets/css/critical-home.css') nofilter}
  {elseif $page.page_name == 'product'}
    {file_get_contents(_PS_THEME_DIR_|cat:'assets/css/critical-product.css') nofilter}
  {elseif $page.page_name == 'category' || $page.page_name == 'prices-drop' || $page.page_name == 'new-products' || $page.page_name == 'best-sales' || $page.page_name == 'search'}
    {file_get_contents(_PS_THEME_DIR_|cat:'assets/css/critical-category.css') nofilter}
  {else}
    {file_get_contents(_PS_THEME_DIR_|cat:'assets/css/critical-home.css') nofilter}
  {/if}
</style>

{* Pages with a generated critical stylesheet (tools/critical-css) get the rest after the first paint:
   assets/js/load-css.js inserts the links parked in the noscript in place, and without JS the noscript
   applies them. Requested earlier, they would hold the connections the LCP image needs. Cart, checkout,
   login and every page of a logged-in customer keep blocking stylesheets: they have no critical file, so
   an async load would paint them unstyled first. The rest loads them async. *}
{$blockingPages = ['authentication', 'registration', 'my-account', 'password', 'cart', 'checkout']}
{$criticalPages = ['index', 'product', 'category', 'prices-drop', 'new-products', 'best-sales', 'search']}
{if in_array($page.page_name, $criticalPages)}
  <noscript id="m4p-deferred-css">
    {foreach $stylesheets.external as $stylesheet}
      <link rel="stylesheet" href="{$stylesheet.uri}" type="text/css" media="{$stylesheet.media}">
    {/foreach}
  </noscript>
{else}
  {foreach $stylesheets.external as $stylesheet}
    {if $customer.is_logged || in_array($page.page_name, $blockingPages)}
      <link rel="stylesheet" href="{$stylesheet.uri}" type="text/css" media="{$stylesheet.media}">
    {else}
      <link rel="preload" href="{$stylesheet.uri}" as="style" onload="this.onload=null;this.rel='stylesheet'">
      <noscript><link rel="stylesheet" href="{$stylesheet.uri}" type="text/css" media="{$stylesheet.media}"></noscript>
    {/if}
  {/foreach}
{/if}

{foreach $stylesheets.inline as $stylesheet}
  <style>
    {$stylesheet.content}
  </style>
{/foreach}
