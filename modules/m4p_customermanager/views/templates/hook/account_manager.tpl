{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *
 * Account manager card under the account menu (layout/account.css): the manager's e-mail and phone, also when they
 * are the shop's own (user's decision 26.11).
 *}

{if isset($m4p_manager) && $m4p_manager}
  {$mgrPhone = $m4p_manager.phone|default:''|regex_replace:'/[^0-9+]/':''}
  {$mgrEmail = $m4p_manager.email != ''}
  <section class="m4p-mgr" data-cta-placement="account_manager" data-cta-kind="link" data-cta-trigger="static" aria-labelledby="m4p-mgr-title">
    <p class="m4p-mgr__label" id="m4p-mgr-title">{l s='Your account manager' d='Shop.Theme.Customeraccount'}</p>
    <p class="m4p-mgr__who">
      {if $m4p_manager.photo}
        <picture class="m4p-mgr__face">
          {foreach from=$m4p_manager.photo.formats key=format item=url}
            <source type="image/{$format|escape:'html':'UTF-8'}" srcset="{$url|escape:'html':'UTF-8'}">
          {/foreach}
          <img src="{$m4p_manager.photo.src|escape:'html':'UTF-8'}" alt="" width="36" height="36" loading="lazy">
        </picture>
      {else}
        <span class="m4p-mgr__face" aria-hidden="true">{$m4p_manager.firstname|truncate:1:'':true|escape:'html':'UTF-8'}{$m4p_manager.lastname|truncate:1:'':true|escape:'html':'UTF-8'}</span>
      {/if}
      <b>{$m4p_manager.name|escape:'html':'UTF-8'}</b>
    </p>
    {if $mgrEmail}
      <a class="m4p-mgr__line" data-cta-channel="email" href="mailto:{$m4p_manager.email|escape:'html':'UTF-8'}">{include file='_partials/icon.tpl' icon='mail' icon_size=16}<span>{$m4p_manager.email|escape:'html':'UTF-8'}</span></a>
    {/if}
    {if $mgrPhone != ''}
      <a class="m4p-mgr__line" data-cta-channel="phone" href="tel:{$mgrPhone|escape:'html':'UTF-8'}">{include file='_partials/icon.tpl' icon='phone' icon_size=16}<span>{$m4p_manager.phone|escape:'html':'UTF-8'}</span></a>
    {/if}
    {if $m4p_note}
      <p class="m4p-mgr__note">{$m4p_note|escape:'html':'UTF-8'|nl2br nofilter}</p>
    {/if}

    {if !empty($m4p_manager_chat_url)}
      <a class="btn btn-outline-primary btn-sm" href="{$m4p_manager_chat_url|escape:'html':'UTF-8'}">
        {include file='_partials/icon.tpl' icon='message-circle-more' icon_size=16}
        {l s='Write to your account manager' d='Shop.Theme.Catalog'}
      </a>
    {elseif $mgrEmail}
      <a class="btn btn-outline-primary btn-sm" data-cta-channel="email" href="mailto:{$m4p_manager.email|escape:'html':'UTF-8'}">
        {include file='_partials/icon.tpl' icon='message-circle-more' icon_size=16}
        {l s='Write to your account manager' d='Shop.Theme.Catalog'}
      </a>
    {/if}
  </section>
{/if}
