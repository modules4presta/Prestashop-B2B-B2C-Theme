{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *
 * Left out on the customer account pages (customer/page.tpl sets $m4p_account_page: the newsletter is a setting in
 * the account details there) and on the login, registration and password pages, which set the same flag.
 *}
{if empty($m4p_account_page)}
{* Title, text and photo come from m4p_core (Newsletter section); without them the standard text and no photo. *}
{$nlImage = (isset($m4p_newsletter) && $m4p_newsletter.image) ? $m4p_newsletter : null}
<section class="newsletter{if !$nlImage} newsletter--text{/if}" id="emailsubscription_anchor_{$hookName}" aria-labelledby="newsletter-title-{$hookName}">
  {if $nlImage}
    <picture class="newsletter__media">
      <img src="{$nlImage.image}" sizes="(min-width: 720px) 50vw, 100vw"
        {if $nlImage.image_size}width="{$nlImage.image_size.width}" height="{$nlImage.image_size.height}"{/if} alt="" loading="lazy" decoding="async">
    </picture>
  {/if}

  <div class="newsletter__body">
    <h2 class="newsletter__title" id="newsletter-title-{$hookName}">{if !empty($m4p_newsletter.title)}{$m4p_newsletter.title}{else}{l s='News and offers by email' d='Shop.Theme.Global'}{/if}</h2>
    <p class="newsletter__lede">{if !empty($m4p_newsletter.text)}{$m4p_newsletter.text}{else}{l s='New products, promotions and changes in the offer. You can unsubscribe at any time.' d='Shop.Theme.Global'}{/if}</p>

    <form class="newsletter__form" method="post" action="{$urls.current_url}#emailsubscription_anchor_{$hookName}">
      {if $msg}
        <p class="newsletter__msg {if $nw_error}newsletter__msg--error{else}newsletter__msg--ok{/if}" role="status">{$msg}</p>
      {/if}

      {if $customer.is_logged && $customer.newsletter}
        <p class="newsletter__account">
          {l s='%email% already receives the offer.' sprintf=['%email%' => $customer.email] d='Shop.Theme.Global'}
          <a href="{$urls.pages.identity}">{l s='Manage' d='Shop.Theme.Actions'}</a>
        </p>
      {elseif $customer.is_logged}
        <p class="newsletter__account">
          {l s='We will send it to your account address:' d='Shop.Theme.Global'} <b>{$customer.email}</b>
          <a href="{$urls.pages.identity}">{l s='Change' d='Shop.Theme.Actions'}</a>
        </p>
        <input type="hidden" name="email" value="{$customer.email}">
        <button type="submit" name="submitNewsletter" value="1" class="newsletter__submit btn btn-primary btn-lg">
          {l s='Subscribe the account address' d='Shop.Theme.Actions'}
        </button>
      {else}
        <div class="newsletter__row">
          <label class="visually-hidden" for="newsletter-email-{$hookName}">{l s='Your email address' d='Shop.Theme.Global'}</label>
          <input class="newsletter__input form-control" id="newsletter-email-{$hookName}" type="email" name="email" value="{$value}"
            placeholder="{l s='Your email address' d='Shop.Theme.Global'}" autocomplete="email" required>
          <button type="submit" name="submitNewsletter" value="1" class="newsletter__submit btn btn-primary btn-lg">
            {l s='Subscribe' d='Shop.Theme.Actions'}
          </button>
        </div>
      {/if}

      {if !($customer.is_logged && $customer.newsletter)}
        {capture name="gdpr"}{hook h='displayGDPRConsent' id_module=$id_module}{/capture}
        {if $smarty.capture.gdpr|trim}
          <div class="newsletter__consent">{$smarty.capture.gdpr nofilter}</div>
        {/if}
      {/if}

      {* The rules page is chosen in m4p_core (Newsletter section); without it the module's conditions text shows. *}
      {$rulesCms = Configuration::get('M4P_CORE_NEWSLETTER_RULES_CMS')|intval}
      {if $rulesCms}
        <a class="newsletter__rules" href="{$link->getCMSLink($rulesCms)}">{l s='Sending and unsubscribing' d='Shop.Theme.Global'}</a>
      {elseif $conditions}
        <p class="newsletter__rules">{$conditions}</p>
      {/if}

      {hook h='displayNewsletterRegistration'}

      <input type="hidden" name="blockHookName" value="{$hookName}">
      <input type="hidden" name="action" value="0">
    </form>
  </div>
</section>
{/if}
