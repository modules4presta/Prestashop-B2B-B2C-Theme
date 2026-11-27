{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *}

<div class="product-comments-wrapper">
  <script type="text/javascript">
    var productCommentUpdatePostErrorMessage = '{l|escape:'javascript' s='Sorry, your review appreciation cannot be sent.' d='Modules.Productcomments.Shop'}';
    var productCommentAbuseReportErrorMessage = '{l|escape:'javascript' s='Sorry, your abuse report cannot be sent.' d='Modules.Productcomments.Shop'}';
  </script>

  {$m4pReviewsLogged = !empty($customer.is_logged)}
  {if $post_allowed}
    {capture name='m4pReviewWrite'}data-bs-toggle="modal" data-bs-target="#post-product-comment-modal" data-ps-ref="product-post-review-button"{/capture}
  {elseif !$m4pReviewsLogged}
    {capture name='m4pReviewWrite'}data-bs-toggle="modal" data-bs-target="#m4p-review-login"{/capture}
  {else}
    {capture name='m4pReviewWrite'}{/capture}
  {/if}

  <div class="rv-sum">
    {if $nb_comments > 0}
      {$m4pAverage = $average_grade|string_format:'%.1f'|replace:'.':','}
      {$m4pCount = $nb_comments|intval}
      {$m4pMod10 = $m4pCount % 10}
      {$m4pMod100 = $m4pCount % 100}
      <p class="rv-avg">
        <b>{$m4pAverage}</b>
        <span class="rv-avg-m">
          {include file='_partials/rating-stars.tpl' stars_grade=$average_grade|round stars_size=20 stars_label={l s='Rating %grade% out of 5' sprintf=['%grade%' => $m4pAverage] d='Shop.Theme.Catalog'}}
          <small>
            {if $m4pCount == 1}
              {l s='%count% review' sprintf=['%count%' => $m4pCount] d='Shop.Theme.Catalog'}
            {elseif $m4pMod10 >= 2 && $m4pMod10 <= 4 && ($m4pMod100 < 12 || $m4pMod100 > 14)}
              {l s='%count% reviews' sprintf=['%count%' => $m4pCount] d='Shop.Theme.Catalog'}
            {else}
              {l s='%count% reviews, many' sprintf=['%count%' => $m4pCount] d='Shop.Theme.Catalog'}
            {/if}
          </small>
        </span>
      </p>
      {if $smarty.capture.m4pReviewWrite}
        <button class="btn btn-outline-primary post-product-comment" type="button" {$smarty.capture.m4pReviewWrite nofilter}>{l s='Write a review' d='Shop.Theme.Catalog'}</button>
      {/if}
    {else}
      <p class="rv-empty">{l s='This product has no reviews yet.' d='Shop.Theme.Catalog'}</p>
      {if $smarty.capture.m4pReviewWrite}
        <button class="btn btn-outline-primary post-product-comment" type="button" {$smarty.capture.m4pReviewWrite nofilter}>{l s='Write the first review' d='Shop.Theme.Catalog'}</button>
      {/if}
    {/if}
  </div>

  {include file='module:productcomments/views/templates/hook/product-comment-item-prototype.tpl' assign="comment_prototype" m4p_reviews_logged=$m4pReviewsLogged}

  <ul id="product-comments-list" class="rvl{if $nb_comments > 0} has-comments{/if}"
    data-ps-ref="product-comments-list"
    data-list-comments-url="{$list_comments_url nofilter}"
    data-update-comment-usefulness-url="{$update_comment_usefulness_url nofilter}"
    data-report-comment-url="{$report_comment_url nofilter}"
    data-comment-item-prototype="{$comment_prototype}"
    data-current-page="1"
    data-total-pages="{$list_total_pages}"
    aria-live="polite"></ul>

  {if $list_total_pages > 1}
    <div id="product-comments-list-footer">
      <nav id="product-comments-list-pagination" data-ps-ref="product-comments-pagination" aria-label="{l s='Review pages' d='Shop.Theme.Catalog'}">
        <ul class="pagination">
          <li class="page-item disabled" data-ps-ref="pagination-item" data-ps-action="prev">
            <button class="page-link btn prev" type="button" aria-label="{l s='Go to previous page' d='Shop.Theme.Actions'}" title="{l s='Go to previous page' d='Shop.Theme.Actions'}">
              {include file='_partials/icon.tpl' icon='chevron-left'}
            </button>
          </li>
          {for $pageCount = 1 to $list_total_pages}
            <li class="page-item {if $pageCount == 1}active{/if}" data-ps-ref="pagination-item" data-ps-action="page" data-ps-data="{$pageCount}">
              <button class="page-link btn" type="button" {if $pageCount == 1}aria-current="page"{/if}>{$pageCount}</button>
            </li>
          {/for}
          <li class="page-item" data-ps-ref="pagination-item" data-ps-action="next">
            <button class="page-link btn next" type="button" aria-label="{l s='Go to next page' d='Shop.Theme.Actions'}" title="{l s='Go to next page' d='Shop.Theme.Actions'}">
              {include file='_partials/icon.tpl' icon='chevron-right'}
            </button>
          </li>
        </ul>
      </nav>
    </div>
  {/if}

  {if !$m4pReviewsLogged}
    {include file='module:productcomments/views/templates/hook/alert-modal.tpl'
      modal_id='m4p-review-login'
      modal_title={l s='Write a review' d='Shop.Theme.Catalog'}
      modal_message={l s='Reviews are added and rated by signed-in customers.' d='Shop.Theme.Catalog'}
      modal_login=true
    }
  {/if}

  {include file='module:productcomments/views/templates/hook/alert-modal.tpl'
    modal_id='update-comment-usefulness-post-error'
    data_ps_ref='update-comment-usefulness-post-error'
    modal_title={l s='The vote could not be saved' d='Shop.Theme.Catalog'}
    icon='error'
  }

  {include file='module:productcomments/views/templates/hook/confirm-modal.tpl'
    modal_id='report-comment-confirmation'
    data_ps_ref='report-comment-confirmation'
    modal_title={l s='Report this review?' d='Shop.Theme.Catalog'}
    modal_message={l s='A moderator will check the review.' d='Shop.Theme.Catalog'}
  }

  {include file='module:productcomments/views/templates/hook/alert-modal.tpl'
    modal_id='report-comment-posted'
    data_ps_ref='report-comment-post-success'
    modal_title={l s='Report sent' d='Shop.Theme.Catalog'}
    modal_message={l s='Thank you. A moderator will check the review.' d='Shop.Theme.Catalog'}
  }

  {include file='module:productcomments/views/templates/hook/alert-modal.tpl'
    modal_id='report-comment-post-error'
    data_ps_ref='report-comment-post-error'
    modal_title={l s='The report could not be sent' d='Shop.Theme.Catalog'}
    icon='error'
  }
</div>
