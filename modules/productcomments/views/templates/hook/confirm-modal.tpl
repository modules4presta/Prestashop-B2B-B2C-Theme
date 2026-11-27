{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *}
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
        <p class="rv-modal__text" id="{$modal_id}-message">{$modal_message|default:''}</p>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-outline-primary refuse-button" data-bs-dismiss="modal" data-ps-ref="refuse-button">{l s='Cancel' d='Shop.Theme.Actions'}</button>
        <button type="button" class="btn btn-primary confirm-button" data-bs-dismiss="modal" data-ps-ref="confirm-button">{l s='Report' d='Shop.Theme.Catalog'}</button>
      </div>
    </div>
  </div>
</div>
