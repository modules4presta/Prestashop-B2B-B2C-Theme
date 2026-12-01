{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *}
<div class="home-tabs__panel" data-home-tab="{$tab_id}" data-rail-tab="home-tab-{$tab_id}">
  <a class="home-tabs__all" href="{$tab_link}">
    {l s='View all' d='Shop.Theme.Catalog'}
    {include file='_partials/icon.tpl' icon='arrow-right' icon_size=16}
  </a>
  {include file='catalog/_partials/product-rail.tpl' products=$products rail_label=$tab_label}
</div>
