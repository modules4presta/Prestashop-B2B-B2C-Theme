<section class="m4p-blog-block m4p-blog-faq">
  {if $m4pBlogData.title}<h2 class="m4p-blog-faq__title">{$m4pBlogData.title|escape:'html':'UTF-8'}</h2>{/if}
  <div class="m4p-blog-faq__list">
    {foreach from=$m4pBlogData.items item=pair}
      <details class="m4p-blog-faq__item">
        <summary class="m4p-blog-faq__question">{$pair.q|escape:'html':'UTF-8'}{include file='_partials/icon.tpl' icon='chevron-down' icon_size=20 icon_class='m4p-blog-faq__chevron'}</summary>
        <p class="m4p-blog-faq__answer">{$pair.a|escape:'html':'UTF-8'|nl2br nofilter}</p>
      </details>
    {/foreach}
  </div>
</section>
