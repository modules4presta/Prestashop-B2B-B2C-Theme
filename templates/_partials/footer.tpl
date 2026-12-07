{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *}

{capture name="footer_before"}{hook h='displayFooterBefore' excl='ps_socialfollow'}{/capture}
{if $smarty.capture.footer_before}
  {block name='hook_footer_before'}
    <div class="footer footer__before">
      {$smarty.capture.footer_before nofilter}
    </div>
  {/block}
{/if}

{block name='footer_main'}
  {assign var='m4pFooter' value=$m4p_footer|default:[]}
  <div class="fa">
    <div class="container fa-top">
      {* the contact page shows the same data in its content *}
      {if $page.page_name != 'contact'}
      <section class="fa-contact" aria-labelledby="fa-contact-title">
        <a class="fa-logo" href="{$urls.pages.index}">
          {if !empty($m4pFooter.logo)}
            <img src="{$m4pFooter.logo|escape:'html':'UTF-8'}" alt="{$shop.name|escape:'html':'UTF-8'}" height="32" loading="lazy" decoding="async">
          {else}
            <span class="fa-logo__name">{$shop.name|escape:'html':'UTF-8'}</span>
          {/if}
        </a>
        <p class="fa-h" id="fa-contact-title">{l s='Sales department' d='Shop.Theme.Global'}</p>
        {$faContact = empty($m4p_sales_contact_shown)}
        {if $faContact && !empty($m4pFooter.phone)}
          <a class="fa-tel" data-cta-placement="footer" data-cta-kind="link" data-cta-trigger="static" data-cta-channel="phone" href="tel:{$m4pFooter.phone_href|escape:'html':'UTF-8'}">{$m4pFooter.phone|escape:'html':'UTF-8'}</a>
        {/if}
        {if !empty($m4pFooter.hours)}
          <p class="fa-hours">
            {foreach $m4pFooter.hours as $line}{if !$line@first}<br>{/if}{$line|escape:'html':'UTF-8'}{/foreach}
          </p>
        {/if}
        {if $faContact && !empty($m4pFooter.email)}
          <a class="fa-mail" data-cta-placement="footer" data-cta-kind="link" data-cta-trigger="static" data-cta-channel="email" href="mailto:{$m4pFooter.email|escape:'html':'UTF-8'}">
            {include file='_partials/icon.tpl' icon='mail' icon_size=16}{$m4pFooter.email|escape:'html':'UTF-8'}
          </a>
        {/if}
      </section>
      {/if}
      {hook h='displayFooter' mod='ps_linklist'}
    </div>

    {if !empty($m4pFooter.payments) || !empty($m4pFooter.delivery) || !empty($m4pFooter.pickup)}
      <div class="container fa-pay">
        {if !empty($m4pFooter.payments)}
          <div class="fa-pay__group">
            <p class="fa-h">{l s='Payments' d='Shop.Theme.Global'}</p>
            <ul>
              {foreach $m4pFooter.payments as $payment}
                <li class="fa-chip">{$payment|escape:'html':'UTF-8'}</li>
              {/foreach}
            </ul>
          </div>
        {/if}
        {if !empty($m4pFooter.delivery) || !empty($m4pFooter.pickup)}
          <div class="fa-pay__group">
            <p class="fa-h">{l s='Delivery' d='Shop.Theme.Global'}</p>
            <ul>
              {if !empty($m4pFooter.delivery)}
                <li>{include file='_partials/icon.tpl' icon='truck' icon_size=16}{$m4pFooter.delivery|escape:'html':'UTF-8'}</li>
              {/if}
              {if !empty($m4pFooter.pickup)}
                <li>{include file='_partials/icon.tpl' icon='store' icon_size=16}{$m4pFooter.pickup|escape:'html':'UTF-8'}</li>
              {/if}
            </ul>
          </div>
        {/if}
      </div>
    {/if}

    {block name='copyright'}
      <div class="container fa-legal">
        <p>
          {if !empty($m4pFooter.company)}
            {foreach $m4pFooter.company as $part}{if !$part@first}<span class="fa-legal__sep" aria-hidden="true"> | </span>{/if}<span class="fa-legal__part">{foreach $part as $segment}{if !$segment@first}, {/if}<span class="fa-legal__seg">{$segment|escape:'html':'UTF-8'}</span>{/foreach}</span>{/foreach}
          {else}
            © {'Y'|date} {$shop.name|escape:'html':'UTF-8'}
          {/if}
        </p>
        {capture name='footer_copyright'}{hook h='displayFooterCopyright'}{/capture}
        {if Configuration::get('M4P_THEME_CREDIT') || $smarty.capture.footer_copyright}
          <p class="fa-who">
            {if Configuration::get('M4P_THEME_CREDIT')}
              {l s='Built by' d='Shop.Theme.Global'} <a href="https://modules4presta.io/" target="_blank" rel="noopener noreferrer">Modules4presta</a>
            {/if}
            {$smarty.capture.footer_copyright nofilter}
          </p>
        {/if}
      </div>
    {/block}
  </div>

  {* Modals and toasts of the other footer modules (wishlist); the account and contact columns are part of the footer above. *}
  {hook h='displayFooter' excl='ps_linklist,ps_customeraccountlinks,ps_contactinfo'}
  {hook h='displayFooterAfter'}
{/block}
