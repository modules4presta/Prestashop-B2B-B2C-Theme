{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *
 * Shopping lists of the account (layout/account.css, js/wishlist-account.js): a tab per list, the list as a ready
 * order with checked products, quantities and the sum, one button to the cart. Data: $m4p_wishlists (m4p_core);
 * changes go to the blockwishlist action controller, products to the core cart. The module's Vue app is left out.
 *}
{extends file='customer/page.tpl'}

{block name='page_header_container'}
  {$wl = $m4p_wishlists|default:[]}
  <div class="m4p-acc-head">
    <h1 class="page-title-section">{l s='Shopping lists' d='Shop.Theme.Customeraccount'}</h1>
    {if !empty($wl.lists)}
      <button type="button" class="btn btn-outline-primary btn-sm" data-m4p-wl-dialog-open="create">{include file='_partials/icon.tpl' icon='plus' icon_size=16}{l s='New list' d='Shop.Theme.Customeraccount'}</button>
    {/if}
  </div>
{/block}

{block name='page_content_container'}
  {$wl = $m4p_wishlists|default:[]}
  {if $wl.net|default:false}
    {capture name='wlTax'}{l s='net' d='Shop.Theme.Customeraccount'}{/capture}
  {else}
    {capture name='wlTax'}{l s='gross' d='Shop.Theme.Customeraccount'}{/capture}
  {/if}
  {$wlTax = $smarty.capture.wlTax|trim}
  <section id="content" class="page-content page-content--customer m4p-wl"
    data-action-url="{url entity='module' name='blockwishlist' controller='action'}"
    data-quantity-url="{$wl.quantity_url|default:''|escape:'html':'UTF-8'}"
    data-cart-url="{$urls.pages.cart}"
    data-token="{$static_token}"
    data-currency="{$wl.currency|default:''|escape:'html':'UTF-8'}"
    data-locale="{$language.locale|escape:'html':'UTF-8'}"
    data-tax="{$wlTax|escape:'html':'UTF-8'}"
    data-msg-approx="{l s='approx.' d='Shop.Theme.Customeraccount'}"
    data-msg-selected="{l s='Selected: %selected% of %total%' d='Shop.Theme.Customeraccount'}"
    data-msg-adding="{l s='Adding to cart: %done% of %total%' d='Shop.Theme.Customeraccount'}"
    data-msg-added="{l s='Added to cart: %count%.' d='Shop.Theme.Customeraccount'}"
    data-msg-added-part="{l s='Added to cart: %done% of %total%. Check the marked products.' d='Shop.Theme.Customeraccount'}"
    data-msg-cart="{l s='Go to cart' d='Shop.Theme.Customeraccount'}"
    data-msg-add-error="{l s='This product could not be added to the cart.' d='Shop.Theme.Customeraccount'}"
    data-msg-save-error="{l s='The change was not saved. Try again in a moment.' d='Shop.Theme.Customeraccount'}"
  >
    {if empty($wl.lists)}
      <div class="m4p-dash__panel m4p-acc-empty">
        <span class="m4p-acc-empty__icon">{include file='_partials/icon.tpl' icon='list'}</span>
        <div class="m4p-acc-empty__body">
          <h2 class="m4p-dash__title">{l s='You have no shopping lists yet' d='Shop.Theme.Customeraccount'}</h2>
          <p>{l s='Save the products you order every week and add them to the cart in one click. Add a product to a list with the heart on the product page or in the product list.' d='Shop.Theme.Customeraccount'}</p>
          <button type="button" class="btn btn-outline-primary btn-sm" data-m4p-wl-dialog-open="create">{include file='_partials/icon.tpl' icon='plus' icon_size=16}{l s='Create your first list' d='Shop.Theme.Customeraccount'}</button>
        </div>
      </div>
    {else}
      <div class="m4p-wl__tabs" role="tablist" aria-label="{l s='Your lists' d='Shop.Theme.Customeraccount'}">
        {foreach $wl.lists as $wlList}
          <button type="button" role="tab" class="m4p-wl__tab" id="m4p-wl-tab-{$wlList.id}" aria-controls="m4p-wl-{$wlList.id}" aria-selected="{if $wlList@first}true{else}false{/if}"{if !$wlList@first} tabindex="-1"{/if} data-list-id="{$wlList.id}">
            <span>{$wlList.name|escape:'html':'UTF-8'}</span><small>{$wlList.count}</small>
          </button>
        {/foreach}
      </div>

      {foreach $wl.lists as $wlList}
        {$wlWeighed = false}
        <section class="m4p-dash__panel m4p-wl__panel" id="m4p-wl-{$wlList.id}" role="tabpanel" aria-labelledby="m4p-wl-tab-{$wlList.id}" data-list-id="{$wlList.id}" data-list-name="{$wlList.name|escape:'html':'UTF-8'}"{if !$wlList@first} hidden{/if}>
          <div class="m4p-wl__head">
            <div>
              <h2 class="m4p-dash__title">{$wlList.name|escape:'html':'UTF-8'}</h2>
              <p class="m4p-wl__meta m4p-meta">
                <span>{$wlList.count|m4p_units:{l s='product' d='Shop.Theme.Customeraccount'}}</span>
                <span class="m4p-meta__sep" aria-hidden="true">|</span><span>{l s='changed %date%' sprintf=['%date%' => $wlList.date] d='Shop.Theme.Customeraccount'}</span>
              </p>
            </div>
            <div class="m4p-wl__head-actions">
              <button type="button" class="m4p-wl__link" data-m4p-wl-dialog-open="rename">{include file='_partials/icon.tpl' icon='pencil' icon_size=16}{l s='Rename' d='Shop.Theme.Customeraccount'}</button>
              <button type="button" class="m4p-wl__link m4p-wl__link--danger" data-m4p-wl-dialog-open="delete">{include file='_partials/icon.tpl' icon='trash-2' icon_size=16}{l s='Delete list' d='Shop.Theme.Customeraccount'}</button>
            </div>
          </div>

          {if !$wlList.products}
            <p class="m4p-wl__none">{l s='This list is empty. Add products with the heart on the product page or in the product list.' d='Shop.Theme.Customeraccount'}</p>
          {else}
            <ul class="m4p-wl__rows">
              {foreach $wlList.products as $wlItem}
                {if $wlItem.estimated}{$wlWeighed = true}{/if}
                {$wlKey = "`$wlList.id`-`$wlItem.id_product`-`$wlItem.id_product_attribute`"}
                <li class="m4p-wl__row{if !$wlItem.available} is-unavailable{/if}" data-id-product="{$wlItem.id_product}" data-id-product-attribute="{$wlItem.id_product_attribute}" data-step-amount="{$wlItem.step_amount}" data-estimated="{if $wlItem.estimated}1{else}0{/if}">
                  <label class="m4p-wl__check">
                    <input type="checkbox" data-m4p-wl-check{if $wlItem.available} checked{else} disabled{/if} aria-label="{l s='Select %product%' sprintf=['%product%' => $wlItem.name] d='Shop.Theme.Customeraccount'}">
                  </label>
                  <a class="m4p-wl__product" href="{$wlItem.url|escape:'html':'UTF-8'}">
                    <span class="m4p-ordsum__image">
                      {if $wlItem.image}
                        <picture>
                          {if $wlItem.image_webp}<source srcset="{$wlItem.image_webp|escape:'html':'UTF-8'}" type="image/webp">{/if}
                          <img src="{$wlItem.image|escape:'html':'UTF-8'}" alt="" width="44" height="44" loading="lazy">
                        </picture>
                      {/if}
                    </span>
                    <span class="m4p-wl__name">{$wlItem.name|m4p_nbsp|escape:'html':'UTF-8'}{if $wlItem.reference}<small>{$wlItem.reference|escape:'html':'UTF-8'}</small>{/if}{if !$wlItem.available}<small class="m4p-wl__out">{l s='Not available now' d='Shop.Theme.Customeraccount'}</small>{/if}</span>
                  </a>
                  <span class="m4p-wl__price">{$wlItem.price|m4p_nbsp}<small>{$wlTax}{if $wlItem.unit} / {$wlItem.unit|escape:'html':'UTF-8'}{/if}</small></span>
                  <div class="m4p-wl__buy">
                  <div class="m4p-wl__qty quantity-button">
                    <div class="quantity-button__group input-group">
                      <button type="button" class="btn decrement btn-square-icon" data-m4p-wl-step="-1"{if $wlItem.quantity <= $wlItem.min} disabled{/if} aria-label="{l s='Decrease quantity of %product_name%' sprintf=['%product_name%' => $wlItem.name] d='Shop.Theme.Actions'}">{include file='_partials/icon.tpl' icon='minus' icon_size=18}</button>
                      <input class="form-control" type="text" inputmode="numeric" pattern="[0-9]+" name="qty" id="m4p-wl-qty-{$wlKey}" value="{$wlItem.quantity}" min="{$wlItem.min}" data-m4p-wl-qty aria-label="{l s='Change quantity of %product_name%' sprintf=['%product_name%' => $wlItem.name] d='Shop.Theme.Actions'}">
                      <button type="button" class="btn increment btn-square-icon" data-m4p-wl-step="1" aria-label="{l s='Increase quantity of %product_name%' sprintf=['%product_name%' => $wlItem.name] d='Shop.Theme.Actions'}">{include file='_partials/icon.tpl' icon='plus' icon_size=18}</button>
                    </div>
                  </div>
                  {capture name='wlAddOne'}{l s='Add to cart: %product%' sprintf=['%product%' => $wlItem.name] d='Shop.Theme.Customeraccount'}{/capture}
                  <button type="button" class="btn btn-outline-primary m4p-wl__add" data-m4p-wl-add-one{if !$wlItem.available} disabled{/if} aria-label="{$smarty.capture.wlAddOne}" title="{$smarty.capture.wlAddOne}">{include file='_partials/icon.tpl' icon='shopping-cart' icon_size=18}</button>
                  </div>
                  <span class="m4p-wl__value" data-m4p-wl-value>{if $wlItem.estimated}{l s='approx.' d='Shop.Theme.Customeraccount'} {/if}{$wlItem.value|m4p_nbsp}</span>
                  <button type="button" class="m4p-table__action m4p-wl__remove" data-m4p-wl-remove aria-label="{l s='Remove %product% from the list' sprintf=['%product%' => $wlItem.name] d='Shop.Theme.Customeraccount'}" title="{l s='Remove %product% from the list' sprintf=['%product%' => $wlItem.name] d='Shop.Theme.Customeraccount'}">{include file='_partials/icon.tpl' icon='trash-2' icon_size=18}</button>
                  <p class="m4p-wl__msg" data-m4p-wl-row-msg hidden></p>
                </li>
              {/foreach}
            </ul>

            <div class="m4p-wl__bar">
              <p class="m4p-wl__sum">
                <b data-m4p-wl-count></b>
                <span data-m4p-wl-total></span>
              </p>
              <button type="button" class="btn btn-primary" data-m4p-wl-add>{include file='_partials/icon.tpl' icon='shopping-cart' icon_size=18}{l s='Add selected to cart' d='Shop.Theme.Customeraccount'}</button>
              <p class="m4p-wl__status" data-m4p-wl-status role="status" aria-live="polite"></p>
            </div>
          {/if}
        </section>
        {if $wlWeighed}
          <p class="m4p-wl__note" data-list-note="{$wlList.id}"{if !$wlList@first} hidden{/if}>{l s='Products sold by weight are settled after weighing – the final amount will be on the invoice.' d='Shop.Theme.Checkout'}</p>
        {/if}
      {/foreach}
    {/if}

    <dialog class="m4p-wl-dialog m4p-modal" data-m4p-wl-dialog="create" aria-labelledby="m4p-wl-create-title">
      <form method="dialog" class="m4p-wl-dialog__form" data-m4p-wl-form="create">
        <h2 class="m4p-wl-dialog__title" id="m4p-wl-create-title">{l s='New list' d='Shop.Theme.Customeraccount'}</h2>
        <label class="form-label" for="m4p-wl-create-name">{l s='List name' d='Shop.Theme.Customeraccount'}</label>
        <input class="form-control" id="m4p-wl-create-name" name="name" maxlength="64" required autocomplete="off">
        <p class="m4p-wl-dialog__error" data-m4p-wl-form-error hidden></p>
        <div class="m4p-wl-dialog__actions">
          <button type="button" class="btn btn-outline-primary" data-m4p-wl-dialog-close>{l s='Cancel' d='Shop.Theme.Customeraccount'}</button>
          <button type="submit" class="btn btn-primary">{l s='Create list' d='Shop.Theme.Customeraccount'}</button>
        </div>
      </form>
    </dialog>

    <dialog class="m4p-wl-dialog m4p-modal" data-m4p-wl-dialog="rename" aria-labelledby="m4p-wl-rename-title">
      <form method="dialog" class="m4p-wl-dialog__form" data-m4p-wl-form="rename">
        <h2 class="m4p-wl-dialog__title" id="m4p-wl-rename-title">{l s='Rename the list' d='Shop.Theme.Customeraccount'}</h2>
        <label class="form-label" for="m4p-wl-rename-name">{l s='List name' d='Shop.Theme.Customeraccount'}</label>
        <input class="form-control" id="m4p-wl-rename-name" name="name" maxlength="64" required autocomplete="off">
        <p class="m4p-wl-dialog__error" data-m4p-wl-form-error hidden></p>
        <div class="m4p-wl-dialog__actions">
          <button type="button" class="btn btn-outline-primary" data-m4p-wl-dialog-close>{l s='Cancel' d='Shop.Theme.Customeraccount'}</button>
          <button type="submit" class="btn btn-primary">{l s='Save' d='Shop.Theme.Customeraccount'}</button>
        </div>
      </form>
    </dialog>

    <dialog class="m4p-wl-dialog m4p-modal" data-m4p-wl-dialog="delete" aria-labelledby="m4p-wl-delete-title">
      <form method="dialog" class="m4p-wl-dialog__form" data-m4p-wl-form="delete" data-msg-confirm="{l s='Delete the list “%name%”? The products stay in the shop, only the list disappears.' d='Shop.Theme.Customeraccount'}">
        <h2 class="m4p-wl-dialog__title" id="m4p-wl-delete-title">{l s='Delete list' d='Shop.Theme.Customeraccount'}</h2>
        <p data-m4p-wl-confirm></p>
        <p class="m4p-wl-dialog__error" data-m4p-wl-form-error hidden></p>
        <div class="m4p-wl-dialog__actions">
          <button type="button" class="btn btn-outline-primary" data-m4p-wl-dialog-close>{l s='Cancel' d='Shop.Theme.Customeraccount'}</button>
          <button type="submit" class="btn btn-danger">{l s='Delete list' d='Shop.Theme.Customeraccount'}</button>
        </div>
      </form>
    </dialog>
  </section>
{/block}

{block name='page_footer_container'}{/block}
