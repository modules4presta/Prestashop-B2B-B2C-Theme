{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *
 * One row of the account menu, also rendered by the modules on displayCustomerAccount (theme copies of their
 * templates): {include file='components/account-menu-link.tpl' acc_href=… acc_icon='bell' acc_label=… acc_current=true}
 * acc_badge (a number) shows a counter; acc_badge_label is the full sentence read out with the link.
 *}
<li class="m4p-accnav__item">
  <a class="account-menu__link m4p-accnav__link" href="{$acc_href}"{if !empty($acc_current)} aria-current="page"{/if}{if !empty($acc_badge)} aria-label="{$acc_label} – {$acc_badge_label}"{/if}>
    {include file='_partials/icon.tpl' icon=$acc_icon icon_size=18 icon_class='account-menu__icon m4p-accnav__icon'}
    <span>{$acc_label}</span>
    {if !empty($acc_badge)}<span class="m4p-accnav__badge" aria-hidden="true">{$acc_badge}</span>{/if}
  </a>
</li>
