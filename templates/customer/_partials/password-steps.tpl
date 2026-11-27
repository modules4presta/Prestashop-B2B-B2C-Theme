{**
 * Three steps of a password reset above the card content: e-mail, link, new password.
 *
 * @param int $current index of the current step (0–2); 3 marks all of them done
 *}
{capture assign='pwLinkHours'}{include file='customer/_partials/password-hours.tpl' minutes=Configuration::get('PS_PASSWD_RESET_VALIDITY')|intval|default:1440}{/capture}
<ol class="m4p-pw-steps">
  <li class="m4p-pw-steps__item{if $current > 0} is-done{else} is-current{/if}"{if $current == 0} aria-current="step"{/if}>
    <b>{l s='E-mail' d='Shop.Theme.Customeraccount'}</b><span>{l s='account address' d='Shop.Theme.Customeraccount'}</span>
  </li>
  <li class="m4p-pw-steps__item{if $current > 1} is-done{elseif $current == 1} is-current{/if}"{if $current == 1} aria-current="step"{/if}>
    <b>{l s='Link' d='Shop.Theme.Customeraccount'}</b><span>{l s='valid for %hours%' sprintf=['%hours%' => $pwLinkHours] d='Shop.Theme.Customeraccount'}</span>
  </li>
  <li class="m4p-pw-steps__item{if $current > 2} is-done{elseif $current == 2} is-current{/if}"{if $current == 2} aria-current="step"{/if}>
    <b>{l s='New password' d='Shop.Theme.Customeraccount'}</b><span>{l s='and logging in' d='Shop.Theme.Customeraccount'}</span>
  </li>
</ol>
