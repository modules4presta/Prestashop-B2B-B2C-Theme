{**
 * A time from the shop settings (minutes) in whole hours, in the form that follows "for" (24 godziny) or, with
 * after=true, "after" (po 6 godzinach).
 *
 * @param int $minutes
 * @param bool $after
 *}
{strip}
{$pwHours = max(1, round($minutes / 60))}
{if $after|default:false}
  {if $pwHours == 1}{l s='after 1 hour' d='Shop.Theme.Customeraccount'}{else}{l s='after %count% hours' sprintf=['%count%' => $pwHours] d='Shop.Theme.Customeraccount'}{/if}
{elseif $pwHours == 1}
  {l s='1 hour' d='Shop.Theme.Customeraccount'}
{elseif $pwHours % 10 >= 2 && $pwHours % 10 <= 4 && ($pwHours % 100 < 12 || $pwHours % 100 > 14)}
  {l s='%count% hours (2-4)' sprintf=['%count%' => $pwHours] d='Shop.Theme.Customeraccount'}
{else}
  {l s='%count% hours' sprintf=['%count%' => $pwHours] d='Shop.Theme.Customeraccount'}
{/if}
{/strip}
