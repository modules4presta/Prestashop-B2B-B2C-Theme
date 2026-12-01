{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *}
{$pdp = $pdp|default:$m4p_product|default:[]}
{$soldOut = $product.quantity <= 0 && !$product.allow_oosp}
{capture name='sold_out'}
  {if $soldOut}
    <p class="product__oos">
      <span class="m4p-label m4p-label--warning">{l s='Not in stock' d='Shop.Theme.Catalog'}</span>
      {if $product.availability_date}
        <span class="product__oos-date">{l s='Next delivery from the producer: %date%' sprintf=['%date%' => $product.availability_date|date_format:'%d.%m.%Y'] d='Shop.Theme.Catalog'}</span>
      {/if}
    </p>
  {/if}
{/capture}
{if !$configuration.is_catalog}
  {if $m4p_shop.prices|default:$customer.is_logged}
  <div class="product__add-to-cart-container product-add-to-cart js-product-add-to-cart">
    {block name='product_availability'}
      <div
        id="product-availability"
        class="product__availability js-product-availability"
        {if $soldOut || $product.availability == 'in_stock' || (empty($product.availability_message) && empty($product.delivery_information))}
          hidden
        {/if}
      >
        {if !empty($product.availability_message) && !$soldOut && $product.availability != 'in_stock'}
          {** First, we prepare the icons and colors we want to use *}
          {if $product.availability == 'in_stock'}
            {assign 'availability_icon' '<svg class="product__availability-icon" width="18" height="18" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2"><path stroke-linecap="round" stroke-linejoin="round" d="M5 13l4 4L19 7"/></svg>'}
            {assign 'availability_class' 'text-success'}
          {elseif $product.availability == 'available'}
            {assign 'availability_icon' '<svg class="product__availability-icon" width="18" height="18" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2"><path stroke-linecap="round" stroke-linejoin="round" d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-3L13.732 4c-.77-1.333-2.694-1.333-3.464 0L3.34 16c-.77 1.333.192 3 1.732 3z"/></svg>'}
            {assign 'availability_class' 'text-warning'}
          {elseif $product.availability == 'last_remaining_items'}
            {assign 'availability_icon' '<svg class="product__availability-icon" width="18" height="18" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2"><path stroke-linecap="round" stroke-linejoin="round" d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-3L13.732 4c-.77-1.333-2.694-1.333-3.464 0L3.34 16c-.77 1.333.192 3 1.732 3z"/></svg>'}
            {assign 'availability_class' 'text-warning'}
          {else}
            {assign 'availability_icon' '<svg class="product__availability-icon" width="18" height="18" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2"><path stroke-linecap="round" stroke-linejoin="round" d="M10 14l2-2m0 0l2-2m-2 2l-2-2m2 2l2 2m7-2a9 9 0 11-18 0 9 9 0 0118 0z"/></svg>'}
            {assign 'availability_class' 'text-danger'}
          {/if}

          {** And render the availability message with icon *}
          <div class="product__availability-status {$availability_class}" aria-live="off" data-ps-ref="product-availability">
            {$availability_icon nofilter}

            <div class="product__availability-messages">
              <span class="visually-hidden">{l s='Product availability:' d='Shop.Theme.Global'}</span>
              <span>{$product.availability_message}</span>

              {if !empty($product.availability_submessage)}
                <small class="d-block">{$product.availability_submessage}</small>
              {/if}
            </div>
          </div>
        {/if}

        {block name='product_delivery_times'}
          {if !empty($product.delivery_information)}
            <div class="product__delivery-infos">{$product.delivery_information}</div>
          {/if}
        {/block}
      </div>
    {/block}

    {$smarty.capture.sold_out nofilter}

    {block name='product_quantity'}
      {* .product-quantity needed for JS *}
      <div class="product__actions-qty-add product-quantity"{if $soldOut} hidden{/if}>
        <label class="product__qty-label" for="quantity_wanted">{l s='Quantity' d='Shop.Theme.Catalog'}{if !empty($pdp.unit)} ({$pdp.unit}){/if}</label>
        <div class="product-actions__quantity product__quantity quantity-button js-quantity-button">
          {include file='components/qty-input.tpl'
            attributes=[
              "id" => "quantity_wanted",
              "class" => "form-control js-quantity-wanted",
              "value" => "{$product.quantity_wanted}",
              "min" => "{$product.quantity_required}",
              "max" => "{if !$product.allow_oosp && $product.quantity > 0}{$product.quantity}{else}1000000{/if}"
            ]
          }
        </div>

        <div class="product__add-to-cart add">
          <button
            class="product__add-to-cart-button btn btn-primary"
            data-button-action="add-to-cart"
            data-delay-replay
            type="submit"
            {if !$product.add_to_cart_url}
              aria-disabled="true"
              disabled
            {/if}
            data-ps-ref="add-to-cart"
          >
            {include file='_partials/icon.tpl' icon='shopping-cart' icon_size=18}
            {l s='Add to cart' d='Shop.Theme.Actions'}
          </button>
        </div>
      </div>
    {/block}

    {if !empty($pdp.weighed) && !$soldOut}
      <p class="product__weight-note">
        {include file='_partials/icon.tpl' icon='scale' icon_size=16}
        <span>{l s='You pay for the actual weight. The cart shows an estimated amount, the invoice the amount after weighing at picking.' d='Shop.Theme.Catalog'}</span>
      </p>
    {/if}

    {block name='product_minimal_quantity'}
      <div
        class="product__minimal-quantity product-minimal-quantity js-product-minimal-quantity"
        {if $product.minimal_quantity <= 1}
          hidden
        {/if}
      >
        {if $product.minimal_quantity > 1}
          <svg class="product__minimal-quantity-icon" width="16" height="16" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2"><path stroke-linecap="round" stroke-linejoin="round" d="M13 16h-1v-4h-1m1-4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z"/></svg>
          {l
            s='The minimum purchase order quantity for the product is %quantity%.'
            d='Shop.Theme.Checkout'
            sprintf=['%quantity%' => $product.minimal_quantity]
          }
        {/if}
      </div>
    {/block}
  </div>
  {else}
    {$smarty.capture.sold_out nofilter}
  {/if}
{/if}
