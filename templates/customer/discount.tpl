{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *
 * Discount codes of the account (layout/account.css): every code as a coupon – the value, the conditions in one line,
 * the code with "Copy code" (custom.js) and a label when it ends within a week. Data: $m4p_discounts (m4p_core).
 *}
{extends file='customer/page.tpl'}

{block name='page_title'}
  {l s='Discount codes' d='Shop.Theme.Customeraccount'}
{/block}

{block name='page_content'}
  {$codes = $m4p_discounts|default:[]}
  {if $codes}
    <ul class="m4p-cpl">
      {foreach $codes as $code}
        <li class="m4p-cpn">
          <div class="m4p-cpn__value">
            {if $code.kind == 'shipping'}
              <b>{l s='Free' d='Shop.Theme.Customeraccount'}</b>
              <span>{l s='delivery' d='Shop.Theme.Customeraccount'}</span>
            {else}
              <b>{$code.value|m4p_nbsp}</b>
              <span>{l s='off the order' d='Shop.Theme.Customeraccount'}</span>
            {/if}
          </div>
          <div class="m4p-cpn__body">
            <p class="m4p-cpn__terms m4p-meta">
              {if $code.minimum}
                <span>{if $code.minimum_net}{l s='order from %amount% net' sprintf=['%amount%' => $code.minimum] d='Shop.Theme.Customeraccount'}{else}{l s='order from %amount% gross' sprintf=['%amount%' => $code.minimum] d='Shop.Theme.Customeraccount'}{/if}</span>
                <span class="m4p-meta__sep" aria-hidden="true">|</span>
              {/if}
              {if $code.free_shipping && $code.kind != 'shipping'}
                <span>{l s='free delivery' d='Shop.Theme.Customeraccount'}</span>
                <span class="m4p-meta__sep" aria-hidden="true">|</span>
              {/if}
              <span>{l s='valid until %date%' sprintf=['%date%' => $code.ends] d='Shop.Theme.Customeraccount'}</span>
              <span class="m4p-meta__sep" aria-hidden="true">|</span>
              <span>{$code.uses_left|m4p_units:{l s='use' d='Shop.Theme.Customeraccount'}} {l s='left' d='Shop.Theme.Customeraccount'}</span>
              <span class="m4p-meta__sep" aria-hidden="true">|</span>
              <span>{if $code.combinable}{l s='combines with other codes' d='Shop.Theme.Customeraccount'}{else}{l s='does not combine with other codes' d='Shop.Theme.Customeraccount'}{/if}</span>
            </p>
            {if $code.days_left !== null}
              <span class="m4p-label m4p-label--warning">{if $code.days_left == 0}{l s='Ends today' d='Shop.Theme.Customeraccount'}{else}{l s='Ends in %days%' sprintf=['%days%' => {$code.days_left|m4p_units:{l s='day' d='Shop.Theme.Customeraccount'}}] d='Shop.Theme.Customeraccount'}{/if}</span>
            {/if}
          </div>
          {if $code.code}
            <div class="m4p-cpn__code">
              {* An invisible ticket in its copied state keeps the column as wide as the longer state. *}
              <span class="m4p-tk m4p-tk--ghost" aria-hidden="true"><span class="m4p-tk__code">{$code.code|escape:'html':'UTF-8'}</span><span class="m4p-tk__act">{include file='_partials/icon.tpl' icon='check' icon_size=16}<span>{l s='Copied' d='Shop.Theme.Customeraccount'}</span></span></span>
              <button type="button" class="m4p-tk" data-m4p-acc-copy="{$code.code|escape:'html':'UTF-8'}" data-m4p-acc-copied="{l s='Copied' d='Shop.Theme.Customeraccount'}" data-delay-replay aria-label="{l s='Copy the code %code%' sprintf=['%code%' => $code.code] d='Shop.Theme.Customeraccount'}">
                <span class="m4p-tk__code">{$code.code|escape:'html':'UTF-8'}</span>
                <span class="m4p-tk__act">{include file='_partials/icon.tpl' icon='copy' icon_size=16 icon_class='m4p-tk__copy'}{include file='_partials/icon.tpl' icon='check' icon_size=16 icon_class='m4p-tk__done'}<span data-m4p-acc-copy-label aria-live="polite">{l s='Copy' d='Shop.Theme.Customeraccount'}</span></span>
              </button>
            </div>
          {/if}
        </li>
      {/foreach}
    </ul>
    <p class="m4p-acc-note">{l s='Enter the code in the cart, in the “Promo code” field.' d='Shop.Theme.Customeraccount'}</p>
  {else}
    <div class="m4p-dash__panel m4p-acc-empty">
      <span class="m4p-acc-empty__icon">{include file='_partials/icon.tpl' icon='tag'}</span>
      <div class="m4p-acc-empty__body">
        <h2 class="m4p-dash__title">{l s='You have no discount codes' d='Shop.Theme.Customeraccount'}</h2>
        <p>{l s='Codes from your account manager and from promotions appear here with their conditions and end date.' d='Shop.Theme.Customeraccount'}</p>
        {if !empty($m4p_manager_chat_url)}
          <a class="btn btn-outline-primary btn-sm" href="{$m4p_manager_chat_url|escape:'html':'UTF-8'}">{include file='_partials/icon.tpl' icon='message-circle-more' icon_size=16}{l s='Ask your account manager about a discount' d='Shop.Theme.Customeraccount'}</a>
        {/if}
      </div>
    </div>
  {/if}
{/block}
