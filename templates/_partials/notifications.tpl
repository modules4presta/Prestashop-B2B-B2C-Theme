{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *}
{$closeLabel = {l s='Close' d='Shop.Theme.Actions'}}
<div id="notifications" class="m4p-toasts" data-close-label="{$closeLabel}">
  {if isset($notifications)}
    {foreach ['error' => 'danger', 'warning' => 'warning', 'success' => 'success', 'info' => 'info'] as $notifKey => $notifType}
      {if $notifications.$notifKey}
        <div class="m4p-msg m4p-msg--{$notifType} m4p-toast" {if $notifType === 'danger'}role="alert"{else}role="status" aria-live="polite"{/if} aria-atomic="true">
          {include file='_partials/message-icon.tpl' type=$notifType}
          <div class="m4p-msg__body">
            {if $notifications.$notifKey|count > 1}
              <ul>
                {foreach $notifications.$notifKey as $notif}
                  <li>{$notif nofilter}</li>
                {/foreach}
              </ul>
            {else}
              <div class="m4p-msg__text">{$notifications.$notifKey.0 nofilter}</div>
            {/if}
          </div>
          <button type="button" class="m4p-msg__close" aria-label="{$closeLabel}" title="{$closeLabel}">
            {include file='_partials/icon.tpl' icon='x' icon_size=18}
          </button>
        </div>
      {/if}
    {/foreach}
  {/if}
</div>
