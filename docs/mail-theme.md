# Mail theme `m4p`

Transactional e-mails of the theme: a light page, the logo in a white header row with the account link, the content in a white card and the footer outside it. Paths are relative to the shop root (`prestashop/` in the commands below).

## Where things live

| What | Path |
|---|---|
| Twig sources | `themes/m4p_theme/mails/_theme/m4p/` – `components/layout.html.twig` (shell), `styles.html.twig` (all CSS), `header`, `footer`, `order_layout`, `ui.html.twig` (macros), `core/<template>.html.twig` |
| Generated core mails | `themes/m4p_theme/mails/<iso>/<template>.{html,txt}` |
| Generated module mails | `themes/m4p_theme/modules/<module>/mails/<iso>/` |
| Partials | `themes/m4p_theme/mails/en/` – `order_conf_product_list`, `order_conf_cart_rules` (core), `m4p_footer_contact`, `m4p_logo_light`, `m4p_order_tax`, `m4p_tracking`, `m4p_icon` (m4p_core) |
| Icons | `themes/m4p_theme/mails/_theme/m4p/assets/` – PNG 2x from the theme icon set (Lucide): `check-white` (timeline), `circle-check`, `info`, `triangle-alert`, `circle-alert` (messages) |
| Data | `modules/m4p_core/classes/M4pCoreMail.php` (m4p_core 1.31.1) |

The theme is registered by m4p_core on `actionListMailThemes`: every folder in `<active theme>/mails/_theme/` becomes a mail theme, and the folder is added to the `@MailThemes` Twig namespace (through the public `prestashop.twig.modules.loader`), so the sources keep their `@MailThemes/m4p/…` paths. `themes/.htaccess` does not serve `.twig` files. Without m4p_core the theme is not listed and cannot be generated; generated files keep working.

`Mail::getTemplateBasePath()` reads `themes/<shop theme>/mails/` first, so a generated file there wins; a template without one falls back to the core `mails/<iso>/` (theme `modern`). Core `mails/pl` and `mails/en` stay untouched.

`MailPartialTemplateRenderer` looks for partials in `themes/<theme>/mails/<iso>/`, then `mails/<iso>/`, then `themes/<theme>/mails/en/`. Core `mails/pl/` has no partials, so the copy in `mails/en/` serves Polish too. Partials are rendered by Smarty at send time, without the CSS inliner: their styles stay inline, dark-mode and phone rules reach them through class names.

Layouts: `layout` (customer mails), `order_layout` (order mails, footer sentence about the order), `admin_layout` (mails to the shop: no "Your account" link, footer with the name only). A template sets `footer_group` for its footer sentence and `header_link = false` when its button already leads to the account.

Footer sentence by `footer_group` (admin mails have none):

| Group | Templates | Sentence (PL / EN) |
|---|---|---|
| `account` | account, password_query, password, guest_to_customer, backoffice_order, m4p_customerverify customer mails, m4p_customermanager m4p_manager_reply | Wysłano na adres …, przypisany do konta w sklepie. / Sent to …, the address of the shop account. |
| `order` | every mail on `order_layout` (order_conf, order status mails, bankwire, cashondelivery, cheque, voucher, download_product, order_merchant_comment, order_return_state, ps_emailalerts order_changed) | Wysłano na adres …, podany przy zamówieniu. / Sent to …, the address given with the order. |
| `newsletter` | core newsletter, ps_emailsubscription newsletter_conf, newsletter_verif, newsletter_voucher | Wysłano na adres …, zapisany do newslettera. / Sent to …, the address subscribed to the newsletter. |
| `contact` | contact_form | Wysłano na adres …, podany w formularzu kontaktowym. / Sent to …, the address given in the contact form. |
| `alert` | ps_emailalerts customer_qty |
| `general` | reply_msg (threads come from the contact form, order messages and the back office), voucher_new (no sender in 9.1.3), m4p_lostcart default (guest customers are included), m4p_advancedpopup popup_file (a signed-in customer gets the account address) | Wysłano na adres …. / Sent to …. (no sentence without m4p_core) | Wysłano na adres …, podany przy powiadomieniu o dostępności. / Sent to …, the address given for the availability alert. |

The address `{recipient_email}` comes from m4p_core on `actionEmailSendBefore` (the only hook that sees the recipient; the first of several), escaped and in a span that keeps the text colour. Without it the general sentence ("Otrzymujesz tę wiadomość, ponieważ …") shows instead. Admin mails have no group and no sentence.

Macros in `ui.html.twig`: `title_block` (optional status label: `ok`, `info`, `warn`, `err`, `neutral`), `buttons` (first primary, next secondary, optional text link), `message` (tone `ok`, `info`, `warn`, `err`, icon from the slot of the tone), `timeline` / `order_timeline` (placed, paid, shipped, delivered; the step the order has reached is current – accent and bold – or done, earlier steps done, later ones grey; a step not reached is never current), `key_values`, `order_lines`, `totals`, `address_pair`, `bank_card`, `code_block`, `divider`, `quote` (labelled text panel), `raw` (HTML body the mail gets), `items_table` (rows a module builds; their own row colours are reset in `styles.html.twig`). A new template only composes them.

## Data from m4p_core

`actionGetExtraMailTemplateVars`, every mail: `{shop_email}`, `{shop_phone}` (sales e-mail and phone, else the shop ones), `{shop_contact_url}`, `{shop_address_line}` (company address of m4p_core, else the shop address), `{shop_logo_light}` (light logo of the recipient's language).

Slots: the HTML template holds `<!--{m4p_name}-->`; m4p_core replaces the token with `-->markup<!--`, the markup rendered from the theme partial `m4p_<name>.tpl`. Without m4p_core, or with empty data, the slot stays a hidden comment.

| Slot | Partial | Content |
|---|---|---|
| `m4p_logo_light` | `m4p_logo_light.tpl` | light logo, shown in dark mode instead of `{shop_logo}`; without it the dark logo sits on a light plate |
| `m4p_footer_contact` (+ `_txt`) | `m4p_footer_contact.{tpl,txt}` | address line; e-mail, phone, contact page (empty ones left out) |
| `m4p_recipient_on`, `m4p_recipient_on_end`, `m4p_recipient_off`, `m4p_recipient_off_end` (actionEmailSendBefore) | – | show the footer sentence naming `{recipient_email}` and hide the general one |
| `m4p_footer_name`, `m4p_footer_name_end` | – | company name of the language (m4p_core company data) in place of `{shop_name}` in the footer; the first slot hides `{shop_name}` in a span the second one closes |
| `m4p_bankwire_note` (`bankwire`) | `m4p_bankwire_note.tpl` | `{bankwire_address}` as the note under the transfer card, only when it is not empty |
| `m4p_icon_check`, `m4p_icon_ok`, `m4p_icon_info`, `m4p_icon_warn`, `m4p_icon_err` | `m4p_icon.tpl` | icons of the timeline and the messages, absolute URLs of `assets/`; without them the tile or the message has no icon |
| `m4p_tracking` (+ `_txt`), `shipped` and `in_transit` | `m4p_tracking.{tpl,txt}` | carrier, tracking number and destination as a label – value list, tracking link when the carrier URL makes one. Destination: "Delivery address" (company, name, street, postcode and city, country; no phone) or, for a carrier with the warehouse icon in m4p_core, "Pickup point" with the pickup point address of m4p_core (else the company address; the footer of that mail then leaves the company address out) |
| `m4p_rows` (+ `_txt`), `m4p_panel` (+ `_txt`), `m4p_total_optional` (+ `_txt`) – `contact`, `contact_form`, `new_order`, `m4p_manager_message` | `m4p_tracking.tpl`, `m4p_panel.tpl`, `m4p_order_tax.tpl` | the label – value rows, the message panel and the gift wrapping row of these mails, each left out when its value is empty (an amount: zero); the rows per template are in `M4pCoreMail::OPTIONAL_*` |
| `m4p_tax_added` / `m4p_tax_included` (+ `_txt`), `order_conf` only | `m4p_order_tax.{tpl,txt}` | prices without tax: "VAT" row before the total; prices with tax: "incl. VAT" under the total. Mode: `Product::getTaxCalculationMethod()` of the order's customer, as `PaymentModule` used it |

`actionPaymentModuleProductVarTplAfter`: `image_url` of each order line (`cart_default`, 125 px, shown at 56 px). Without it the line has no image.

The text part has no comments, so without m4p_core its `{m4p_…_txt}` tokens stay visible there.

## Regenerating

The generator inlines every non-`@media` rule from `styles.html.twig` (only for themes other than `modern`); `@media` rules (phone, dark) stay in `<head>` with `!important`. m4p_core 1.31.1 must be installed in the database the console uses.

Run in a throwaway container on the checkout (`prestashop/.env` must exist, an empty file is enough). The console only reads the database.

```bash
W=$PWD/prestashop
for iso in pl en; do
  docker run --rm --network prestashop_local -v $W:/var/www/html -w /var/www/html prestashop/prestashop:9.1.3 \
    sh -c "mkdir -p var/cache/mailgen && php -d memory_limit=1G bin/console prestashop:mail:generate m4p $iso var/cache/mailgen var/cache/mailgen --overwrite=1; chown -R 1000:1000 var"
done
for iso in pl en; do cp prestashop/var/cache/mailgen/$iso/* prestashop/themes/m4p_theme/mails/$iso/; done
for m in $(ls prestashop/var/cache/mailgen | grep -v '^pl$\|^en$'); do for iso in pl en; do
  mkdir -p prestashop/themes/m4p_theme/modules/$m/mails/$iso && cp prestashop/var/cache/mailgen/$m/mails/$iso/* prestashop/themes/m4p_theme/modules/$m/mails/$iso/
done; done
grep -l localhost prestashop/themes/m4p_theme/mails/*/*   # expected: nothing
```

Arguments: `<theme> <iso> <coreOutputFolder> <modulesOutputFolder>`; core files land in `<core>/<iso>/`, module files in `<modules>/<module>/mails/<iso>/`. The generator writes every template the theme has, so output goes to a temp folder and only finished templates are copied.

Translations: text comes from `|trans({}, '<domain>', locale)`. The console generator loads the core catalogues (`translations/<locale>/`) and `ps_translation` (theme NULL); theme catalogues are not read. New ids therefore get their Polish from `ps_translation` (domain `EmailsBody`, theme NULL), added before generating; the full date without seconds comes from the date format of the language (PL `d.m.Y, H:i`, EN `j M Y, H:i`). Ids used: `Emails.Body`, `Shop.Theme.Checkout`, `Shop.Theme.Customeraccount`, `Shop.Navigation`, `Shop.Pdf`; new in `Emails.Body`: "Thank you for your order.", "You are receiving this message because an order was placed with this e-mail address.", "incl. VAT", "VAT" (same in Polish).

## Installing

The generated e-mails ship with the theme and need m4p_core 1.31.1 or newer for the shop data, tracking, tax row and footer sentence: `php bin/console prestashop:module upgrade m4p_core` registers its mail hooks (`actionListMailThemes`, `actionGetExtraMailTemplateVars`, `actionPaymentModuleProductVarTplAfter`, `actionEmailSendBefore`).

## Done

| Template | Shows |
|---|---|
| `order_conf` | title, thank-you line, order button, guest tracking, order data, lines with images, totals with the tax row, addresses |
| `bankwire` | label "Awaiting bank transfer" (warning), title, line that the order ships after the transfer, order button, guest tracking, transfer card: recipient `{bankwire_owner}`, account `{bankwire_details}`, title `{order_name}`, amount `{total_paid}`, note `{bankwire_address}` (left out when empty) |
| `cashondelivery` | label "Cash on delivery", title, line that the order is payable on delivery, order button, guest tracking, amount to pay on delivery `{total_paid}` |
| `payment` | label "Paid" (success; the template also serves "Remote payment accepted"), title, line that the order is paid, order button, guest tracking, timeline: paid current |
| `preparation` | label "In preparation" (info), title, line, order button, guest tracking, timeline: paid done, shipped grey |
| `shipped` | label "Shipped" (info), title, line, order button, guest tracking, timeline: shipped current, delivered grey, carrier and tracking number (m4p_core) |
| `in_transit` | title, line that the order has a tracking number, order button, guest tracking, carrier and tracking number; no label and no timeline – it is sent when a tracking number is set, not on a status |
| `order_canceled` | label "Cancelled" (danger), title, line, order button, guest tracking, danger message "The order will not be shipped." |
| `payment_error` | label "Payment error" (danger), title, line that the order is not paid, order button, guest tracking |
| `refund` | title "Refund", line with the status, order button, guest tracking; no label – the title is the status name |
| `outofstock` | title "Order on backorder", line that the order waits for the products, order button, guest tracking; no label – the template serves the paid and the unpaid backorder states |
| `order_changed` | title, line with `{order_name}`, order button, guest tracking |
| `credit_slip` | title, line with `{order_name}`, button to the credit slips (`{order_slip_url}`) |
| `backoffice_order` | title, line that a cart was prepared, button to the checkout (`{order_link}`), own reason sentence |
| `account` | title, sign-in line, e-mail, button to the account |
| `password_query` | title, line about the request, button "Set a new password" (`{url}`), info message for an unexpected request |
| `password` | title, e-mail of the account |
| `guest_to_customer` | title, sign-in line, e-mail, button "Set a password" (`{url}`) |
| `employee_password` | back office account: first name, last name, e-mail (admin layout; core 9.1.3 does not send it, kept for completeness) |
| `m4p_customerverify/new_account_verify` | to the shop: label "Awaiting approval", name, e-mail, company, tax number, customer ID, where to approve |
| `m4p_customerverify/account_activated`, `account_approved`, `account_rejected`, `price_list_updated` | title, one line stating the decision, button "Sign in" (`{login_url}`) |
| `contact` | to the shop: e-mail, order, attached file, the message; empty rows and an empty message stay out (m4p_core) |
| `contact_form` | to the customer: title, line that the shop received the message, order, product, attached file (empty rows stay out, m4p_core), own reason sentence |
| `reply_msg` | the reply of customer service, button "Reply" (`{link}`) |
| `forward_msg` | to an employee: who forwarded, comment, discussion history |
| `order_customer_comment` | to the shop: order, customer, e-mail, the message |
| `order_merchant_comment` | to the customer: title, order number, the message, order button, guest tracking |
| `order_return_state` | title, return number with its new status, order button |
| `m4p_customermanager/m4p_manager_message` | to the manager: customer, company, e-mail (empty rows stay out, m4p_core), the message, `{admin_hint}` with the note that a reply goes to the customer (the module sets Reply-To) |
| `m4p_customermanager/m4p_manager_reply` | title, who replied, the message, button to the conversation (`{chat_url}`) |
| `m4p_contactwidget/contact_request` | to the shop: channel, contact, page, date, IP address |
| `voucher` | title, order line, code block with the value and where to enter it |
| `voucher_new` | title, code block |
| `newsletter` | the newsletter body `{message}` only |
| `download_product` | title, order line, the download links `{virtualProducts}`, order button, guest tracking |
| `productoutofstock` (core and `ps_emailalerts`) | to the shop: title "{product} – stock running low", remaining stock, alert threshold, where stock is managed (Catalog > Stock) |
| `cheque` | label "Awaiting check payment", title, line that the order ships after the check, check card: payable to, address, order number, amount |
| `ps_emailsubscription/newsletter_conf`, `newsletter_verif`, `newsletter_voucher` | title, one line, confirm button (`{verif_url}`) or discount code (`{discount}`), own reason sentence |
| `ps_emailalerts/customer_qty` | title, product name, button to the product (`{product_link}`), own reason sentence |
| `m4p_lostcart/default` | title, the message of the rule `{html}` (its list, code and link come from the module's rule text) |
| `m4p_advancedpopup/popup_file` | title `{file_title}`, line that the file is attached, the body set in the popup `{mail_body}` |
| `ps_emailalerts/new_order` | to the shop: title, order number and date, customer, e-mail, payment, carrier (empty rows stay out), the module's item rows (reference and unit price hidden on phones), totals with "incl. VAT" under the total (gift wrapping only when not zero), addresses, customer message (only when there is one) |
| `ps_emailalerts/order_changed` | same as the core `order_changed`; the module sends the core template (`_PS_MAIL_DIR_`), so this copy is used only if that changes |
| `ps_emailalerts/productcoverage` | to the shop: label "Low stock", current and minimum stock coverage |
| `ps_emailalerts/return_slip` | to the shop: order, order date, customer, e-mail, the module's item rows, addresses, customer message |
| `import`, `log_alert`, `test` | to the shop: title and one line |

Not covered: the `ets_blog` mails.

Body text is impersonal (no "your"); back office paths use the panel's menu names (PL "Katalog > Magazyn", "Zaawansowane > Logi"; EN "Catalog > Stock", "Advanced Parameters > Logs").

Labels are the shop's order status names (`ps_order_state_lang`), left out where the title already is the status name; every sentence states only what the status means.

Every mail: header with the logo and "Your account", footer as in `order_conf`. The text part leaves out the timeline.

## Data gaps

| Mockup element | Reason |
|---|---|
| Status label in `order_conf` | no order state in the mail variables |
| Delivery day, account manager card | no data in any mail |
| "Pay by transfer" button, proforma link | no URL variables |
| Order summary (date, payment, carrier) in the status mails | the status mails get only `{order_name}`, `{total_paid}` and tracking data; in `bankwire` the order number and amount are already in the transfer card |
| Timeline in `outofstock` | the template serves the paid and the unpaid state alike, so a warning message replaces it |
| Timeline in `bankwire`, `cashondelivery` | not in the brief; the label carries the state |
| Bank address row | `{bankwire_address}` is shown as the note under the card (the demo shop keeps its "demo account" note there) |
| VAT rate per line, "net" labels on lines | no tax rate per line; the tax row of the totals follows the price display instead |
| Footer links "Konto", "Zamówienia" | already in the header link and the button |
| `cashondelivery` | there is no core source; the order state "Cash on delivery" has e-mail sending off, so the mail is sent only after it is switched on in Orders > Statuses |
| `outofstock`, `refund`, `order_canceled` icons in dark mode | PNG in the light-mode colour of the tone |
