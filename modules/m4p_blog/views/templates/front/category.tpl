{extends file='page.tpl'}

{block name='page_title'}{$m4pBlogTitle}{/block}
{block name='page_header_container'}{/block}

{block name='page_content_container'}
  <div id="content" class="m4p-blog">
    {include file='module:m4p_blog/views/templates/front/_partials/head.tpl' blogIntroHtml=$m4pBlogDescription}

    {if $m4pBlogImage}
      <img class="m4p-blog-cover" src="{$m4pBlogImage.src}" srcset="{$m4pBlogImage.srcset}"
           sizes="(min-width: 1200px) 1260px, 100vw"
           width="{$m4pBlogImage.width}" height="{$m4pBlogImage.height}"
           alt="{$m4pBlogTitle}" loading="lazy" decoding="async">
    {/if}

    {if $m4pBlogPosts}
      {include file='module:m4p_blog/views/templates/front/_partials/post-list.tpl' hideCategory=true}
    {else}
      {capture assign='emptyTitle'}{l s='No posts in this category yet.' d='Modules.M4pblog.Shop'}{/capture}
      {include file='module:m4p_blog/views/templates/front/_partials/empty.tpl' emptyTitle=$emptyTitle emptyAllPosts=true}
    {/if}
  </div>
{/block}
