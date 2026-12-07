{**
 * Blog author page: the author card heads the page (photo or initials, name as the title, role, bio, links),
 * then the author's posts like a category page.
 *}
{extends file='page.tpl'}

{block name='page_title'}{$m4pBlogTitle}{/block}
{block name='page_header_container'}{/block}

{block name='page_content_container'}
  <div id="content" class="m4p-blog">
    {$author = $m4pBlogAuthor}
    <header class="m4p-blog-author m4p-blog-author--page">
      {if $author.image}
        <img class="m4p-blog-author__photo" src="{$author.image.src|escape:'html':'UTF-8'}" srcset="{$author.image.srcset|escape:'html':'UTF-8'}"
             sizes="96px" width="{$author.image.width|intval}" height="{$author.image.height|intval}" alt="" decoding="async">
      {else}
        <span class="m4p-blog-author__initials" aria-hidden="true">{$author.initials|escape:'html':'UTF-8'}</span>
      {/if}
      <div class="m4p-blog-author__body">
        <h1 class="page-title-section">{$m4pBlogTitle|escape:'html':'UTF-8'}</h1>
        {if $author.role}<p class="m4p-blog-author__role">{$author.role|escape:'html':'UTF-8'}</p>{/if}
        {if $author.bio}<div class="m4p-blog-author__bio">{$author.bio nofilter}</div>{/if}
        {if $author.links}
          <ul class="m4p-blog-author__links">
            {foreach from=$author.links item=authorLink}
              <li><a href="{$authorLink.url|escape:'html':'UTF-8'}" rel="nofollow noopener" target="_blank">{$authorLink.label|escape:'html':'UTF-8'}</a></li>
            {/foreach}
          </ul>
        {/if}
      </div>
    </header>

    {if $m4pBlogPosts}
      {include file='module:m4p_blog/views/templates/front/_partials/post-list.tpl'}
    {else}
      {capture assign='emptyTitle'}{l s='No posts by this author yet.' d='Modules.M4pblog.Shop'}{/capture}
      {include file='module:m4p_blog/views/templates/front/_partials/empty.tpl' emptyTitle=$emptyTitle emptyAllPosts=true}
    {/if}
  </div>
{/block}
