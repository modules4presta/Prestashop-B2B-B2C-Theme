{$pwEmail = ''}
{if isset($smarty.post.email)}{$pwEmail = stripslashes($smarty.post.email)}{/if}

{extends file='page.tpl'}

{block name='container_class'}container auth-layout{/block}

{block name='page_header_container'}
  {* no newsletter block on the login, registration and password pages (ps_emailsubscription reads the flag) *}
  {assign var='m4p_account_page' value=true scope='global'}
  {include file='customer/_partials/auth-header.tpl' current={l s='Password' d='Shop.Theme.Customeraccount'} title={l s='Forgot your password?' d='Shop.Theme.Customeraccount'}}
{/block}

{block name='page_content'}
  <div class="m4p-pw">
    {include file='customer/_partials/password-steps.tpl' current=1}

    {if count($successes)}
      {capture assign='pwLinkHours'}{include file='customer/_partials/password-hours.tpl' minutes=Configuration::get('PS_PASSWD_RESET_VALIDITY')|intval|default:1440}{/capture}
      {capture assign='pwNextHours'}{include file='customer/_partials/password-hours.tpl' minutes=Configuration::get('PS_PASSWD_TIME_FRONT')|intval|default:360 after=true}{/capture}
      <div class="m4p-msg m4p-msg--success" role="status" tabindex="-1">
        {include file='_partials/message-icon.tpl' type='success'}
        <div class="m4p-msg__body">
          <p class="m4p-msg__title">{l s='Link sent' d='Shop.Theme.Customeraccount'}</p>
          <p class="m4p-msg__text">{l s='If an account with the address [1]%email%[/1] exists, we have sent a link to change the password to it. The link works for %hours%.' sprintf=['%email%' => $pwEmail|escape:'html':'UTF-8', '%hours%' => $pwLinkHours, '[1]' => '<b>', '[/1]' => '</b>'] d='Shop.Theme.Customeraccount'}</p>
        </div>
      </div>
      <p class="m4p-pw__note">{l s='Cannot see the message? Check the spam folder. Another link can be sent %after%.' sprintf=['%after%' => $pwNextHours] d='Shop.Theme.Customeraccount'}</p>
    {/if}

    {include file='customer/_partials/password-back.tpl'}
  </div>
{/block}

{block name='page_footer'}{/block}
