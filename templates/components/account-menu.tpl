{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *
 * Account menu in two groups, the module rows of displayCustomerAccount placed in their group by module name, and the
 * account manager card under it (company accounts). Below 1024 px the menu folds into one button above the page
 * (header.js keeps it open on wider screens).
 *}
{$accLink = 'components/account-menu-link.tpl'}
{$accPage = $acc_page|default:$page.page_name}
{$accName = "`$customer.firstname` `$customer.lastname`"}
{$accUnread = $m4p_manager_chat_unread|default:0}
{if $accPage == 'module-m4p_customermanager-message'}{$accUnread = 0}{/if}
{$accUnreadLabel = $accUnread|m4p_units:{l s='new message' d='Shop.Theme.Customeraccount'}}
{if $customer.addresses|count}{$accAddresses = $urls.pages.addresses}{else}{$accAddresses = $urls.pages.address}{/if}

<aside class="m4p-acc__side" data-acc-side>
  <details class="m4p-acc__dd m4p-disclosure" data-acc-nav>
    <summary class="m4p-acc__dd-btn">
      {include file='_partials/icon.tpl' icon='user' icon_size=18}
      <span class="m4p-acc__dd-label">{l s='My account: %page%' sprintf=['%page%' => $acc_title] d='Shop.Theme.Customeraccount'}</span>
      {if $accUnread}<span class="m4p-accnav__badge" aria-hidden="true">{$accUnread}</span><span class="visually-hidden">{$accUnreadLabel}</span>{/if}
      {include file='_partials/icon.tpl' icon='chevron-down' icon_size=18 icon_class='m4p-disclosure__chev'}
    </summary>

    <nav class="m4p-accnav" aria-label="{l s='My account' d='Shop.Theme.Customeraccount'}">
      <p class="m4p-accnav__who">
        {if $acc_company}
          <b>{$customer.company|default:$accName|escape:'html':'UTF-8'}</b>
          {if $acc_nip}<small>{l s='Tax ID %number%' sprintf=['%number%' => $acc_nip|regex_replace:'/^(\d{3})(\d{3})(\d{2})(\d{2})$/':'$1 $2 $3 $4'] d='Shop.Theme.Checkout'}</small>{/if}
        {else}
          <b>{$accName|escape:'html':'UTF-8'}</b>
          <small>{$customer.email|escape:'html':'UTF-8'}</small>
        {/if}
      </p>

      <p class="m4p-accnav__group" id="m4p-accnav-shop">{l s='Purchases' d='Shop.Theme.Customeraccount'}</p>
      <ul class="m4p-accnav__list" aria-labelledby="m4p-accnav-shop">
        {include file=$accLink acc_href=$urls.pages.my_account acc_icon='house' acc_label={l s='Dashboard' d='Shop.Theme.Customeraccount'} acc_current=($accPage == 'my-account')}
        {if !$configuration.is_catalog}
          {include file=$accLink acc_href=$urls.pages.history acc_icon='history' acc_label={l s='Orders' d='Shop.Theme.Customeraccount'} acc_current=in_array($accPage, ['history', 'order-detail'])}
        {/if}
        {hook h='displayCustomerAccount' mod='blockwishlist'}
        {hook h='displayCustomerAccount' mod='ps_emailalerts'}
        {if $configuration.voucher_enabled && !$configuration.is_catalog}
          {include file=$accLink acc_href=$urls.pages.discount acc_icon='tag' acc_label={l s='Discount codes' d='Shop.Theme.Customeraccount'} acc_current=($accPage == 'discount')}
        {/if}
        {if !$configuration.is_catalog}
          {include file=$accLink acc_href=$urls.pages.order_slip acc_icon='receipt' acc_label={l s='Invoice corrections' d='Shop.Theme.Customeraccount'} acc_current=($accPage == 'order-slip')}
        {/if}
        {if $configuration.return_enabled && !$configuration.is_catalog}
          {include file=$accLink acc_href=$urls.pages.order_follow acc_icon='rotate-ccw' acc_label={l s='Merchandise returns' d='Shop.Theme.Customeraccount'} acc_current=in_array($accPage, ['order-follow', 'order-return'])}
        {/if}
      </ul>

      <p class="m4p-accnav__group" id="m4p-accnav-firm">{if $acc_company}{l s='Company' d='Shop.Theme.Customeraccount'}{else}{l s='Account' d='Shop.Theme.Customeraccount'}{/if}</p>
      <ul class="m4p-accnav__list" aria-labelledby="m4p-accnav-firm">
        {if $acc_company}
          {include file=$accLink acc_href=$urls.pages.identity acc_icon='building' acc_label={l s='Company details and login' d='Shop.Theme.Customeraccount'} acc_current=($accPage == 'identity')}
        {else}
          {include file=$accLink acc_href=$urls.pages.identity acc_icon='user' acc_label={l s='Personal details and login' d='Shop.Theme.Customeraccount'} acc_current=($accPage == 'identity')}
        {/if}
        {include file=$accLink acc_href=$accAddresses acc_icon='map-pin' acc_label={l s='Addresses' d='Shop.Theme.Customeraccount'} acc_current=in_array($accPage, ['address', 'addresses'])}
        {if !empty($m4p_manager_chat_url)}
          {include file=$accLink acc_href=$m4p_manager_chat_url acc_icon='message-circle-more' acc_label={l s='Messages with your account manager' d='Shop.Theme.Customeraccount'} acc_current=($accPage == 'module-m4p_customermanager-message') acc_badge=$accUnread acc_badge_label=$accUnreadLabel}
        {/if}
        {hook h='displayCustomerAccount' mod='m4p_dropshipping_gateway'}
        {hook h='displayCustomerAccount' mod='psgdpr'}
      </ul>

      <a class="account-menu__link m4p-accnav__link m4p-accnav__out" href="{$urls.actions.logout}">
        {include file='_partials/icon.tpl' icon='log-out' icon_size=18 icon_class='m4p-accnav__icon'}
        <span>{l s='Log out' d='Shop.Theme.Customeraccount'}</span>
      </a>
    </nav>
  </details>

  {if $acc_company && $accPage != 'module-m4p_customermanager-message'}
    {hook h='displayCustomerAccount' mod='m4p_customermanager'}
  {/if}
</aside>
