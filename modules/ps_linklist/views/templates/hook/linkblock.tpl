{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *
 * Footer link columns: open on wide screens, closed accordions on phones (assets/js/header.js). The first column
 * starts with the account links of the visitor; the output is cached per customer group, so guests and customers
 * get their own copy.
 *}
{if !empty($linkBlocks)}
  {foreach $linkBlocks as $linkBlock}
    <details class="fa-col m4p-disclosure" data-fa-col>
      <summary>
        <span class="fa-h">{$linkBlock.title|escape:'html':'UTF-8'}</span>
        {include file='_partials/icon.tpl' icon='chevron-down' icon_size=20 icon_class='m4p-disclosure__chev'}
      </summary>
      <ul>
        {if $linkBlock@first}
          {if $customer.is_logged}
            <li><a href="{$urls.pages.history|escape:'html':'UTF-8'}">{l s='My orders' d='Shop.Theme.Global'}</a></li>
            <li><a href="{$urls.pages.index|escape:'html':'UTF-8'}#m4p-reorder">{l s='Order like last time' d='Shop.Theme.Global'}</a></li>
          {else}
            <li><a href="{$urls.pages.register|escape:'html':'UTF-8'}">{l s='Become a customer' d='Shop.Theme.Global'}</a></li>
            <li><a href="{$urls.pages.authentication|escape:'html':'UTF-8'}">{l s='Log in' d='Shop.Theme.Actions'}</a></li>
          {/if}
        {/if}
        {foreach $linkBlock.links as $link}
          <li>
            <a
              id="{$link.id}-{$linkBlock.id}"
              class="{$link.class}"
              href="{$link.url}"
              {if !empty($link.target)}target="{$link.target}"{/if}
              {if !empty($link.description)}aria-describedby="desc-{$link.id}-{$linkBlock.id}"{/if}
            >{$link.title}</a>
            {if !empty($link.description)}
              <span id="desc-{$link.id}-{$linkBlock.id}" class="visually-hidden">{$link.description}</span>
            {/if}
          </li>
        {/foreach}
      </ul>
    </details>
  {/foreach}
{/if}
