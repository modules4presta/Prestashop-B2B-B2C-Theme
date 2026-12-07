{* The same page answers a reset link that has expired: then it asks for a new link. *}
{capture assign='pwExpiredError'}{l s='The password change request expired. You should ask for a new one.' d='Shop.Notifications.Error'}{/capture}
{capture assign='pwInvalidEmail'}{l s='Invalid email address.' d='Shop.Notifications.Error'}{/capture}
{$pwExpired = in_array($pwExpiredError, $errors)}
{$pwEmail = ''}
{if isset($smarty.post.email)}{$pwEmail = stripslashes($smarty.post.email)}{/if}
{$pwEmailError = in_array($pwInvalidEmail, $errors)}
{$pwOtherErrors = array_diff($errors, [$pwExpiredError, $pwInvalidEmail])}
{$pwStep = 0}
{if $pwExpired}{$pwStep = 1}{/if}

{extends file='page.tpl'}

{block name='container_class'}container auth-layout{/block}

{block name='page_header_container'}
  {* no newsletter block on the login, registration and password pages (ps_emailsubscription reads the flag) *}
  {assign var='m4p_account_page' value=true scope='global'}
  {if $pwExpired}
    {include file='customer/_partials/auth-header.tpl' current={l s='Password' d='Shop.Theme.Customeraccount'} title={l s='New password' d='Shop.Theme.Customeraccount'}}
  {else}
    {include file='customer/_partials/auth-header.tpl' current={l s='Password' d='Shop.Theme.Customeraccount'} title={l s='Forgot your password?' d='Shop.Theme.Customeraccount'}}
  {/if}
{/block}

{block name='page_content'}
  <form action="{$urls.pages.password}" class="forgotten-password m4p-pw" method="post" novalidate
    data-ps-action="required-fields" data-required-email="{l s='Enter your e-mail' d='Shop.Theme.Customeraccount'}">
    {include file='customer/_partials/password-steps.tpl' current=$pwStep}

    {if $pwExpired}
      {capture assign='pwLinkHours'}{include file='customer/_partials/password-hours.tpl' minutes=Configuration::get('PS_PASSWD_RESET_VALIDITY')|intval|default:1440}{/capture}
      <div class="m4p-msg m4p-msg--danger" role="alert">
        {include file='_partials/message-icon.tpl' type='danger'}
        <div class="m4p-msg__body">
          <p class="m4p-msg__title">{l s='The password change link has expired' d='Shop.Theme.Customeraccount'}</p>
          <p class="m4p-msg__text">{l s='The link works for %hours% and only once. Send a new one – it will go to the same address.' sprintf=['%hours%' => $pwLinkHours] d='Shop.Theme.Customeraccount'}</p>
        </div>
      </div>
    {else}
      <p class="m4p-pw__lead">{l s='Enter the e-mail of your account. We will send a link to set a new password.' d='Shop.Theme.Customeraccount'}</p>
    {/if}

    {if $pwOtherErrors}
      <div class="m4p-msg m4p-msg--danger" role="alert">
        {include file='_partials/message-icon.tpl' type='danger'}
        <ul class="m4p-msg__body list-unstyled">
          {foreach $pwOtherErrors as $error}
            <li>{$error}</li>
          {/foreach}
        </ul>
      </div>
    {/if}

    <div class="mb-3">
      <label class="form-label" for="email">{l s='Email' d='Shop.Forms.Labels'}</label>
      <input type="email" name="email" id="email" value="{$pwEmail}" class="form-control{if $pwEmailError} is-invalid{/if}" autocomplete="email" required
        {if $pwEmailError}aria-invalid="true" aria-describedby="email-error"{/if}>
      {if $pwEmailError}
        <p class="m4p-field-error" id="email-error">
          {if $pwEmail|trim == ''}
            {l s='Enter your e-mail' d='Shop.Theme.Customeraccount'}
          {else}
            {l s='Enter the full e-mail address, e.g. name@company.com' d='Shop.Theme.Customeraccount'}
          {/if}
        </p>
      {/if}
    </div>

    <button id="send-reset-link" class="btn btn-primary" name="submit" type="submit">
      {if $pwExpired}
        {l s='Send a new link' d='Shop.Theme.Customeraccount'}
      {else}
        {l s='Send link' d='Shop.Theme.Customeraccount'}
      {/if}
    </button>

    {include file='customer/_partials/password-back.tpl'}
  </form>
{/block}

{block name='page_footer'}{/block}
