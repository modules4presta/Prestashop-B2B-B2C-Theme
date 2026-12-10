# One-page checkout (`ps_onepagecheckout`)

The theme supports both generations of the module.

| Module | PrestaShop | Where the checkout markup comes from |
|---|---|---|
| 1.0.x | 9.1 | the theme's own `templates/checkout/**` (`steps/one-page-checkout.tpl`, classes `opc-step`, `opc-option`, `opc-ordsum`) |
| 0.6.x | 9.2 | the module's `views/templates/front/checkout/**`; `displayOverrideTemplate` swaps `checkout/checkout` for the module's `checkout.tpl` |

## Module 0.6 (PrestaShop 9.2)

- `modules/ps_onepagecheckout/views/templates/front/checkout/checkout.tpl` extends the theme's `checkout/checkout.tpl`,
  so the checkout header and footer stay, and places the module's steps (`.m4p-opc__main`) beside the theme's order
  summary (`.m4p-opc__aside`, `checkout/_partials/cart-summary.tpl`). The module refreshes the summary through
  `prestashop.selectors.checkout.summarySelector`, so the summary keeps the theme's markup.
- `modules/ps_onepagecheckout/views/templates/front/checkout/_partials/one-page-checkout/address-list.tpl` draws the
  saved addresses as tiles with edit and delete buttons from the icon sprite. The module script keys on
  `.opc-address-item`, `.js-opc-address-radio`, `.form-check-label`, `.opc-address-card__actions`, `.js-delete-address`
  and the `data-*` attributes of the edit button – they stay.
- The rest of the module's markup is styled in `assets/css/custom/layout/checkout.css` (block "ps_onepagecheckout 0.6+"),
  every rule under `body#checkout .m4p-opc`, so the 1.0 checkout is untouched.
- The module's templates translate in `Modules.Onepagecheckout.Shop`, while its own catalogue ships
  `Modules.Psonepagecheckout.Shop`; the theme carries the Polish texts in
  `translations/pl-PL/ModulesOnepagecheckoutShop.pl-PL.xlf`.
- Bootstrap's `.mt-3` on the terms form is a layered `!important` and cannot be overridden; the footer of the card
  gives up that much of its top padding instead.
