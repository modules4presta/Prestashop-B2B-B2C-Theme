{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *
 * "Add to a shopping list" window: the lists of the customer (choose-list, a component of the module script – a click
 * on a list adds the product) and a link to a new list. Icons from the theme sprite.
 *}
<div
  class="wishlist-add-to"
  data-url="{$url}"
>
  <div
    class="wishlist-modal modal fade"
    {literal}
      :class="{show: !isHidden}"
    {/literal}
    tabindex="-1"
    role="dialog"
    aria-modal="true"
    aria-labelledby="wishlist-add-to-title"
  >
    <div class="modal-dialog modal-dialog-centered" role="document">
      <div class="modal-content">
        <div class="modal-header">
          <p class="h5 modal-title" id="wishlist-add-to-title">{l s='Add to a shopping list' d='Shop.Theme.Actions'}</p>
          <button
            type="button"
            class="wishlist-modal__close"
            @click="toggleModal"
            data-dismiss="modal"
            aria-label="{l s='Close' d='Shop.Theme.Global'}"
            title="{l s='Close' d='Shop.Theme.Global'}"
          >
            {include file='_partials/icon.tpl' icon='x' icon_size=20}
          </button>
        </div>

        <div class="modal-body">
          <p class="wishlist-add-to__hint">{l s='Pick the list the product goes to.' d='Shop.Theme.Catalog'}</p>
          <choose-list
            @hide="toggleModal"
            :product-id="productId"
            :product-attribute-id="productAttributeId"
            :quantity="quantity"
            url="{$url}"
            add-url="{$addUrl}"
            empty-text="{l s='No list found.' d='Modules.Blockwishlist.Shop'}"
          ></choose-list>
        </div>

        <div class="modal-footer">
          <button type="button" @click="openNewWishlistModal" class="wishlist-add-to-new">
            {include file='_partials/icon.tpl' icon='plus' icon_size=18}{l s='New list' d='Shop.Theme.Catalog'}
          </button>
        </div>
      </div>
    </div>
  </div>

  <div
    class="modal-backdrop fade"
    {literal}
      :class="{show: !isHidden}"
    {/literal}
  ></div>
</div>
