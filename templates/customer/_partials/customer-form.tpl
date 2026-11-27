{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *
 * Registration with the account type of m4p_customerverify: account type first, the company block (NIP with the GUS
 * lookup, company name), the social title for private persons, the name pair, e-mail and password,
 * then the consents in the order of the mockup. Other forms keep the core order.
 *}
{block name='customer_form'}
  {block name='customer_form_errors'}
    {include file='_partials/form-errors.tpl' errors=$errors['']}
  {/block}

{$m4pRegister = isset($mode) && $mode === 'register' && isset($m4p_account_type)}
<form 
  action="{block name='customer_form_actionurl'}{$action}{/block}" 
  class="js-customer-form{if $m4pRegister} m4p-register{/if}" 
  id="customer-form" 
  method="post" 
  {if $m4pRegister}
    novalidate
    data-ps-action="required-fields"
    data-required-email="{l s='Enter your e-mail' d='Shop.Theme.Customeraccount'}"
    data-required-password="{l s='Enter your password' d='Shop.Theme.Customeraccount'}"
    data-required-firstname="{l s='Enter your first name' d='Shop.Theme.Customeraccount'}"
    data-required-lastname="{l s='Enter your last name' d='Shop.Theme.Customeraccount'}"
    data-required-checkbox="{l s='Tick the consent to create the account' d='Shop.Theme.Customeraccount'}"
  {else}
    data-ps-action="form-validation"
  {/if}
  aria-label="{l s='Your personal information' d='Shop.Theme.Customeraccount'}"
>
  <section>
    {block "form_fields"}
      {if $m4pRegister}
        {$byName = []}
        {foreach from=$formFields item="field"}{$byName[$field.name] = $field}{/foreach}
        {$placed = ['account_type', 'siret', 'company', 'id_gender', 'firstname', 'lastname', 'email', 'password', 'customer_privacy', 'psgdpr']}

        {if isset($byName.account_type)}
          {include file='customer/_partials/account-type.tpl' field=$byName.account_type}
        {/if}

        {if isset($byName.siret) || isset($byName.company)}
          <div class="m4p-register__company" data-m4p-account-type-only="company">
            {if isset($byName.siret)}
              {$siretField = $byName.siret}
              {$siretField.label = {l s='NIP' d='Shop.Theme.Customeraccount'}}
              {form_field field=$siretField}
            {/if}
            {if isset($byName.company)}
              {$companyHidden = isset($m4p_getfromgus) && !$byName.company.value && empty($byName.company.errors)}
              <div data-m4p-gus-collapse data-reveal-on-error{if $companyHidden} hidden{/if}>
                {form_field field=$byName.company}
              </div>
            {/if}
          </div>
        {/if}

        {if isset($byName.id_gender)}
          {$genderField = $byName.id_gender}
          {$genderField.label = {l s='Mr / Ms (optional)' d='Shop.Theme.Customeraccount'}}
          <div class="m4p-register__gender" data-m4p-account-type-only="private">{form_field field=$genderField}</div>
        {/if}

        <div class="m4p-register__pair">
          {foreach ['firstname', 'lastname'] as $name}
            {if isset($byName[$name])}
              {$nameField = $byName[$name]}
              {$nameField.availableValues.comment = null}
              {form_field field=$nameField}
            {/if}
          {/foreach}
        </div>

        {if isset($byName.email)}
          {$emailField = $byName.email}
          {$emailField.label = {l s='E-mail for signing in' d='Shop.Theme.Customeraccount'}}
          {$emailField.availableValues.comment = $m4p_account_type.types[$m4p_account_type.current].email_note|default:''}
          {$emailField.availableValues.comment_ref = 'm4p-account-type-note'}
          {form_field field=$emailField}
        {/if}

        {if isset($byName.password)}
          <div data-ps-ref="password-field">{form_field field=$byName.password}</div>
        {/if}

        {* The consents carry no margins of their own (m4p_flush): only the group's gap spaces them. *}
        <div class="m4p-register__consents">
          {foreach ['customer_privacy', 'psgdpr'] as $name}
            {if isset($byName[$name])}{$consentField = $byName[$name]}{$consentField.m4p_flush = true}{form_field field=$consentField}{/if}
          {/foreach}
          {foreach from=$formFields item="field"}
            {if $field.name === 'newsletter'}
              {$field.label = {l s='Send me promotions and short-dated products by e-mail (newsletter)' d='Shop.Theme.Customeraccount'}}
            {/if}
            {$field.m4p_flush = true}
            {if !in_array($field.name, $placed)}{form_field field=$field}{/if}
          {/foreach}
        </div>
      {elseif $page.page_name == 'identity'}
        {* Account details: company and tax ID read only (kept as hidden fields), contact person, sign-in e-mail,
           password change, then the consents and the newsletter. *}
        {$byName = []}
        {foreach from=$formFields item="field"}{$byName[$field.name] = $field}{/foreach}
        {$idfPlaced = ['id_gender', 'company', 'siret', 'firstname', 'lastname', 'email', 'password', 'new_password']}
        {$idfCompany = (isset($byName.company) && $byName.company.value|trim != '') || (isset($byName.siret) && $byName.siret.value|trim != '')}
        {foreach ['id_gender', 'company', 'siret'] as $name}
          {if isset($byName[$name])}
            {if $byName[$name].type == 'radio-buttons'}
              {foreach $byName[$name].availableValues as $idfValue => $idfLabel}{if $idfValue == $byName[$name].value}<input type="hidden" name="{$name}" value="{$idfValue}">{/if}{/foreach}
            {else}
              <input type="hidden" name="{$name}" value="{$byName[$name].value}">
            {/if}
          {/if}
        {/foreach}

        {if $idfCompany}
          <div class="m4p-idf__group">
            <h2 class="m4p-idf__h2">{l s='Company' d='Shop.Theme.Customeraccount'}</h2>
            <dl class="m4p-idf__kv">
              <div><dt>{l s='Name' d='Shop.Theme.Customeraccount'}</dt><dd>{$byName.company.value|default:''}</dd></div>
              <div><dt>{l s='NIP' d='Shop.Theme.Customeraccount'}</dt><dd>{$byName.siret.value|default:''|regex_replace:'/^(\d{3})(\d{3})(\d{2})(\d{2})$/':'$1 $2 $3 $4'}</dd></div>
            </dl>
            {$idfManager = $m4p_header.account.manager|default:null}
            {if $idfManager && $idfManager.email}{$idfReach = "mailto:`$idfManager.email`"}{else}{$idfReach = $urls.pages.contact}{/if}
            {capture name='idfLink'}<a href="{$idfReach|escape:'html':'UTF-8'}">{/capture}
            <p class="m4p-idf__hint">{l s='To change the company name or tax ID, contact [1]your account manager[/1].' sprintf=['[1]' => $smarty.capture.idfLink, '[/1]' => '</a>'] d='Shop.Theme.Customeraccount'}</p>
          </div>
        {/if}

        <div class="m4p-idf__group">
          <h2 class="m4p-idf__h2">{if $idfCompany}{l s='Contact person' d='Shop.Theme.Customeraccount'}{else}{l s='Personal details' d='Shop.Theme.Customeraccount'}{/if}</h2>
          <div class="m4p-idf__pair">
            {foreach ['firstname', 'lastname'] as $name}
              {if isset($byName[$name])}
                {$idfField = $byName[$name]}
                {$idfField.availableValues.comment = null}
                {form_field field=$idfField}
              {/if}
            {/foreach}
          </div>
          {if isset($byName.email)}
            {$idfEmail = $byName.email}
            {$idfEmail.label = {l s='E-mail for signing in' d='Shop.Theme.Customeraccount'}}
            {form_field field=$idfEmail}
          {/if}
        </div>

        <div class="m4p-idf__group">
          <h2 class="m4p-idf__h2">{l s='Change password' d='Shop.Theme.Customeraccount'}</h2>
          <div class="m4p-idf__pair">
            {if isset($byName.password)}
              {$idfPassword = $byName.password}
              {$idfPassword.label = {l s='Current password' d='Shop.Theme.Customeraccount'}}
              <div>
                {form_field field=$idfPassword}
                <p class="m4p-idf__note">{l s='Needed to save any change.' d='Shop.Theme.Customeraccount'}</p>
              </div>
            {/if}
            {if isset($byName.new_password)}
              {$idfNew = $byName.new_password}
              {$idfNew.label = {l s='New password' d='Shop.Theme.Customeraccount'}}
              <div data-ps-ref="password-field">{form_field field=$idfNew}</div>
            {/if}
          </div>
        </div>

        <div class="m4p-idf__group m4p-idf__consents">
          {foreach from=$formFields item="field"}
            {$field.m4p_flush = true}
            {if !in_array($field.name, $idfPlaced) && $field.name !== 'newsletter'}{form_field field=$field}{/if}
          {/foreach}
          {if isset($byName.newsletter)}
            {$idfNews = $byName.newsletter}
            {$idfNews.m4p_flush = true}
            {$idfNews.label = {l s='Send me promotions and short-dated products by e-mail (newsletter)' d='Shop.Theme.Customeraccount'}}
            {form_field field=$idfNews}
          {/if}
        </div>
      {else}
        {foreach from=$formFields item="field"}
          {block "form_field"}
            {if $field.name === "new_password" && $page.page_name == "identity"}
              <div data-ps-ref="password-field">
                {form_field field=$field}
              </div>
            {elseif $field.type === "password" && $page.page_name != "identity"}
              <div data-ps-ref="password-field">
                {form_field field=$field}
              </div>
            {else}
              {form_field field=$field}
            {/if}
          {/block}
        {/foreach}
      {/if}
      {if !$m4pRegister}{$hook_create_account_form nofilter}{/if}
    {/block}
  </section>

  {block name='customer_form_footer'}
    <input type="hidden" name="submitCreate" value="1">

    <footer class="buttons-wrapper buttons-wrapper--end">
      {block "form_buttons"}
        <button class="btn btn-primary form-control-submit" data-link-action="save-customer" type="submit" data-ps-action="form-validation-submit"{if $m4pRegister} data-m4p-account-type-submit{/if}>
        {if $m4pRegister}
          {$m4p_account_type.types[$m4p_account_type.current].submit|default:{l s='Create account' d='Shop.Theme.Actions'}}
        {elseif isset($mode) && $mode === "register"}
          {l s='Create account' d='Shop.Theme.Actions'}
        {elseif $page.page_name == 'identity'}
          {l s='Save changes' d='Shop.Theme.Customeraccount'}
        {else}
          {l s='Save' d='Shop.Theme.Actions'}
        {/if}
        </button>
      {/block}
    </footer>
    {* On registration the hook carries the reCAPTCHA note, which belongs under the button. *}
    {if $m4pRegister}{$hook_create_account_form nofilter}{/if}
  {/block}
</form>
{/block}
