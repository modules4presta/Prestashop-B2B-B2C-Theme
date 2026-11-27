{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *}

<div class="suppliers-sort dropdown">
  <button
    class="select-title"
    rel="nofollow"
    data-bs-toggle="dropdown"
    aria-haspopup="true"
    aria-expanded="false">
    {l s='All suppliers' d='Shop.Theme.Catalog'}
    {include file='_partials/icon.tpl' icon='chevron-down' icon_class='float-end'}
  </button>
  <div class="dropdown-menu dropdown-menu-start">
    {foreach from=$suppliers item=supplier}
      <a
        rel="nofollow"
        href="{$supplier['link']}"
        class="dropdown-item select-list js-search-link"
     >
        {$supplier['name']}
      </a>
    {/foreach}
  </div>
</div>
