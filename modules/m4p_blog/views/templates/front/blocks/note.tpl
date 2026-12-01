<div class="m4p-blog-block m4p-blog-note m4p-msg m4p-msg--{$m4pBlogData.tone|escape:'html':'UTF-8'}">
  {include file='_partials/message-icon.tpl' type=$m4pBlogData.tone}
  <div class="m4p-msg__body">
    <p class="m4p-msg__text">{$m4pBlogData.text|escape:'html':'UTF-8'|nl2br nofilter}</p>
  </div>
</div>
