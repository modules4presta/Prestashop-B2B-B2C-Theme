{*
* 2007-2015 PrestaShop
*
* NOTICE OF LICENSE
*
* This source file is subject to the Academic Free License (AFL 3.0)
* that is bundled with this package in the file LICENSE.txt.
* It is also available through the world-wide-web at this URL:
* http://opensource.org/licenses/afl-3.0.php
* If you did not receive a copy of the license and are unable to
* obtain it through the world-wide-web, please send an email
* to license@prestashop.com so we can send you a copy immediately.
*
* DISCLAIMER
*
* Do not edit or add to this file if you wish to upgrade PrestaShop to newer
* versions in the future. If you wish to customize PrestaShop for your
* needs please refer to http://www.prestashop.com for more information.
*
* @author    PrestaShop SA <contact@prestashop.com>
* @copyright 2007-2015 PrestaShop SA
* @license   http://opensource.org/licenses/afl-3.0.php  Academic Free License (AFL 3.0)
* International Registered Trademark & Property of PrestaShop SA
*}

{* Out of stock: a signed-in customer subscribes with the account e-mail in one click; a visitor types an e-mail and
   accepts the privacy policy (psgdpr). The data-ps-* hooks drive src/js/modules/ps_emailalerts.ts. *}
<div class="ps-emailalerts ps-emailalerts--product"
  data-ps-ref="emailalerts"
  data-ps-component="gdpr"
  data-url="{url entity='module' name='ps_emailalerts' controller='actions' params=['process' => 'add']}">
  {if empty($has_notification)}
    <div class="ps-emailalerts__content" data-ps-ref="emailalerts-content">
      {if isset($email) AND $email}
        <label class="ps-emailalerts__label" for="emailalerts-email-{$product.id_product|intval}">{l s='E-mail for the notice' d='Shop.Theme.Catalog'}</label>
        <input class="form-control"
          id="emailalerts-email-{$product.id_product|intval}"
          type="email"
          name="email"
          data-ps-ref="emailalerts-email"
          autocomplete="email"
        >
      {elseif !empty($customer.email)}
        <p class="ps-emailalerts__text">{l s='When the product is back, we will send an e-mail to %email%.' sprintf=['%email%' => $customer.email] d='Shop.Theme.Catalog'}</p>
      {/if}

      {if !empty($id_module)}
        {capture name='gdprContent'}{hook h='displayGDPRConsent' id_module=$id_module}{/capture}
        {if $smarty.capture.gdprContent}
          <div class="ps-emailalerts__consent">{$smarty.capture.gdprContent nofilter}</div>
        {/if}
      {/if}

      {capture name='subscribeData'}{strip}{ldelim}
        "id_product": "{$product.id_product|intval}",
        "id_product_attribute": "{$product.id_product_attribute|intval}"
      {rdelim}{/strip}{/capture}

      <button data-ps-action="emailalerts-subscribe"
        data-ps-ref="gdpr-submit"
        data-ps-data="{$smarty.capture.subscribeData}"
        class="btn btn-primary ps-emailalerts__submit"
        type="button"
        rel="nofollow"
      >
        {include file='_partials/icon.tpl' icon='mail' icon_size=18}
        {l s='Notify me when available' d='Shop.Theme.Catalog'}
      </button>
    </div>

    <div class="d-none" data-ps-target="emailalerts-alerts" aria-live="assertive"></div>
  {else}
    <div class="m4p-msg m4p-msg--success" role="status">
      {include file='_partials/message-icon.tpl' type='success'}
      <p class="m4p-msg__body">{l s='You will be notified when this product is available.' d='Modules.Emailalerts.Shop'}</p>
    </div>
  {/if}
</div>
