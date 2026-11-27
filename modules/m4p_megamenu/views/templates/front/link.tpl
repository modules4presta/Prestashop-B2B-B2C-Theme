{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *
 * Overrides m4p_megamenu/views/templates/front/link.tpl: the icon comes from the
 * theme sprite, the rest of the markup is the module's.
 *}

{if $node.url}
  <a class="{$class|escape:'html':'UTF-8'}" href="{$node.url|escape:'html':'UTF-8'}"
    {if $node.target_blank} target="_blank"{/if}
    {if $node.target_blank || $node.nofollow} rel="{if $node.target_blank}noopener {/if}{if $node.nofollow}nofollow{/if}"{/if}>
    {include file="module:m4p_megamenu/views/templates/front/_partials/menu-icon.tpl" node=$node}
    <span class="m4p-menu__label">{$node.label|escape:'html':'UTF-8'}</span>
    {if $node.description && $desc|default:true}<span class="m4p-menu__desc">{$node.description|escape:'html':'UTF-8'}</span>{/if}
    {if $node.badge}<span class="m4p-menu__badge m4p-menu__badge--{$node.badge.type|escape:'html':'UTF-8'} m4p-label m4p-label--{if $node.badge.type == 'new'}flag-new{elseif $node.badge.type == 'free'}success{else}info{/if}">{if $node.badge.text}{$node.badge.text|escape:'html':'UTF-8'}{else}{$node.badge.type|escape:'html':'UTF-8'}{/if}</span>{/if}
  </a>
{else}
  <span class="{$class|escape:'html':'UTF-8'} m4p-menu__plain">
    {include file="module:m4p_megamenu/views/templates/front/_partials/menu-icon.tpl" node=$node}
    <span class="m4p-menu__label">{$node.label|escape:'html':'UTF-8'}</span>
  </span>
{/if}
