{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *
 * My data (layout/account.css): two rows – a copy of the data (PDF, CSV) and where to correct it. No account
 * deletion and no contact form link (user's decision 26.11).
 *}
{extends file='customer/page.tpl'}

{block name='page_title'}
  {l s='My data' d='Shop.Theme.Customeraccount'}
{/block}

{block name='page_content'}
  {$gdprCompany = ($customer.company|default:''|trim) != '' || ($customer.siret|default:''|trim) != ''}
  <section class="m4p-dash__panel m4p-acc-list" aria-label="{l s='My data' d='Shop.Theme.Customeraccount'}">
    <ul class="m4p-acc-list__rows">
      <li class="m4p-gd">
        <div class="m4p-gd__text">
          <h2 class="m4p-dash__title">{l s='Copy of your data' d='Shop.Theme.Customeraccount'}</h2>
          <p>{l s='Your account details, addresses and orders in a PDF or CSV file.' d='Shop.Theme.Customeraccount'}</p>
        </div>
        <div class="m4p-gd__actions">
          <a class="btn btn-outline-primary btn-sm" href="{$psgdpr_pdf_controller|escape:'html':'UTF-8'}">{include file='_partials/icon.tpl' icon='download' icon_size=16}PDF</a>
          <a class="btn btn-outline-primary btn-sm" href="{$psgdpr_csv_controller|escape:'html':'UTF-8'}">{include file='_partials/icon.tpl' icon='download' icon_size=16}CSV</a>
        </div>
      </li>
      <li class="m4p-gd">
        <div class="m4p-gd__text">
          <h2 class="m4p-dash__title">{l s='Correcting your data' d='Shop.Theme.Customeraccount'}</h2>
          <p>{if $gdprCompany}{l s='You change the contact person, e-mail and password yourself. The company name and tax ID are changed by your account manager.' d='Shop.Theme.Customeraccount'}{else}{l s='You change your name, e-mail and password yourself.' d='Shop.Theme.Customeraccount'}{/if}</p>
        </div>
        <div class="m4p-gd__actions">
          <a class="m4p-wl__link" href="{$urls.pages.identity}">{if $gdprCompany}{include file='_partials/icon.tpl' icon='building' icon_size=16}{l s='Company details and login' d='Shop.Theme.Customeraccount'}{else}{include file='_partials/icon.tpl' icon='user' icon_size=16}{l s='Personal details and login' d='Shop.Theme.Customeraccount'}{/if}</a>
          <a class="m4p-wl__link" href="{$urls.pages.addresses}">{include file='_partials/icon.tpl' icon='map-pin' icon_size=16}{l s='Addresses' d='Shop.Theme.Customeraccount'}</a>
        </div>
      </li>
    </ul>
  </section>
{/block}
