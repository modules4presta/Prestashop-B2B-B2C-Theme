{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *}
{* Field errors of the module are shown under their fields; the rest stays in the message above the form. *}
{capture assign='cfInvalidEmail'}{l s='Invalid email address.' d='Shop.Notifications.Error'}{/capture}
{capture assign='cfEmptyMessage'}{l s='The message cannot be blank.' d='Shop.Notifications.Error'}{/capture}
{capture assign='cfInvalidMessage'}{l s='Invalid message' d='Shop.Notifications.Error'}{/capture}
{$cfError = $notifications && $notifications.nw_error}
{$cfMessages = []}
{if $notifications}{$cfMessages = $notifications.messages}{/if}
{$cfEmailError = $cfError && in_array($cfInvalidEmail, $cfMessages)}
{$cfMessageError = $cfError && (in_array($cfEmptyMessage, $cfMessages) || in_array($cfInvalidMessage, $cfMessages))}
{$cfOtherErrors = []}
{if $cfError}{$cfOtherErrors = array_diff($cfMessages, [$cfInvalidEmail, $cfEmptyMessage, $cfInvalidMessage])}{/if}
{$cfLogged = $customer.is_logged && $contact.email}
<section class="contact-form m4p-cf">
  {if $notifications && !$notifications.nw_error}
    <div class="m4p-cf__sent" data-cta-lead="contact_page" data-cta-kind="link">
      <div class="m4p-msg m4p-msg--success" role="status" tabindex="-1">
        {include file='_partials/message-icon.tpl' type='success'}
        <div class="m4p-msg__body">
          <p class="m4p-msg__title">{l s='Message sent' d='Shop.Theme.Global'}</p>
          {if $contact.email}
            <p class="m4p-msg__text">{l s='We will reply to %email%.' sprintf=['%email%' => $contact.email|htmlspecialchars] d='Shop.Theme.Global'}</p>
          {/if}
        </div>
      </div>
      <div class="m4p-cf__sent-actions">
        <a class="btn btn-primary" href="{$urls.pages.index}">{l s='Back to shopping' d='Shop.Theme.Global'}</a>
        <a class="btn btn-outline-primary" href="{$urls.pages.contact}#m4p-ct-form">{l s='Write another message' d='Shop.Theme.Global'}</a>
      </div>
    </div>
  {else}
    <form class="form-validation m4p-cf__form" action="{$urls.pages.contact}" method="post" {if $contact.allow_file_upload}enctype="multipart/form-data"{/if} data-ps-action="form-validation">
      {if $cfError}
        <div class="m4p-msg m4p-msg--danger" role="alert">
          {include file='_partials/message-icon.tpl' type='danger'}
          <div class="m4p-msg__body">
            <p class="m4p-msg__title">{l s='The message was not sent' d='Shop.Theme.Global'}</p>
            {if $cfOtherErrors}
              {foreach $cfOtherErrors as $cfOther}<p class="m4p-msg__text">{$cfOther}</p>{/foreach}
            {else}
              <p class="m4p-msg__text">{l s='Correct the marked fields and send it again.' d='Shop.Theme.Global'}</p>
            {/if}
          </div>
        </div>
      {/if}

      {if $contact.contacts|count == 1}
        {foreach $contact.contacts as $contact_elt}<input type="hidden" name="id_contact" value="{$contact_elt.id_contact}">{/foreach}
      {else}
        <div class="mb-3">
          <label class="form-label" for="contact-us-subject-select">{l s='Subject' d='Shop.Forms.Labels'}</label>
          <select id="contact-us-subject-select" name="id_contact" class="form-select">
            {foreach from=$contact.contacts item=contact_elt}
              <option value="{$contact_elt.id_contact}">{$contact_elt.name}</option>
            {/foreach}
          </select>
        </div>
      {/if}

      <div class="mb-3">
        <label class="form-label" for="contact-us-email-input">{l s='E-mail for the reply' d='Shop.Theme.Global'}</label>
        <input id="contact-us-email-input" class="form-control{if $cfEmailError} is-invalid{/if}" name="from" type="email" value="{$contact.email}"
          placeholder="{l s='e.g. name@company.com' d='Shop.Theme.Global'}" autocomplete="email" required
          {if $cfLogged}readonly aria-describedby="contact-us-email-note"{/if}
          {if $cfEmailError}aria-invalid="true" aria-describedby="contact-us-email-error"{/if}>
        {if $cfLogged}
          <p class="form-text" id="contact-us-email-note">{l s='Your account: the reply will come to the account address.' d='Shop.Theme.Global'}</p>
        {/if}
        {if $cfEmailError}
          <p class="m4p-field-error" id="contact-us-email-error">
            {if $contact.email|trim == ''}
              {l s='Enter your e-mail' d='Shop.Theme.Customeraccount'}
            {else}
              {l s='Enter the full e-mail address, e.g. name@company.com' d='Shop.Theme.Customeraccount'}
            {/if}
          </p>
        {/if}
      </div>

      {if $contact.orders}
        <div class="mb-3">
          <label class="form-label" for="contact-us-id-order-select">{l s='Related order' d='Shop.Theme.Global'} <span class="m4p-cf__optional">{l s='(optional)' d='Shop.Theme.Global'}</span></label>
          <select id="contact-us-id-order-select" name="id_order" class="form-select">
            <option value="">{l s='No order' d='Shop.Theme.Global'}</option>
            {foreach from=$contact.orders item=order}
              <option value="{$order.id_order}">{$order.reference}{if !empty($order.date_add)} – {$order.date_add|m4p_date}{/if}</option>
            {/foreach}
          </select>
        </div>
      {/if}

      <div class="mb-3">
        <label class="form-label" for="contact-us-message-textarea">{l s='Message' d='Shop.Forms.Labels'}</label>
        <textarea id="contact-us-message-textarea" class="form-control{if $cfMessageError} is-invalid{/if}" name="message" rows="6" required
          placeholder="{l s='What is the question about? For a complaint give the product and the quantity.' d='Shop.Theme.Global'}"
          {if $cfMessageError}aria-invalid="true" aria-describedby="contact-us-message-error"{/if}>{if $contact.message}{$contact.message}{/if}</textarea>
        {if $cfMessageError}
          <p class="m4p-field-error" id="contact-us-message-error">{l s='Write a message' d='Shop.Theme.Global'}</p>
        {/if}
      </div>

      {if $contact.allow_file_upload}
        <div class="mb-3">
          <span class="form-label" id="contact-us-attachment-label">{l s='Attachment' d='Shop.Forms.Labels'} <span class="m4p-cf__optional">{l s='(optional)' d='Shop.Theme.Global'}</span></span>
          <label class="m4p-cf__drop" for="contact-us-attachment-input">
            <input id="contact-us-attachment-input" class="m4p-cf__file" type="file" name="fileUpload" aria-labelledby="contact-us-attachment-label" data-m4p-cf-file>
            {include file='_partials/icon.tpl' icon='file-text' icon_size=22}
            <span>
              <b data-m4p-cf-file-name data-empty="{l s='Add a file' d='Shop.Theme.Global'}">{l s='Add a file' d='Shop.Theme.Global'}</b>
              <small>{l s='a photo of the goods, an invoice or a document' d='Shop.Theme.Global'}</small>
            </span>
          </label>
        </div>
      {/if}

      {if isset($id_module)}
        <div class="mb-3 m4p-cf__consent">
          {hook h='displayGDPRConsent' id_module=$id_module}
        </div>
      {/if}

      <input type="hidden" name="url" value="">
      <input type="hidden" name="token" value="{$token}">
      <button class="btn btn-primary m4p-cf__submit" type="submit" name="submitMessage" data-ps-action="form-validation-submit">
        {l s='Send message' d='Shop.Theme.Actions'}
      </button>
      {hook h='displayContactCaptcha'}
    </form>
  {/if}
</section>
