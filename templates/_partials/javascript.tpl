{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *}
{* fetchpriority="low": the deferred JS bundles must not compete with
   LCP-critical fonts/hero image for bandwidth on slow (mobile) connections.

   delay=true (bottom position only): scripts are not loaded until the first
   user interaction — delay-load.js swaps data-delay-src into real scripts and
   re-dispatches DOMContentLoaded/load. Checkout and order pages are excluded
   so payment module JS always runs immediately. *}
{$delayJs = isset($delay) && $delay && !in_array($page.page_name, ['checkout', 'order-confirmation'])}
{foreach $javascript.external as $js}
  {if $delayJs}
    <script data-delay-src="{$js.uri}"></script>
  {else}
    {* defer is added here, so strip the module's own one instead of emitting it twice *}
    {$jsAttr = (' '|cat:($js.attribute|default:'')|cat:' ')|replace:' defer ':' '}
    <script type="text/javascript" src="{$js.uri}" {$jsAttr|trim} defer fetchpriority="low"></script>
  {/if}
{/foreach}
{if $delayJs}
  <script src="{$urls.theme_assets}js/delay-load.js?v={filemtime(_PS_THEME_DIR_|cat:'assets/js/delay-load.js')}" defer></script>
{/if}

{foreach $javascript.inline as $js}
  <script type="text/javascript">
    {$js.content nofilter}
  </script>
{/foreach}

{if isset($vars) && $vars|@count}
  <script type="text/javascript">
    {foreach from=$vars key=var_name item=var_value}
    var {$var_name} = {$var_value|json_encode nofilter};
    {/foreach}
  </script>
{/if}


