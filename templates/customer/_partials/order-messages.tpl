{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *
 * Messages about the order (layout/account.css): the thread kept by the core and a new message, which the core's
 * order page saves and sends to the shop (submitMessage).
 *}
<section class="m4p-dash__panel m4p-od-msg" aria-labelledby="m4p-od-msg-title">
  <h2 class="m4p-dash__title" id="m4p-od-msg-title">{l s='Message about the order' d='Shop.Theme.Customeraccount'}</h2>

  {block name='order_messages_table'}
    {if $order.messages}
      <ul class="m4p-od-msg__thread">
        {foreach from=$order.messages item=message}
          <li class="m4p-od-msg__item">
            <span class="m4p-od-msg__meta">{$message.name} – {$message.message_date|date_format:'%d.%m.%Y, %H:%M'}</span>
            <span class="m4p-od-msg__text">{$message.message nofilter}</span>
          </li>
        {/foreach}
      </ul>
    {/if}
  {/block}

  {block name='order_message_form'}
    <form class="m4p-od-msg__form" action="{$urls.pages.order_detail}" method="post" data-ps-action="form-validation">
      <label class="visually-hidden" for="message_text">{l s='Write a message' d='Shop.Theme.Customeraccount'}</label>
      <textarea rows="3" name="msgText" id="message_text" class="form-control" required
        placeholder="{l s='For example: please deliver before 7:00' d='Shop.Theme.Customeraccount'}"></textarea>
      <input type="hidden" name="id_order" value="{$order.details.id}">
      <input type="hidden" name="id_product" value="0">
      <button type="submit" name="submitMessage" class="btn btn-outline-primary btn-sm" data-ps-action="form-validation-submit">
        {l s='Send' d='Shop.Theme.Customeraccount'}
      </button>
    </form>
  {/block}
</section>
