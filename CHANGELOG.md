# Changelog

All notable changes to this theme are documented in this file. The format follows
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and the theme uses [Semantic Versioning](https://semver.org/).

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
