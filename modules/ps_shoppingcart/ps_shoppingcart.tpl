{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *
 * The header cart button and the mini cart. ps_shoppingcart.js swaps the whole .blockcart
 * after every updateCart, so the button and the popover always come back from the server.
 * The outer element stays: the module's script looks for .blockcart inside the refreshed markup.
 *}
{$mc = $m4p_header.cart|default:null}
{$mcLogged = (bool) $mc}
<div id="_desktop_ps_shoppingcart" class="hd-cartw">
<div class="hd-pop hd-cart blockcart cart-preview" data-refresh-url="{$refresh_url}">
  <button class="hd-tool hd-cartb" type="button" aria-expanded="false" aria-controls="m4p-cartp" aria-haspopup="dialog" aria-label="{l s='Cart' d='Shop.Theme.Checkout'}">
    {include file='_partials/icon.tpl' icon='shopping-cart' icon_size=22}
    {if $mcLogged && $cart.products_count > 0}<span class="hd-cnt">{$cart.products|count}</span>{/if}
    <span class="hd-lbl">
      {if $mcLogged && $cart.products_count > 0}
        <span class="hd-sr">{l s='Cart' d='Shop.Theme.Checkout'}</span>
        <small class="hd-ctot">{$mc.total|escape:'html':'UTF-8'}{if !$mc.gross}<span class="hd-nt"> {l s='net' d='Shop.Theme.Global'}</span>{/if}</small>
      {else}
        <span>{l s='Cart' d='Shop.Theme.Checkout'}</span>
      {/if}
    </span>
  </button>

  <div class="hd-pp hd-mc" id="m4p-cartp" role="dialog" aria-label="{l s='Cart' d='Shop.Theme.Checkout'}" hidden>
    <button class="hd-pp-x" type="button" aria-label="{l s='Close' d='Shop.Theme.Global'}" title="{l s='Close' d='Shop.Theme.Global'}">
      {include file='_partials/icon.tpl' icon='x' icon_size=18}
    </button>
    <p class="hd-pp-t">{l s='Cart' d='Shop.Theme.Checkout'}</p>

    {if !$mcLogged || $cart.products_count <= 0}
      {include file='checkout/_partials/cart-empty-state.tpl' empty_tag='p' empty_class='m4p-empty--compact'}
    {else}
      <ul class="hd-mc-l" data-scroll-panel>
        {foreach from=$cart.products item=product}
          {$key = ($product.id_product|intval)|cat:'-'|cat:($product.id_product_attribute|intval)|cat:'-'|cat:($product.id_customization|intval)}
          {$line = $mc.lines[$key]|default:[]}
          <li class="hd-mc-r" data-key="{$key}">
            <span class="hd-mc-i">
              {if $product.default_image}
                <img src="{$product.default_image.bySize.cart_default.url}" alt="" width="52" height="52" loading="lazy">
              {else}
                <span class="hd-noimg" aria-hidden="true">{$product.name|truncate:1:''|escape:'html':'UTF-8'}</span>
              {/if}
            </span>
            <a class="hd-mc-n" id="hd-mc-n-{$key}" href="{$product.url}">
              {$product.name|escape:'html':'UTF-8'}
              {if $product.reference || $line.pack|default:''}
                <small>{$product.reference|escape:'html':'UTF-8'}{if $product.reference && $line.pack|default:''} | {/if}{$line.pack|default:''|escape:'html':'UTF-8'}</small>
              {/if}
            </a>
            <button type="button" class="hd-mc-x" data-mc-remove aria-label="{l s='Delete' d='Shop.Theme.Actions'}" aria-describedby="hd-mc-n-{$key}" title="{l s='Delete' d='Shop.Theme.Actions'}">{include file='_partials/icon.tpl' icon='x' icon_size=16}</button>
            <div class="hd-qty" data-update-url="{$product.update_quantity_url}" data-remove-url="{$product.remove_from_cart_url}" data-qty="{$product.quantity|intval}"
              data-id-product="{$product.id_product|intval}" data-id-product-attribute="{$product.id_product_attribute|intval}" data-id-customization="{$product.id_customization|intval}">
              <button type="button" data-step="-1" aria-label="{l s='Less' d='Shop.Theme.Global'}" title="{l s='Less' d='Shop.Theme.Global'}">{include file='_partials/icon.tpl' icon='minus' icon_size=18}</button>
              <input type="text" inputmode="numeric" value="{$product.quantity|intval}" aria-label="{l s='Quantity: %product%' sprintf=['%product%' => $product.name|escape:'html':'UTF-8'] d='Shop.Theme.Global'}">
              <button type="button" data-step="1" aria-label="{l s='More' d='Shop.Theme.Global'}" title="{l s='More' d='Shop.Theme.Global'}">{include file='_partials/icon.tpl' icon='plus' icon_size=18}</button>
            </div>
            <span class="hd-mc-p">{$line.total|default:$product.total|escape:'html':'UTF-8'}</span>
          </li>
        {/foreach}
      </ul>
      <div class="hd-mc-s">
        <div class="hd-mc-t"><span>{if $mc.gross}{l s='Total' d='Shop.Theme.Checkout'}{else}{l s='Total net' d='Shop.Theme.Global'}{/if}</span><b>{$mc.total|escape:'html':'UTF-8'}</b></div>
        {if $mc.minimum}
          <div class="hd-bar{if !$mc.missing} is-ok{/if}" style="--hd-progress: {$mc.progress|intval}%"><i></i></div>
          <p class="hd-mc-m">
            {if $mc.missing}
              {l s='%amount% missing to the minimum order of %minimum%' sprintf=['%amount%' => '<b>'|cat:($mc.missing|escape:'html':'UTF-8')|cat:'</b>', '%minimum%' => $mc.minimum|escape:'html':'UTF-8'] d='Shop.Theme.Global'}
            {else}
              {l s='Minimum order of %minimum% reached' sprintf=['%minimum%' => $mc.minimum|escape:'html':'UTF-8'] d='Shop.Theme.Global'}
            {/if}
          </p>
        {/if}
        <p class="hd-mc-d">
          {include file='_partials/icon.tpl' icon='truck' icon_size=18}
          <span>{l s='Delivery %day% when ordered by %cutoff%' sprintf=['%day%' => '<b>'|cat:($m4p_header.delivery_day_short|escape:'html':'UTF-8')|cat:'</b>', '%cutoff%' => $m4p_header.cutoff|escape:'html':'UTF-8'] d='Shop.Theme.Global'}</span>
        </p>
        <div class="hd-mc-b">
          <a class="hd-btn hd-btn--ghost" href="{$cart_url}" rel="nofollow">{l s='Go to cart' d='Shop.Theme.Global'}</a>
          <a class="hd-btn" href="{$urls.pages.order}" rel="nofollow">{l s='Order' d='Shop.Theme.Global'}</a>
        </div>
      </div>
    {/if}
  </div>
</div>
</div>
