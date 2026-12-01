{**
 * Posts of a blog page. A single post, or the first of four and more, is the wide lead card.
 *}
{$m4pLeadFirst = ($m4pBlogPosts|count >= 4 || $m4pBlogPosts|count == 1)}
<div class="m4p-blog-grid{if !$m4pLeadFirst} m4p-blog-grid--fit{/if}">
  {foreach from=$m4pBlogPosts item=post name=posts}
    {if $m4pLeadFirst && $smarty.foreach.posts.first}
      {include file='module:m4p_blog/views/templates/front/_partials/post-card.tpl' post=$post cardLead=true hideCategory=$hideCategory|default:false imageSizes='(min-width: 1200px) 740px, 100vw'}
    {else}
      {include file='module:m4p_blog/views/templates/front/_partials/post-card.tpl' post=$post cardLead=false hideCategory=$hideCategory|default:false}
    {/if}
  {/foreach}
</div>
{include file='module:m4p_blog/views/templates/front/_partials/pagination.tpl'}
