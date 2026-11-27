{$listMarker = $m4pBlogSettings.marker|default:'bullet'}
<section class="m4p-blog-block m4p-blog-box">
  {if $m4pBlogData.title}<h2 class="m4p-blog-box__title">{$m4pBlogData.title|escape:'html':'UTF-8'}</h2>{/if}
  <ul class="m4p-blog-box__list m4p-blog-box__list--{$listMarker|escape:'html':'UTF-8'}">
    {foreach from=$m4pBlogData.items item=item}
      <li>{if $listMarker == 'check'}{include file='_partials/icon.tpl' icon='check' icon_size=16 icon_class='m4p-blog-box__check'}{/if}{$item|escape:'html':'UTF-8'}</li>
    {/foreach}
  </ul>
</section>
