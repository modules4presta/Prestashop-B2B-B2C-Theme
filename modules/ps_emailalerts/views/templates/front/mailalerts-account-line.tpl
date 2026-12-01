{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *
 * One back-in-stock alert: the product, its stock label and removal (theme.js, data-ps-action="emailalerts-delete").
 *}
{capture name='alertDelete'}{strip}{ldelim}
  "id_product": "{$mailAlert.id_product|intval}",
  "id_product_attribute": "{$mailAlert.id_product_attribute|intval}",
  "url": "{url entity='module' name='ps_emailalerts' controller='actions' params=['process' => 'remove']}"
{rdelim}{/strip}{/capture}
{capture name='alertRemove'}{l s='Stop notifying about %product%' sprintf=['%product%' => $mailAlert.name] d='Shop.Theme.Customeraccount'}{/capture}
<li class="m4p-al" data-ps-ref="emailalerts-product">
  <a class="m4p-wl__product" href="{$mailAlert.link}">
    <span class="m4p-ordsum__image">
      {if $mailAlert.cover_url}<img src="{$mailAlert.cover_url}" alt="" width="44" height="44" loading="lazy">{/if}
    </span>
    <span class="m4p-wl__name">{$mailAlert.name|escape:'html':'UTF-8'}{if $mailAlert.attributes_small}<small>{$mailAlert.attributes_small|escape:'html':'UTF-8'}</small>{/if}</span>
  </a>
  <span class="m4p-label m4p-label--neutral">{l s='Out of stock' d='Shop.Theme.Customeraccount'}</span>
  <button type="button" class="m4p-table__action m4p-al__remove" data-ps-action="emailalerts-delete" data-ps-data="{$smarty.capture.alertDelete}" data-delay-replay aria-label="{$smarty.capture.alertRemove}" title="{$smarty.capture.alertRemove}">{include file='_partials/icon.tpl' icon='trash-2' icon_size=18}</button>
</li>
