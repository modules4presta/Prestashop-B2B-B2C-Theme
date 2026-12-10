# M4P – PrestaShop B2B & B2C Theme

[![PrestaShop 9.1 | 9.2](https://img.shields.io/badge/PrestaShop-9.1%20%7C%209.2-df0067)](https://www.prestashop-project.org/)
[![Bootstrap 5.3](https://img.shields.io/badge/Bootstrap-5.3-7952b3)](https://getbootstrap.com/)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue)](LICENSE)
[![Latest release](https://img.shields.io/github/v/release/modules4presta/Prestashop-B2B-B2C-Theme)](https://github.com/modules4presta/Prestashop-B2B-B2C-Theme/releases/latest)

**A free, open-source PrestaShop 9 theme for B2B and B2C stores.** Wholesale and retail run on one theme: a single setting switches the store between B2B, B2C and a mixed mode that serves companies and private customers side by side.

[Polski](README.pl.md)

![The home page in the B2B view on a desktop and in the B2C view on a phone](docs/screenshots/home-b2c-b2b.webp)

**Live demo:** [demo.modules4presta.io](https://demo.modules4presta.io)

| Access | Login | Password |
|---|---|---|
| B2C customer | `klient@example.com` | `Demo-B2C-ba8d34` |
| B2B customer (net prices) | `firma@example.com` | `Demo-B2B-0c75b5` |
| [Back office](https://demo.modules4presta.io/admin19023u8918hwo1123), sandbox | `test@modules4presta.io` | `mnEDe8IuVwyDHJfgzcbXijL5qY0=` |

## Features

### B2B and B2C in one theme

| Sales model | What the customer sees |
|---|---|
| **B2B** | Net prices. Guests see prices after signing in. Company account. |
| **B2C** | Gross prices for everyone. Private account without company fields. |
| **Mixed** | Customers in a company group get the B2B store, everyone else the B2C store. |

After installation the store runs in B2C mode. Stores that upgrade m4p_core from an older version keep their sales model (B2B when none was set). The model is set in **M4P › Shared settings › Sales model** ([m4p_core](https://github.com/modules4presta/m4p_core)).

### E-mails in the look of the theme

Order confirmation, order status, payment, account, password, contact and newsletter e-mails, the mails to the shop and the mails of the m4p modules, `ps_emailalerts` and `ps_emailsubscription` – in Polish and English, with a phone layout and dark mode. The shop data, the tracking number, the tax row and the footer line with the recipient address come from m4p_core. Developer notes: `docs/mail-theme.md`.

### Fast by default

- The LCP image is preloaded and the critical CSS is inlined in the page head.
- Every thumbnail is served as WebP with a JPEG fallback. With the image size limit in M4P Core switched on, no product image file exceeds 200 KB.
- Scripts that are not needed for the first view wait for the first interaction.
- Every image carries its dimensions, so the layout does not shift while the page loads.

### Accessible and easy to restyle

- One H1 per page; animations move only `transform` and `opacity` and stop at `prefers-reduced-motion`.
- Colours, sizes, radii and spacing are design tokens in one file, `assets/css/custom/tokens.css`.
- Icons are an SVG sprite built from [Lucide](https://lucide.dev), with no icon fonts.
- Child themes are supported: a child carries only the files it changes.

## Performance

Lighthouse 13.5.0 on [demo.modules4presta.io](https://demo.modules4presta.io), theme 1.0.1, 30 November 2026. Median of three runs per page; the phone runs use Lighthouse's default mobile emulation with a throttled network and CPU.

PageSpeed Insights for the home page, 1 December 2026:

| Phone | Desktop |
|---|---|
| ![PageSpeed Insights on a phone: Performance 99, Accessibility 100, Best Practices 100, SEO 100, LCP 2.1 s, TBT 20 ms, CLS 0](docs/screenshots/pagespeed-home-mobile.webp) | ![PageSpeed Insights on a desktop: Performance 99, Accessibility 100, Best Practices 100, SEO 100, LCP 0.8 s, TBT 20 ms, CLS 0.018](docs/screenshots/pagespeed-home-desktop.webp) |

**Phone**

| Page | Performance | Accessibility | Best Practices | SEO | LCP | CLS | TBT |
|---|---|---|---|---|---|---|---|
| Home | 93 | 100 | 100 | 100 | 3.1 s | 0 | 122 ms |
| Category listing | 85 | 100 | 100 | 100* | 4.4 s | 0 | 20 ms |
| Product page | 92 | 100 | 100 | 100* | 3.3 s | 0 | 40 ms |
| Cart | 95 | 100 | 100 | 100* | 3.0 s | 0 | 22 ms |
| Blog post | 91 | 100 | 100 | 100* | 3.5 s | 0 | 19 ms |

**Desktop**

| Page | Performance | Accessibility | Best Practices | SEO | LCP | CLS | TBT |
|---|---|---|---|---|---|---|---|
| Home | 99 | 100 | 100 | 100 | 0.8 s | 0.02 | 0 ms |
| Category listing | 100 | 100 | 100 | 100* | 0.5 s | 0.01 | 0 ms |
| Product page | 100 | 100 | 100 | 100* | 0.7 s | 0.01 | 0 ms |
| Cart | 98 | 100 | 100 | 100* | 1.1 s | 0 | 0 ms |
| Blog post | 98 | 100 | 100 | 100* | 1.0 s | 0 | 0 ms |

\* Without the "Page is blocked from indexing" audit.

The theme adds `noindex` to no page. The demo store keeps its sample catalogue out of search results with its own demo module, so the SEO scores above leave out the one audit that this switch fails.

## Screenshots

**Category listing with filters**

![Category listing with filters and net prices](docs/screenshots/listing.webp)

**Product page**

![Product page with net price, unit and delivery date](docs/screenshots/product.webp)

**Cart**

![Cart with the order cut-off countdown](docs/screenshots/cart.webp)

**Checkout**

![One-page checkout with company data and delivery addresses](docs/screenshots/checkout.webp)

**B2B customer account**

![B2B customer account with recent orders and reorder buttons](docs/screenshots/account-b2b.webp)

**Phone**

![Menu, home page and product page on a phone](docs/screenshots/mobile.webp)

## Installation

1. Download `m4p_theme-<version>.zip` from the [latest release](https://github.com/modules4presta/Prestashop-B2B-B2C-Theme/releases/latest). The "Source code" archive is not an installable theme.
2. In the back office open **Design › Theme & Logo › Add new theme › Import from your computer**, choose the file and click **Save**. The upload copies the modules the theme needs (`dependencies/modules/`) to `modules/`.
3. Click **Use this theme** and confirm with **Yes**. It takes about 30 seconds and installs and enables those modules.
4. Regenerate the existing images in **Design › Image Settings › Regenerate thumbnails**. The theme adds its own image sizes: `default_xs` to `default_xl`, `product_main`, `product_main_2x`, `category_cover` and `category_cover_2x`.
5. Choose the sales model in **M4P › Shared settings › Sales model**.

> **Warning:** if the store already has one of these modules, the upload replaces its files with the copies from the zip, and **Use this theme** does not upgrade it. An older module in the zip rolls the files back below the version in the database; a newer one keeps the old version in the database until you upload its release zip in **Modules › Module Manager › Upload a module**. On a store that already runs these modules, follow [Updating](#updating) instead of uploading the zip.

### First run

The theme starts with neutral texts. The newsletter section shows text only until you add a photo; its photo, title and text are set in **M4P Core**. Category thumbnails are generated the first time a category is shown.

## Updating

A theme with the same name cannot be uploaded again, and the active theme cannot be removed, so an update is done by hand:

1. Update the modules first, m4p_core before the others: upload the release zip of each module whose version in the table below is newer than yours in **Modules › Module Manager › Upload a module**; PrestaShop runs its upgrade. The theme templates use functions of these versions, so with older modules the product page and the cart stop working.
2. Copy the files from the new zip to `themes/m4p_theme/`, without the `dependencies/` folder.
3. Delete `config/themes/m4p_theme/shop<id>.json`, then click **Advanced Parameters › Performance › Clear cache**. The button also empties `themes/m4p_theme/assets/cache/` and renames the CSS and JS bundles, so browsers and CDNs fetch the new ones; `bin/console cache:clear` does not do this.
4. Keep your own changes in a child theme, so an update does not overwrite them.

### Modules in release 1.3.1

| Module | Version | Module | Version |
|---|---|---|---|
| m4p_core | 1.31.1 | m4p_homecategories | 2.0.4 |
| m4p_megamenu | 2.4.1 | m4p_dealofday | 1.1.3 |
| m4p_searchsuggest | 1.0.1 | m4p_homebanner | 2.1.0 |
| m4p_heroslider | 1.2.2 | m4p_homebrands | 2.0.0 |
| m4p_homeintro | 1.2.0 | m4p_homeabout | 1.2.0 |
| m4p_homefeatures | 2.1.0 | m4p_blog | 1.4.0 |
| m4p_contactwidget | 3.5.2 | m4p_cookies | 1.2.0 |

The list for each release is in `.github/dependencies.txt`.

## Requirements

| | |
|---|---|
| PrestaShop | 9.1.x or 9.2.x |
| PHP | as required by the PrestaShop version |
| Required module | [m4p_core](https://github.com/modules4presta/m4p_core) 1.31.1 or newer (in the release zip) |
| Node.js | 20 or newer, only to rebuild the JavaScript |

## Modules

The theme renders without the section modules; the sections they feed stay empty.

| Module | What it adds |
|---|---|
| [m4p_core](https://github.com/modules4presta/m4p_core) | sales model, design tokens from the back office, header data, second price line (required) |
| [m4p_megamenu](https://github.com/modules4presta/m4p_megamenu) | menu bar and its panels |
| [m4p_searchsuggest](https://github.com/modules4presta/m4p_searchsuggest) | header search with suggestions |
| [m4p_heroslider](https://github.com/modules4presta/m4p_heroslider), [m4p_homeintro](https://github.com/modules4presta/m4p_homeintro), [m4p_homefeatures](https://github.com/modules4presta/m4p_homefeatures), [m4p_homecategories](https://github.com/modules4presta/m4p_homecategories), [m4p_dealofday](https://github.com/modules4presta/m4p_dealofday), [m4p_homebanner](https://github.com/modules4presta/m4p_homebanner), [m4p_homebrands](https://github.com/modules4presta/m4p_homebrands), [m4p_homeabout](https://github.com/modules4presta/m4p_homeabout) | home page sections |
| [m4p_blog](https://github.com/modules4presta/m4p_blog) | blog and the home page blog section |
| [m4p_cookies](https://github.com/modules4presta/m4p_cookies) | cookie consent |
| [m4p_contactwidget](https://github.com/modules4presta/m4p_contactwidget) | contact widget |

The theme also styles these modules when they are installed:

| Module | What it adds |
|---|---|
| [m4p_addtocartfromfile](https://github.com/modules4presta/m4p_addtocartfromfile) | order from a CSV or XLSX file |
| [m4p_customermanager](https://github.com/modules4presta/m4p_customermanager) | assigned sales representative in the customer account, with a message thread |
| [m4p_categoryfaq](https://github.com/modules4presta/m4p_categoryfaq) | questions and answers under category listings, with FAQPage structured data |
| [m4p_jsonld](https://github.com/modules4presta/m4p_jsonld) | structured data (JSON-LD) |
| [m4p_recaptcha](https://github.com/modules4presta/m4p_recaptcha) | reCAPTCHA v3 on the contact, login and registration forms and on product reviews |

## For developers

```bash
git clone https://github.com/modules4presta/Prestashop-B2B-B2C-Theme.git m4p_theme
cd m4p_theme
npm ci
npm run build
```

The build compiles `src/` into `assets/js/theme.js`. The stylesheets in `assets/css/custom/` are served as written, one file per section, registered in `config/theme.yml`.

A child theme for another industry:

```yaml
# themes/your_theme/config/theme.yml
name: your_theme
parent: m4p_theme
```

The child usually carries its own `tokens.css` and a few templates; everything else comes from this theme.

## Contributing

Bug reports and pull requests are welcome. Read [CONTRIBUTING.md](CONTRIBUTING.md) first. Security issues go by email, not to the issue tracker: see [SECURITY.md](SECURITY.md).

## License

[MIT](LICENSE). The theme derives from the PrestaShop Hummingbird theme; the files taken from it ([LICENSE.hummingbird.files](LICENSE.hummingbird.files)) keep AFL-3.0 for the Hummingbird code ([LICENSE.hummingbird](LICENSE.hummingbird)), and [NOTICE](NOTICE) lists what comes from where. Fonts (Sora, Onest) are under the SIL Open Font License 1.1 ([LICENSE.fonts](LICENSE.fonts)), Lucide icons under ISC ([LICENSE.lucide](LICENSE.lucide)).

## About Modules4Presta

The theme is built and maintained by [Modules4Presta](https://modules4presta.io), part of Nice Code sp. z o.o. We publish free and paid PrestaShop modules and build B2B stores on PrestaShop.

Need a B2B store ready to launch? [A complete store built on this theme](https://modules4presta.io/i/18-sklep-internetowy-b2b-prestashop) comes with its modules installed and configured.

- Modules: [modules4presta.io](https://modules4presta.io)
- Videos: [YouTube](https://www.youtube.com/@Modules4Presta-h2t)
- Other open-source modules: [github.com/modules4presta](https://github.com/modules4presta)
