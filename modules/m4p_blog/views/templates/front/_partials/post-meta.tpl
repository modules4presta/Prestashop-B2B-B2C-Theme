<p class="m4p-blog-post__meta">
  {if $post.author}
    <a class="m4p-blog-post__author" href="{$post.author.url|escape:'html':'UTF-8'}">{include file='_partials/icon.tpl' icon='users' icon_size=16}{$post.author.display_name|escape:'html':'UTF-8'}</a>
  {/if}
  <span>{include file='_partials/icon.tpl' icon='calendar' icon_size=16}<time datetime="{$post.date_published|date_format:'%Y-%m-%d'}">{$post.date|escape:'html':'UTF-8'}</time></span>
  {if $post.reading_time}
    <span class="m4p-blog-post__reading">{include file='_partials/icon.tpl' icon='clock' icon_size=16}{l s='%count% min read' sprintf=['%count%' => $post.reading_time|intval] d='Modules.M4pblog.Shop'}</span>
  {/if}
</p>
