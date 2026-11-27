{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *
 * Window after "Add to cart" (m4p_core › Cart › Window with a summary): the added line and the cart in two figures.
 * With the mini cart chosen there, header.js opens the mini cart instead and reads data-product-key.
 *}
{$bcKey = ($product.id_product|intval)|cat:'-'|cat:($product.id_product_attribute|intval)|cat:'-'|cat:($product.id_customization|default:0|intval)}
{$bcCart = $m4p_header.cart|default:null}
{$bcLine = $bcCart.lines[$bcKey]|default:[]}
{$bcGross = !empty($bcCart.gross)}
<div id="blockcart-modal" class="blockcart-modal modal fade" tabindex="-1" role="dialog" aria-labelledby="blockcart-modal-title" aria-hidden="true" data-ps-ref="blockcart-modal" data-product-key="{$bcKey}">
  <div class="modal-dialog modal-dialog-centered" role="document">
    <div class="modal-content">
      <div class="modal-header">
        <p class="blockcart-modal__title modal-title" id="blockcart-modal-title">
          {include file='_partials/icon.tpl' icon='circle-check' icon_size=22 icon_class='blockcart-modal__title-icon'}
          {l s='Added to the cart' d='Shop.Theme.Checkout'}
        </p>
        <button type="button" class="blockcart-modal__close" data-bs-dismiss="modal" aria-label="{l s='Close' d='Shop.Theme.Global'}" title="{l s='Close' d='Shop.Theme.Global'}">
          {include file='_partials/icon.tpl' icon='x' icon_size=20}
        </button>
        <p class="visually-hidden" aria-live="polite" role="status" data-ps-target="blockcart-modal-status" data-ps-data="{l s='%product_name% has been added to your cart.' sprintf=['%product_name%' => $product.name] d='Shop.Theme.Checkout'}"></p>
      </div>

      <div class="modal-body">
        <div class="blockcart-modal__line">
          <span class="blockcart-modal__image">
            {if $product.default_image}
              <picture>
                {if isset($product.default_image.bySize.cart_default.sources.webp)}
                  <source srcset="{$product.default_image.bySize.cart_default.sources.webp} 125w, {$product.default_image.bySize.default_sm.sources.webp} 216w" sizes="88px" type="image/webp">
                {/if}
                <img src="{$product.default_image.bySize.cart_default.url}" srcset="{$product.default_image.bySize.cart_default.url} 125w, {$product.default_image.bySize.default_sm.url} 216w" sizes="88px" width="88" height="88" alt="">
              </picture>
            {/if}
          </span>
          <div class="blockcart-modal__info">
            <p class="blockcart-modal__name">{$product.name}</p>
            {if $product.reference || $product.attributes}
              <p class="blockcart-modal__meta">
                {if $product.reference}<span class="blockcart-modal__ref">{$product.reference}</span>{/if}
                {foreach from=$product.attributes item="property_value" key="property"}<span>{$property}: {$property_value}</span>{/foreach}
              </p>
            {/if}
            <p class="blockcart-modal__qty">{l s='Quantity' d='Shop.Theme.Catalog'}: <b>{if !empty($bcLine.unit)}{$product.cart_quantity|intval|m4p_units:$bcLine.unit}{else}{$product.cart_quantity|intval}{/if}</b></p>
          </div>
          <p class="blockcart-modal__total">
            <b>{$bcLine.total|default:$product.total}</b>
            <small>{if $bcGross}{l s='brutto' d='Shop.Theme.Catalog'}{else}{l s='netto' d='Shop.Theme.Catalog'}{/if}</small>
          </p>
        </div>

        {if !empty($bcLine.weighed)}
          <p class="blockcart-modal__note">
            {include file='_partials/icon.tpl' icon='scale' icon_size=16}
            <span>{l s='You pay for the actual weight. The cart shows an estimated amount, the invoice the amount after weighing at picking.' d='Shop.Theme.Catalog'}</span>
          </p>
        {/if}

        {* With one line the cart is the line above: no second figure. *}
        {if $cart.products|count > 1}
        <dl class="blockcart-modal__summary">
          <div><dt>{l s='Lines in the cart' d='Shop.Theme.Checkout'}</dt><dd>{$cart.products|count}</dd></div>
          <div><dt>{if $bcGross}{l s='Cart value' d='Shop.Theme.Checkout'}{else}{l s='Cart value, net' d='Shop.Theme.Checkout'}{/if}</dt><dd>{if $bcCart}{$bcCart.total}{else}{$cart.subtotals.products.value}{/if}</dd></div>
        </dl>
        {/if}

        {capture name='cart_modal_content'}{hook h='displayCartModalContent' product=$product}{/capture}
        {if $smarty.capture.cart_modal_content|trim}<div class="blockcart-modal__extra">{$smarty.capture.cart_modal_content nofilter}</div>{/if}
      </div>

      <div class="modal-footer">
        <button type="button" class="btn btn-outline-primary" data-bs-dismiss="modal">{l s='Continue shopping' d='Shop.Theme.Actions'}</button>
        <a href="{$cart_url|escape:'htmlall':'UTF-8'}" class="btn btn-primary">{l s='Go to the cart' d='Shop.Theme.Actions'}</a>
        {capture name='cart_modal_footer'}{hook h='displayCartModalFooter' product=$product}{/capture}
        {if $smarty.capture.cart_modal_footer|trim}
          <div class="blockcart-modal__cart-footer-extra">{$smarty.capture.cart_modal_footer nofilter}</div>
        {/if}
      </div>
    </div>
  </div>
</div>
