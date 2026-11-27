{**
 * Cookie consent as a centred modal over a blurred overlay: categories and all three choices in one step.
 * No element carries data-m4p-cookies-view, so the module's banner/prefs switch never hides the window.
 *}
<style>{file_get_contents($m4p_cookies.css_file) nofilter}</style>
<script defer src="{$m4p_cookies.js_url|escape:'html':'UTF-8'}"></script>

<div
  id="m4p-cookies"
  class="m4p-cookies m4p-cookie-sheet"
  data-expires-days="{$m4p_cookies.expires_days|intval}"
  role="dialog"
  aria-modal="true"
  aria-labelledby="m4p-cookies-title"
  aria-describedby="m4p-cookies-text"
  hidden
>
  <div class="m4p-cookie-sheet__panel" role="document" tabindex="-1">
    <p id="m4p-cookies-title" class="m4p-cookie-sheet__title">{$m4p_cookies.intro_title|escape:'html':'UTF-8'}</p>
    <p id="m4p-cookies-text" class="m4p-cookie-sheet__text">
      {$m4p_cookies.intro_text|escape:'html':'UTF-8'}
      {if $m4p_cookies.policy_url}
        <a href="{$m4p_cookies.policy_url|escape:'html':'UTF-8'}" target="_blank" rel="noopener">{$m4p_cookies.policy_label|escape:'html':'UTF-8'}</a>
      {/if}
    </p>

    <ul class="m4p-cookie-sheet__list">
      {foreach from=$m4p_cookies.categories item=cat}
        <li>
          <label class="m4p-cookie-sheet__cat">
            <span class="m4p-cookie-sheet__cat-text">
              <span id="m4p-cookies-cat-{$cat.id|escape:'html':'UTF-8'}" class="m4p-cookie-sheet__cat-title">{$cat.title|escape:'html':'UTF-8'}</span>
              {if $cat.desc}
                <span id="m4p-cookies-cat-{$cat.id|escape:'html':'UTF-8'}-desc" class="m4p-cookie-sheet__cat-desc">{$cat.desc|escape:'html':'UTF-8'}</span>
              {/if}
            </span>
            <span class="m4p-switch">
              <input
                type="checkbox"
                role="switch"
                data-m4p-cookies-category="{$cat.id|escape:'html':'UTF-8'}"
                aria-labelledby="m4p-cookies-cat-{$cat.id|escape:'html':'UTF-8'}"
                {if $cat.desc}aria-describedby="m4p-cookies-cat-{$cat.id|escape:'html':'UTF-8'}-desc"{/if}
                {if $cat.required}checked disabled{/if}
              >
              <span class="m4p-switch__track" aria-hidden="true"></span>
            </span>
          </label>
        </li>
      {/foreach}
    </ul>

    <div class="m4p-cookie-sheet__actions">
      <button type="button" class="btn btn-outline-primary" data-m4p-cookies-action="save-prefs">{$m4p_cookies.save_label|escape:'html':'UTF-8'}</button>
      <button type="button" class="btn btn-outline-primary" data-m4p-cookies-action="reject-all">{$m4p_cookies.reject_all_label|escape:'html':'UTF-8'}</button>
      <button type="button" class="btn btn-primary" data-m4p-cookies-action="accept-all">{$m4p_cookies.accept_all_label|escape:'html':'UTF-8'}</button>
    </div>
  </div>
</div>
