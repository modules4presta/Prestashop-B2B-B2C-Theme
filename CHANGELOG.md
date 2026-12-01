# Changelog

All notable changes to this theme are documented in this file. The format follows
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and the theme uses [Semantic Versioning](https://semver.org/).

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
