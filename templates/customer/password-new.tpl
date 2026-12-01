{extends file='page.tpl'}

{block name='container_class'}container auth-layout{/block}

{block name='page_header_container'}
  {* no newsletter block on the login, registration and password pages (ps_emailsubscription reads the flag) *}
  {assign var='m4p_account_page' value=true scope='global'}
  {include file='customer/_partials/auth-header.tpl' current={l s='Password' d='Shop.Theme.Customeraccount'} title={l s='New password' d='Shop.Theme.Customeraccount'}}
{/block}

{block name='page_content'}
  <form action="{$urls.pages.password}" class="m4p-pw" method="post">
    {include file='customer/_partials/password-steps.tpl' current=2}

    {if count($errors)}
      <div class="m4p-msg m4p-msg--danger" role="alert">
        {include file='_partials/message-icon.tpl' type='danger'}
        <ul class="m4p-msg__body list-unstyled">
          {foreach $errors as $error}
            <li>{$error}</li>
          {/foreach}
        </ul>
      </div>
    {/if}

    <p class="m4p-pw__lead">{l s='Account: [1]%email%[/1]' sprintf=['%email%' => stripslashes($customer_email)|escape:'html':'UTF-8', '[1]' => '<b>', '[/1]' => '</b>'] d='Shop.Theme.Customeraccount'}</p>

    <div class="mb-3" data-ps-ref="password-field">
      <label class="form-label" for="field-passwd">{l s='New password' d='Shop.Theme.Customeraccount'}</label>
      <div class="m4p-password">
        <input class="form-control m4p-password__input" id="field-passwd" type="password" name="passwd" value="" autocomplete="new-password" required
          minlength="{$configuration.password_policy.minimum_length|default:8}"
          maxlength="{$configuration.password_policy.maximum_length|default:72}"
          data-minscore="{$configuration.password_policy.minimum_score|default:3}"
          data-bs-placement="top"
          data-bs-trigger="manual"
          data-ps-ref="password-policy-input"
          spellcheck="false">
        <button class="m4p-password__toggle" type="button" data-ps-action="toggle-password"
          data-text-show="{l s='Show password' d='Shop.Theme.Actions'}"
          data-text-hide="{l s='Hide password' d='Shop.Theme.Actions'}"
          aria-label="{l s='Show password' d='Shop.Theme.Actions'}"
          aria-controls="field-passwd" aria-pressed="false">
          {include file='_partials/icon.tpl' icon='eye' icon_size=18}
        </button>
      </div>
      <div data-ps-target="password-feedback-target"></div>
    </div>

    <div class="mb-3">
      <label class="form-label" for="field-confirmation">{l s='Repeat the new password' d='Shop.Theme.Customeraccount'}</label>
      <div class="m4p-password">
        <input class="form-control m4p-password__input" id="field-confirmation" type="password" name="confirmation" value="" autocomplete="new-password" required spellcheck="false">
        <button class="m4p-password__toggle" type="button" data-ps-action="toggle-password"
          data-text-show="{l s='Show password' d='Shop.Theme.Actions'}"
          data-text-hide="{l s='Hide password' d='Shop.Theme.Actions'}"
          aria-label="{l s='Show password' d='Shop.Theme.Actions'}"
          aria-controls="field-confirmation" aria-pressed="false">
          {include file='_partials/icon.tpl' icon='eye' icon_size=18}
        </button>
      </div>
    </div>

    <input type="hidden" name="token" id="token" value="{$customer_token}">
    <input type="hidden" name="id_customer" id="id_customer" value="{$id_customer}">
    <input type="hidden" name="reset_token" id="reset_token" value="{$reset_token}">

    <button class="btn btn-primary" type="submit" name="submit">
      {l s='Save the new password' d='Shop.Theme.Customeraccount'}
    </button>

    {include file='customer/_partials/password-back.tpl'}
  </form>
{/block}

{block name='page_footer'}{/block}
