{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *
 * One content section of the product page (Opis, Skład i alergeny, Logistyka, Opinie…) as a card.
 * Wider screens show every section open; on phones the title opens and closes the body (header.js).
 *
 *   sec_id, sec_title (HTML), sec_body (HTML), sec_open (open on phones), sec_attr (module attributes)
 *}
<details class="product-sec m4p-disclosure" id="product-sec-{$sec_id}" data-product-sec{if !empty($sec_open)} data-open open{/if}{if !empty($sec_attr)}{foreach $sec_attr as $attrKey => $attrVal} {$attrKey}="{$attrVal}"{/foreach}{/if}>
  <summary class="product-sec__toggle">
    <h2 class="product-sec__title" id="product-sec-{$sec_id}-title">{$sec_title nofilter}</h2>
    {include file='_partials/icon.tpl' icon='plus' icon_size=20 icon_class='product-sec__icon product-sec__icon--open'}
    {include file='_partials/icon.tpl' icon='minus' icon_size=20 icon_class='product-sec__icon product-sec__icon--close'}
  </summary>
  <div class="product-sec__body" id="product-sec-{$sec_id}-body">
    {$sec_body nofilter}
  </div>
</details>
