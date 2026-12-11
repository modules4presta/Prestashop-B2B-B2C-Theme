{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *
 * Review window (W2): the product and the live average on the left, the criteria, title and text on the right; a sheet
 * from the bottom on phones. custom.js counts the average, inserts the topic starts and shows the field errors.
 *}

<script type="text/javascript">
  var productCommentPostErrorMessage = '{l s='Sorry, your review cannot be posted.' d='Modules.Productcomments.Shop' js=1}';
  var productCommentMandatoryMessage = '{l s='Please choose a rating for your review.' d='Modules.Productcomments.Shop' js=1}';
  var ratingChosen = false;
</script>

{$rvCount = $criterions|@count}
{$rvMany = $rvCount > 1}
{$rvPack = ''}
{foreach $m4p_product.facts|default:[] as $rvFact}{if $rvFact.icon == 'package'}{$rvPack = $rvFact.value}{/if}{/foreach}
{capture name='rvPicture'}
  {if !empty($product.cover)}
    <picture>
      {if isset($product.cover.bySize.default_md.sources.webp)}<source srcset="{$product.cover.bySize.default_md.sources.webp}" type="image/webp">{/if}
      <img src="{$product.cover.bySize.default_md.url}" width="{$product.cover.bySize.default_md.width}" height="{$product.cover.bySize.default_md.height}" alt="" loading="lazy">
    </picture>
  {/if}
{/capture}
{capture name='rvMeta'}<code>{$product.reference|escape:'html':'UTF-8'}</code>{if $rvPack} | {$rvPack|escape:'html':'UTF-8'}{/if}{/capture}

<div id="post-product-comment-modal" class="modal fade product-comment-modal rv-modal rv-w2" tabindex="-1" aria-labelledby="product-post-review-modal-title" aria-hidden="true" data-ps-ref="product-post-review-modal">
  <div class="modal-dialog modal-dialog-centered" role="document">
    <form class="modal-content" id="post-product-comment-form" action="{$post_comment_url nofilter}" method="POST" novalidate data-rv-form data-ps-ref="product-post-review-form">
      <div class="rv-w2__grid">
        <aside class="rv-w2__aside">
          <div class="rv-w2__image">{$smarty.capture.rvPicture nofilter}</div>
          <div>
            <p class="rv-w2__name">{$product.name|escape:'html':'UTF-8'}</p>
            <p class="rv-w2__meta">{$smarty.capture.rvMeta nofilter}</p>
          </div>
          {if $rvMany}
            <p class="rv-w2__avg"><b data-rv-avg>–</b><span>{l s='Your average of %count% criteria' sprintf=['%count%' => $rvCount] d='Shop.Theme.Catalog'}</span></p>
          {/if}
        </aside>

        <div class="rv-w2__col">
          <div class="modal-header">
            <p class="rv-modal__title" id="product-post-review-modal-title">{l s='Rate the product' d='Shop.Theme.Catalog'}</p>
            <button type="button" class="rv-modal__close" data-bs-dismiss="modal" aria-label="{l s='Close' d='Shop.Theme.Global'}" title="{l s='Close' d='Shop.Theme.Global'}">
              {include file='_partials/icon.tpl' icon='x' icon_size=20}
            </button>
          </div>

          <div class="rv-w2__body">
            <div class="rv-w2__mprod">
              <div class="rv-w2__thumb">{$smarty.capture.rvPicture nofilter}</div>
              <div class="rv-w2__mtext">
                <p class="rv-w2__name">{$product.name|escape:'html':'UTF-8'}</p>
                <p class="rv-w2__meta">{$smarty.capture.rvMeta nofilter}</p>
              </div>
              {if $rvMany}<p class="rv-w2__mavg"><b data-rv-avg>–</b><span>{l s='average' d='Shop.Theme.Catalog'}</span></p>{/if}
            </div>

            <div class="rv-field" data-rv-field="rating">
              <p class="rv-field__label" id="rv-criteria-label">
                {if !$rvMany}{l s='Your rating' d='Shop.Theme.Catalog'}{elseif $rvCount == 2}{l s='Rate in two criteria' d='Shop.Theme.Catalog'}{elseif $rvCount == 3}{l s='Rate in three criteria' d='Shop.Theme.Catalog'}{else}{l s='Rate in %count% criteria' sprintf=['%count%' => $rvCount] d='Shop.Theme.Catalog'}{/if}
              </p>
              <div class="rv-crit{if !$rvMany} rv-crit--one{/if}">
                {foreach from=$criterions item='criterion'}
                  {$rvId = $criterion.id_product_comment_criterion}
                  <div class="rv-crit__row">
                    {if $rvMany}<span class="rv-crit__name" id="rv-crit-{$rvId}">{$criterion.name|escape:'html':'UTF-8'}</span>{/if}
                    <div class="rv-rate" role="radiogroup" aria-labelledby="{if $rvMany}rv-crit-{$rvId}{else}rv-criteria-label{/if}">
                      {for $i=1 to 5}
                        <input class="rv-rate__input visually-hidden" type="radio" id="star-{$i}-criterion-{$rvId}" name="criterion[{$rvId}]" value="{$i}" required>
                        <label class="rv-rate__star" for="star-{$i}-criterion-{$rvId}" title="{l s='Rating %grade% out of 5' sprintf=['%grade%' => $i] d='Shop.Theme.Catalog'}">
                          {include file='_partials/icon.tpl' icon='star' icon_size=24}
                          <span class="visually-hidden">{l s='Rating %grade% out of 5' sprintf=['%grade%' => $i] d='Shop.Theme.Catalog'}</span>
                        </label>
                      {/for}
                    </div>
                  </div>
                {/foreach}
              </div>
              <p class="rv-field__err" id="rv-err-rating">{l s='Rate every criterion.' d='Shop.Theme.Catalog'}</p>
            </div>

            {if !$logged}
              <div class="rv-field" data-rv-field="name">
                <label class="rv-field__label" for="customer_name">{l s='Name shown with the review' d='Shop.Theme.Catalog'}</label>
                <input class="form-control" name="customer_name" id="customer_name" type="text" maxlength="64" autocomplete="name" required aria-describedby="rv-err-name">
                <p class="rv-field__err" id="rv-err-name">{l s='Enter your name.' d='Shop.Theme.Catalog'}</p>
              </div>
            {/if}

            <div class="rv-field" data-rv-field="title">
              <label class="rv-field__label" for="comment_title">{l s='Title' d='Shop.Theme.Catalog'}</label>
              <input class="form-control" name="comment_title" id="comment_title" type="text" maxlength="64" required aria-describedby="rv-err-title"
                placeholder="{l s='For example: Steady quality, even portions' d='Shop.Theme.Catalog'}">
              <p class="rv-field__err" id="rv-err-title">{l s='Enter a short title.' d='Shop.Theme.Catalog'}</p>
            </div>

            <div class="rv-field" data-rv-field="content">
              <label class="rv-field__label" for="comment_content">{l s='Review' d='Shop.Theme.Catalog'}</label>
              <div class="rv-chips" role="group" aria-label="{l s='Topic suggestions' d='Shop.Theme.Catalog'}">
                <button type="button" class="rv-chip" data-rv-chip="{l s='We use it for: ' d='Shop.Theme.Catalog'}">{l s='What do you use it for?' d='Shop.Theme.Catalog'}</button>
                <button type="button" class="rv-chip" data-rv-chip="{l s='Weight and portioning: ' d='Shop.Theme.Catalog'}">{l s='Weight' d='Shop.Theme.Catalog'}</button>
                <button type="button" class="rv-chip" data-rv-chip="{l s='Shelf life and delivery: ' d='Shop.Theme.Catalog'}">{l s='Shelf life and delivery' d='Shop.Theme.Catalog'}</button>
              </div>
              <textarea class="form-control" name="comment_content" id="comment_content" rows="4" required aria-describedby="rv-err-content"
                placeholder="{l s='What will help other buyers?' d='Shop.Theme.Catalog'}"></textarea>
              <p class="rv-field__err" id="rv-err-content">{l s='Write a few words about the product.' d='Shop.Theme.Catalog'}</p>
            </div>

            {capture name='gdprContent'}{hook h='displayGDPRConsent' mod='psgdpr' id_module=$id_module}{/capture}
            {if $smarty.capture.gdprContent != ''}
              <div class="rv-field">{$smarty.capture.gdprContent nofilter}</div>
            {/if}
          </div>
        </div>
      </div>

      <div class="rv-w2__foot">
        <div class="rv-w2__info">
          <p class="rv-w2__note">{if $moderation_active}{l s='The review will appear once approved.' d='Shop.Theme.Catalog'}{/if}</p>
          {hook h='displayM4pRecaptcha' action='review'}
        </div>
        <div class="rv-w2__btns">
          <button type="button" class="btn rv-w2__cancel" data-bs-dismiss="modal">{l s='Cancel' d='Shop.Theme.Actions'}</button>
          <button type="submit" class="btn btn-primary" data-ps-action="form-validation-submit">{l s='Send review' d='Shop.Theme.Catalog'}</button>
        </div>
      </div>
    </form>
  </div>
</div>

<div id="product-post-review-posted-modal" class="modal fade product-comment-modal rv-modal rv-modal--done" tabindex="-1" aria-labelledby="product-post-review-posted-modal-title" aria-hidden="true" data-ps-ref="product-post-review-posted-modal">
  <div class="modal-dialog modal-dialog-centered" role="document">
    <div class="modal-content">
      <div class="modal-header">
        <button type="button" class="rv-modal__close" data-bs-dismiss="modal" aria-label="{l s='Close' d='Shop.Theme.Global'}" title="{l s='Close' d='Shop.Theme.Global'}">
          {include file='_partials/icon.tpl' icon='x' icon_size=20}
        </button>
      </div>
      <div class="rv-done" role="status">
        <span class="rv-done__icon">{include file='_partials/icon.tpl' icon='circle-check' icon_size=28}</span>
        <p class="rv-modal__title" id="product-post-review-posted-modal-title">{l s='Thank you for your review' d='Shop.Theme.Catalog'}</p>
        <span data-rv-done-stars data-rv-label="{l s='Rating %grade% out of 5' d='Shop.Theme.Catalog'}">{include file='_partials/rating-stars.tpl' stars_grade=0 stars_size=20 stars_label=''}</span>
        <p class="rv-done__text">{if $moderation_active}{l s='It will appear on the product page once the sales team approves it.' d='Shop.Theme.Catalog'}{else}{l s='It is now on the product page.' d='Shop.Theme.Catalog'}{/if}</p>
        <button type="button" class="btn btn-outline-primary" data-bs-dismiss="modal">{l s='Back to the product' d='Shop.Theme.Catalog'}</button>
      </div>
    </div>
  </div>
</div>

{include file='module:productcomments/views/templates/hook/alert-modal.tpl'
  modal_id='product-post-review-error-modal'
  data_ps_ref='product-post-review-error-modal'
  modal_title={l s='The review could not be sent' d='Shop.Theme.Catalog'}
  icon='error'
}
