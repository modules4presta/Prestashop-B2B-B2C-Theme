{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *
 * Language switch at the end of the strip above the header: a globe with the code of the current language,
 * the list of languages under it (own name, code, a check at the current one), each a link to this page in that
 * language. The header script opens and closes it like the account and cart popovers. The strip renders it twice
 * (desktop line, phone line), so every copy numbers its list. One active language: nothing.
 *}
{if $languages|count > 1}
  {counter name='m4pLangSwitch' assign='m4pLangSeq'}
  {$langListId = "m4p-langp-`$m4pLangSeq`"}
  <div class="hd-pop hd-lang">
    <button class="hd-lang-b" type="button" aria-expanded="false" aria-controls="{$langListId}">
      {include file='_partials/icon.tpl' icon='globe' icon_size=16}
      <span class="visually-hidden">{l s='Language: %language%' sprintf=['%language%' => $current_language.name_simple] d='Shop.Theme.Global'}</span>
      <span aria-hidden="true">{$current_language.iso_code|upper|escape:'html':'UTF-8'}</span>
      {include file='_partials/icon.tpl' icon='chevron-down' icon_size=14 icon_class='hd-lang-v'}
    </button>
    <div class="hd-lgd" id="{$langListId}" role="group" aria-label="{l s='Change language' d='Shop.Theme.Global'}" hidden>
      <ul class="hd-lgd-l">
        {foreach from=$languages item=language}
          {$langCurrent = $language.id_lang == $current_language.id_lang}
          <li>
            <a href="{url entity='language' id=$language.id_lang}" hreflang="{$language.iso_code|escape:'html':'UTF-8'}" lang="{$language.iso_code|escape:'html':'UTF-8'}"{if $langCurrent} aria-current="true"{/if}>
              <span class="hd-lgd-n">{$language.name_simple|escape:'html':'UTF-8'}</span>
              <span class="hd-lgd-c" aria-hidden="true">{$language.iso_code|upper|escape:'html':'UTF-8'}</span>
              {if $langCurrent}{include file='_partials/icon.tpl' icon='check' icon_size=16 icon_class='hd-lgd-ok'}{/if}
            </a>
          </li>
        {/foreach}
      </ul>
    </div>
  </div>
{/if}
