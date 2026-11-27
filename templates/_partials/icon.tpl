{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *
 * Renders one icon out of _partials/icons-sprite.tpl:
 *
 *   {include file='_partials/icon.tpl' icon='truck'}
 *   {include file='_partials/icon.tpl' icon='x' icon_size=18 icon_class='js-search-icon'}
 *   {include file='_partials/icon.tpl' icon='check' icon_label='Zrobione'}
 *
 * icon_label exposes the icon to screen readers. Without it the icon is
 * decorative and the control around it carries the accessible name.
 *
 * The markup stays on one line: {strip} drops the newlines between attributes
 * and would otherwise glue them together.
 *}
{strip}
  <svg class="m4p-icon{if isset($icon_class)} {$icon_class}{/if}" width="{$icon_size|default:20}" height="{$icon_size|default:20}" viewBox="0 0 24 24" {if isset($icon_label)}role="img" aria-label="{$icon_label}"{else}aria-hidden="true"{/if} focusable="false"><use href="#i-{$icon}"></use></svg>
{/strip}
