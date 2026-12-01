{**
 * Contact page: three ways to get in touch (call, write, the account manager or a company account), the contact
 * form and the address. Phone, e-mail, hours and the company address come from m4p_core, as in the footer; the
 * footer leaves its contact column out on this page.
 *}
{$ctFooter = $m4p_footer|default:[]}
{$ctHeader = $m4p_header|default:[]}
{$ctManager = $ctHeader.account.manager|default:null}
{$ctAddress = $ctFooter.company[0]|default:[]}
{capture assign='ctAddressQuery'}{foreach $ctAddress as $ctLine}{if !$ctLine@first}, {/if}{$ctLine}{/foreach}{/capture}

{extends file='page.tpl'}

{block name='page_header_container'}
  {include file='customer/_partials/auth-header.tpl' current={l s='Contact' d='Shop.Theme.Global'} title={l s='Contact' d='Shop.Theme.Global'}}
{/block}

{block name='page_content'}
  <ul class="m4p-ct-paths" data-cta-placement="contact_page" data-cta-kind="link" data-cta-trigger="static">
    {if !empty($ctFooter.phone)}
      <li class="m4p-ct-box">
        <p class="m4p-ct-box__label">{include file='_partials/icon.tpl' icon='phone' icon_size=18}{l s='Call' d='Shop.Theme.Global'}</p>
        <a class="m4p-ct-box__value" data-cta-channel="phone" href="tel:{$ctFooter.phone_href|escape:'html':'UTF-8'}">{$ctFooter.phone|escape:'html':'UTF-8'}</a>
        {if !empty($ctHeader.hours)}<p class="m4p-ct-box__note">{$ctHeader.hours|escape:'html':'UTF-8'}</p>{/if}
        {if Module::isEnabled('m4p_contactwidget')}
          <button class="btn btn-outline-primary m4p-ct-box__btn" type="button" data-m4p-ct-callback>{l s='Ask for a call' d='Shop.Theme.Global'}</button>
        {/if}
      </li>
    {/if}
    <li class="m4p-ct-box">
      <p class="m4p-ct-box__label">{include file='_partials/icon.tpl' icon='mail' icon_size=18}{l s='Write' d='Shop.Theme.Global'}</p>
      {if !empty($ctFooter.email)}
        <a class="m4p-ct-box__value" data-cta-channel="email" href="mailto:{$ctFooter.email|escape:'html':'UTF-8'}">{$ctFooter.email|escape:'html':'UTF-8'}</a>
      {/if}
      <p class="m4p-ct-box__note">{l s='or with the form below, also with an attachment' d='Shop.Theme.Global'}</p>
      <a class="btn btn-outline-primary m4p-ct-box__btn" href="#m4p-ct-form">{l s='Go to the form' d='Shop.Theme.Global'}</a>
    </li>
    {if $customer.is_logged && $ctManager}
      <li class="m4p-ct-box">
        <p class="m4p-ct-box__label">{include file='_partials/icon.tpl' icon='circle-user' icon_size=18}{l s='Your account manager' d='Shop.Theme.Global'}</p>
        <p class="m4p-ct-box__value">{$ctManager.name|escape:'html':'UTF-8'}</p>
        <p class="m4p-ct-box__note">{l s='prices, discounts and deliveries of your company' d='Shop.Theme.Global'}</p>
        <a class="btn btn-outline-primary m4p-ct-box__btn" href="{url entity='module' name='m4p_customermanager' controller='message'}">{l s='Write to the manager' d='Shop.Theme.Global'}</a>
      </li>
    {elseif !$customer.is_logged && !empty($ctHeader.registration_url)}
      <li class="m4p-ct-box">
        <p class="m4p-ct-box__label">{include file='_partials/icon.tpl' icon='building' icon_size=18}{l s='Company account to open' d='Shop.Theme.Global'}</p>
        <p class="m4p-ct-box__value">{l s='Net prices and an account manager' d='Shop.Theme.Global'}</p>
        <p class="m4p-ct-box__note">{l s='orders right away, net prices once the company is checked' d='Shop.Theme.Global'}</p>
        <a class="btn btn-outline-primary m4p-ct-box__btn" href="{$ctHeader.registration_url|escape:'html':'UTF-8'}">{l s='Open a company account' d='Shop.Theme.Global'}</a>
      </li>
    {/if}
  </ul>

  <div class="m4p-ct-grid">
    <section class="m4p-ct-card" id="m4p-ct-form" aria-labelledby="m4p-ct-form-title">
      <h2 class="m4p-ct-card__title" id="m4p-ct-form-title">{l s='Contact form' d='Shop.Theme.Global'}</h2>
      {hook h='displayContactContent'}
    </section>

    {if $ctAddress}
      <aside class="m4p-ct-box m4p-ct-address">
        <p class="m4p-ct-box__label">{include file='_partials/icon.tpl' icon='map-pin' icon_size=18}{l s='Address and pickup' d='Shop.Theme.Global'}</p>
        <p class="m4p-ct-address__lines">
          {foreach $ctAddress as $ctLine}{if !$ctLine@first}<br>{/if}{if $ctLine@first}<b>{$ctLine|escape:'html':'UTF-8'}</b>{else}{$ctLine|escape:'html':'UTF-8'}{/if}{/foreach}
        </p>
        <p class="m4p-ct-box__note">{l s='Pickup during the opening hours of the sales department.' d='Shop.Theme.Global'}</p>
        <a class="btn btn-outline-primary m4p-ct-address__btn" href="https://www.google.com/maps/search/?api=1&amp;query={$ctAddressQuery|escape:'url'}" target="_blank" rel="noopener">{l s='How to get here' d='Shop.Theme.Global'}</a>
      </aside>
    {/if}
  </div>
{/block}
