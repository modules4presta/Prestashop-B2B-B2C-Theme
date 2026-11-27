{**
 * 2007-2017 PrestaShop
 *
 * NOTICE OF LICENSE
 *
 * This source file is subject to the Open Software License (OSL 3.0)
 * that is bundled with this package in the file LICENSE.txt.
 * It is also available through the world-wide-web at this URL:
 * http://opensource.org/licenses/osl-3.0.php
 * If you did not receive a copy of the license and are unable to
 * obtain it through the world-wide-web, please send an email
 * to license@prestashop.com so we can send you a copy immediately.
 *
 * DISCLAIMER
 *
 * Do not edit or add to this file if you wish to upgrade PrestaShop to newer
 * versions in the future. If you wish to customize PrestaShop for your
 * needs please refer to http://www.prestashop.com for more information.
 *
 * @author    PrestaShop SA <contact@prestashop.com>
 * @copyright 2007-2017 PrestaShop SA
 * @license   http://opensource.org/licenses/osl-3.0.php Open Software License (OSL 3.0)
 * International Registered Trademark & Property of PrestaShop SA
 *}
{extends file='page.tpl'}

{block name='content'}
  {$hd = $m4p_header|default:[]}
  {* Empty cart of the consumer view: the empty state across the page and featured products, without tools and summary *}
  {$cartBare = !$cart.products && $m4p_shop.b2c|default:false}
  <section id="main" class="m4p-cart{if $cartBare} m4p-cart--bare{/if}">

    <header class="m4p-cart__head">
      <h1 class="page-title-section">{l s='Shopping Cart' d='Shop.Theme.Checkout'}</h1>
      {if $cart.products}
        {$cartLines = $cart.products|count}
        <p class="m4p-cart__count">
          {if $cartLines == 1}
            {l s='1 item' d='Shop.Theme.Checkout'}
          {elseif $cartLines % 10 >= 2 && $cartLines % 10 <= 4 && ($cartLines % 100 < 12 || $cartLines % 100 > 14)}
            {l s='%count% items (2-4)' sprintf=['%count%' => $cartLines] d='Shop.Theme.Checkout'}
          {else}
            {l s='%count% items' sprintf=['%count%' => $cartLines] d='Shop.Theme.Checkout'}
          {/if}
        </p>
      {/if}
    </header>

    <div class="m4p-cart__grid">
      <div class="m4p-cart__main">

        {if !$cartBare}
        <div class="m4p-cart-tools" data-m4p-cart-tools
             data-suggest-url="{url entity='module' name='m4p_searchsuggest' controller='suggest'}"
             data-import-url="{url entity='module' name='m4p_addtocartfromfile' controller='import'}"
             data-msg-added="{l s='Added to the cart: %name%' d='Shop.Theme.Checkout'}"
             data-msg-missing="{l s='No product with this reference or EAN.' d='Shop.Theme.Checkout'}"
             data-msg-error="{l s='The product could not be added. Try again.' d='Shop.Theme.Checkout'}">
          <div class="m4p-cart-add">
            <label class="m4p-cart-add__field">
              {include file='_partials/icon.tpl' icon='plus' icon_size=18}
              <span class="visually-hidden">{l s='Add a product' d='Shop.Theme.Checkout'}</span>
              <input type="search" role="combobox" aria-expanded="false" aria-controls="m4p-cart-add-list" aria-autocomplete="list"
                     autocomplete="off" enterkeyhint="go" data-m4p-cart-add
                     placeholder="{l s='Add a product: name, reference or EAN' d='Shop.Theme.Checkout'}">
            </label>
            <ul class="m4p-cart-add__list" id="m4p-cart-add-list" role="listbox" aria-label="{l s='Products' d='Shop.Theme.Checkout'}" hidden></ul>
            <p class="m4p-cart-add__msg" role="status" aria-live="polite" data-m4p-cart-add-msg></p>
          </div>
          <div class="m4p-cart-tools__links">
            <button type="button" class="m4p-cart-tools__link" data-m4p-paste-open data-delay-replay>
              {include file='_partials/icon.tpl' icon='file-text' icon_size=18}{l s='Paste a list' d='Shop.Theme.Checkout'}
            </button>
            {block name='hook_cart_import'}
              {hook h='displayShoppingCartFooter' mod='m4p_addtocartfromfile'}
            {/block}
          </div>
        </div>
        {/if}

        {if $cart.products && !empty($hd.cutoff)}
          <p class="m4p-cart-delivery">
            {include file='_partials/icon.tpl' icon='truck' icon_size=20}
            {if $customer.is_logged && !empty($hd.delivery_day)}
              <span>
                {l s='Delivery' d='Shop.Theme.Global'} <strong>{$hd.delivery_day|escape:'html':'UTF-8'}</strong> – {l s='orders until %cutoff%,' sprintf=['%cutoff%' => $hd.cutoff|escape:'html':'UTF-8'] d='Shop.Theme.Global'}
                <span class="hd-timer" data-m4p-deadline="{$hd.deadline|intval}" data-m4p-now="{$smarty.now|intval}"
                  data-m4p-left-hm="{l s='[1]%hours% h %minutes% min[/1] left' d='Shop.Theme.Global'}"
                  data-m4p-left-m="{l s='[1]%minutes% min[/1] left' d='Shop.Theme.Global'}">{if $hd.hours_left > 0}{l s='[1]%hours% h %minutes% min[/1] left' sprintf=['%hours%' => $hd.hours_left|intval, '%minutes%' => $hd.minutes_left|intval, '[1]' => '<b class="m4p-countdown__time">', '[/1]' => '</b>'] d='Shop.Theme.Global'}{else}{l s='[1]%minutes% min[/1] left' sprintf=['%minutes%' => $hd.minutes_left|intval, '[1]' => '<b class="m4p-countdown__time">', '[/1]' => '</b>'] d='Shop.Theme.Global'}{/if}</span>
              </span>
            {else}
              <span>{$hd.strip_guest|escape:'html':'UTF-8'}</span>
            {/if}
          </p>
        {/if}

        <div class="cart-container">
          {block name='cart_overview'}
            {include file='checkout/_partials/cart-detailed.tpl' cart=$cart}
          {/block}
        </div>

        {if $cart.products && $customer.is_logged}
          <div class="m4p-cart-after" data-m4p-cart-lists
               data-action-url="{url entity='module' name='blockwishlist' controller='action'}"
               data-lists-url="{url entity='module' name='blockwishlist' controller='lists'}"
               data-list-name="{l s='Cart %date%' sprintf=['%date%' => $smarty.now|date_format:'%d.%m.%Y'] d='Shop.Theme.Checkout'}"
               data-msg-saved="{l s='Saved as the list „%name%”.' d='Shop.Theme.Checkout'}"
               data-msg-open="{l s='See the list' d='Shop.Theme.Checkout'}"
               data-msg-error="{l s='The list could not be saved. Try again.' d='Shop.Theme.Checkout'}">
            <button type="button" class="m4p-cart-tools__link" data-m4p-cart-save>
              {include file='_partials/icon.tpl' icon='heart' icon_size=18}{l s='Save the cart as a list' d='Shop.Theme.Checkout'}
            </button>
            <p class="m4p-cart-after__msg" role="status" aria-live="polite" data-m4p-cart-lists-msg></p>
          </div>
        {/if}

        {block name='hook_shopping_cart'}
          {hook h='displayShoppingCart'}
        {/block}

      </div>

      {if !$cartBare}
      <aside class="m4p-cart__side" aria-label="{l s='Order summary' d='Shop.Theme.Checkout'}">
        {block name='cart_summary'}
          <div class="card cart-summary m4p-cart-sum">
            <p class="m4p-cart-sum__title">{l s='Order summary' d='Shop.Theme.Checkout'}</p>

            {block name='cart_totals'}
              {include file='checkout/_partials/cart-detailed-totals.tpl' cart=$cart}
            {/block}

            {block name='cart_actions'}
              {include file='checkout/_partials/cart-detailed-actions.tpl' cart=$cart}
            {/block}
          </div>
        {/block}

        {block name='hook_reassurance'}
          {hook h='displayReassurance'}
        {/block}
      </aside>
      {/if}
    </div>

    {if $cartBare}{widget name='ps_featuredproducts'}{/if}

    {hook h='displayShoppingCartFooter' mod='ps_crossselling'}
    {hook h='displayCrossSellingShoppingCart'}

    <dialog class="m4p-paste m4p-modal" id="m4p-paste" aria-labelledby="m4p-paste-title" data-m4p-paste>
      <form method="dialog" class="m4p-paste__box" data-m4p-paste-form>
        <div class="m4p-paste__head">
          <h2 class="m4p-paste__title" id="m4p-paste-title">{l s='Paste a list' d='Shop.Theme.Checkout'}</h2>
          <button type="button" class="m4p-paste__close" data-m4p-paste-close aria-label="{l s='Close' d='Shop.Theme.Global'}" title="{l s='Close' d='Shop.Theme.Global'}">
            {include file='_partials/icon.tpl' icon='x' icon_size=20}
          </button>
        </div>
        <p class="m4p-paste__hint">{l s='One product per row: reference or EAN and the quantity. Columns copied from a spreadsheet go into the first field and fill the rows.' d='Shop.Theme.Checkout'}</p>
        <table class="m4p-paste__grid">
          <thead>
            <tr>
              <th scope="col">{l s='Reference or EAN' d='Shop.Theme.Checkout'}</th>
              <th scope="col">{l s='Product' d='Shop.Theme.Catalog'}</th>
              <th scope="col">{l s='Quantity' d='Shop.Theme.Catalog'}</th>
              <th scope="col"><span class="visually-hidden">{l s='Delete' d='Shop.Theme.Actions'}</span></th>
            </tr>
          </thead>
          <tbody data-m4p-paste-rows></tbody>
        </table>
        <template data-m4p-paste-row>
          <tr>
            <td><input type="text" class="form-control" autocomplete="off" spellcheck="false" data-m4p-paste-ref
                       aria-label="{l s='Reference or EAN' d='Shop.Theme.Checkout'}" placeholder="{l s='reference or EAN' d='Shop.Theme.Checkout'}"></td>
            <td class="m4p-paste__name" data-m4p-paste-name></td>
            <td>
              <div class="quantity-button__group input-group">
                <button type="button" class="btn btn-square-icon" data-m4p-paste-step="-1" aria-label="{l s='Decrease the quantity' d='Shop.Theme.Checkout'}">
                  {include file='_partials/icon.tpl' icon='minus' icon_size=18}
                </button>
                <input type="text" class="form-control" value="1" inputmode="numeric" pattern="[0-9]*" data-m4p-paste-qty
                       aria-label="{l s='Quantity' d='Shop.Theme.Catalog'}">
                <button type="button" class="btn btn-square-icon" data-m4p-paste-step="1" aria-label="{l s='Increase the quantity' d='Shop.Theme.Checkout'}">
                  {include file='_partials/icon.tpl' icon='plus' icon_size=18}
                </button>
              </div>
            </td>
            <td><button type="button" class="m4p-paste__rm" data-m4p-paste-rm aria-label="{l s='Delete row' d='Shop.Theme.Checkout'}" title="{l s='Delete row' d='Shop.Theme.Checkout'}">
              {include file='_partials/icon.tpl' icon='x' icon_size=16}
            </button></td>
          </tr>
        </template>
        <p class="m4p-paste__msg" role="status" aria-live="polite" data-m4p-paste-msg
           data-added="{l s='Added to the cart: %count%' d='Shop.Theme.Checkout'}"
           data-failed="{l s='Not added: %rows%' d='Shop.Theme.Checkout'}"
           data-empty="{l s='Enter at least one reference or EAN.' d='Shop.Theme.Checkout'}"></p>
        <div class="m4p-paste__foot">
          <button type="button" class="m4p-cart-tools__link" data-m4p-paste-add>
            {include file='_partials/icon.tpl' icon='plus' icon_size=16}{l s='Add a row' d='Shop.Theme.Checkout'}
          </button>
          <button type="button" class="btn btn-primary" data-m4p-paste-submit>{l s='Add to cart' d='Shop.Theme.Actions'}</button>
        </div>
      </form>
    </dialog>

  </section>
{/block}
