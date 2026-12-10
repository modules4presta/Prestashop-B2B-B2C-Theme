{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *}
{* ps_onepagecheckout 0.6+ swaps checkout/checkout for this file; the theme frame and the order summary card stay ours *}
{extends file='checkout/checkout.tpl'}

{block name='content'}
  <section id="main">
    <header class="m4p-co-head">
      <nav class="m4p-co-head__bc" aria-label="{l s='Breadcrumb' d='Shop.Theme.Global'}">
        <a href="{$urls.pages.cart}?action=show">{l s='Cart' d='Shop.Theme.Checkout'}</a> / <span aria-current="page">{l s='Order' d='Shop.Theme.Checkout'}</span>
      </nav>
      <h1 class="page-title-section">{l s='Order' d='Shop.Theme.Checkout'}</h1>
    </header>
    <div class="m4p-opc">
      <div class="m4p-opc__main">
        {capture name='opcExpressCheckout'}{hook h='displayExpressCheckout'}{/capture}
        {if trim($smarty.capture.opcExpressCheckout)}
          <div class="opc-express-checkout">
            <div class="opc-express-checkout__buttons">{$smarty.capture.opcExpressCheckout nofilter}</div>
            <div class="opc-express-checkout__separator" aria-hidden="true">
              <span class="opc-express-checkout__separator-label">{l s='or' d='Modules.Onepagecheckout.Shop'}</span>
            </div>
          </div>
        {/if}
        {block name='checkout_process'}
          {render file='checkout/checkout-process.tpl' ui=$checkout_process}
        {/block}
      </div>
      <div class="m4p-opc__aside cart-grid-right opc-ordsum">
        {block name='cart_summary'}
          {include file='checkout/_partials/cart-summary.tpl' cart=$cart}
        {/block}
        {hook h='displayReassurance'}
      </div>
    </div>
  </section>
  {include file='checkout/_partials/modal-terms.tpl'}
{/block}
