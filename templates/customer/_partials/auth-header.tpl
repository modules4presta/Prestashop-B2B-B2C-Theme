{**
 * Breadcrumb and title above the account card of the login and registration pages.
 *
 * @param string $current breadcrumb label of the current page
 * @param string $title page title
 *}
<div class="auth-head">
  <nav class="auth-head__breadcrumb" aria-label="{l s='Breadcrumb' d='Shop.Theme.Global'}">
    <ol class="crumbs">
      <li><a href="{$urls.pages.index}">{l s='Home' d='Shop.Theme.Global'}</a></li>
      <li aria-current="page">{$current}</li>
    </ol>
  </nav>
  <h1 class="auth-head__title">{$title}</h1>
</div>
