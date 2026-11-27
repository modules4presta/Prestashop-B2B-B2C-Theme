{extends file='page.tpl'}

{**
 * Order confirmation, variant B "two columns like the checkout": payment, the steps after the order, delivery and
 * invoice on the left, the order summary on the right. Data: $order (core), $m4p_order (m4p_core); the bank wire and
 * cash on delivery panels come from their modules (theme copies of their templates).
 *}

{block name='page_title'}{/block}

{block name='content'}
  {$oc = $m4p_order|default:[]}
  {$ocNet = !empty($oc.net)}
  {$ocWho = $oc.customer|default:'private'}
  {$ocKind = $oc.payment.kind|default:''}
  {$ocPaid = !empty($oc.payment.paid)}

  <section id="content-hook_order_confirmation" class="m4p-oc">
    <header class="m4p-oc__head">
      {include file='_partials/icon.tpl' icon='circle-check' icon_size=34 icon_class='m4p-oc__head-icon'}
      <div>
        <h1 class="m4p-oc__title">{l s='Order received' d='Shop.Theme.Checkout'}</h1>
        <p class="m4p-oc__meta m4p-meta">
          <span>{l s='Number' d='Shop.Theme.Checkout'} <b class="m4p-oc__ref">{$order.details.reference}</b></span>
          {if !empty($oc.date)}<span class="m4p-meta__sep" aria-hidden="true">|</span><span>{$oc.date}</span>{/if}
          <span class="m4p-meta__sep" aria-hidden="true">|</span><span>{l s='confirmation sent to %email%' sprintf=['%email%' => $order_customer.email] d='Shop.Theme.Checkout'}</span>
        </p>
      </div>
    </header>

    <div class="m4p-oc__grid">
      <div class="m4p-oc__main">
        <section class="m4p-oc__card m4p-oc__card--pay">
          {if $ocKind == 'online'}
            <div class="m4p-oc-pay">
              <div class="m4p-oc-pay__head">
                <h2 class="m4p-oc__h2 m4p-oc-pay__title">{include file='_partials/icon.tpl' icon=$oc.payment_icon|default:'credit-card' icon_size=22}{l s='Online payment' d='Shop.Theme.Checkout'}</h2>
                {if $ocPaid}<span class="m4p-label m4p-label--success">{l s='Paid' d='Shop.Theme.Checkout'}</span>{/if}
              </div>
              <p class="m4p-oc-pay__text">{if $ocPaid}{l s='Payment received, the order has gone to picking.' d='Shop.Theme.Checkout'}{else}{l s='We are waiting for the payment operator to confirm the payment.' d='Shop.Theme.Checkout'}{/if}</p>
              {if !empty($oc.weighed)}<p class="m4p-oc-pay__note">{l s='Products sold by weight are settled after weighing – the final amount will be on the invoice.' d='Shop.Theme.Checkout'}</p>{/if}
            </div>
          {/if}
          {block name='hook_payment_return'}{if !empty($HOOK_PAYMENT_RETURN)}{$HOOK_PAYMENT_RETURN nofilter}{/if}{/block}
          {block name='hook_order_confirmation'}{$HOOK_ORDER_CONFIRMATION nofilter}{/block}
        </section>

        <section class="m4p-oc__card" aria-labelledby="m4p-oc-steps-title">
          <h2 class="m4p-oc__h2" id="m4p-oc-steps-title">{l s='What happens next' d='Shop.Theme.Checkout'}</h2>
          <ol class="m4p-oc-steps">
            <li class="is-done"><b>{l s='Received' d='Shop.Theme.Checkout'}</b><span>{$oc.date|default:''|regex_replace:'/\.\d{4}/':''}</span></li>
            {if $ocKind == 'cod'}
              <li class="is-now"><b>{l s='Picking' d='Shop.Theme.Checkout'}</b><span></span></li>
              <li><b>{l s='On the way' d='Shop.Theme.Checkout'}</b><span></span></li>
              <li><b>{l s='Delivered and paid' d='Shop.Theme.Checkout'}</b><span></span></li>
            {elseif $ocPaid}
              <li class="is-done"><b>{l s='Paid' d='Shop.Theme.Checkout'}</b><span>{$oc.payment.paid_at|default:''}</span></li>
              <li class="is-now"><b>{l s='Picking' d='Shop.Theme.Checkout'}</b><span></span></li>
              <li><b>{l s='Delivered' d='Shop.Theme.Checkout'}</b><span></span></li>
            {else}
              <li class="is-now"><b>{l s='Paid' d='Shop.Theme.Checkout'}</b><span></span></li>
              <li><b>{l s='On the way' d='Shop.Theme.Checkout'}</b><span></span></li>
              <li><b>{l s='Delivered' d='Shop.Theme.Checkout'}</b><span></span></li>
            {/if}
          </ol>
        </section>

        <section class="m4p-oc__card">
          <dl class="m4p-oc-facts">
            {if !$order.details.is_virtual}
              <div>
                <dt>{l s='Delivery' d='Shop.Theme.Checkout'}</dt>
                <dd><span class="m4p-oc-facts__method">{if !empty($oc.carrier_icon)}{include file='_partials/icon.tpl' icon=$oc.carrier_icon icon_size=20}{/if}{$oc.carrier|default:$order.carrier.name}</span>{if !empty($m4p_header.delivery_day_short)}<small>{l s='planned for %day%' sprintf=['%day%' => $m4p_header.delivery_day_short] d='Shop.Theme.Checkout'}</small>{/if}</dd>
              </div>
              <div>
                <dt>{l s='Address' d='Shop.Theme.Checkout'}</dt>
                <dd>{$oc.delivery_name|default:''}<small>{$oc.delivery_address|default:''}</small></dd>
              </div>
            {/if}
            <div>
              <dt>{l s='Invoice' d='Shop.Theme.Checkout'}</dt>
              <dd>
                {if $ocWho == 'company'}
                  {l s='VAT invoice for %company%' sprintf=['%company%' => $oc.company] d='Shop.Theme.Checkout'}{if !empty($oc.vat_number)}<small>{l s='Tax ID %number%' sprintf=['%number%' => $oc.vat_number] d='Shop.Theme.Checkout'}</small>{/if}
                {elseif $ocWho == 'guest'}
                  {l s='Personal invoice' d='Shop.Theme.Checkout'}<small>{l s='we will send it by e-mail' d='Shop.Theme.Checkout'}</small>
                {else}
                  {l s='Personal invoice' d='Shop.Theme.Checkout'}<small>{l s='in the order details in your account' d='Shop.Theme.Checkout'}</small>
                {/if}
              </dd>
            </div>
          </dl>
          {if $ocWho == 'company' && !empty($oc.manager)}
            <p class="m4p-oc__manager">
              {include file='_partials/icon.tpl' icon='user' icon_size=16}
              <span>
                {l s='Questions about the order – your sales manager %name%:' sprintf=['%name%' => $oc.manager.name] d='Shop.Theme.Checkout'}
                {if !empty($oc.manager.email) || !empty($oc.manager.phone)}
                  {if !empty($oc.manager.email)}<a href="mailto:{$oc.manager.email}">{$oc.manager.email}</a>{/if}
                  {if !empty($oc.manager.email) && !empty($oc.manager.phone)} | {/if}
                  {if !empty($oc.manager.phone)}<a href="tel:{$oc.manager.phone|regex_replace:'/[^0-9+]/':''}">{$oc.manager.phone|m4p_nbsp}</a>{/if}
                {else}
                  <a href="{$urls.pages.my_account}">{l s='Write to your account manager' d='Shop.Theme.Catalog'}</a>
                {/if}
              </span>
            </p>
          {/if}
        </section>

        {block name='hook_order_confirmation_1'}{hook h='displayOrderConfirmation1'}{/block}

        {block name='customer_registration_form'}
          {if $ocWho == 'guest' && !$registered_customer_exists}
            <section class="m4p-oc__card m4p-oc-account" aria-labelledby="m4p-oc-account-title">
              <h2 class="m4p-oc__h2" id="m4p-oc-account-title">{l s='Save your details and track the order' d='Shop.Theme.Checkout'}</h2>
              <p class="m4p-oc-account__text">{l s='Set a password and we will create the account from this order: it shows in the order history at once, and your address is ready for the next order.' d='Shop.Theme.Checkout'}</p>
              <form class="m4p-oc-account__form" method="post">
                <input type="hidden" name="submitTransformGuestToCustomer" value="1">
                <div class="m4p-oc-account__field">
                  <label class="form-label" for="m4p-oc-password">{l s='Password' d='Shop.Forms.Labels'}</label>
                  <input class="form-control" type="password" id="m4p-oc-password" name="password" autocomplete="new-password" required>
                </div>
                <button class="btn btn-primary" type="submit">{l s='Create account' d='Shop.Theme.Actions'}</button>
              </form>
            </section>
          {/if}
        {/block}

        <div class="m4p-oc__actions">
          <a class="btn {if $ocWho == 'guest' && !$registered_customer_exists}btn-outline-primary{else}btn-primary{/if}" href="{$urls.pages.index}">{l s='Back to the catalogue' d='Shop.Theme.Checkout'}</a>
          {if $ocWho == 'guest'}
            <a class="btn btn-outline-primary" href="{$urls.pages.guest_tracking}?order_reference={$order.details.reference|escape:'url'}&amp;email={$order_customer.email|escape:'url'}" rel="nofollow">{l s='Track the order' d='Shop.Theme.Checkout'}</a>
          {elseif !empty($order.details.details_url)}
            <a class="btn btn-outline-primary" href="{$order.details.details_url}">{l s='Order details' d='Shop.Theme.Checkout'}</a>
          {/if}
        </div>
      </div>

      <aside class="m4p-oc__side" aria-label="{l s='Order summary' d='Shop.Theme.Checkout'}">
        {$ocLines = []}
        {foreach $oc.lines|default:[] as $ocLine}
          {capture name='ocMeta'}{$ocLine.quantity|m4p_units:$ocLine.unit}{/capture}
          {$ocLines[] = ['name' => $ocLine.name, 'meta' => $smarty.capture.ocMeta, 'value' => $ocLine.value, 'image' => $ocLine.image, 'image_webp' => $ocLine.image_webp]}
        {/foreach}
        {capture name='ocCount'}{$ocLines|count|m4p_units:{l s='item' d='Shop.Theme.Checkout'}}{/capture}
        {include file='checkout/_partials/order-summary-order.tpl' sum_order=$oc sum_title={l s='Your order' d='Shop.Theme.Checkout'} sum_count=$smarty.capture.ocCount sum_lines=$ocLines}
      </aside>
    </div>
  </section>

  {block name='hook_order_confirmation_2'}
    <section id="content-hook-order-confirmation-footer">
      {hook h='displayOrderConfirmation2'}
    </section>
  {/block}
{/block}
