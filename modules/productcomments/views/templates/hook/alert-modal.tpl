{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *
 * Message window of the reviews. icon: check (success), error, or none with modal_login (sign-in window).
 * The script writes server messages into the element with the "-message" id.
 *}
{$m4pIcon = $icon|default:'check'}
{$m4pMessage = $modal_message|default:''}
<div id="{$modal_id}" class="modal fade product-comment-modal rv-modal" tabindex="-1" aria-labelledby="{$modal_id}-title" aria-hidden="true" data-ps-ref="{$data_ps_ref|default:$modal_id}">
  <div class="modal-dialog modal-dialog-centered" role="document">
    <div class="modal-content">
      <div class="modal-header">
        <p class="rv-modal__title" id="{$modal_id}-title">{$modal_title}</p>
        <button type="button" class="rv-modal__close" data-bs-dismiss="modal" aria-label="{l s='Close' d='Shop.Theme.Global'}" title="{l s='Close' d='Shop.Theme.Global'}">
          {include file='_partials/icon.tpl' icon='x' icon_size=20}
        </button>
      </div>
      <div class="rv-modal__body">
        {if !empty($modal_login)}
          <p class="rv-modal__text" id="{$modal_id}-message">{$m4pMessage}</p>
        {else}
          {$m4pType = ($m4pIcon == 'error') ? 'danger' : 'success'}
          <div class="m4p-msg m4p-msg--{$m4pType}" role="{if $m4pType == 'danger'}alert{else}status{/if}">
            {include file='_partials/message-icon.tpl' type=$m4pType}
            <div class="m4p-msg__body modal-body" id="{$modal_id}-message">{$m4pMessage}</div>
          </div>
        {/if}
      </div>
      <div class="modal-footer">
        {if !empty($modal_login)}
          <button type="button" class="btn btn-outline-primary" data-bs-dismiss="modal">{l s='Cancel' d='Shop.Theme.Actions'}</button>
          <a class="btn btn-primary" href="{$urls.pages.authentication}?back={$urls.current_url|escape:'url'}" rel="nofollow">{l s='Log in' d='Shop.Theme.Actions'}</a>
        {else}
          <button type="button" class="btn btn-primary" data-bs-dismiss="modal">{l s='OK' d='Shop.Theme.Catalog'}</button>
        {/if}
      </div>
    </div>
  </div>
</div>
