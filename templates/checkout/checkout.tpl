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

{* Checkout frame: the demo strip stays, the shop header and footer give way to a slim bar and a legal line *}
{block name='header'}
  {hook h='displayBanner'}
  {$coHd = $m4p_header|default:[]}
  <div class="m4p-co-hd">
    <div class="container m4p-co-hd__row">
      {$coMark = (isset($m4p_logo_mark) && $m4p_logo_mark) ? $m4p_logo_mark : ''}
      <a class="m4p-co-hd__logo{if $coMark} m4p-co-hd__logo--mark{/if}" href="{$urls.pages.index}">
        <img class="m4p-co-hd__logo-d" src="{$shop.logo_details.src}" alt="{$shop.name|escape:'html':'UTF-8'}" width="{$shop.logo_details.width}" height="{$shop.logo_details.height}">
        {if $coMark}<img class="m4p-co-hd__logo-m" src="{$coMark|escape:'html':'UTF-8'}" alt="{$shop.name|escape:'html':'UTF-8'}" width="{$m4p_logo_mark_size.width|default:40|intval}" height="{$m4p_logo_mark_size.height|default:34|intval}">{/if}
      </a>
      <a class="m4p-co-hd__back" href="{$urls.pages.cart}?action=show" aria-label="{l s='Back to the cart' d='Shop.Theme.Checkout'}">
        {include file='_partials/icon.tpl' icon='chevron-left' icon_size=16}<span>{l s='Back to the cart' d='Shop.Theme.Checkout'}</span>
      </a>
      <span class="m4p-co-hd__safe">
        {include file='_partials/icon.tpl' icon='lock' icon_size=16}<span>{l s='Secure order' d='Shop.Theme.Checkout'}</span>
      </span>
      {if !empty($coHd.phone)}
        <a class="m4p-co-hd__tel" href="tel:{$coHd.phone_href|escape:'html':'UTF-8'}" aria-label="{l s='Call %phone%' sprintf=['%phone%' => $coHd.phone] d='Shop.Theme.Global'}">
          {include file='_partials/icon.tpl' icon='phone' icon_size=16}<span>{$coHd.phone|escape:'html':'UTF-8'}</span>
        </a>
      {/if}
    </div>
  </div>
{/block}

{block name='breadcrumb'}{/block}

{block name='content'}
  <section id="main">
    <header class="m4p-co-head">
      <nav class="m4p-co-head__bc" aria-label="{l s='Breadcrumb' d='Shop.Theme.Global'}">
        <a href="{$urls.pages.cart}?action=show">{l s='Cart' d='Shop.Theme.Checkout'}</a> / <span aria-current="page">{l s='Order' d='Shop.Theme.Checkout'}</span>
      </nav>
      <h1 class="page-title-section">{l s='Order' d='Shop.Theme.Checkout'}</h1>
    </header>
    <div class="row">
      {if isset($is_one_page_checkout_enabled) && $is_one_page_checkout_enabled}
        {* OPC: full width, cart summary is rendered inside one-page-checkout.tpl *}
        <div class="col-12">
          {block name='checkout_process'}
            {render file='checkout/checkout-process.tpl' ui=$checkout_process}
          {/block}
          {hook h='displayReassurance'}
        </div>
      {else}
        <div class="col-md-8">
          {block name='checkout_process'}
            {render file='checkout/checkout-process.tpl' ui=$checkout_process}
          {/block}
        </div>
        <div class="col-md-4 cart-grid-right">

          {block name='cart_summary'}
            {include file='checkout/_partials/cart-summary.tpl' cart = $cart}
          {/block}

          {hook h='displayReassurance'}
        </div>
      {/if}
    </div>
  </section>
{/block}

{block name='footer'}
  {$coFt = $m4p_footer|default:[]}
  {$coTerms = Configuration::get('PS_CONDITIONS_CMS_ID')|intval}
  {$coPrivacy = Configuration::get('M4P_CORE_PRIVACY_CMS')|intval}
  <footer id="footer" class="footer m4p-co-ft">
    <div class="container m4p-co-ft__row">
      <p class="m4p-co-ft__legal">
        {if !empty($coFt.company)}
          {foreach $coFt.company as $part}{if !$part@first}<span aria-hidden="true"> | </span>{/if}{foreach $part as $segment}{if !$segment@first}, {/if}{$segment|escape:'html':'UTF-8'}{/foreach}{/foreach}
        {else}
          © {'Y'|date} {$shop.name|escape:'html':'UTF-8'}
        {/if}
      </p>
      {if $coTerms || $coPrivacy}
        <nav class="m4p-co-ft__links" aria-label="{l s='Legal information' d='Shop.Theme.Global'}">
          {if $coTerms}<a href="{$link->getCMSLink($coTerms)|escape:'html':'UTF-8'}">{l s='Terms and conditions' d='Shop.Theme.Checkout'}</a>{/if}
          {if $coPrivacy}<a href="{$link->getCMSLink($coPrivacy)|escape:'html':'UTF-8'}">{l s='Privacy policy' d='Shop.Theme.Checkout'}</a>{/if}
        </nav>
      {/if}
    </div>
  </footer>
    <div class="modal fade js-checkout-modal" id="modal">
        <div class="modal-dialog" role="document">
            <div class="modal-content">
                <div class="modal-header">
                    <span class="modal-title"></span>
                    <button type="button" class="close" data-bs-dismiss="modal" aria-label="{l s='Close' d='Shop.Theme.Global'}">
                        <span aria-hidden="true">×</span>
                    </button>
                </div>
                <div class="modal-body modal-terms js-modal-content">

                </div>
            </div>
        </div>
    </div>

{/block}