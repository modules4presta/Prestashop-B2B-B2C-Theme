{extends file='page.tpl'}

{block name='page_title'}{$m4pBlogTitle}{/block}
{block name='page_header_container'}{/block}

{block name='page_content_container'}
  <div id="content" class="m4p-blog">
    {include file='module:m4p_blog/views/templates/front/_partials/head.tpl' blogIntro=$m4pBlogIntro|default:''}

    {if $m4pBlogPosts}
      {include file='module:m4p_blog/views/templates/front/_partials/post-list.tpl'}
    {else}
      {capture assign='emptyTitle'}{l s='No posts yet.' d='Modules.M4pblog.Shop'}{/capture}
      {include file='module:m4p_blog/views/templates/front/_partials/empty.tpl' emptyTitle=$emptyTitle emptyAllPosts=false}
    {/if}
  </div>
{/block}
