{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *
 * Category tree at the top of the listing sidebar: the top categories, and the children of the one the
 * visitor is in (or whose subcategory they are in) that have products, on category pages only. Counts come from
 * m4p_core.
 *}
{if !empty($categories.children) && $page.page_name == 'category'}
  {$treeCurrent = $category.id|default:0|intval}
  {$treeParent = $category.id_parent|default:0|intval}
  {$treeCounts = $m4p_category.counts|default:[]}
  <nav class="cat-tree" aria-label="{l s='Categories' d='Shop.Theme.Catalog'}">
    <p class="cat-tree__title">{l s='Categories' d='Shop.Theme.Catalog'}</p>
    <ul class="cat-tree__list">
      {foreach from=$categories.children item=node}
        {$nodeOpen = ($node.id == $treeCurrent || $node.id == $treeParent)}
        <li>
          <a class="cat-tree__link" href="{$node.link}"{if $node.id == $treeCurrent} aria-current="page"{/if}>
            {$node.name}{if isset($treeCounts[$node.id])} <span class="cat-tree__count">{$treeCounts[$node.id]}</span>{/if}
          </a>
          {if $nodeOpen && !empty($node.children)}
            <ul class="cat-tree__list cat-tree__list--sub">
              {foreach from=$node.children item=child}
                {if $treeCounts && empty($treeCounts[$child.id])}{continue}{/if}
                <li>
                  <a class="cat-tree__link" href="{$child.link}"{if $child.id == $treeCurrent} aria-current="page"{/if}>
                    {$child.name}{if isset($treeCounts[$child.id])} <span class="cat-tree__count">{$treeCounts[$child.id]}</span>{/if}
                  </a>
                </li>
              {/foreach}
            </ul>
          {/if}
        </li>
      {/foreach}
    </ul>
  </nav>
{/if}
