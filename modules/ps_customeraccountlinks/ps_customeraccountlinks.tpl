{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *}
<nav class="footer-col" role="navigation" aria-labelledby="footer_customeraccount_title">

  <p id="footer_customeraccount_title" class="footer-col__title">
    {l s='Your account' d='Shop.Theme.Customeraccount'}
    <button
      class="d-md-none"
      type="button"
      aria-expanded="false"
      aria-controls="footer_customeraccountlinks"
      data-bs-target="#footer_customeraccountlinks"
      data-bs-toggle="collapse"
    >
      <span class="visually-hidden">{l s='Open your account links' d='Shop.Theme.Customeraccount'}</span>
      {include file='_partials/icon.tpl' icon='chevron-down' icon_size=30}
    </button>
  </p>

  <div class="footer-col__content collapse" id="footer_customeraccountlinks">
    <ul class="footer-col__list">
      {if $customer.is_logged}
        <li><a href="{$urls.pages.identity}" rel="nofollow" class="footer-link">{l s='Information' d='Shop.Theme.Customeraccount'}</a></li>

        {if $customer.addresses|count}
          <li><a href="{$urls.pages.addresses}" rel="nofollow" class="footer-link">{l s='Addresses' d='Shop.Theme.Customeraccount'}</a></li>
        {else}
          <li><a href="{$urls.pages.address}" rel="nofollow" class="footer-link">{l s='Add first address' d='Shop.Theme.Customeraccount'}</a></li>
        {/if}

        {if !$configuration.is_catalog}
          <li><a href="{$urls.pages.history}" rel="nofollow" class="footer-link">{l s='Orders' d='Shop.Theme.Customeraccount'}</a></li>
          <li><a href="{$urls.pages.order_slip}" rel="nofollow" class="footer-link">{l s='Credit slips' d='Shop.Theme.Customeraccount'}</a></li>
        {/if}

        {if $configuration.voucher_enabled && !$configuration.is_catalog}
          <li><a href="{$urls.pages.discount}" rel="nofollow" class="footer-link">{l s='Vouchers' d='Shop.Theme.Customeraccount'}</a></li>
        {/if}

        {if $configuration.return_enabled && !$configuration.is_catalog}
          <li><a href="{$urls.pages.order_follow}" rel="nofollow" class="footer-link">{l s='Merchandise returns' d='Shop.Theme.Customeraccount'}</a></li>
        {/if}

        {hook h='displayMyAccountBlock'}

        <li><a href="{$urls.actions.logout}" rel="nofollow" class="footer-link footer-link--danger">{l s='Sign out' d='Shop.Theme.Actions'}</a></li>

      {else}
        <li><a href="{$urls.pages.guest_tracking}" rel="nofollow" class="footer-link">{l s='Order tracking' d='Shop.Theme.Customeraccount'}</a></li>
        <li><a href="{$urls.pages.my_account}" rel="nofollow" class="footer-link">{l s='Sign in' d='Shop.Theme.Actions'}</a></li>
        <li><a href="{$urls.pages.register}" rel="nofollow" class="footer-link">{l s='Create an account' d='Shop.Theme.Customeraccount'}</a></li>

        {hook h='displayMyAccountBlock'}
      {/if}
    </ul>
  </div>

</nav>
