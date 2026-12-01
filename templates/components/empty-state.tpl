{**
 * Empty state: icon tile, title, one sentence, a primary and an optional secondary action.
 *
 * @param string $empty_icon            sprite slug
 * @param string $empty_title
 * @param string $empty_text            optional
 * @param string $empty_tag             title element, h2 by default
 * @param string $empty_class           extra classes, e.g. m4p-empty--compact
 * @param string $empty_primary_url     optional, with $empty_primary_label and $empty_primary_icon
 * @param string $empty_secondary_url   optional, with $empty_secondary_label
 *}
{$emptyTag = $empty_tag|default:'h2'}
<div class="m4p-empty{if !empty($empty_class)} {$empty_class|escape:'html':'UTF-8'}{/if}">
  <span class="m4p-empty__icon">{include file='_partials/icon.tpl' icon=$empty_icon}</span>
  <{$emptyTag} class="m4p-empty__title">{$empty_title|escape:'html':'UTF-8'}</{$emptyTag}>
  {if !empty($empty_text)}<p class="m4p-empty__text">{$empty_text|escape:'html':'UTF-8'}</p>{/if}
  {if !empty($empty_primary_url) || !empty($empty_secondary_url)}
    <div class="m4p-empty__actions">
      {if !empty($empty_primary_url)}
        <a class="btn btn-primary" href="{$empty_primary_url|escape:'html':'UTF-8'}"{if !empty($empty_primary_rel)} rel="{$empty_primary_rel|escape:'html':'UTF-8'}"{/if}>
          {if !empty($empty_primary_icon)}{include file='_partials/icon.tpl' icon=$empty_primary_icon icon_size=18}{/if}
          {$empty_primary_label|escape:'html':'UTF-8'}
        </a>
      {/if}
      {if !empty($empty_secondary_url)}
        <a class="btn btn-outline-primary" href="{$empty_secondary_url|escape:'html':'UTF-8'}"{if !empty($empty_secondary_rel)} rel="{$empty_secondary_rel|escape:'html':'UTF-8'}"{/if}>{$empty_secondary_label|escape:'html':'UTF-8'}</a>
      {/if}
    </div>
  {/if}
</div>
