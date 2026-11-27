{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *
 * Invoice corrections of the account (layout/account.css): number, order and date, the gross amount with a minus and
 * the PDF. Data: $credit_slips (core) and $m4p_slips (m4p_core: number as on the PDF, gross amount).
 *}
{extends file='customer/page.tpl'}

{block name='page_title'}
  {l s='Invoice corrections' d='Shop.Theme.Customeraccount'}
{/block}

{block name='page_content'}
  {$slipView = $m4p_slips|default:[]}
  {if $credit_slips}
    <section class="m4p-dash__panel m4p-acc-list" aria-label="{l s='Invoice corrections' d='Shop.Theme.Customeraccount'}">
      <ul class="m4p-acc-list__rows">
        {foreach from=$credit_slips key=slipId item=slip}
          <li class="m4p-sl">
            <span class="m4p-sl__icon" aria-hidden="true">{include file='_partials/icon.tpl' icon='receipt' icon_size=20}</span>
            <span class="m4p-sl__name">
              <b>{l s='Correction %number%' sprintf=['%number%' => $slipView[$slipId].number|default:$slip.credit_slip_number] d='Shop.Theme.Customeraccount'}</b>
              <small class="m4p-meta"><span>{l s='to the order' d='Shop.Theme.Customeraccount'} <a class="m4p-dash__ref" href="{$slip.order_url_details}" data-link-action="view-order-details">{$slip.order_reference}</a></span><span class="m4p-meta__sep" aria-hidden="true">|</span><span>{$slipView[$slipId].date|default:$slip.credit_slip_date}</span></small>
            </span>
            {if !empty($slipView[$slipId].amount)}
              <span class="m4p-sl__amount">−{$slipView[$slipId].amount|m4p_nbsp}<small>{l s='gross' d='Shop.Theme.Customeraccount'}</small></span>
            {/if}
            <a class="btn btn-outline-primary btn-sm" href="{$slip.url}" aria-label="{l s='Correction %number% – PDF' sprintf=['%number%' => $slipView[$slipId].number|default:$slip.credit_slip_number] d='Shop.Theme.Customeraccount'}">{include file='_partials/icon.tpl' icon='download' icon_size=16}PDF</a>
          </li>
        {/foreach}
      </ul>
    </section>
  {else}
    <div class="m4p-dash__panel m4p-acc-empty">
      <span class="m4p-acc-empty__icon">{include file='_partials/icon.tpl' icon='receipt'}</span>
      <div class="m4p-acc-empty__body">
        <h2 class="m4p-dash__title">{l s='You have no invoice corrections' d='Shop.Theme.Customeraccount'}</h2>
        <p>{l s='When the amount of an order changes after delivery, we issue a correction. It appears here with its PDF.' d='Shop.Theme.Customeraccount'}</p>
      </div>
    </div>
  {/if}
{/block}
