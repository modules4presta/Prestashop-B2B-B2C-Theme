{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *
 * Order summary card of the checkout right column and the order confirmation (layout/order-summary.css):
 *
 *   {include file='checkout/_partials/order-summary-side.tpl'
 *     sum_title='Twoje zamówienie' sum_count='4 pozycje'
 *     sum_lines=[['name' => …, 'meta' => …, 'value' => …, 'image' => …, 'image_webp' => …], …]
 *     sum_rows=[['label' => 'Produkty netto', 'value' => '…'], …]
 *     sum_total=['label' => 'Razem brutto', 'value' => '…', 'note' => '']}
 *
 * sum_after (HTML) goes under the amounts, e.g. the checkout consent and button. Without sum_title and sum_lines only
 * the amounts show (sum_class m4p-ordsum--amounts: under the products table of the account's order page).
 *}
<section class="m4p-ordsum{if !empty($sum_class)} {$sum_class}{/if}"{if !empty($sum_title)} aria-labelledby="m4p-ordsum-title"{/if}>
  {if !empty($sum_title)}<p class="m4p-ordsum__title" id="m4p-ordsum-title">{$sum_title}{if !empty($sum_count)} <small>{$sum_count}</small>{/if}</p>{/if}
  {if !empty($sum_lines)}
  <ul class="m4p-ordsum__items">
    {foreach $sum_lines as $sumLine}
      <li class="m4p-ordsum__item">
        <span class="m4p-ordsum__image">
          {if !empty($sumLine.image)}
            <picture>
              {if !empty($sumLine.image_webp)}<source srcset="{$sumLine.image_webp}" type="image/webp">{/if}
              <img src="{$sumLine.image}" alt="" width="44" height="44" loading="lazy">
            </picture>
          {/if}
        </span>
        <span class="m4p-ordsum__name">{$sumLine.name|m4p_nbsp|escape:'html':'UTF-8'}{if !empty($sumLine.meta)}<small>{$sumLine.meta|escape:'html':'UTF-8'}</small>{/if}</span>
        <b class="m4p-ordsum__value">{$sumLine.value}</b>
      </li>
    {/foreach}
  </ul>
  {/if}
  <dl class="m4p-ordsum__totals">
    {foreach $sum_rows as $sumRow}
      <div class="m4p-ordsum__row"><dt>{$sumRow.label}</dt><dd>{$sumRow.value}</dd></div>
    {/foreach}
    <div class="m4p-ordsum__row m4p-ordsum__row--total"><dt>{$sum_total.label}</dt><dd>{$sum_total.value}{if !empty($sum_total.note)}<small>{$sum_total.note}</small>{/if}</dd></div>
  </dl>
  {if !empty($sum_after)}{$sum_after nofilter}{/if}
</section>
