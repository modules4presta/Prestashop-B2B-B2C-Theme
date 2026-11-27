<p class="m4p-blog-block m4p-blog-file">
  <a class="m4p-blog-file__link" href="{$m4pBlogData.url|escape:'html':'UTF-8'}" download>
    <span class="m4p-blog-file__icon">{include file='_partials/icon.tpl' icon='file-text' icon_size=20}</span>
    <span class="m4p-blog-file__name">{$m4pBlogData.name|escape:'html':'UTF-8'}</span>
    <span class="m4p-blog-file__size">PDF, {$m4pBlogData.size|escape:'html':'UTF-8'}</span>
    <span class="m4p-blog-file__action">{include file='_partials/icon.tpl' icon='download' icon_size=20}</span>
  </a>
</p>
