{**
 * Author note under the post: photo or initials, name and bio.
 *}
<aside class="m4p-blog-author m4p-blog-author--post">
  {if $author.image}
    <img class="m4p-blog-author__photo" src="{$author.image.src|escape:'html':'UTF-8'}" srcset="{$author.image.srcset|escape:'html':'UTF-8'}"
         sizes="48px" width="{$author.image.width|intval}" height="{$author.image.height|intval}" alt="" loading="lazy" decoding="async">
  {else}
    <span class="m4p-blog-author__initials" aria-hidden="true">{$author.initials|escape:'html':'UTF-8'}</span>
  {/if}
  <div class="m4p-blog-author__body">
    <p class="m4p-blog-author__name"><a href="{$author.url|escape:'html':'UTF-8'}">{$author.display_name|escape:'html':'UTF-8'}</a></p>
    {if $author.bio}<div class="m4p-blog-author__bio">{$author.bio nofilter}</div>{/if}
  </div>
</aside>
