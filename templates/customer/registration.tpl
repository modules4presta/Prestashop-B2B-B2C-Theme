{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *}
{extends file='page.tpl'}

{block name='container_class'}container auth-layout{/block}

{block name='page_header_container'}
  {* no newsletter block on the login, registration and password pages (ps_emailsubscription reads the flag) *}
  {assign var='m4p_account_page' value=true scope='global'}
  {include file='customer/_partials/auth-header.tpl' current={l s='Create account' d='Shop.Theme.Customeraccount'} title={l s='Create account' d='Shop.Theme.Customeraccount'}}
{/block}

{block name='page_content'}
  {block name='register_form_container'}
    {include file='customer/_partials/auth-switch.tpl' active='register'}
    {$hook_create_account_top nofilter}
    <section class="register-form">
      {render file='customer/_partials/customer-form.tpl' ui=$register_form mode='register'}
    </section>
  {/block}
{/block}
