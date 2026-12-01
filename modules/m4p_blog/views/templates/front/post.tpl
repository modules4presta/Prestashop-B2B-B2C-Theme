{**
 * Post page in one reading column (760 px): breadcrumb without the post itself, category, title, lead,
 * author | date | reading time; the cover wider (1000 px); products and more posts at container width.
 *}
{extends file='page.tpl'}

{block name='page_title'}{$m4pBlogPost.title}{/block}
{block name='page_header_container'}{/block}

{block name='page_content_container'}
  <article id="content" class="m4p-blog m4p-blog-post">
    {hook h='displayM4pBlogJsonLd' entity='post' id_post=$m4pBlogPost.id url=$m4pBlogPost.url}

    <header class="m4p-blog-post__head">
      {if $breadcrumb.links|count > 1}
        <nav class="breadcrumb__wrapper m4p-blog-post__crumbs" aria-label="{l s='Breadcrumb' d='Shop.Theme.Customeraccount'}">
          <ol class="breadcrumb">
            {foreach from=$breadcrumb.links item=path name=crumbs}
              {if !$smarty.foreach.crumbs.last}
                <li class="breadcrumb-item"><a class="breadcrumb-link" href="{$path.url|escape:'html':'UTF-8'}"><span>{$path.title|escape:'html':'UTF-8'}</span></a></li>
              {/if}
            {/foreach}
          </ol>
        </nav>
      {/if}
      {if $m4pBlogPost.category}
        <a class="m4p-blog-post__category" href="{$m4pBlogPost.category.url|escape:'html':'UTF-8'}">{$m4pBlogPost.category.name|escape:'html':'UTF-8'}</a>
      {/if}
      <h1 class="m4p-blog-post__title">{$m4pBlogPost.title|escape:'html':'UTF-8'}</h1>
      {if $m4pBlogPost.excerpt}
        <p class="m4p-blog-post__lead">{$m4pBlogPost.excerpt|escape:'html':'UTF-8'}</p>
      {/if}
      {include file='module:m4p_blog/views/templates/front/_partials/post-meta.tpl' post=$m4pBlogPost}
    </header>

    {if $m4pBlogPost.image}
      <figure class="m4p-blog-post__cover">
        <img class="m4p-blog-cover" src="{$m4pBlogPost.image.src|escape:'html':'UTF-8'}" srcset="{$m4pBlogPost.image.srcset|escape:'html':'UTF-8'}"
             sizes="(min-width: 1064px) 1000px, 100vw"
             width="{$m4pBlogPost.image.width|intval}" height="{$m4pBlogPost.image.height|intval}"
             alt="{$m4pBlogPost.title|escape:'html':'UTF-8'}" fetchpriority="high" decoding="async">
      </figure>
    {/if}

    <div class="m4p-blog-post__content">
      {$m4pBlogContent nofilter}
      {hook h='displayM4pBlogPostAfterContent' id_post=$m4pBlogPost.id}
      {if $m4pBlogPost.author}
        {include file='module:m4p_blog/views/templates/front/_partials/post-author.tpl' author=$m4pBlogPost.author}
      {/if}
    </div>

    {include file='module:m4p_blog/views/templates/front/_partials/post-products.tpl'}
    {include file='module:m4p_blog/views/templates/front/_partials/post-related.tpl'}

    <a class="m4p-blog-post__back" href="{$m4pBlogUrl|escape:'html':'UTF-8'}">
      {include file='_partials/icon.tpl' icon='arrow-left' icon_size=16}{l s='All posts' d='Modules.M4pblog.Shop'}
    </a>
  </article>
{/block}
