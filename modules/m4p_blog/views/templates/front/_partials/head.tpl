{**
 * Blog page head: title, introduction and the category tabs. Tabs list only categories with posts of
 * their own; a parent category is reached through its children.
 *}
<header class="m4p-blog-head">
  <div class="m4p-blog-head__title">
    <h1 class="page-title-section">{$m4pBlogTitle|escape:'html':'UTF-8'}</h1>
    {if !empty($blogIntroHtml)}
      <div class="m4p-blog-head__intro">{$blogIntroHtml nofilter}</div>
    {elseif !empty($blogIntro)}
      <p class="m4p-blog-head__intro">{$blogIntro|escape:'html':'UTF-8'}</p>
    {/if}
  </div>
  {if $m4pBlogCategories}
    <nav class="m4p-blog-tabs" aria-label="{l s='Blog categories' d='Modules.M4pblog.Shop'}">
      <ul class="m4p-blog-tabs__list" data-scroll-row>
        <li>
          <a href="{$link->getModuleLink('m4p_blog', 'list')|escape:'html':'UTF-8'}"{if empty($m4pBlogCategoryId)} aria-current="page"{/if}>
            {l s='All' d='Modules.M4pblog.Shop'}<span class="m4p-blog-tabs__count">{$m4pBlogTotal|intval}</span>
          </a>
        </li>
        {foreach from=$m4pBlogCategories item=category}
          {if $category.total && !$category.has_children}
            <li>
              <a href="{$category.url|escape:'html':'UTF-8'}"{if $category.id == $m4pBlogCategoryId} aria-current="page"{/if}>
                {$category.name|escape:'html':'UTF-8'}<span class="m4p-blog-tabs__count">{$category.total|intval}</span>
              </a>
            </li>
          {/if}
        {/foreach}
      </ul>
    </nav>
  {/if}
</header>
