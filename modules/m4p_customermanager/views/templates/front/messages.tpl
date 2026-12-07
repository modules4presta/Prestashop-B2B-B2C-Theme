{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *
 * Messages with the account manager (layout/account.css): the manager's details in the head panel, the thread with
 * the customer's messages on the right, a new message under it. The manager card under the menu is left out here.
 *}
{extends file='customer/page.tpl'}

{block name='page_title'}
  {l s='Messages with your account manager' d='Shop.Theme.Customeraccount'}
{/block}

{block name='page_content'}
  {$chatPhone = $m4p_manager.phone|default:''|regex_replace:'/[^0-9+]/':''}
  <div class="m4p-chat">
    <section class="m4p-dash__panel m4p-chat__head" aria-label="{l s='Your account manager' d='Shop.Theme.Customeraccount'}">
      <p class="m4p-chat__who">
        {if $m4p_manager.photo}
          <picture class="m4p-mgr__face m4p-chat__face">
            {foreach from=$m4p_manager.photo.formats key=format item=url}
              <source type="image/{$format|escape:'html':'UTF-8'}" srcset="{$url|escape:'html':'UTF-8'}">
            {/foreach}
            <img src="{$m4p_manager.photo.src|escape:'html':'UTF-8'}" alt="" width="44" height="44" loading="lazy">
          </picture>
        {else}
          <span class="m4p-mgr__face m4p-chat__face" aria-hidden="true">{$m4p_manager.firstname|truncate:1:'':true|escape:'html':'UTF-8'}{$m4p_manager.lastname|truncate:1:'':true|escape:'html':'UTF-8'}</span>
        {/if}
        <span><b>{$m4p_manager.name|escape:'html':'UTF-8'}</b><small>{l s='Your account manager' d='Shop.Theme.Customeraccount'}</small></span>
      </p>
      <p class="m4p-chat__contact" data-cta-placement="account_manager" data-cta-kind="link" data-cta-trigger="static">
        {if $m4p_manager.email}<a class="m4p-mgr__line" data-cta-channel="email" href="mailto:{$m4p_manager.email|escape:'html':'UTF-8'}">{include file='_partials/icon.tpl' icon='mail' icon_size=16}<span>{$m4p_manager.email|escape:'html':'UTF-8'}</span></a>{/if}
        {if $chatPhone}<a class="m4p-mgr__line" data-cta-channel="phone" href="tel:{$chatPhone|escape:'html':'UTF-8'}">{include file='_partials/icon.tpl' icon='phone' icon_size=16}<span>{$m4p_manager.phone|escape:'html':'UTF-8'}</span></a>{/if}
      </p>
    </section>

    <section class="m4p-dash__panel m4p-chat__panel" aria-label="{l s='Conversation' d='Shop.Theme.Customeraccount'}">
      {if $m4p_messages}
        <div class="m4p-chat__scroll" data-scroll-panel>
        <ol class="m4p-chat__thread">
          {foreach from=$m4p_messages item=m}
            <li class="m4p-chat__msg{if $m.from_customer} is-mine{/if}">
              <span class="m4p-chat__meta">{if $m.from_customer}{l s='You' d='Shop.Theme.Customeraccount'}{else}{$m.author|escape:'html':'UTF-8'}{/if} – {$m.date_add|m4p_date:'time'}</span>
              <p class="m4p-chat__text">{$m.message|escape:'html':'UTF-8'|nl2br nofilter}</p>
            </li>
          {/foreach}
        </ol>
        </div>
      {else}
        <p class="m4p-chat__empty">{l s='Write your first message – your account manager replies here.' d='Shop.Theme.Customeraccount'}</p>
      {/if}

      <form class="m4p-chat__form" method="post" action="{$m4p_message_action|escape:'html':'UTF-8'}" novalidate>
        <input type="hidden" name="token" value="{$m4p_token|escape:'html':'UTF-8'}">
        <label class="form-label" for="m4p-message">{l s='New message' d='Shop.Theme.Customeraccount'}</label>
        <textarea class="form-control" id="m4p-message" name="m4p_message" rows="4" maxlength="{$m4p_message_max|intval}"
          placeholder="{l s='For example: a question about a delivery or a price' d='Shop.Theme.Customeraccount'}"{if $m4p_message_error} aria-invalid="true" aria-describedby="m4p-message-error"{/if}>{$m4p_message_value|escape:'html':'UTF-8'}</textarea>
        {if $m4p_message_error}
          <div class="m4p-field-error" id="m4p-message-error">{include file='_partials/icon.tpl' icon='circle-alert' icon_size=16}<ul><li>{$m4p_message_error|escape:'html':'UTF-8'}</li></ul></div>
        {/if}
        <div class="m4p-chat__send">
          <button class="btn btn-primary" type="submit" name="submitM4pCustomerMessage">{include file='_partials/icon.tpl' icon='message-circle-more' icon_size=18}{l s='Send' d='Shop.Theme.Customeraccount'}</button>
        </div>
      </form>
    </section>
  </div>
{/block}
