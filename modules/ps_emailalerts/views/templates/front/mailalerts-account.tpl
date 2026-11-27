{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *
 * Back-in-stock alerts of the account (layout/account.css): the e-mail they go to once on top, the products below.
 * Removal is the theme's emailalerts handler (theme.js): it drops the row and, after the last one, swaps the panel
 * for the empty state.
 *}
{extends file='customer/page.tpl'}

{block name='page_title'}
  {l s='Stock alerts' d='Shop.Theme.Customeraccount'}
{/block}

{block name='page_content'}
  {if $mailAlerts}
    <section class="m4p-dash__panel m4p-acc-list" data-ps-ref="emailalerts-product-list" aria-label="{l s='Stock alerts' d='Shop.Theme.Customeraccount'}">
      <p class="m4p-al__lead">{include file='_partials/icon.tpl' icon='mail' icon_size=16}<span>{l s='When a product is back in stock, we send one message to [1]%email%[/1].' sprintf=['%email%' => $customer.email|escape:'html':'UTF-8', '[1]' => '<b>', '[/1]' => '</b>'] d='Shop.Theme.Customeraccount'}</span></p>
      <ul class="m4p-acc-list__rows">
        {foreach from=$mailAlerts item=mailAlert}
          {include 'module:ps_emailalerts/views/templates/front/mailalerts-account-line.tpl' mailAlert=$mailAlert}
        {/foreach}
      </ul>
    </section>
  {/if}
  <div class="m4p-dash__panel m4p-acc-empty{if $mailAlerts} d-none{/if}" data-ps-ref="emailalerts-account-no-alerts">
    <span class="m4p-acc-empty__icon">{include file='_partials/icon.tpl' icon='bell'}</span>
    <div class="m4p-acc-empty__body">
      <h2 class="m4p-dash__title">{l s='You are not waiting for any product' d='Shop.Theme.Customeraccount'}</h2>
      <p>{l s='When a product is out of stock, click “Notify me when available” on its page. We send an e-mail when it is back in stock.' d='Shop.Theme.Customeraccount'}</p>
    </div>
  </div>
{/block}
