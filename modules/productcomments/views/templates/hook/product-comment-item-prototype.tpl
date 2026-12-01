{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *
 * One review; the theme script fills the @…@ placeholders. Guests get the vote and report
 * buttons as openers of the sign-in window: the module only takes them from customers.
 *}
{if !empty($m4p_reviews_logged)}
  {$m4pUseful = 'data-ps-ref="useful-review"'}
  {$m4pNotUseful = 'data-ps-ref="not-useful-review"'}
  {$m4pReport = 'data-ps-ref="report-abuse"'}
{else}
  {$m4pUseful = 'data-bs-toggle="modal" data-bs-target="#m4p-review-login"'}
  {$m4pNotUseful = $m4pUseful}
  {$m4pReport = $m4pUseful}
{/if}
<li class="rv product-comment-list-item" data-ps-ref="product-comment-item" data-product-comment-id="@COMMENT_ID@" data-product-id="@PRODUCT_ID@">
  <div class="rv-h">
    {include file='_partials/rating-stars.tpl' stars_grade='@COMMENT_GRADE@' stars_label={l s='Rating %grade% out of 5' sprintf=['%grade%' => '@COMMENT_GRADE@'] d='Shop.Theme.Catalog'}}
    <b>@COMMENT_TITLE@</b>
  </div>
  <p>@COMMENT_COMMENT@</p>
  <div class="rv-f">
    <span class="rv-who">@CUSTOMER_NAME@, @COMMENT_DATE@</span>
    <span class="rv-use">
      {if $usefulness_enabled}
        {l s='Helpful?' d='Shop.Theme.Catalog'}
        <button type="button" class="rv-ib useful-review" {$m4pUseful nofilter} title="{l s='Helpful' d='Shop.Theme.Catalog'}">
          {include file='_partials/icon.tpl' icon='thumbs-up' icon_size=16}
          <span class="visually-hidden">{l s='Helpful' d='Shop.Theme.Catalog'}</span>
          <span class="useful-review-value" data-ps-ref="useful-review-value">@COMMENT_USEFUL_ADVICES@</span>
        </button>
        <button type="button" class="rv-ib not-useful-review" {$m4pNotUseful nofilter} title="{l s='Not helpful' d='Shop.Theme.Catalog'}">
          {include file='_partials/icon.tpl' icon='thumbs-down' icon_size=16}
          <span class="visually-hidden">{l s='Not helpful' d='Shop.Theme.Catalog'}</span>
          <span class="not-useful-review-value" data-ps-ref="not-useful-review-value">@COMMENT_NOT_USEFUL_ADVICES@</span>
        </button>
      {/if}
      <button type="button" class="rv-ib report-abuse" {$m4pReport nofilter} aria-label="{l s='Report review' d='Shop.Theme.Catalog'}" title="{l s='Report review' d='Shop.Theme.Catalog'}">
        {include file='_partials/icon.tpl' icon='flag' icon_size=16}
      </button>
    </span>
  </div>
</li>
