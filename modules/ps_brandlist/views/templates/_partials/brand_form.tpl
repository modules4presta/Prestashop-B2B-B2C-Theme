{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *}

<div class="brands-sort dropdown">
  <button
    class="select-title"
    rel="nofollow"
    data-bs-toggle="dropdown"
    aria-haspopup="true"
    aria-expanded="false">
    {l s='All brands' d='Shop.Theme.Catalog'}
    {include file='_partials/icon.tpl' icon='chevron-down' icon_class='float-end'}
  </button>
  <div class="dropdown-menu dropdown-menu-start">
    {foreach from=$brands item=brand}
      <a
        rel="nofollow"
        href="{$brand['link']}"
        class="dropdown-item select-list js-search-link"
     >
        {$brand['name']}
      </a>
    {/foreach}
  </div>
</div>
