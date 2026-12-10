# Modules

## In the release zip

The theme renders without the section modules; the sections they feed stay empty. The version of each module in a release is in `.github/dependencies.txt`.

| Module | What it adds |
|---|---|
| [m4p_core](https://github.com/modules4presta/m4p_core) | sales model, design tokens from the back office, header data, second price line (required) |
| [m4p_megamenu](https://github.com/modules4presta/m4p_megamenu) | menu with category panels and the categories of the phone menu |
| [m4p_searchsuggest](https://github.com/modules4presta/m4p_searchsuggest) | header search with suggestions |
| [m4p_heroslider](https://github.com/modules4presta/m4p_heroslider), [m4p_homeintro](https://github.com/modules4presta/m4p_homeintro), [m4p_homefeatures](https://github.com/modules4presta/m4p_homefeatures), [m4p_homecategories](https://github.com/modules4presta/m4p_homecategories), [m4p_dealofday](https://github.com/modules4presta/m4p_dealofday), [m4p_homebanner](https://github.com/modules4presta/m4p_homebanner), [m4p_homebrands](https://github.com/modules4presta/m4p_homebrands), [m4p_homeabout](https://github.com/modules4presta/m4p_homeabout) | home page sections |
| [m4p_blog](https://github.com/modules4presta/m4p_blog) | blog and the home page blog section |
| [m4p_cookies](https://github.com/modules4presta/m4p_cookies) | cookie consent |
| [m4p_contactwidget](https://github.com/modules4presta/m4p_contactwidget) | contact widget |

## Disabled by the theme

**Use this theme** disables the PrestaShop modules whose place the theme's modules take, so the store does not show two menus or two sliders. They stay installed and can be enabled again in **Modules › Module Manager**.

| Module | Why |
|---|---|
| `ps_mainmenu` | m4p_megamenu draws the menu |
| `ps_imageslider` | m4p_heroslider draws the slider |
| `ps_customtext` | m4p_homeabout carries the text about the store |
| `ps_banner` | m4p_homebanner draws the banner |
| `ps_brandlist`, `ps_supplierlist` | m4p_homebrands shows the producers |
| `blockreassurance`, `ps_sharebuttons` | the theme has no place for them |

## Styled when installed

| Module | What it adds |
|---|---|
| [m4p_addtocartfromfile](https://github.com/modules4presta/m4p_addtocartfromfile) | order from a CSV or XLSX file |
| [m4p_customermanager](https://github.com/modules4presta/m4p_customermanager) | assigned sales representative in the customer account, with a message thread |
| [m4p_categoryfaq](https://github.com/modules4presta/m4p_categoryfaq) | questions and answers under category listings, with FAQPage structured data |
| [m4p_jsonld](https://github.com/modules4presta/m4p_jsonld) | structured data (JSON-LD) |
| [m4p_recaptcha](https://github.com/modules4presta/m4p_recaptcha) | reCAPTCHA v3 on the contact, login and registration forms and on product reviews |
