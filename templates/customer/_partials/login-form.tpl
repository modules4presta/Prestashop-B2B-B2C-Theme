{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *}
{block name='login_form'}
  {block name='login_form_start'}{/block}

  {block name='login_form_errors'}
    {capture assign='authFailedError'}{l s='Authentication failed.' d='Shop.Notifications.Error'}{/capture}
    {if $errors['']|count === 1 && $errors[''][0] === $authFailedError}
      <div class="help-block">
        <div class="alert alert-danger mt-3" role="alert">
          {include file='_partials/message-icon.tpl' type='danger'}
          <div class="m4p-msg__body">
            <p class="m4p-msg__title">{l s='Incorrect e-mail or password' d='Shop.Theme.Customeraccount'}</p>
            <p class="m4p-msg__text">{l s='Check both fields. If you forgot your password, set a new one with the link under the form.' d='Shop.Theme.Customeraccount'}</p>
          </div>
        </div>
      </div>
    {else}
      {include file='_partials/form-errors.tpl' errors=$errors['']}
    {/if}
  {/block}

  <form
    id="login-form"
    class="m4p-login"
    action="{block name='login_form_actionurl'}{$action}{/block}"
    method="post"
    novalidate
    data-ps-action="required-fields"
    data-required-email="{l s='Enter your e-mail' d='Shop.Theme.Customeraccount'}"
    data-required-password="{l s='Enter your password' d='Shop.Theme.Customeraccount'}"
  >
    {block name='login_form_fields'}
      {foreach from=$formFields item="field"}
        {block name='form_field'}
          {form_field field=$field}
        {/block}
      {/foreach}
    {/block}

    {block name='login_form_footer'}
      <input type="hidden" name="submitLogin" value="1" tabindex="-1">

      <a class="m4p-login__forgot" href="{$urls.pages.password}" rel="nofollow">
        {l s='Forgot your password?' d='Shop.Theme.Customeraccount'}
      </a>

      {block name='form_buttons'}
        <button id="submit-login" class="btn btn-primary m4p-login__submit" data-link-action="sign-in" type="submit" data-ps-action="form-validation-submit">
          {l s='Sign in' d='Shop.Theme.Actions'}
        </button>
      {/block}

      {hook h='displayM4pRecaptcha' action='login'}
    {/block}
  </form>

  {block name='login_form_end'}{/block}
{/block}
