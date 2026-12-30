# Changelog

All notable changes to this theme are documented in this file. The format follows
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and the theme uses [Semantic Versioning](https://semver.org/).

## [1.4.3] - 2026-12-30

### Security

- Texts typed by visitors, customers and employees are always printed as plain text: the search phrase in the
  results heading, the order history search, e-mail addresses in the password, contact and stock alert messages,
  names and amounts in the cart, the header delivery notes and account details, product features, blog note and
  FAQ blocks, the featured tile and the account manager notes and messages. Update recommended for every shop.

## [1.4.2] - 2026-12-11

### Added

- Currency switch in the strip above the header, beside the language switch on desktop and phones, shown when the
  shop has more than one active currency.

### Changed

- The language and currency switches sit at the right end of the strip; the dividing line before them shows only
  when the sales phone stands before them.
- The reCAPTCHA note (m4p_recaptcha) is small and centred under the login, registration and contact forms, and sits
  in the footer of the review window under the moderation note.
- m4p_homebrands 2.0.1: with few producers the logo strip loops without an empty stretch.

## [1.4.1] - 2026-12-11

### Changed

- Using the theme switches off PrestaShop's detection of the visitor's country from the browser language, so a
  visitor sees the prices and taxes of the shop country until they give an address. It can be switched back on in
  **M4P › Shared settings › Sales model** (m4p_core 1.33.0).
- README, Updating: a backup first, where the module zips are, file owner, the page layouts to set again and the
  settings an update does not apply.

### Fixed

- Step-by-step checkout: only the current step shows its form, and the tick and "edit" show on finished steps only.
- PrestaShop 9.2: the price filter of the listing and search pages shows for customers who see prices, and the
  category filter is left out on category pages, as on 9.1.
- Adding a blog author in the back office saves the role and the bio (m4p_blog 1.5.1).
- Step-by-step checkout: the address, recycled packaging, gift and terms checkboxes look like the theme's other checkboxes, without a second tick, and the address step's "Continue" button sits on the right as in the other steps.

## [1.4.0] - 2026-12-10

### Added

- A fresh store starts with content in Polish and English: two slides, the home intro, four order steps, a banner
  with two tiles, the section about the store, two blog posts, the newsletter photo, the sales desk hours and Polish
  names in the footer. The modules add it on install only and leave a store that already has content alone:
  m4p_core 1.32.0, m4p_heroslider 1.3.0, m4p_homeintro 1.3.0, m4p_homefeatures 2.2.0, m4p_homebanner 2.2.0,
  m4p_homeabout 1.3.0, m4p_blog 1.5.0.

### Fixed

- The home page blog section without an intro gives the posts the full width instead of the narrow intro column.
- The home page banner fades into its picture over a long eased gradient, as in the slider, instead of ending in a visible edge.
- The last block of the listing sidebar (category tree or filter group) has no line under it; the card closes it.
- The step-by-step checkout (without ps_onepagecheckout) shows its steps as one card with lines between them, as the one-page checkout.
- Step-by-step checkout: the login form stays folded under "Sign in!" until opened, the "Forgot your password?" link sits under the password field and the sign-in button on its own row, as on the login page.
- Step-by-step checkout: the discount code field in the order summary spans the full width of the card.
- With the bar style of the menu the header is styled from the first paint, also on a first visit and after a hard reload.
- Typing in the header search no longer scrolls the page up to the top.
- On listing and search pages the sidebar card keeps the same gap above the footer as the pagination.
- With a window or a side panel open (e.g. the sign-in notice of reviews, the phone filters) the sticky header and the product's buy column stay in view.

### Changed

- **Use this theme** also disables `ps_mainmenu`, `ps_customtext` and `ps_banner`, whose place m4p_megamenu,
  m4p_homeabout and m4p_homebanner take, so a fresh store does not show two menus.
- The theme installs m4p_megamenu with the category row (`M4P_MEGAMENU_STYLE: row`), the look the header is built for.
- m4p_megamenu 2.5.0: the menu starts with the top-level categories of the store; the menu bar look lines up with
  the page content (or stands in the centre) and its categories reach the phone menu.
- README shortened; performance results and the module lists moved to `docs/performance.md` and `docs/modules.md`.

## [1.3.1] - 2026-12-10

### Added

- PrestaShop 9.2: the one-page checkout of `ps_onepagecheckout` 0.6 in the look of the theme – the checkout header
  and footer, the steps as numbered sections of one card, saved addresses as tiles with edit and delete buttons
  (icons of the theme set), delivery and payment as rows with the chosen one on a tint, the theme's order summary
  beside the form; the module's shop texts in Polish. Details in `docs/one-page-checkout.md`.
- Compatibility: PrestaShop 9.1 and 9.2.

### Changed

- Product page and quick view: a variant group of the select type opens as the theme's dropdown (`.m4p-select`) instead of
  the browser's list; the native select stays in the form and carries the value.

## [1.3.0] - 2026-12-09

### Added

- E-mails in the look of the theme: the mail theme `m4p` (sources in `mails/_theme/m4p/`) and the generated core and
  module e-mails in Polish and English – order confirmation and order status mails, payment, account, password,
  contact, newsletter, mails to the shop and the mails of the m4p modules, `ps_emailalerts` and
  `ps_emailsubscription`. Shop data, tracking, the tax row and the footer sentence with the recipient address come
  from m4p_core 1.31.1; details in `docs/mail-theme.md`.
- Modules in the release zip: m4p_core 1.31.1.

## [1.2.1] - 2026-12-09

### Changed

- Windows and side panels hold the page in place when they open: the room of the scrollbar stays reserved, so the
  content does not move sideways.
- Category row: the recommended product card stays in view while the category columns scroll.
- Modules in the release zip: m4p_megamenu 2.4.1.

## [1.2.0] - 2026-12-07

### Changed

- Listing: the number of products per page sits next to sorting at the top of the list (on phones at the end of the
  sort menu) and shows only when the list is longer than the smallest choice; the bottom keeps the range and the pages.
- Phones: in the compact header after scrolling down the search field folds up and a magnifier shows before the
  account icon; the magnifier unfolds the field with the cursor in it, and the next scroll down folds it again.
  The field slides under the icon row, so the page does not move while it folds. Switch in m4p_core ("Header").
- Header mini cart: the list of lines scrolls inside, up to the height of the window, and keeps the heading, total
  and buttons in view; the same in the bottom sheet on phones. Panels marked `data-scroll-panel` get fading edges
  from `custom.js`; the category menu panels use them with `m4p_megamenu` 2.4.0.
- Product page: the matching products sit as far from the product as the home page sections from each other, with
  the same space above the footer line (tokens `--section-gap` and `--page-end`).
- Modules in the release zip: m4p_core 1.30.0, m4p_megamenu 2.4.0, m4p_searchsuggest 1.0.1, m4p_dealofday 1.1.3,
  m4p_contactwidget 3.5.2.

### Fixed

- Search results: their own critical stylesheet, so the results heading stays in place while the page loads.
- Account: a long thread with the account manager scrolls inside and opens on the newest message; the account menu
  in the header ends above the bottom of a low window; the amount to transfer says "gross" next to net prices; the
  sales phone and e-mail are left out of the strip and the footer where the manager card gives the same ones.
- Phone menu drawer and the wishlist windows hold the page under them; the wishlist windows keep the keyboard focus
  inside, close with Esc and give the focus back.
- Blog author page: the author card heads the page, the name is the title.
- Home page: the hero slider starts right under the header at every width, without a strip of page background.
- Filters: the drawer button shows the count after filtering, a checked option stays in view in a folded group, an
  unfolded group scrolls inside and folds back with "Show less"; screen readers hear the count of each filter
  option as products in the shop language.
- Listing: pagination in one row on phones, the banner leaves no empty cells, a list view title is as tall as its
  lines, amounts and units keep to one line on the product card.
- Product rails show their arrows from 720 px; the cart value column says net or gross like the cart prices.
- Toasts stay within the window; the delivery strip wraps as text; the 404 search field takes the whole row on
  narrow phones.
- Phones: the logo stands further from the menu button (18 px).
- Phones: footer links, account and login text links, breadcrumbs, filter rows, the guest note close, the cart
  steppers and the drawer phone link are full tap targets.
- Cart: below 1280 px the summary sits under the product lines, so the name, price and quantity of a line keep
  their own space.
- Product page on phones: the tabs (also "Recently viewed") stay within the screen width.
- The first tap or click on a page is not lost while the page scripts load: a button, checkbox or form
  submission waits for them and then runs once. The password reminder form checks its field before sending.
- Category menu: the panel edges with more links behind them fade (panels taller than the window scroll inside
  with `m4p_megamenu` 2.4.0).

## [1.1.1] - 2026-12-04

### Fixed

- In a consumer shop (B2C) the checkout asks for the company and tax ID only for a company customer; a private
  customer places the order without them. A B2B shop and company customers keep both fields required.
- The header reads the quick order link only when its module provides it.
- Short dates follow a language date format with the year first (m4p_core 1.29.1, in the release zip).

### Changed

- "Updating" in the README: the modules are updated before the theme files are copied.

## [1.1.0] - 2026-12-04

### Added

- Language switch at the end of the strip above the header: globe, code of the current language and a list of the
  languages with their own names, codes and a check at the current one, each a link to the same page in that
  language. With one active language there is no switch. On phones a 44 px button at the end of the short strip line.
- One popover motion (`layout/popover.css`, token `--pop-shift`): fade and an 8 px travel both ways, a sheet from the
  bottom on phones, a short fade with reduced motion. It carries the account and cart popovers, the language list,
  the contact widget panel, the search suggestions and the megamenu panel (motion properties of m4p_megamenu 2.3.0).
- English source texts in every template, with the Polish wording in the pl-PL catalogues, so each language shows
  its own translation: product page sections, filters, new products and special offers, checkout messages, the "net"
  and "gross" labels.

### Changed

- Dates (next delivery, cart list name, order messages, contact form orders, API key use) follow the date format of
  the shop language through the `m4p_date` modifier of M4P Core.
- A page with critical CSS that does not open at the top (reload, back with a restored scroll, a link with an anchor)
  keeps the content under the header hidden until the full stylesheets apply, and applies them at once.
- The critical CSS files cover the first screen of a 2560 × 1440 desktop and the language switch.
- The release zip bundles m4p_core 1.29.0, m4p_megamenu 2.3.0, m4p_homefeatures 2.1.0, m4p_homebanner 2.1.0,
  m4p_blog 1.4.0, m4p_dealofday 1.1.2 and m4p_contactwidget 3.5.1. The theme needs m4p_core 1.29.0 or newer.

## [1.0.1] - 2026-11-30

### Changed

- Fonts: one variable file per family (Sora, Onest) with latin and latin-ext, two preloads instead of four.
- The visitor cart and the blog pages (post, list, author, category) inline their own critical CSS and load the full
  stylesheets after the first paint; a logged-in customer gets blocking stylesheets there.
- The deferred stylesheets are applied after the first frame with content (the first Largest Contentful Paint
  candidate).
- The category header photo comes with `srcset`, `sizes`, `width` and `height` (needs m4p_core 1.26.2).
- The release zip bundles m4p_core 1.26.2 and m4p_heroslider 1.2.2, whose slider script starts after the page load.

### Removed

- The static font files per weight; the variable files cover every weight.

## [1.0.0] - 2026-11-27

### Added

- PrestaShop 9.1 theme `m4p_theme` for B2B and B2C stores, based on Hummingbird and Bootstrap 5.3.3.
- B2B, B2C and mixed sales models read from M4P Core: net or gross prices, price for guests after signing in,
  company and private accounts.
- Front office for the whole store: header with mega menu and search suggestions, home page sections, category
  and search listings with filters, product page, cart, one-page checkout, customer account, wishlist, CMS pages,
  blog and error pages.
- Design tokens in `assets/css/custom/tokens.css` and one stylesheet per section, registered in `config/theme.yml`.
- Critical CSS inlined on the home, category and product pages; remaining stylesheets load after the first paint.
- SVG icon sprite based on Lucide (`docs/icons.md`), with no icon fonts.
- Template overrides for PrestaShop native modules and for the bundled M4P modules.
- English and Polish translations.
- Release package with the M4P modules listed in `.github/dependencies.txt` in `dependencies/modules/`.

### Changed

- The full stylesheets are applied after the first paint without animating the colours the critical CSS leaves out:
  transitions stay off until they are in place (`load-css.js`, `critical-root.css`).
- `header-height.js` measures the header and the scrollbar in one layout.
- `load-css.js`, `header-height.js` and `product-rail.js` carry a file-time version, so a long cache lifetime never
  serves an old copy.
- The home critical CSS clips the hero media box, as m4p_heroslider 1.2.1 does.
