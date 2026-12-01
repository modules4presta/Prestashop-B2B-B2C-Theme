{**
 * Help box under the buy box: a company customer with an account manager (m4p_customermanager) sees the manager and
 * the manager's e-mail and phone; everyone else the sales department and a link to the contact page.
 *}
{$helpManager = $m4p_header.account.manager|default:null}
{if !empty($m4p_shop.b2b) && $helpManager}
  <aside class="product__help-box" data-cta-placement="account_manager" data-cta-kind="link" data-cta-trigger="static" aria-label="{l s='Help' d='Shop.Theme.Global'}">
    <p class="product__help-title">{include file='_partials/icon.tpl' icon='user' icon_size=16}{l s='Your account manager: %name%' sprintf=['%name%' => $helpManager.name] d='Shop.Theme.Catalog'}</p>
    {if $helpbox_manager_text}<p class="product__help-text">{$helpbox_manager_text}</p>{/if}
    {if !empty($helpManager.email) || !empty($helpManager.phone)}
      <p class="product__help-contact">
        {if !empty($helpManager.email)}<a class="product__help-link" data-cta-channel="email" href="mailto:{$helpManager.email|escape:'html':'UTF-8'}">{$helpManager.email|escape:'html':'UTF-8'}</a>{/if}
        {if !empty($helpManager.phone)}<a class="product__help-link" data-cta-channel="phone" href="tel:{$helpManager.phone_href|escape:'html':'UTF-8'}">{$helpManager.phone|escape:'html':'UTF-8'}</a>{/if}
      </p>
    {else}
      <a class="product__help-link" href="{$urls.pages.my_account}">{l s='Write to your account manager' d='Shop.Theme.Catalog'}</a>
    {/if}
  </aside>
{elseif $helpbox_title || $helpbox_text}
  <aside class="product__help-box" aria-label="{l s='Help' d='Shop.Theme.Global'}">
    {if $helpbox_title}<p class="product__help-title">{include file='_partials/icon.tpl' icon='message-circle-more' icon_size=16}{$helpbox_title}</p>{/if}
    {if $helpbox_text}<p class="product__help-text">{$helpbox_text nofilter}</p>{/if}
    {if $helpbox_link}<a class="product__help-link" href="{$helpbox_contact_url}">{$helpbox_link}</a>{/if}
  </aside>
{/if}
