{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *
 * Currency switch beside the language switch in the strip above the header, built like it: the code of the
 * current currency, the list of currencies under it (name, sign, a check at the current one). The strip renders
 * it twice (desktop line, phone line), so every copy numbers its list. One active currency: nothing.
 *}
{if $currencies|count > 1}
  {counter name='m4pCurSwitch' assign='m4pCurSeq'}
  {$curListId = "m4p-curp-`$m4pCurSeq`"}
  <div class="hd-pop hd-lang hd-cur">
    <button class="hd-lang-b" type="button" aria-expanded="false" aria-controls="{$curListId}">
      <span class="visually-hidden">{l s='Currency: %currency%' sprintf=['%currency%' => $current_currency.name|default:$current_currency.iso_code] d='Shop.Theme.Global'}</span>
      <span aria-hidden="true">{$current_currency.iso_code|escape:'html':'UTF-8'}</span>
      {include file='_partials/icon.tpl' icon='chevron-down' icon_size=14 icon_class='hd-lang-v'}
    </button>
    <div class="hd-lgd" id="{$curListId}" role="group" aria-label="{l s='Change currency' d='Shop.Theme.Global'}" hidden>
      <ul class="hd-lgd-l">
        {foreach from=$currencies item=currency}
          <li>
            <a href="{$currency.url|escape:'html':'UTF-8'}" rel="nofollow"{if $currency.current} aria-current="true"{/if}>
              <span class="hd-lgd-n">{$currency.name|escape:'html':'UTF-8'}</span>
              <span class="hd-lgd-c" aria-hidden="true">{$currency.sign|escape:'html':'UTF-8'}</span>
              {if $currency.current}{include file='_partials/icon.tpl' icon='check' icon_size=16 icon_class='hd-lgd-ok'}{/if}
            </a>
          </li>
        {/foreach}
      </ul>
    </div>
  </div>
{/if}
