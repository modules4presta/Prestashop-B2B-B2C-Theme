{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *}
{$componentName = 'login'}

{extends file='page.tpl'}

{block name='container_class'}container auth-layout{/block}

{block name='page_header_container'}
  {* no newsletter block on the login, registration and password pages (ps_emailsubscription reads the flag) *}
  {assign var='m4p_account_page' value=true scope='global'}
  {include file='customer/_partials/auth-header.tpl' current={l s='Login' d='Shop.Theme.Customeraccount'} title={l s='Account' d='Shop.Theme.Customeraccount'}}
{/block}

{block name='page_content'}
  {block name='login_form_container'}
    {include file='customer/_partials/auth-switch.tpl' active='login'}
    <div class="{$componentName}">
      <section class="{$componentName}__form-wrapper">
        {render file='customer/_partials/login-form.tpl' ui=$login_form}
        <p class="m4p-login__note">{l s='No account yet? Create one in the next tab – for a company or for private use.' d='Shop.Theme.Customeraccount'}</p>
      </section>

      {block name='display_after_login_form'}
        {hook h='displayCustomerLoginFormAfter'}
      {/block}
    </div>
  {/block}
{/block}
