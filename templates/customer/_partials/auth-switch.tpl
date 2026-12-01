{**
 * Segmented switch between the login and registration pages.
 *
 * @param string $active 'login' or 'register'
 *}
<nav class="m4p-segmented auth-switch" aria-label="{l s='Log in or register' d='Shop.Theme.Customeraccount'}">
  <a class="m4p-segmented__option" href="{$urls.pages.authentication}"{if $active === 'login'} aria-current="page"{/if}>{l s='I have an account' d='Shop.Theme.Customeraccount'}</a>
  <a class="m4p-segmented__option" href="{$urls.pages.register}"{if $active === 'register'} aria-current="page"{/if}>{l s='Create account' d='Shop.Theme.Customeraccount'}</a>
</nav>
