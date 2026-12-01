{**
 * CMS page: breadcrumb, title and date in the content axis, a line under the head; the table of contents
 * (240 px, sticky) beside the content (720 px), or the content alone with a contact line under it.
 *
 * @param string $title
 * @param string $content    HTML of the page; with a table of contents every H2 has an id (m4p_core)
 * @param array  $toc        [['id', 'number', 'label'], ...], empty for a page without one
 * @param array  $crumbs     [['title', 'url'], ...], the last item is the current page
 * @param string $updated    date of the last change, empty to hide it
 * @param string $after      HTML printed below the content (hooks)
 * @param string $email      contact e-mail under a page without a table of contents, empty to hide it
 *}
{$docToc = $toc|default:[]}
<article class="doc{if $docToc} js-doc{else} doc--plain{/if}">
  <header class="doc__head">
    {if !empty($crumbs)}
      <nav class="breadcrumb__wrapper doc__crumbs" aria-label="{l s='Breadcrumb' d='Shop.Theme.Customeraccount'}">
        <ol class="breadcrumb">
          {foreach $crumbs as $crumb}
            <li class="breadcrumb-item">
              {if $crumb@last}
                <span aria-current="page">{$crumb.title|escape:'html':'UTF-8'}</span>
              {else}
                <a class="breadcrumb-link" href="{$crumb.url|escape:'html':'UTF-8'}"><span>{$crumb.title|escape:'html':'UTF-8'}</span></a>
              {/if}
            </li>
          {/foreach}
        </ol>
      </nav>
    {/if}
    <h1 class="doc__title">{$title|escape:'html':'UTF-8'}</h1>
    {if !empty($updated)}
      <p class="doc__meta">
        {include file='_partials/icon.tpl' icon='calendar' icon_size=16}
        {l s='Last change:' d='Shop.Theme.Global'} <time datetime="{$updated|escape:'html':'UTF-8'}">{dateFormat date=$updated full=0}</time>
      </p>
    {/if}
  </header>

  <div class="doc__body">
    {if $docToc}
      <details class="doc-toc-bar js-doc-toc-bar">
        <summary class="doc-toc-bar__summary">
          <span>{l s='Table of contents' d='Shop.Theme.Global'}</span>
          <span class="doc-toc__count">{$docToc|count}</span>
          {include file='_partials/icon.tpl' icon='chevron-down' icon_size=20 icon_class='doc-toc-bar__chevron'}
        </summary>
        <nav class="doc-toc doc-toc--bar" aria-label="{l s='Table of contents' d='Shop.Theme.Global'}">
          <ol class="doc-toc__list">
            {foreach $docToc as $item}
              <li><a class="doc-toc__link" href="#{$item.id|escape:'html':'UTF-8'}"{if $item@first} aria-current="true"{/if}>{if $item.number}<span class="doc-toc__number">{$item.number|escape:'html':'UTF-8'}</span>{/if}<span class="doc-toc__text">{$item.label|escape:'html':'UTF-8'}</span></a></li>
            {/foreach}
          </ol>
        </nav>
      </details>

      <nav class="doc-toc doc-toc--aside" aria-labelledby="doc-toc-title">
        <p id="doc-toc-title" class="doc-toc__title">{l s='Table of contents' d='Shop.Theme.Global'} <span class="doc-toc__count">{$docToc|count}</span></p>
        <ol class="doc-toc__list">
          {foreach $docToc as $item}
            <li><a class="doc-toc__link" href="#{$item.id|escape:'html':'UTF-8'}"{if $item@first} aria-current="true"{/if}>{if $item.number}<span class="doc-toc__number">{$item.number|escape:'html':'UTF-8'}</span>{/if}<span class="doc-toc__text">{$item.label|escape:'html':'UTF-8'}</span></a></li>
          {/foreach}
        </ol>
      </nav>
    {/if}

    <div id="content" class="doc__content page-content page-content--cms js-page-content-cms">
      {$content nofilter}
      {if !empty($after)}{$after nofilter}{/if}
      {if !$docToc && !empty($email)}
        <div class="doc__help" data-cta-placement="cms" data-cta-kind="link" data-cta-trigger="static">
          <p>{l s='Questions about orders, payments and invoices' d='Shop.Theme.Global'}</p>
          <a data-cta-channel="email" href="mailto:{$email|escape:'html':'UTF-8'}">{include file='_partials/icon.tpl' icon='mail' icon_size=18}{$email|escape:'html':'UTF-8'}</a>
        </div>
      {/if}
    </div>
  </div>
</article>
