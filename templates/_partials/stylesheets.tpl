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

  {$blogPages = ['module-m4p_blog-post', 'module-m4p_blog-list', 'module-m4p_blog-author']}
  {if $page.page_name == 'index'}
    {file_get_contents(_PS_THEME_DIR_|cat:'assets/css/critical-home.css') nofilter}
  {elseif in_array($page.page_name, $blogPages) && !$customer.is_logged}
    {file_get_contents(_PS_THEME_DIR_|cat:'assets/css/critical-blog.css') nofilter}
  {elseif $page.page_name == 'module-m4p_blog-category' && !$customer.is_logged}
    {* A blog category gets the listing stylesheets of the shop (its controller is a "category"), so its own file. *}
    {file_get_contents(_PS_THEME_DIR_|cat:'assets/css/critical-blog-category.css') nofilter}
  {elseif $page.page_name == 'cart' && !$customer.is_logged}
    {file_get_contents(_PS_THEME_DIR_|cat:'assets/css/critical-cart.css') nofilter}
  {elseif $page.page_name == 'product'}
    {file_get_contents(_PS_THEME_DIR_|cat:'assets/css/critical-product.css') nofilter}
  {elseif $page.page_name == 'search'}
    {* Search results load a stylesheet bundle of their own. *}
    {file_get_contents(_PS_THEME_DIR_|cat:'assets/css/critical-search.css') nofilter}
  {elseif $page.page_name == 'category' || $page.page_name == 'prices-drop' || $page.page_name == 'new-products' || $page.page_name == 'best-sales'}
    {file_get_contents(_PS_THEME_DIR_|cat:'assets/css/critical-category.css') nofilter}
  {else}
    {file_get_contents(_PS_THEME_DIR_|cat:'assets/css/critical-home.css') nofilter}
  {/if}
  {* The page files are built with the row menu; the bar style of m4p_megamenu brings its own rules. *}
  {if Configuration::get('M4P_MEGAMENU_MODE') == 'menu' && Configuration::get('M4P_MEGAMENU_STYLE') != 'row'}
    {file_get_contents(_PS_THEME_DIR_|cat:'assets/css/critical-menu-bar.css') nofilter}
  {/if}
</style>

{* Pages with a generated critical stylesheet (tools/critical-css) get the rest after the first paint:
   assets/js/load-css.js inserts the links parked in the noscript in place, and without JS the noscript
   applies them. Requested earlier, they would hold the connections the LCP image needs. The cart and the blog have
   critical files for a visitor only (a customer gets another stylesheet bundle). Checkout, login and every other page of a logged-in
   customer keep blocking stylesheets: they have no critical file, so an async load would paint them unstyled
   first. The rest loads them async. *}
{$blockingPages = ['authentication', 'registration', 'my-account', 'password', 'cart', 'checkout']}
{$criticalPages = ['index', 'product', 'category', 'prices-drop', 'new-products', 'best-sales', 'search']}
{$visitorCriticalPages = ['cart', 'module-m4p_blog-post', 'module-m4p_blog-list', 'module-m4p_blog-category', 'module-m4p_blog-author']}
{if in_array($page.page_name, $criticalPages) || (in_array($page.page_name, $visitorCriticalPages) && !$customer.is_logged)}
  {* Has to run before the first paint, so it is inlined like the critical CSS (source: assets/js/css-wait.js). *}
  <script>{file_get_contents(_PS_THEME_DIR_|cat:'assets/js/css-wait.js') nofilter}</script>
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
