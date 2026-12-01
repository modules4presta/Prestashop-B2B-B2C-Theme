{**
 * Post card: category, title, excerpt, publication date and reading time. The author is on the post page.
 * A post without a photo gets a tinted card with a longer excerpt.
 *}
{$m4pCardHeading = $headingTag|default:'h2'}
<article class="m4p-blog-card{if !empty($cardLead)} m4p-blog-card--lead{/if}{if !$post.image} m4p-blog-card--no-image{/if}">
  {if $post.image}
    <a class="m4p-blog-card__media" href="{$post.url|escape:'html':'UTF-8'}" tabindex="-1" aria-hidden="true">
      <img src="{$post.image.src|escape:'html':'UTF-8'}" srcset="{$post.image.srcset|escape:'html':'UTF-8'}"
           sizes="{$imageSizes|default:'(min-width: 1200px) 410px, (min-width: 720px) 50vw, 100vw'|escape:'html':'UTF-8'}"
           width="{$post.image.width|intval}" height="{$post.image.height|intval}"
           alt="" {if !empty($cardLead)}fetchpriority="high"{else}loading="lazy"{/if} decoding="async">
    </a>
  {/if}
  <div class="m4p-blog-card__body">
    {if $post.category && empty($hideCategory)}
      <a class="m4p-blog-card__category" href="{$post.category.url|escape:'html':'UTF-8'}">{$post.category.name|escape:'html':'UTF-8'}</a>
    {/if}
    <{$m4pCardHeading} class="m4p-blog-card__title"><a href="{$post.url|escape:'html':'UTF-8'}">{$post.title|escape:'html':'UTF-8'}</a></{$m4pCardHeading}>
    {if $post.excerpt}<p class="m4p-blog-card__excerpt">{$post.excerpt|escape:'html':'UTF-8'}</p>{/if}
    {if !empty($post.date) || $post.reading_time}
      <p class="m4p-blog-card__meta">
        {if !empty($post.date)}
          <span>{include file='_partials/icon.tpl' icon='calendar' icon_size=15}<time datetime="{$post.date_published|substr:0:10|escape:'html':'UTF-8'}">{$post.date|escape:'html':'UTF-8'}</time></span>
        {/if}
        {if $post.reading_time}
          <span>{include file='_partials/icon.tpl' icon='clock' icon_size=15}{l s='%count% min read' sprintf=['%count%' => $post.reading_time|intval] d='Modules.M4pblog.Shop'}</span>
        {/if}
      </p>
    {/if}
  </div>
</article>
