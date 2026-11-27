{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *
 * API key of the account (layout/account.css), three states: no key (what it gives and "Generate the key"), right
 * after generating (the full key once, with copying) and an active key (its data and actions); below, the panel for
 * the developer with the API address and an example request. Forms post to the module's apiaccount controller.
 *}
{extends file='customer/page.tpl'}

{block name='page_title'}
  {l s='API key' d='Shop.Theme.Customeraccount'}
{/block}

{block name='page_content'}
  {$apiKey = $api_key_row|default:null}
  {$apiActive = $apiKey && $apiKey.status == 'active'}
  {capture name='apiExample'}curl {$api_base_url}/v1/products \
  -H "Authorization: Bearer {l s='<key>' d='Shop.Theme.Customeraccount'}"{/capture}
  {$apiExample = $smarty.capture.apiExample}
  {$apiScopes = [
    'read_me' => {l s='API profile' d='Shop.Theme.Customeraccount'},
    'read_products' => {l s='Product catalogue' d='Shop.Theme.Customeraccount'},
    'read_categories' => {l s='Categories' d='Shop.Theme.Customeraccount'},
    'read_stock' => {l s='Stock levels' d='Shop.Theme.Customeraccount'},
    'read_order' => {l s='Reading orders' d='Shop.Theme.Customeraccount'},
    'create_order' => {l s='Placing orders' d='Shop.Theme.Customeraccount'},
    'manage_webhooks' => {l s='Webhooks' d='Shop.Theme.Customeraccount'}
  ]}

  <div class="m4p-api">
    {if !$has_access}
      <div class="m4p-dash__panel m4p-acc-empty">
        <span class="m4p-acc-empty__icon">{include file='_partials/icon.tpl' icon='key'}</span>
        <div class="m4p-acc-empty__body">
          <h2 class="m4p-dash__title">{l s='The API key is for dropshipping partners' d='Shop.Theme.Customeraccount'}</h2>
          <p>{l s='Ask your account manager to open dropshipping for your account.' d='Shop.Theme.Customeraccount'}</p>
        </div>
      </div>
    {else}
      {if $fresh_key}
        <section class="m4p-dash__panel m4p-api__new" aria-labelledby="m4p-api-new-title">
          <div class="m4p-msg m4p-msg--success" role="status">
            {include file='_partials/message-icon.tpl' type='success'}
            <div class="m4p-msg__body">
              <p class="m4p-msg__title" id="m4p-api-new-title">{l s='Key generated' d='Shop.Theme.Customeraccount'}</p>
              <p class="m4p-msg__text">{l s='Copy it now. After you refresh the page, we show only its beginning.' d='Shop.Theme.Customeraccount'}</p>
            </div>
          </div>
          <div class="m4p-api__key">
            <code class="m4p-api__key-text">{$fresh_key|escape:'html':'UTF-8'}</code>
            <button type="button" class="btn btn-primary" data-m4p-acc-copy="{$fresh_key|escape:'html':'UTF-8'}" data-m4p-acc-copied="{l s='Copied' d='Shop.Theme.Customeraccount'}" data-delay-replay>{include file='_partials/icon.tpl' icon='copy' icon_size=16}<span data-m4p-acc-copy-label aria-live="polite">{l s='Copy the key' d='Shop.Theme.Customeraccount'}</span></button>
          </div>
        </section>
      {elseif $apiActive}
        <section class="m4p-dash__panel" aria-labelledby="m4p-api-key-title">
          <h2 class="m4p-dash__title" id="m4p-api-key-title">{l s='Your key' d='Shop.Theme.Customeraccount'}</h2>
          <dl class="m4p-kv">
            <div><dt>{l s='Key' d='Shop.Theme.Customeraccount'}</dt><dd><code class="m4p-api__prefix">{$apiKey.key_prefix|escape:'html':'UTF-8'}…</code> <span class="m4p-label m4p-label--success">{l s='Active' d='Shop.Theme.Customeraccount'}</span></dd></div>
            <div><dt>{l s='Last used' d='Shop.Theme.Customeraccount'}</dt><dd>{if $apiKey.last_used_at > '1000'}{$apiKey.last_used_at|date_format:'%d.%m.%Y, %H:%M'}{else}{l s='Not used yet' d='Shop.Theme.Customeraccount'}{/if}</dd></div>
            <div><dt>{l s='Limit' d='Shop.Theme.Customeraccount'}</dt><dd>{$apiKey.rate_limit_rpm|intval|m4p_units:{l s='request' d='Shop.Theme.Customeraccount'}} {l s='per minute' d='Shop.Theme.Customeraccount'}</dd></div>
            <div><dt>{l s='Prices' d='Shop.Theme.Customeraccount'}</dt><dd>{if $apiKey.pricing_mode == 'third_party'}{l s='for an external recipient' d='Shop.Theme.Customeraccount'}{else}{l s='from your price list, net' d='Shop.Theme.Customeraccount'}{/if}</dd></div>
            {if $apiKey.minimum_logistics_amount > 0}
              <div><dt>{l s='Logistics minimum' d='Shop.Theme.Customeraccount'}</dt><dd>{l s='%amount% net' sprintf=['%amount%' => {$apiKey.minimum_logistics_amount|m4p_price}] d='Shop.Theme.Customeraccount'}</dd></div>
            {/if}
            <div>
              <dt>{l s='Permissions' d='Shop.Theme.Customeraccount'}</dt>
              <dd>
                <ul class="m4p-api__scopes">
                  {foreach $apiScopes as $apiScope => $apiScopeName}
                    {$apiOn = in_array($apiScope, $api_scopes)}
                    <li class="{if $apiOn}is-on{else}is-off{/if}">{include file='_partials/icon.tpl' icon={($apiOn) ? 'check' : 'x'} icon_size=16}<span>{$apiScopeName}</span>{if !$apiOn}<span class="visually-hidden"> – {l s='off' d='Shop.Theme.Customeraccount'}</span>{/if}</li>
                  {/foreach}
                </ul>
              </dd>
            </div>
          </dl>
          <form class="m4p-api__actions" action="{$form_action|escape:'html':'UTF-8'}" method="post">
            <input type="hidden" name="m4p_token" value="{$csrf_token|escape:'html':'UTF-8'}">
            <button type="submit" name="m4p_action" value="regenerate" class="btn btn-outline-primary btn-sm">{include file='_partials/icon.tpl' icon='repeat' icon_size=16}{l s='Generate a new key' d='Shop.Theme.Customeraccount'}</button>
            <details class="m4p-addr__del m4p-api__revoke">
              <summary class="btn btn-outline-danger btn-sm">{include file='_partials/icon.tpl' icon='x' icon_size=16}{l s='Turn the key off' d='Shop.Theme.Customeraccount'}</summary>
              <div class="m4p-addr__confirm" role="group" aria-label="{l s='Turn the key off' d='Shop.Theme.Customeraccount'}">
                <p>{l s='Turn the key off? The shop connected with it loses access at once.' d='Shop.Theme.Customeraccount'}</p>
                <button type="submit" name="m4p_action" value="revoke" class="btn btn-danger btn-sm">{l s='Turn off' d='Shop.Theme.Customeraccount'}</button>
              </div>
            </details>
          </form>
          <p class="m4p-acc-note">{l s='A new key turns the current one off at once – replace it in your shop.' d='Shop.Theme.Customeraccount'}</p>
        </section>
      {else}
        <div class="m4p-dash__panel m4p-acc-empty">
          <span class="m4p-acc-empty__icon">{include file='_partials/icon.tpl' icon='key'}</span>
          <div class="m4p-acc-empty__body">
            <h2 class="m4p-dash__title">{l s='Connect your shop with the wholesaler' d='Shop.Theme.Customeraccount'}</h2>
            <p>{l s='The key lets your shop read our catalogue with your prices and stock and place orders that we ship straight to your customers.' d='Shop.Theme.Customeraccount'}</p>
            <ul class="m4p-api__scopes m4p-api__scopes--two">
              {foreach $apiScopes as $apiScopeName}
                <li class="is-on">{include file='_partials/icon.tpl' icon='check' icon_size=16}<span>{$apiScopeName}</span></li>
              {/foreach}
            </ul>
            <form action="{$form_action|escape:'html':'UTF-8'}" method="post">
              <input type="hidden" name="m4p_token" value="{$csrf_token|escape:'html':'UTF-8'}">
              <button type="submit" name="m4p_action" value="generate" class="btn btn-primary btn-sm">{include file='_partials/icon.tpl' icon='key' icon_size=16}{l s='Generate the key' d='Shop.Theme.Customeraccount'}</button>
            </form>
          </div>
        </div>
      {/if}

      <section class="m4p-dash__panel" aria-labelledby="m4p-api-dev-title">
        <h2 class="m4p-dash__title" id="m4p-api-dev-title">{l s='For the developer' d='Shop.Theme.Customeraccount'}</h2>
        <dl class="m4p-kv">
          <div><dt>{l s='API address' d='Shop.Theme.Customeraccount'}</dt><dd><code class="m4p-api__url">{$api_base_url|escape:'html':'UTF-8'}/v1</code></dd></div>
          <div><dt>{l s='Specification' d='Shop.Theme.Customeraccount'}</dt><dd><a class="m4p-wl__link" href="{$openapi_url|escape:'html':'UTF-8'}" target="_blank" rel="noopener">{include file='_partials/icon.tpl' icon='external-link' icon_size=16}OpenAPI (JSON)</a></dd></div>
        </dl>
        <div class="m4p-api__code">
          <div class="m4p-api__code-head">
            <span>{l s='Example: product catalogue' d='Shop.Theme.Customeraccount'}</span>
            <button type="button" class="m4p-wl__link" data-m4p-acc-copy="{$apiExample|escape:'html':'UTF-8'}" data-m4p-acc-copied="{l s='Copied' d='Shop.Theme.Customeraccount'}" data-delay-replay>{include file='_partials/icon.tpl' icon='copy' icon_size=16}<span data-m4p-acc-copy-label aria-live="polite">{l s='Copy' d='Shop.Theme.Customeraccount'}</span></button>
          </div>
          <pre><code>{$apiExample|escape:'html':'UTF-8'}</code></pre>
        </div>
      </section>
    {/if}
  </div>
{/block}
