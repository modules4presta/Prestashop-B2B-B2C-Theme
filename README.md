# M4P – PrestaShop B2B & B2C Theme

[![PrestaShop 9.1 | 9.2](https://img.shields.io/badge/PrestaShop-9.1%20%7C%209.2-df0067)](https://www.prestashop-project.org/)
[![Bootstrap 5.3](https://img.shields.io/badge/Bootstrap-5.3-7952b3)](https://getbootstrap.com/)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue)](LICENSE)
[![Latest release](https://img.shields.io/github/v/release/modules4presta/Prestashop-B2B-B2C-Theme)](https://github.com/modules4presta/Prestashop-B2B-B2C-Theme/releases/latest)

**A free, open-source PrestaShop 9 theme for B2B and B2C stores.** One setting switches the store between B2B, B2C and a mixed mode that serves companies and private customers side by side.

[Polski](README.pl.md)

![The home page in the B2B view on a desktop and in the B2C view on a phone](docs/screenshots/home-b2c-b2b.webp)

**Live demo:** [demo.modules4presta.io](https://demo.modules4presta.io)

| Access | Login | Password |
|---|---|---|
| B2C customer | `klient@example.com` | `Demo-B2C-ba8d34` |
| B2B customer (net prices) | `firma@example.com` | `Demo-B2B-0c75b5` |
| [Back office](https://demo.modules4presta.io/admin19023u8918hwo1123), sandbox | `test@modules4presta.io` | `mnEDe8IuVwyDHJfgzcbXijL5qY0=` |

## Features

| Sales model | What the customer sees |
|---|---|
| **B2B** | Net prices. Guests see prices after signing in. Company account. |
| **B2C** | Gross prices for everyone. Private account without company fields. |
| **Mixed** | Customers in a company group get the B2B store, everyone else the B2C store. |

- **E-mails in the look of the theme** – orders, account, contact, newsletter and the m4p modules, in Polish and English, with a phone layout and dark mode ([docs/mail-theme.md](docs/mail-theme.md)).
- **Fast** – PageSpeed Insights 99 for the home page on a phone and on a desktop ([docs/performance.md](docs/performance.md)).
- **One-page checkout** of PrestaShop 9.2 in the look of the theme ([docs/one-page-checkout.md](docs/one-page-checkout.md)).
- **Accessible** – Lighthouse accessibility 100, one H1 per page, motion that stops at `prefers-reduced-motion`.
- **Easy to restyle** – colours, sizes and spacing as tokens in `assets/css/custom/tokens.css`, SVG icons from [Lucide](https://lucide.dev), child themes.

## Screenshots

| | | |
|---|---|---|
| ![Category listing with filters and net prices](docs/screenshots/listing.webp) | ![Product page with net price, unit and delivery date](docs/screenshots/product.webp) | ![Cart with the order cut-off countdown](docs/screenshots/cart.webp) |
| Category listing | Product page | Cart |
| ![One-page checkout with company data and delivery addresses](docs/screenshots/checkout.webp) | ![B2B customer account with recent orders and reorder buttons](docs/screenshots/account-b2b.webp) | ![Menu, home page and product page on a phone](docs/screenshots/mobile.webp) |
| Checkout | B2B customer account | Phone |

## Installation

1. Download `m4p_theme-<version>.zip` from the [latest release](https://github.com/modules4presta/Prestashop-B2B-B2C-Theme/releases/latest). The "Source code" archive is not an installable theme.
2. Open **Design › Theme & Logo › Add new theme › Import from your computer**, choose the file and click **Save**. The modules the theme needs are copied to `modules/`.
3. Click **Use this theme** and confirm. Within a minute the theme installs its modules and disables the PrestaShop modules they replace, e.g. `ps_mainmenu` ([list](docs/modules.md#disabled-by-the-theme)).
4. Regenerate the images in **Design › Image Settings › Regenerate thumbnails**.
5. Choose the sales model in **M4P › Shared settings › Sales model**. A new store runs in B2C mode.

The store starts with sample content: the menu from the top-level categories, slides, home sections and two blog posts, all in Polish and English. Replace it in each module's configuration and in **Design › Mega menu**.

> **Warning:** on a store that already has one of the theme's modules, the upload replaces its files and **Use this theme** does not upgrade it. Follow [Updating](#updating) there.

## Updating

A theme with the same name cannot be uploaded again, so an update is done by hand. Keep your own template and CSS changes in a child theme, so an update does not overwrite them.

1. Back up the database, `themes/m4p_theme/` and the `modules/m4p_*` folders.
2. Update the modules, m4p_core first. The modules of a release and their versions are in `.github/dependencies.txt` of its [tag](https://github.com/modules4presta/Prestashop-B2B-B2C-Theme/tags); the zip of each module is on its releases page, `https://github.com/modules4presta/<module>/releases`. Upload each module newer than the version in **Modules › Module Manager** with **Upload a module**; its settings and content stay. With older modules the product page and the cart stop working.
3. Unpack the theme zip (it has no top folder) and copy everything except `dependencies/` over `themes/m4p_theme/`, replacing the files. The files belong to the user PHP runs as, like the rest of the shop.
4. Note the page layouts you changed in **Design › Theme & Logo › Choose layouts**. Delete `config/themes/m4p_theme/shop<id>.json` (one per shop in a multistore) and click **Advanced Parameters › Performance › Clear cache**, which also renames the CSS and JS bundles for browsers and CDNs. The page layouts are back to the theme's; set yours again.
5. An update does not apply the settings **Use this theme** makes on a fresh install (listed in `CHANGELOG.md`); set the ones you want by hand.

## Requirements

| | |
|---|---|
| PrestaShop | 9.1.x or 9.2.x, with the PHP version it requires |
| Modules | in the release zip; m4p_core is required, the others feed the sections ([list](docs/modules.md)) |
| Node.js | 20 or newer, only to rebuild the JavaScript |

## For developers

```bash
git clone https://github.com/modules4presta/Prestashop-B2B-B2C-Theme.git m4p_theme
cd m4p_theme && npm ci && npm run build
```

The build compiles `src/` into `assets/js/theme.js`. The stylesheets in `assets/css/custom/` are served as written, registered in `config/theme.yml`. A child theme sets `parent: m4p_theme` in its `config/theme.yml` and usually carries its own `tokens.css` and a few templates.

## Contributing

Bug reports and pull requests are welcome; read [CONTRIBUTING.md](CONTRIBUTING.md) first. Security issues go by email: see [SECURITY.md](SECURITY.md).

## License

[MIT](LICENSE). The files taken from the PrestaShop Hummingbird theme ([LICENSE.hummingbird.files](LICENSE.hummingbird.files)) keep AFL-3.0 ([LICENSE.hummingbird](LICENSE.hummingbird)); [NOTICE](NOTICE) lists what comes from where. Fonts: SIL Open Font License 1.1 ([LICENSE.fonts](LICENSE.fonts)); Lucide icons: ISC ([LICENSE.lucide](LICENSE.lucide)).

## About Modules4Presta

Built and maintained by [Modules4Presta](https://modules4presta.io), part of Nice Code sp. z o.o.: free and paid PrestaShop modules and B2B stores on PrestaShop. [A complete B2B store on this theme](https://modules4presta.io/i/18-sklep-internetowy-b2b-prestashop) comes with its modules installed and configured. More: [YouTube](https://www.youtube.com/@Modules4Presta-h2t), [open-source modules](https://github.com/modules4presta).
