# Design system – m4p_theme

Extracted from the theme code (19.11.2026). Rendered with the shop's real CSS in `components.html` (built by `build.py` from `inventory.json` and `css-files.json`). Agents read this file before designing or implementing a view; a control that matches no entry below is a system change first.

## Status

Accepted 19.11.2026: every proposal below approved by the user. The theme session unifies the code to these decisions; until then the components page shows today's state.

## Decisions (binding for every new view and every implementation)

- **One button shape.** Every button – text, icon-only, close, zoom, share, wishlist, remove, slider/carousel arrows, video pause – uses the button family: radius `--r-sm`, border 1.5px for secondary, height from the `--control-h` family. No `border-radius: 50%` on controls.
- **Round only where listed:** radio, price-range handle, colour swatches, avatars, status dots, step numbers, the cart counter, decorative blobs.
- **No pills on controls or chips.** Filter chips and blog categories use `--r-sm`; the template's `rounded-pill` goes.
- **Radii only from the token scale** (2/4/6/10 px); heights only from the control-height tokens; colours and fonts only from tokens.
- **m4p_b2b.css does not re-skin the theme:** its global rules for `.btn` radius, `a` colour, form inputs and `--bs-primary` / `--bs-border-radius` are removed (module keeps styles scoped to its own markup).
- **Tokens are not redefined outside tokens.css:** `checkout.css:8` stops overriding `--border` on every page.
- **One implementation per component:** quantity stepper, slider arrows, progress bar and pagination each keep a single implementation (the others are removed or point to it).
- **Tables:** no line under the last row (`doc.css:163`).
- **Contrast:** `.btn-dark-ghost` text and `.product__b2b-old` reach 4.5:1.
- **Gaps get designed into the system before use:** danger button, tooltip, skeleton, loader, switch, file drop zone, empty state, custom listbox, table.
- **Pagination:** one numbered pattern everywhere, the blog included (no "page X of Y" variant).
- **Small icon buttons** (wishlist heart on cards, remove): `--control-h-sm` (40 px); no 32 px size.
- **Progress bars:** height from the token `--bar-h: 6px`.
- **Messages (success, error, warning, info): one component, approach A** – tinted block (success `--success-bg`, error new token `--danger-bg: #fbeceb`, warning `--signal-wash`, info `--accent-wash`), status icon in the status colour, text in `--text` / `--text-2`, title 600 + one sentence, 14 px (field error 13 px), action as a link under the text, close button `--control-h-sm`, `--r-md`, no border. Error text and field errors use `--danger-strong` (#e02828 is 4.4:1 on white). Error `role="alert"`, others `role="status"`; field error tied with `aria-describedby`.
- **Components chosen 20.11:**
  - Loader A: ring spinner, 2px stroke in the accent; inside a button it replaces the icon and the label stays (`aria-busy`), 32 px / 3px stroke in panels with a text line (`role="status"`).
  - Countdown A: plain text with a clock icon in `--signal`-ink, the time bold and tabular – no coloured block (replaces the yellow digit box and the time chip).
  - Empty state A: centred – icon in a 40 px `--r-sm` tile, title (Sora 600 17 px), one sentence, primary + secondary button; one component for cart, search, lists, blog.
  - Status badge A: tinted background + dark text, 12.5 px 600, `--r-sm`, min height 24 px (success, info, warning, danger, neutral); product flags on cards solid (new = accent, discount = `--danger-strong`, out of stock = ink).
  - Table A: header 12.5 px `--text-2` with a line under it, lines only between rows (none under the last), amounts right-aligned tabular, row action as a 40 px icon button.
  - Article card A: photo 16:10 on top, category text in the accent, title Sora 600, one-sentence excerpt, meta `author | read time` (no dot), white card `--r-md`, `--border-soft`.
  - Cookie banner C: bottom sheet with category switches (necessary – always on, analytics, marketing) and three equal buttons (Save choice, Reject, Accept); Reject and Accept equal weight (GDPR).
  - Switch (new component, from the cookie sheet): 40×24 track, `--r-sm`, knob 18 px `--r-xs`, off `--border`, on `--accent`, disabled 55% opacity, focus ring on the track.
  - Toast A: the message A component floating top-right with a shadow, 320 px, auto-hide after 5 s (paused on hover/focus), close 40 px.
- **Login and registration 20.11 (variant 2):**
  - Segmented tabs (new component): two or three options in a `--carousel-bg` track, 4 px padding, `--r-md`; option 44 px, active option white with `--shadow-sm` and `--accent-dark` 600. Options that switch pages are links with `aria-current="page"`, options that switch panels are `role="tab"`. Classes: `.m4p-segmented`, `.m4p-segmented__option` (`auth.css`).
  - Password field (new component): text input with a 40 px icon button (eye) inside on the right, `aria-pressed` and label Show/Hide; for a new password a 4-segment strength meter (4 px bars, `--r-xs`, red/signal/success) and one help line that changes with the score. Classes: `.m4p-password`, `.m4p-password__input`, `.m4p-password__toggle`, meter `.m4p-password-meter` (`password-field.css`, theme 2.0.32).
  - Lookup result block (new component, GUS): `--accent-wash` panel `--r-md`, title with a check icon, label–value rows (lines between rows only), one link action; errors as message A under the field, never `alert()`. Classes (`auth.css`, module `m4p_getfromgus` 3.0.0): `.m4p-gus__button` (ghost, accent), `.m4p-gus__result`, `.m4p-gus__title`, `.m4p-gus__rows`, `.m4p-gus__row`, `.m4p-gus__edit`.
  - Account type choice (new component, module `m4p_customerverify` 1.4.0): fieldset with legend 'Dla kogo konto?' and radio rows (radio, 18 px icon `building` / `user`, title 600 and one muted line); checked row `--accent` border with 1 px inset and `--accent-wash`. Fields only for one type carry `data-m4p-account-type-only="company|private"`. Classes: `.m4p-account-type`, `__legend`, `__option`, `__icon`, `__text`, `__title`, `__desc`; form layout `.m4p-register`, `.m4p-register__pair` (first and last name side by side, stacked on phone), `.m4p-register__consents`.
  - Process timeline (new component, steps list): numbered 26 px `--r-sm` tiles joined by a 1 px line; done step = success tile with a check, current = accent tile; used on the registration pending page and the home 'how to become a customer' block.
- **Category and search page 24.11 (search, no results and 404 – systemowe/wyniki, variant C):**
  - Category header: title 36 px, count, description; with a wide cover photo (m4p_core `$m4p_category.hero`) the text sits on it over a left shade and the subcategory tiles overlap its lower edge. Subcategory tile: white, `--border-soft`, `--r-md`, 64 px icon (48 on phones), name 600 and count; 4 per row, 2 on phones. Classes `.category-head`, `.category-head--photo`, `.subcat-tiles`, `.subcat-tiles--over` (`listing.css`).
  - Listing toolbar: white panel `--r-lg`, count 600, active filters as dark chips (`.active-filters__chip`, 26 px remove button) with a 'Clear' link, sort trigger 40 px with a check on the current option, view switch as two joined 40 px buttons (active dark). Phones: 'Filters' button with a dark border.
  - Sidebar card: one white `--r-lg` card with the category tree (`.cat-tree`) and the filters, sticky under the header with its own scroll; groups as `<details>` with a chevron, 32 px option rows with the count on the right, a search field and 'Show all (N)' over five options, the availability toggle with the delivery day. Phone drawer from the left, 400 px max, sticky header and a 48 px 'Show N products' button.
  - Pagination: range on the left, 40 px pages in the middle (current dark `--surface-dark`), 'Per page' on the right.
  - Not-found card (`not-found.css`): white `--r-lg` card, 28 px icon, title 28 px, one sentence, search field with the button, optional home link; under it 'Most ordered' as standard product cards, 4 per row.
- **Customer account 20.11 (approach A):**
  - Account side menu (new component): 260 px column, company + NIP head, group labels 12.5 px 600 `--text-2`, items 40 px with an 18 px icon, `--r-sm`, hover `--carousel-bg`, active `--accent-wash` + `--accent-dark` 600 + `aria-current`; sticky; below 900 px collapsed into one disclosure button 48 px.
  - Account manager card (new component): `--carousel-bg` panel `--r-lg`, label, 36 px initials tile `--r-sm` (or photo), name, mail and phone rows with icons, note on `--white`, ghost sm button.
  - Order status axis uses the Process timeline horizontally (4 steps, line between tiles); on phone vertical.
- **Open:** colour swatches are circles on listing cards and squares on the product page – one shape to be chosen with the swatch redesign.

## Findings that led to the decisions

| Where | What |
|---|---|
| m4p_b2b.css:67–68 | `.btn{border-radius:.5rem}` – każdy przycisk bez własnego promienia ma 8 px zamiast --r-sm (CTA hero, sortowanie, filtr) |
| m4p_b2b.css:33 | `a{color:#1f2937}` – zwykłe linki grafitowe zamiast --accent |
| m4p_b2b.css:362–371 | pola: promień 8 px, ramka #e7e9ec, grafitowy focus – inny system niż forms.css |
| m4p_b2b.css:18–24 | --bs-primary grafitowy, --bs-border-radius .5rem – nadpisuje kolor i promień Bootstrapa |
| checkout.css:8 | `:root{--border:…}` ładowane na każdej stronie – --border to #e7e9ec zamiast #d5d5cd z tokens.css |
| home.css:226 | strzałki karuzeli produktów okrągłe (50%) – inne niż strzałki hero (r-sm) |
| product.css:111, 223, 259, 918 | zoom, zamknięcie i strzałki galerii, przyciski udostępniania – okrągłe |
| wishlist.css:333, 358; product-miniature.css:91, 131 | przyciski listy i usuwania – okrągłe |
| m4p_advancedpopup front.css:50 | zamknięcie popupu okrągłe |
| m4p_homeabout front.css:30 | przycisk pauzy filmu okrągły |
| filtry: szablon aktywnego filtra | Bootstrap `rounded-pill !important` wygrywa z --r-sm z filters.css:108 – chip pigułka |
| blog.css:129 | kategorie bloga jako pigułki |
| filters.css:251 / product-miniature.css:313 vs strona produktu | kolory wariantów: kółka na liście, kwadraty r-md na karcie produktu |
| promienie poza skalą | checkout.css:3 (18 px), :371 (12 px); auth.css:46 (12 px); header.css:204 (12 px); megamenu.css:167 (8 px); cookies.css (14/10 px) |
| wysokości przycisków poza --control-h | home.css:225 (36), listing.css:294 (38), :437 (42), megamenu.css:190, 225 (36), header.css:67 (56), m4p_searchsuggest 48/36/34/32, product.css 48/52 |
| kolory na sztywno mimo tokenu | listing.css:297, 403, 443, 445; image-slider.css:49; product.css:119, 195; header.css:7–8; cookies.css:10–20 |
| czcionki na sztywno | product.css:749 ('Sora'), cms.css:10 ('Montserrat') |
| wiele wersji jednego komponentu | stepper ilości, strzałki sliderów, paski postępu, paginacja – po 2–6 implementacji o różnych rozmiarach |
| doc.css:163 | dolna linia pod ostatnim wierszem tabeli (zasada: linie dzielą wiersze) |
| kontrast: .btn-dark-ghost | tekst #1f2937 na #1c1c1a (1,2:1) – link z m4p_b2b.css:33 przebija kolor przycisku na ciemnym tle |
| kontrast: .product__b2b-old | stara cena #6b7280 na #e5e5df (3,8:1, potrzeba 4,5:1) |

## Gaps (no component in the theme)

- przycisk danger (tylko domyślny Bootstrap)
- podpowiedź / tooltip
- skeleton
- pole pliku / strefa upuszczania
- własna lista wyboru zamiast natywnego select

## Tokens (`assets/css/custom/tokens.css`)

- **bg**: `--bg` #efefeb
- **surface**: `--surface` #fff, `--surface-soft` #f8f8f5, `--surface-muted` #e5e5df, `--surface-active` #e2ecea, `--surface-dark` #1c1c1a, `--surface-dark-2` #262624, `--surface-dark-rgb` 28, 28, 26
- **image**: `--image-bg` #f8f8f5
- **carousel**: `--carousel-bg` #efefeb
- **banner**: `--banner-dark-1` #1c1c1a, `--banner-dark-2` #0a3d41
- **text**: `--text` #1c1c1a, `--text-2` #5f5b52, `--text-3` #7a756b, `--text-4` #34332f, `--text-placeholder` #76716a, `--text-h1` clamp(var(--fs-32), 2.4vw + 1rem, var(--fs-50)), `--text-display` clamp(var(--fs-32), 4.2vw, var(--fs-56)), `--text-display-long` clamp(var(--fs-28), 4.2vw, var(--fs-56)), `--text-h2` clamp(var(--fs-26), 1.6vw + 1rem, var(--fs-40)), `--text-h3` clamp(var(--fs-18), 0.4vw + 1rem, var(--fs-22)), `--text-lead` var(--fs-18)
- **on**: `--on-dark` #d6d1c4, `--on-dark-2` #b9b4a8, `--on-accent` #dce8e6
- **white**: `--white` #fff, `--white-rgb` 255, 255, 255
- **black**: `--black` #000, `--black-rgb` 0, 0, 0
- **accent**: `--accent` #0f5257, `--accent-rgb` 15, 82, 87, `--accent-hover` #0c464a, `--accent-dark` #0a3d41, `--accent-light` #7fb3b6, `--accent-wash` #e2ecea
- **promo**: `--promo` #9b3412, `--promo-rgb` 155, 52, 18
- **signal**: `--signal` #e0a526, `--signal-wash` #f7e7bf
- **scrim**: `--scrim-rgb` 28 28 26, `--scrim-a` 0.76, `--scrim-deep-rgb` 8 8 7, `--scrim-deep-a` 0.86
- **border**: `--border` #d5d5cd, `--border-soft` #e6e6e0
- **gray**: `--gray` #9a958a, `--gray-border` #cbcbc2
- **dark**: `--dark-line` rgba(var(--white-rgb), 0.09)
- **grid**: `--grid-line` rgba(var(--surface-dark-rgb), 0.05)
- **success**: `--success` #1a7a3e, `--success-bg` #e6f4ec, `--success-light` #3ecf7a
- **warn**: `--warn` #8a5a00, `--warn-bg` #fff6e0
- **danger**: `--danger` #e02828, `--danger-rgb` 224, 40, 40, `--danger-strong` #c0392b, `--danger-strong-rgb` 192, 57, 43, `--danger-bg` #fbeceb, `--danger-light` #f87171, `--danger-border` #fecdd3
- **star**: `--star` #f5a623
- **font**: `--font-display` 'Sora', system-ui, sans-serif, `--font-body` 'Onest', system-ui, sans-serif, `--font-mono` ui-monospace, SFMono-Regular, Menlo, monospace
- **fs**: `--fs-10` 10px, `--fs-11` 11px, `--fs-12` 12px, `--fs-13` 13px, `--fs-14` 14px, `--fs-15` 15px, `--fs-16` 16px, `--fs-17` 17px, `--fs-18` 18px, `--fs-20` 20px, `--fs-22` 22px, `--fs-24` 24px, `--fs-26` 26px, `--fs-28` 28px, `--fs-30` 30px, `--fs-32` 32px, `--fs-36` 36px, `--fs-38` 38px, `--fs-40` 40px, `--fs-50` 50px, `--fs-56` 56px
- **fw**: `--fw-light` 300, `--fw-normal` 400, `--fw-medium` 500, `--fw-semibold` 600, `--fw-bold` 700, `--fw-extrabold` 800, `--fw-black` 900
- **lh**: `--lh-none` 1, `--lh-xtight` 1.15, `--lh-tight` 1.2, `--lh-snug` 1.3, `--lh-relaxed` 1.6, `--lh-loose` 1.7
- **ls**: `--ls-wide` 0.01em, `--ls-heading` -0.02em, `--ls-display` -0.035em
- **spacing**: `--spacing-0` 0, `--spacing-1` 4px, `--spacing-2` 8px, `--spacing-3` 12px, `--spacing-4` 16px, `--spacing-5` 20px, `--spacing-6` 24px, `--spacing-7` 28px, `--spacing-8` 32px, `--spacing-9` 36px, `--spacing-10` 40px, `--spacing-11` 44px, `--spacing-12` 48px, `--spacing-13` 52px, `--spacing-14` 56px, `--spacing-15` 60px, `--spacing-16` 64px, `--spacing-17` 68px, `--spacing-18` 72px, `--spacing-19` 76px, `--spacing-20` 80px
- **container**: `--container` 1320px
- **gutter**: `--gutter` var(--spacing-4), `--gutter` var(--spacing-6), `--gutter` var(--spacing-8)
- **section**: `--section-y` var(--spacing-12), `--section-y` var(--spacing-18), `--section-y` 96px
- **control**: `--control-h` var(--spacing-12), `--control-h-sm` var(--spacing-10), `--control-h` var(--spacing-13)
- **tap**: `--tap` var(--spacing-11)
- **bar**: `--bar-h` 6px
- **r**: `--r-xs` 2px, `--r-sm` 4px, `--r-md` 6px, `--r-lg` 10px, `--r-pill` 999px
- **shadow**: `--shadow-xs` 0 1px 2px rgba(var(--surface-dark-rgb), 0.12), `--shadow-sm` 0 1px 2px rgba(var(--surface-dark-rgb), 0.04), `--shadow-md` 0 10px 34px rgba(var(--surface-dark-rgb), 0.06), `--shadow-lg` 0 22px 54px rgba(var(--surface-dark-rgb), 0.09), `--shadow-window` 0 24px 48px rgba(var(--surface-dark-rgb), 0.18)
- **focus**: `--focus-ring` 0 0 0 3px rgba(var(--accent-rgb), 0.35)
- **glass**: `--glass-bg` rgba(var(--white-rgb), 0.62), `--glass-bg-strong` rgba(var(--white-rgb), 0.8), `--glass-border` rgba(var(--white-rgb), 0.55), `--glass-blur` blur(12px) saturate(160%)
- **ease**: `--ease` cubic-bezier(0.4, 0, 0.2, 1), `--ease-out` cubic-bezier(0.32, 0.72, 0, 1)
- **duration**: `--duration` 0.2s

## Components

### Button – primary (buttons)

| | |
|---|---|
| Class | `.btn` themes/m4p_theme/assets/css/custom/layout/buttons.css:1<br>`.btn-sm` themes/m4p_theme/assets/css/custom/layout/buttons.css:21<br>`.btn-lg` themes/m4p_theme/assets/css/custom/layout/buttons.css:27<br>`.btn.btn-primary` themes/m4p_theme/assets/css/custom/layout/buttons.css:30<br>`.btn (m4p_b2b re-skin: border-radius 0.5rem, font-weight 600)` modules/m4p_b2b/views/css/m4p_b2b.css:67<br>`.btn-primary:hover … { color: #fff !important }` modules/m4p_b2b/views/css/m4p_b2b.css:176 |
| Context | none (Bootstrap .btn base comes from theme.css, buttons.css only sets --bs-btn-* variables) |
| Variants | default / .btn-sm / .btn-lg / disabled |
| Sizes | min-height var(--control-h) = 48px (<768) / 52px (>=768); .btn-sm min-height var(--control-h-sm) 40px; padding-x var(--spacing-6) (sm var(--spacing-4), lg var(--spacing-8)); padding-y 0; gap 10px; border 1.5px; font var(--fs-16) (sm var(--fs-15)) var(--fw-semibold), line-height var(--lh-tight); radius declared var(--r-sm) 4px via --bs-btn-border-radius, RENDERED 0.5rem (8px) because m4p_b2b.css `.btn{border-radius:.5rem}` loads later with equal specificity |
| Tokens | bg var(--accent); hover var(--accent-hover); active var(--accent-dark); text var(--white); focus shadow var(--focus-ring); disabled opacity 0.5 |
| States in CSS | hover, active, disabled, focus-visible (box-shadow --focus-ring + global :focus-visible outline 2px --accent) |
| Missing states | loading (no theme style; qty-input.tpl carries a Bootstrap .spinner-border only) |
| Other implementations | `.product-miniature .product-miniature__add` themes/m4p_theme/assets/css/product-miniature.css:414 – height var(--tap) 44px, padding 0 var(--spacing-2), r-sm (wins over m4p_b2b), fs-14, no own active/disabled<br>`#product .product__add-to-cart-button.btn-primary` themes/m4p_theme/assets/css/custom/layout/product.css:737 – height var(--spacing-13) 52px fixed (not --control-h), r-sm !important, border none, font-family literal 'Sora', shadow-sm, hover translateY(-1px)<br>`#product .btn-login-to-see` themes/m4p_theme/assets/css/custom/layout/product.css:469 – height var(--spacing-12) 48px fixed, padding 0 22px, r-sm, no border<br>`.hd-btn` themes/m4p_theme/assets/css/custom/layout/header.css:24 – min-height var(--tap) 44px, padding 0 18px, 1px border, r-md 6px, fs-14, hover --accent-dark<br>`.m4p-mp__add` themes/m4p_theme/assets/css/custom/layout/megamenu.css:221 – min-height 36px literal, 1px border, r-md, font 13.5px<br>`.m4p-ss__add` modules/m4p_searchsuggest/views/css/front.css:453 – min-height var(--spacing-8) 32px, 1px border, r-md, in-cart state accent-wash<br>`.slider-cta` themes/m4p_theme/assets/css/custom/layout/image-slider.css:63 – padding var(--spacing-3) var(--spacing-6) (no height token), 1px border, r-sm, fs-14, hover white bg + black border + translateX(3px); ps_imageslider, not on the home page now<br>`:is(#checkout,…) .one-page-checkout .opc-cta / .checkout-step .btn-primary` themes/m4p_theme/assets/css/custom/layout/checkout.css:368 – border-radius var(--spacing-3) 12px (spacing token used as radius), padding 14px 26px, fs-14<br>`#authentication … .page-content button[type="submit"].btn-primary` themes/m4p_theme/assets/css/custom/layout/auth.css:225 – full width, min height var(--control-h), fs-15<br>`#open_add_products_from_file.btn` modules/m4p_b2b/views/css/m4p_b2b.css:122 – graphite #1f2937 (--m4p-ink), radius .5rem, padding .62rem 1.3rem, hover translateY(-1px) – not theme colours<br>`.cart-detailed-actions .btn-primary` modules/m4p_b2b/views/css/m4p_b2b.css:540 – m4p_b2b cart CTA override<br>`.m4p-cookies__btn--primary` modules/m4p_cookies/views/css/cookies.css:190 – module palette #232f3e, radius 10px, min-width 150px, padding 11px 24px, fw 700<br>`#cart .btn-secondary.h-100 (promo submit)` themes/m4p_theme/assets/css/custom/layout/checkout.css:599 – secondary class painted as primary (accent !important), radius var(--spacing-2) 8px !important |

```html
<button class="btn btn-primary" type="button"><svg class="m4p-icon" width="18" height="18" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><use href="#i-shopping-cart"></use></svg>Dodaj do koszyka</button>
<button class="btn btn-primary btn-sm" type="button">Dodaj</button>
<button class="btn btn-primary btn-lg" type="button">Złóż zamówienie</button>
<button class="btn btn-primary" type="button" disabled>Niedostępne</button>
```

### Button – secondary / outline (buttons)

| | |
|---|---|
| Class | `.btn.btn-outline-primary` themes/m4p_theme/assets/css/custom/layout/buttons.css:45<br>`.btn.btn-secondary, .btn.btn-outline-secondary, .btn.btn-ghost` themes/m4p_theme/assets/css/custom/layout/buttons.css:61<br>`.btn-outline-primary (graphite vars, lose to the theme two-class rule)` modules/m4p_b2b/views/css/m4p_b2b.css:57<br>`.btn-secondary:hover / .btn-outline-*:hover { color:#fff !important }` modules/m4p_b2b/views/css/m4p_b2b.css:183 |
| Context | none (theme.css required for the .btn base) |
| Variants | outline-primary (accent border, fills --accent on hover) / secondary = outline-secondary = ghost (--text border, fills --text on hover) |
| Sizes | same box as primary: min-height var(--control-h) / var(--control-h-sm); border 1.5px; rendered radius 0.5rem (m4p_b2b.css) |
| Tokens | outline-primary: text/border var(--accent), hover bg var(--accent) text var(--white), active var(--accent-hover). secondary: text/border var(--text), hover bg var(--text), disabled text var(--text-2) border var(--border) |
| States in CSS | hover, active, disabled, focus-visible |
| Missing states | loading |
| Other implementations | `.module-products__buttons .btn, .btn-outline-primary` themes/m4p_theme/assets/css/custom/layout/home.css:259 – height var(--spacing-11) 44px fixed, padding 0 26px, border 1px (not 1.5), r-sm, fs-14, hover adds shadow-md<br>`#product .btn-wishlist` themes/m4p_theme/assets/css/custom/layout/product.css:1220 – height var(--spacing-13) 52px, border 1.5px var(--border) (not --text/--accent), r-sm, fs-13, hover accent<br>`.hd a.hd-btn--ghost` themes/m4p_theme/assets/css/custom/layout/header.css:34 – 44px, 1px accent border, r-md, hover bg --accent-wash (not filled)<br>`.btn-continue-shopping` modules/m4p_b2b/views/css/m4p_b2b.css:73 – white bg, 1px #e7e9ec border, radius .5rem, padding .62rem 1.15rem, graphite text, Material icon<br>`.m4p-cookies__btn--secondary` modules/m4p_cookies/views/css/cookies.css:202 – border #ddd, radius 10px, hover #f6f6f6 – module palette |

```html
<a class="btn btn-outline-primary" href="#">Zaloguj się</a>
<button class="btn btn-secondary" type="button">Anuluj</button>
<button class="btn btn-outline-primary btn-sm" type="button">Pomocna</button>
```

### Button – ghost / text / link button (buttons)

| | |
|---|---|
| Class | `.btn.btn-link` themes/m4p_theme/assets/css/custom/layout/buttons.css:102<br>`.ps-facetedsearch .search-filters__clear-all` themes/m4p_theme/assets/css/custom/layout/filters.css:68<br>`.dw-back` themes/m4p_theme/assets/css/custom/layout/megamenu.css:323 |
| Context | .btn-link: none; .search-filters__clear-all needs .ps-facetedsearch ancestor |
| Variants | .btn-link (accent text, padding-x 0, min-height auto) / .btn-tertiary (Bootstrap only, unthemed: body-bg fill, used by facets clear-all, account-menu__back, sort dropdown) / .btn-ghost is an alias of .btn-secondary, not a text button |
| Sizes | .btn-link: min-height auto, padding-x 0, font fs-16 semibold; clear-all: fs-12 semibold, no padding |
| Tokens | var(--accent), hover var(--accent-hover) |
| States in CSS | hover |
| Missing states | focus-visible specific style (only the global outline), underline on hover, disabled, active |
| Other implementations | `.m4p-cookies__btn--ghost` modules/m4p_cookies/views/css/cookies.css:214 – muted #5a5a6a, underline on hover, padding 10px 16px<br>`.m4p-ss__h button (Wyczyść)` modules/m4p_searchsuggest/views/css/front.css:227 – searchsuggest group header text button<br>`.m4p-reorder__more` modules/m4p_homeintro/views/css/front.css:34 – underlined text button, module defaults |

```html
<button class="btn btn-link" type="button">Pokaż więcej</button>
<div class="ps-facetedsearch"><button class="search-filters__clear-all" type="button">Wyczyść wszystko</button></div>
```

### Button – danger (buttons)

| | |
|---|---|
| Class | `.btn.btn-danger` themes/m4p_theme/assets/css/custom/layout/buttons.css – white on var(--danger-strong), hover var(--danger); used to confirm deleting an address. Older: `.btn-danger:hover … color #fff !important (only hover text)` modules/m4p_b2b/views/css/m4p_b2b.css:190 |
| Context | none |
| Variants | Solid .btn.btn-danger (theme, 26.11). Before it the class fell back to Bootstrap theme.css (#ff4657 bg, black text). Destructive actions are icon buttons with a red hover (see duplicates). |
| Sizes | as .btn |
| Tokens | available tokens not used by any button: --danger, --danger-strong, --danger-rgb, --danger-border, --danger-light |
| States in CSS | hover (Bootstrap values) |
| Missing states | themed colours, focus, disabled |
| Other implementations | `.wishlist-products-container .wishlist-button-add:hover` themes/m4p_theme/assets/css/custom/layout/wishlist.css:341 – remove button: color --danger-strong, border --danger-border on hover<br>`.remove-from-cart` modules/m4p_b2b/views/css/m4p_b2b.css:522 – cart remove link, m4p_b2b palette |

```html
<button class="btn btn-danger" type="button">Usuń</button>
```

### Button – icon only (buttons)

| | |
|---|---|
| Class | `.rail-controls__button` themes/m4p_theme/assets/css/custom/layout/product-rails.css:31 |
| Context | none (.rail-controls wraps a pair) |
| Variants | one look in the theme sections; many local variants (see duplicates) |
| Sizes | var(--tap) 44px square, border 1px var(--border), radius var(--r-sm), bg var(--surface) |
| Tokens | text var(--text); hover border+text var(--accent); disabled opacity 0.4 |
| States in CSS | hover, disabled, focus-visible (global outline) |
| Missing states | active, is-hidden |
| Other implementations | `.products-carousel__arrow` themes/m4p_theme/assets/css/custom/layout/home.css:223 – 36px (--spacing-9) CIRCLE (50%), shadow-sm, hover fills --accent<br>`.listing-toolbar__view-btn` themes/m4p_theme/assets/css/custom/layout/listing.css:200 – 40px (--spacing-10), r-md, border --gray-border, icon --gray, .is-active fills --surface-dark<br>`.listing-toolbar__filter-btn (also .btn .btn-outline-primary)` themes/m4p_theme/assets/css/custom/layout/listing.css:224 – declared 40x40 r-md, but .btn min-height var(--control-h) makes it 40x48/52 and m4p_b2b .btn radius 8px wins (equal specificity, later)<br>`.hd-tool` themes/m4p_theme/assets/css/custom/layout/header.css:65 – header tool: min-height var(--spacing-14) 56px, no border, r-md, hover --carousel-bg (.hd scope)<br>`.hd-burger (<=719px)` themes/m4p_theme/assets/css/custom/layout/header.css:186 – var(--tap) square, r-md, no border<br>`.hd-pp-x (<=719px)` themes/m4p_theme/assets/css/custom/layout/header.css:205 – 40px, r-md, no border<br>`.m4p-ss__clear` modules/m4p_searchsuggest/views/css/front.css:104 – 36px, r-md, no border<br>`.product-miniature .wishlist-button-add` themes/m4p_theme/assets/css/product-miniature.css:79 – 32px CIRCLE, glass bg rgba(white,.9) + blur, reveal on card hover<br>`.wishlist-button-add.wishlist-button-product` themes/m4p_theme/assets/css/product-miniature.css:126 – 40px CIRCLE, product page<br>`.wishlist-products-container .wishlist-button-add` themes/m4p_theme/assets/css/custom/layout/wishlist.css:327 – 36px CIRCLE remove button<br>`.wishlist-products-container .product-miniature .wishlist-button-add--remove` themes/m4p_theme/assets/css/custom/layout/wishlist.css:350 – 32px CIRCLE<br>`#product .product__zoom` themes/m4p_theme/assets/css/custom/layout/product.css:103 – 40px CIRCLE, white, shadow rgba(0,0,0,.1) literal<br>`.product-images-modal .btn-close` themes/m4p_theme/assets/css/custom/layout/product.css:215 – 46px CIRCLE (42px <=767)<br>`.m4p-popup__close (module front.css)` modules/m4p_advancedpopup/views/css/front.css:39 – 40px CIRCLE (border-radius 50%); theme popup.css restyles colours but keeps the radius<br>`.m4p-about__toggle (module)` modules/m4p_homeabout/views/css/front.css:30 – 44px CIRCLE play/pause; theme home-about.css does not reset the radius<br>`.m4p-contact-widget__close` modules/m4p_contactwidget/views/css/widget.css:193 – 36px, r-md via --m4p-cw-radius-sm |

```html
<div class="rail-controls">
  <button class="rail-controls__button" type="button" aria-label="Poprzednie produkty"><svg class="m4p-icon" width="18" height="18" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><use href="#i-arrow-left"></use></svg></button>
  <button class="rail-controls__button" type="button" aria-label="Następne produkty"><svg class="m4p-icon" width="18" height="18" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><use href="#i-arrow-right"></use></svg></button>
</div>
```

### Button – on photo / dark band (buttons)

| | |
|---|---|
| Class | `.m4p-hero__cta.btn` themes/m4p_theme/assets/css/custom/layout/home-hero.css:94<br>`.m4p-hero__cta--secondary.btn` themes/m4p_theme/assets/css/custom/layout/home-hero.css:107<br>`.m4p-hero .btn:focus-visible` themes/m4p_theme/assets/css/custom/layout/home-hero.css:113<br>`.m4p-hf__cta.btn` themes/m4p_theme/assets/css/custom/layout/home-onboarding.css:30<br>`.m4p-hb__cta.btn` themes/m4p_theme/assets/css/custom/layout/home-banners.css:86<br>`.btn.btn-dark-ghost (unused in templates)` themes/m4p_theme/assets/css/custom/layout/buttons.css:90<br>`.btn.btn-light (unused in templates)` themes/m4p_theme/assets/css/custom/layout/buttons.css:78 |
| Context | .m4p-hero (dark bg #1c1c1a from m4p_heroslider front.css) for the focus ring; any dark band (.section--dark / --surface-dark) for display |
| Variants | signal CTA (.m4p-hero__cta, .m4p-hf__cta) / outline white 0.7 (.m4p-hero__cta--secondary) / white solid (.m4p-hb__cta) / .btn-dark-ghost / .btn-light |
| Sizes | .btn-lg: min-height var(--control-h), padding-x var(--spacing-8); border 1.5px; radius rendered 8px (m4p_b2b .btn) although the slider arrows next to it use var(--r-sm) |
| Tokens | hero CTA bg/border var(--signal), text var(--text), hover var(--white); secondary border rgba(var(--white-rgb),0.7) text var(--white); hf CTA hover var(--signal-wash); focus outline 2px var(--signal) offset 3px |
| States in CSS | hover, focus-visible (signal outline) |
| Missing states | active, disabled, hover for .m4p-hero__cta--secondary (inherits the signal→white hover of .m4p-hero__cta) |

```html
<section class="m4p-hero" style="padding:32px">
  <div class="m4p-hero__actions">
    <a class="m4p-hero__cta btn btn-lg" href="#">Zobacz ofertę</a>
    <a class="m4p-hero__cta m4p-hero__cta--secondary btn btn-lg" href="#">Załóż konto</a>
  </div>
</section>
<div class="section--dark" style="padding:32px"><a class="btn btn-dark-ghost" href="#">Dark ghost</a> <a class="btn btn-light" href="#">Light</a></div>
```

### Link styles (buttons)

| | |
|---|---|
| Class | `a` themes/m4p_theme/assets/css/custom/globals.css:58<br>`a (m4p_b2b: color var(--m4p-ink) #1f2937)` modules/m4p_b2b/views/css/m4p_b2b.css:33<br>`.link-arrow` themes/m4p_theme/assets/css/custom/globals.css:137<br>`.product-section__all, .home-tabs__all` themes/m4p_theme/assets/css/custom/layout/product-rails.css:73 |
| Context | none |
| Variants | plain a / "see all" underlined link (.product-section__all, .home-tabs__all, .m4p-deal__all) / .link-arrow / in-content underlined (.doc__content a:not(.btn)) |
| Sizes | .product-section__all min-height var(--tap), underline 1px offset 3px; .link-arrow fs-15 semibold |
| Tokens | globals: var(--accent) / hover var(--accent-hover), BUT m4p_b2b.css `a{color:#1f2937}` loads later with equal specificity, so plain links render graphite, not accent |
| States in CSS | hover |
| Missing states | visited, focus-visible specific style, underline convention is inconsistent |
| Other implementations | `.m4p-deal__all` themes/m4p_theme/assets/css/custom/layout/home-deal.css:12 – same as .product-section__all, repeated<br>`.m4p-mega__all` themes/m4p_theme/assets/css/custom/layout/megamenu.css:118 – accent !important, display font fs-18, underline only on hover<br>`.m4p-hb__tile-link` themes/m4p_theme/assets/css/custom/layout/home-banners.css:124 – accent, no underline, min-height --tap<br>`.doc__content a:not(.btn)` themes/m4p_theme/assets/css/custom/layout/doc.css:112 – underline 1px<br>`.m4p-popup__note a` themes/m4p_theme/assets/css/custom/layout/popup.css:98 – underline offset 3px semibold |

```html
<p>Tekst z <a href="#">linkiem</a>.</p>
<a class="product-section__all" href="#">Zobacz wszystkie <svg class="m4p-icon" width="16" height="16" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><use href="#i-arrow-right"></use></svg></a>
<a class="link-arrow" href="#">Więcej</a>
```

### Text input (forms)

| | |
|---|---|
| Class | `.form-control, .form-select` themes/m4p_theme/assets/css/custom/layout/forms.css:1<br>`.form-control::placeholder` themes/m4p_theme/assets/css/custom/layout/forms.css:15<br>`.form-control:hover` themes/m4p_theme/assets/css/custom/layout/forms.css:17<br>`.form-control:focus` themes/m4p_theme/assets/css/custom/layout/forms.css:20<br>`.form-control, .form-select (m4p_b2b: radius .5rem, border #e7e9ec, graphite focus)` modules/m4p_b2b/views/css/m4p_b2b.css:362 |
| Context | none |
| Variants | default / .is-invalid / .has-error / placeholder |
| Sizes | min-height var(--control-h) 48/52px; padding 0 var(--spacing-4); border 1px; font var(--fs-16); radius declared var(--r-sm), rendered 0.5rem (m4p_b2b.css later, equal specificity) |
| Tokens | bg var(--surface); border var(--gray-border) → rendered #e7e9ec (--m4p-line); hover var(--gray); focus border var(--accent) + var(--focus-ring) → rendered graphite #1f2937 + rgba(31,41,55,.12) from m4p_b2b; placeholder var(--text-placeholder) |
| States in CSS | hover, focus, error (.is-invalid, .has-error) |
| Missing states | disabled/readonly (Bootstrap default), valid/success, focus-visible distinct from focus |
| Other implementations | `.newsletter__input.form-control` themes/m4p_theme/assets/css/custom/layout/newsletter.css:59 – height var(--control-h), border var(--border), r-sm (beats m4p_b2b)<br>`.m4p-contact-widget__input.form-control` themes/m4p_theme/assets/css/custom/layout/contact-widget.css:33 – height var(--tap) 44px, min-height 0, fs-15<br>`:is(#cart,#checkout,…) .block-promo .form-control` themes/m4p_theme/assets/css/custom/layout/checkout.css:677 – height var(--input-height, 48px) !important (undefined token, literal fallback), border none inside a radius-8px input-group<br>`.ps-facetedsearch .search-filters__price-input` themes/m4p_theme/assets/css/custom/layout/filters.css:331 – price range box, r-sm<br>`.m4p-ss__input` modules/m4p_searchsuggest/views/css/front.css:74 – borderless input inside the search form |

```html
<div class="mb-3">
  <label class="form-label" for="ds-email">E-mail</label>
  <input class="form-control" id="ds-email" type="email" placeholder="jan@firma.pl">
  <p class="form-text">Na ten adres wyślemy potwierdzenie.</p>
</div>
```

### Password field (forms)

| | |
|---|---|
| Class | `.m4p-password` themes/m4p_theme/assets/css/custom/layout/password-field.css:3<br>`.m4p-password__input` themes/m4p_theme/assets/css/custom/layout/password-field.css:8<br>`.m4p-password__toggle` themes/m4p_theme/assets/css/custom/layout/password-field.css:13<br>`.m4p-password__toggle:is(:hover, [aria-pressed="true"])` themes/m4p_theme/assets/css/custom/layout/password-field.css:31<br>`.m4p-password-meter` themes/m4p_theme/assets/css/custom/layout/password-field.css:48<br>`.m4p-password-meter__bars` themes/m4p_theme/assets/css/custom/layout/password-field.css:55<br>`.m4p-password-meter__text` themes/m4p_theme/assets/css/custom/layout/password-field.css:80 |
| Context | none. Text input followed by the toggle: <div class="m4p-password"><input class="form-control m4p-password__input" type="password"><button type="button" class="m4p-password__toggle" data-ps-action="toggle-password" data-text-show data-text-hide aria-label aria-controls aria-pressed="false"><svg eye 18></button></div>. The button must stay right after the input (src/js/visible-password.ts toggles its previous sibling). Rendered by _partials/form-fields.tpl for every password field. |
| Variants | current password (login) / new password (registration, identity): strength meter .m4p-password-meter under the field, data-level 0 empty, 1 too short, 2 below the shop's minimum score, 3 good, 4 strong |
| Sizes | input from Text input (var(--control-h)); padding-right var(--control-h-sm) + var(--spacing-2); toggle var(--control-h-sm) 40×40, var(--spacing-1) from the right edge, centred vertically, radius var(--r-sm); eye icon 18 px; meter: 4 bars var(--spacing-1) high, gap var(--spacing-1), radius var(--r-xs), var(--spacing-2) under the input; help line fs-13 |
| Tokens | toggle var(--text-2), hover and pressed var(--accent); focus ring 2px var(--accent); transition var(--duration); meter bars var(--border-soft), level 1 var(--danger-strong), 2 var(--signal), 3–4 var(--success); help line var(--text-2) |
| States in CSS | hover, pressed (aria-pressed=true, password shown, label Hide password), focus-visible, invalid (Bootstrap validation icon hidden, border keeps the state), strength levels 0–4 (data-level on .m4p-password-meter, text from data-text-<level>; templates/components/password-policy-template.tpl, src/js/components/usePasswordPolicy.ts) |
| Missing states | disabled |
| Other implementations | `#password .page-content .input-group .btn` themes/m4p_theme/assets/css/custom/layout/auth.css:124 – customer/password-new.tpl keeps its own input-group markup (44 px button, --r-md); moves to .m4p-password with section 5 |

Used on the login form, registration, identity and checkout (every password field from form-fields.tpl).

```html
<div class="mb-3" style="max-width:430px">
  <label class="form-label" for="ds-pw">Hasło</label>
  <div class="m4p-password"><input class="form-control m4p-password__input" id="ds-pw" type="password" value="sekret123"><button type="button" class="m4p-password__toggle" aria-label="Pokaż hasło" aria-pressed="false" aria-controls="ds-pw"><svg class="m4p-icon" width="18" height="18" viewBox="0 0 24 24" aria-hidden="true"><use href="#i-eye"></use></svg></button></div>
</div>
```

### Search field (header search + suggestions) (forms)

| | |
|---|---|
| Class | `.m4p-ss` modules/m4p_searchsuggest/views/css/front.css:8<br>`.m4p-ss__form` modules/m4p_searchsuggest/views/css/front.css:50<br>`.m4p-ss__form:focus-within` modules/m4p_searchsuggest/views/css/front.css:61<br>`.m4p-ss__input` modules/m4p_searchsuggest/views/css/front.css:74<br>`.m4p-ss__go` modules/m4p_searchsuggest/views/css/front.css:121<br>`.m4p-ss__list` modules/m4p_searchsuggest/views/css/front.css:149<br>`.m4p-ss__q` modules/m4p_searchsuggest/views/css/front.css:241<br>`.m4p-ss__p` modules/m4p_searchsuggest/views/css/front.css:299<br>`.m4p-ss__chips a` modules/m4p_searchsuggest/views/css/front.css:280<br>`.m4p-ss .m4p-ss__all` modules/m4p_searchsuggest/views/css/front.css:490<br>`.m4p-ss__none` modules/m4p_searchsuggest/views/css/front.css:511<br>`.hd-srch` themes/m4p_theme/assets/css/custom/layout/header.css:62 |
| Context | .m4p-ss (module root; reads theme tokens with fallbacks). In the shop it sits in .hd .hd-srch; the dropdown is absolute below the form – give the demo container position:relative and room below. Remove [hidden] from .m4p-ss__list to show it. |
| Variants | empty-query panel (popular phrases, recent chips, ordered products) / results (categories + products + "all") / no results (.m4p-ss__none) / guest row (.m4p-ss__login) / added (.m4p-ss__p.is-added) |
| Sizes | form height var(--spacing-12) 48px fixed (input family is var(--control-h) 52px on >=768); radius var(--r-md); submit inset 4px, radius var(--r-sm); dropdown radius var(--r-lg), padding var(--spacing-2), width min(980px, 100vw-64px), columns 300px / 1fr; chips 34px r-md; qty 32px; add 32px; "all" row 44px |
| Tokens | form border var(--border) → focus var(--accent) + 1px ring; submit var(--accent) hover var(--accent-dark); list shadow literal 0 4px 8px -2px rgb(28 28 26/.1), 0 24px 48px -16px rgb(28 28 26/.32) (same as header --hd-pop-shadow, defined twice); hover rows var(--carousel-bg) |
| States in CSS | focus-within, hover, is-active (keyboard), focus-visible, disabled (add), is-added, error (.m4p-ss__err), empty (.m4p-ss__none) |
| Missing states | loading (no spinner while fetching) |

```html
<div class="m4p-ss" style="max-width:720px">
  <form class="m4p-ss__form" role="search" action="#">
    <label class="m4p-ss__label" for="ds-q"><svg class="m4p-icon" width="22" height="22" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><use href="#i-search"></use></svg><span class="m4p-ss__sr">Szukaj produktów</span></label>
    <input class="m4p-ss__input" id="ds-q" type="search" value="mąka" role="combobox" aria-expanded="true" placeholder="Szukaj po nazwie lub indeksie">
    <button class="m4p-ss__clear" type="button" aria-label="Wyczyść"><svg class="m4p-icon" width="18" height="18" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><use href="#i-x"></use></svg></button>
    <button class="m4p-ss__go" type="submit">Szukaj</button>
  </form>
  <div class="m4p-ss__list" role="listbox">
    <div class="m4p-ss__col"><div class="m4p-ss__g" role="group"><p class="m4p-ss__h"><span>Szukaj w kategorii</span></p>
      <a class="m4p-ss__q is-active" role="option" href="#"><svg class="m4p-icon" width="18" height="18" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><use href="#i-search"></use></svg><span><b>mąka</b> w: Mąki</span><small>(12)</small></a></div></div>
    <div class="m4p-ss__col"><div class="m4p-ss__g" role="group"><p class="m4p-ss__h"><span>Produkty</span></p><ul>
      <li class="m4p-ss__p" role="option"><span class="m4p-ss__i"><span aria-hidden="true">M</span></span><a class="m4p-ss__a" href="#"><span class="m4p-ss__n"><mark>Mąka</mark> pszenna typ 650</span><span class="m4p-ss__m"><span class="m4p-ss__ref">MK-650</span> | 25 kg</span></a>
        <span class="m4p-ss__pr"><b>89,00 zł</b> <small>/ worek</small></span>
        <div class="m4p-ss__qa"><span class="m4p-ss__qty"><button type="button" aria-label="Mniej"><svg class="m4p-icon" width="18" height="18" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><use href="#i-minus"></use></svg></button><input type="text" value="1" aria-label="Ilość"><button type="button" aria-label="Więcej"><svg class="m4p-icon" width="18" height="18" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><use href="#i-plus"></use></svg></button></span><button class="m4p-ss__add" type="button">Dodaj</button></div></li>
    </ul></div><a class="m4p-ss__all" role="option" href="#">Pokaż wszystkie wyniki (24)<svg class="m4p-icon" width="18" height="18" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><use href="#i-chevron-right"></use></svg></a></div>
  </div>
</div>
```

### Textarea (forms)

| | |
|---|---|
| Class | `textarea.form-control` themes/m4p_theme/assets/css/custom/layout/forms.css:13 |
| Context | none |
| Variants | single (inherits .form-control) |
| Sizes | as .form-control + padding-block var(--spacing-3); radius rendered 8px (m4p_b2b) |
| Tokens | as text input |
| States in CSS | hover, focus, error |
| Missing states | disabled, character counter, resize rule |
| Other implementations | `:is(#checkout,…) .one-page-checkout .opc-textarea` themes/m4p_theme/assets/css/custom/layout/checkout.css:135 – border 1.5px var(--border), r-md<br>`.opc-textarea` modules/m4p_b2b/views/css/m4p_b2b.css:656 – border 1px #e7e9ec, radius .5rem<br>`.m4p-thread__form textarea` modules/m4p_customermanager/views/css/front.css:70 – customer manager thread, module defaults |

```html
<label class="form-label" for="ds-msg">Wiadomość</label>
<textarea class="form-control" id="ds-msg" rows="4" placeholder="Opisz zamówienie"></textarea>
```

### Select (native) (forms)

| | |
|---|---|
| Class | `.form-select (shared with .form-control)` themes/m4p_theme/assets/css/custom/layout/forms.css:2<br>`.form-select:hover` themes/m4p_theme/assets/css/custom/layout/forms.css:18<br>`.form-select (m4p_b2b radius .5rem)` modules/m4p_b2b/views/css/m4p_b2b.css:363 |
| Context | none (chevron image from theme.css .form-select) |
| Variants | native only – the theme has NO custom listbox |
| Sizes | as text input: min-height var(--control-h), r rendered 8px |
| Tokens | as text input |
| States in CSS | hover, focus |
| Missing states | error style for .form-select, disabled, custom listbox |
| Other implementations | `#product .product-variant .form-select` themes/m4p_theme/assets/css/custom/layout/product.css:501 – height 46px literal, r-md, border 1.5px var(--border), fs-14, max-width 280px<br>`:is(#checkout,…) .opc-form .form-select` themes/m4p_theme/assets/css/custom/layout/checkout.css:157 – height 50px literal, border 1.5px, r-md |

```html
<label class="form-label" for="ds-sel">Województwo</label>
<select class="form-select" id="ds-sel"><option>mazowieckie</option><option>małopolskie</option></select>
```

### Dropdown / combobox (forms)

| | |
|---|---|
| Class | `.products__sort-dropdown` themes/m4p_theme/assets/css/custom/layout/listing.css:121<br>`.products__sort-dropdown-button` themes/m4p_theme/assets/css/custom/layout/listing.css:127<br>`.products__sort-dropdown .dropdown-menu` themes/m4p_theme/assets/css/custom/layout/listing.css:168<br>`.products__sort-dropdown .dropdown-item` themes/m4p_theme/assets/css/custom/layout/listing.css:178<br>`.products__sort-dropdown .dropdown-item.current` themes/m4p_theme/assets/css/custom/layout/listing.css:191 |
| Context | none for desktop; the <=767px override (42px !important) is unscoped too. Bootstrap dropdown JS/CSS from theme.css; add .show to .dropdown-menu to render it open. |
| Variants | sort dropdown (Bootstrap dropdown) / combobox = header search (see Search field) |
| Sizes | button padding 9px 14px, fs-13 semibold, but .btn min-height var(--control-h) applies (48/52px); <=767px height 42px !important is still beaten by that min-height; radius declared r-md, rendered 8px on desktop (m4p_b2b .btn later), r-md !important on mobile; menu r-md, padding 6px, shadow-md, width var(--sort-dropdown-w) 300px; items r-sm |
| Tokens | button border var(--gray-border), hover/focus border var(--accent); item hover rgba(var(--accent-rgb),0.06) text var(--accent); current bg var(--accent) text var(--white); mobile border rgb(225,230,235) and #fff literals |
| States in CSS | hover, focus-visible, current, expanded |
| Missing states | disabled item, keyboard-active item style |
| Other implementations | `.wishlist-products-container .select-title` themes/m4p_theme/assets/css/custom/layout/wishlist.css:90 – wishlist sort trigger, separate implementation<br>`.wishlist-products-container .select-list` themes/m4p_theme/assets/css/custom/layout/wishlist.css:136 – wishlist sort item |

```html
<div class="products__sort-dropdown dropdown">
  <button class="products__sort-dropdown-button btn btn-outline-tertiary dropdown-toggle" type="button" aria-expanded="true"><span class="products__sort-dropdown-label">Trafność</span></button>
  <div class="dropdown-menu show" style="position:static">
    <a class="dropdown-item current" href="#">Trafność</a>
    <a class="dropdown-item" href="#">Nazwa A–Z</a>
    <a class="dropdown-item" href="#">Cena rosnąco</a>
  </div>
</div>
```

### Checkbox (forms)

| | |
|---|---|
| Class | `.form-check` themes/m4p_theme/assets/css/custom/layout/forms.css:38<br>`.form-check > .form-check-input` themes/m4p_theme/assets/css/custom/layout/forms.css:56<br>`.form-check > .form-check-label` themes/m4p_theme/assets/css/custom/layout/forms.css:62<br>`.form-check-input` themes/m4p_theme/assets/css/custom/layout/forms.css:56<br>`.form-check-input:checked` themes/m4p_theme/assets/css/custom/layout/forms.css:76<br>`.form-check-input:focus` themes/m4p_theme/assets/css/custom/layout/forms.css:77 |
| Context | none (check glyph and appearance from theme.css) |
| Variants | default (label fs-14) / .form-check--consent and GDPR/newsletter fields (fs-13) |
| Sizes | box var(--check-size) 18px, radius var(--r-xs) 2px, grid column gap var(--spacing-3) |
| Tokens | border var(--gray); checked bg+border var(--accent); focus border var(--accent) + var(--focus-ring); label var(--text-4) |
| States in CSS | checked, focus |
| Missing states | hover (except facets), disabled, indeterminate, error |
| Other implementations | `.ps-facetedsearch .form-check-input` themes/m4p_theme/assets/css/custom/layout/filters.css:181 – radius var(--r-sm) (not r-xs), border 1.5px var(--gray-border), own check SVG, hover accent<br>`:is(#checkout,…) #conditions-to-approve input[type="checkbox"]` themes/m4p_theme/assets/css/custom/layout/checkout.css:866 – 16px (--spacing-4) !important, r-sm !important, border var(--border)<br>`:is(#checkout,…) .opc-shipping-toggle input[type=checkbox]:checked` themes/m4p_theme/assets/css/custom/layout/checkout.css:425 – checkout toggle checkbox, accent !important<br>`.one-page-checkout .opc-shipping-toggle input[type=checkbox]` modules/m4p_b2b/views/css/m4p_b2b.css:713 – m4p_b2b re-skin<br>`.m4p-contact-widget__consent input` modules/m4p_contactwidget/views/css/widget.css:408 – 16px, module |

```html
<div class="form-check">
  <input class="form-check-input" type="checkbox" id="ds-c1" checked>
  <label class="form-check-label" for="ds-c1">Zapamiętaj mnie</label>
</div>
<div class="form-check form-check--consent">
  <input class="form-check-input" type="checkbox" id="ds-c2">
  <label class="form-check-label" for="ds-c2">Akceptuję regulamin</label>
</div>
```

### Radio (forms)

| | |
|---|---|
| Class | `.form-check-input[type="radio"]` themes/m4p_theme/assets/css/custom/layout/forms.css:75 |
| Context | none |
| Variants | native radio / variant pills on the product page / radio cards in checkout / colour swatches |
| Sizes | 18px, radius 50% (legitimately round) |
| Tokens | as checkbox |
| States in CSS | checked, focus |
| Missing states | hover, disabled |
| Other implementations | `#product .product-variant__radio label` themes/m4p_theme/assets/css/custom/layout/product.css:520 – pill-like button: padding var(--spacing-3) 14px, min-width var(--spacing-14), r-md, border 1.5px var(--border); checked accent border + rgba(accent,.05)<br>`:is(#checkout,…) .one-page-checkout .opc-option` themes/m4p_theme/assets/css/custom/layout/checkout.css:212 – radio card: border 1.5px var(--border), r-md; checked bg var(--surface-active)<br>`.opc-option` modules/m4p_b2b/views/css/m4p_b2b.css:588 – radio card in m4p_b2b: border 1px #e7e9ec, radius .6rem<br>`#product .input-color__label .color` themes/m4p_theme/assets/css/custom/layout/product.css:548 – colour swatch 40px SQUARE r-md, border 2px<br>`.ps-facetedsearch .color-sm` themes/m4p_theme/assets/css/custom/layout/filters.css:248 – colour swatch 22px ROUND<br>`.product-miniature__variants .color` themes/m4p_theme/assets/css/product-miniature.css:311 – colour swatch 16px ROUND |

```html
<div class="form-check">
  <input class="form-check-input" type="radio" name="ds-r" id="ds-r1" checked>
  <label class="form-check-label" for="ds-r1">Kurier</label>
</div>
<div class="form-check">
  <input class="form-check-input" type="radio" name="ds-r" id="ds-r2">
  <label class="form-check-label" for="ds-r2">Odbiór osobisty</label>
</div>
```

### Switch / toggle (forms)

| | |
|---|---|
| Class | `.m4p-switch` themes/m4p_theme/assets/css/custom/layout/switch.css:2<br>`.m4p-switch__track` themes/m4p_theme/assets/css/custom/layout/switch.css:29<br>`.m4p-switch__track::after (knob)` themes/m4p_theme/assets/css/custom/layout/switch.css:38<br>`.m4p-cookies__toggle` modules/m4p_cookies/views/css/cookies.css:269<br>`.m4p-contact-widget__switch (segmented)` modules/m4p_contactwidget/views/css/widget.css:318 |
| Context | none. A real checkbox with role="switch" inside the label, followed by the track span: <label class="m4p-switch"><input type="checkbox" role="switch"><span class="m4p-switch__track" aria-hidden="true"></span>Label</label>. Only for a setting that applies at once; a choice sent with a form stays a checkbox. |
| Variants | on / off / disabled |
| Sizes | track 40×24 px, radius var(--r-sm); knob 18 px, radius var(--r-xs), 3 px inset; label fs-14, gap var(--spacing-3) |
| Tokens | off var(--border), hover var(--gray); on var(--accent), hover var(--accent-dark); knob var(--white) with var(--shadow-sm); focus ring 2px var(--accent) |
| States in CSS | checked, hover, focus-visible (ring on the track), disabled (55% opacity), prefers-reduced-motion (no knob slide) |
| Missing states | – |
| Other implementations | `.m4p-cookies__toggle` modules/m4p_cookies/views/css/cookies.css:269 – cookie banner's own pill switch in module colours; moves to .m4p-switch with the cookie banner C redesign (TODO.md)<br>`.m4p-contact-widget__switch` modules/m4p_contactwidget/views/css/widget.css:318 – two-option segmented choice (radiogroup), not an on/off switch – stays |

```html
<label class="m4p-switch"><input type="checkbox" role="switch" checked disabled><span class="m4p-switch__track" aria-hidden="true"></span>Niezbędne – zawsze włączone</label><br>
<label class="m4p-switch"><input type="checkbox" role="switch" checked><span class="m4p-switch__track" aria-hidden="true"></span>Analityczne</label><br>
<label class="m4p-switch"><input type="checkbox" role="switch"><span class="m4p-switch__track" aria-hidden="true"></span>Marketingowe</label>
```

### Quantity stepper (qty-input component) (forms)

| | |
|---|---|
| Class | `:is(.product-miniature__form, .m4p-deal__form) .quantity-button__group` themes/m4p_theme/assets/css/product-miniature.css:374<br>`:is(…) .quantity-button__group .btn` themes/m4p_theme/assets/css/product-miniature.css:385<br>`:is(…) .form-control` themes/m4p_theme/assets/css/product-miniature.css:401<br>`#product .product-actions__quantity .quantity-button__group` themes/m4p_theme/assets/css/custom/layout/product.css:695<br>`#cart .quantity-button__group input.js-cart-line-product-quantity` themes/m4p_theme/assets/css/custom/layout/checkout.css:705<br>`.quantity-button__group (gap .25rem)` modules/m4p_b2b/views/css/m4p_b2b.css:383 |
| Context | REQUIRED: .product-miniature__form or .m4p-deal__form (card/deal), #product .product-actions__quantity (product page) or #cart (cart). Without it the markup renders as a Bootstrap input-group of full-height .btn (48/52px, 8px radius). |
| Variants | card (grid 32px / 1fr / 32px, 44px) / product page (52px, 1.5px border, 44px buttons) / cart (46px input) |
| Sizes | card: height var(--tap) 44px, border 1px var(--border), r-sm, buttons 32px wide; product: height var(--spacing-13) 52px, border 1.5px, r-sm, buttons var(--spacing-11), input var(--spacing-12). Note: forms.css/buttons.css min-height var(--control-h) is not reset on the inner .btn/.form-control, so in the 44px card group they are taller than the box and get clipped by overflow:hidden |
| Tokens | bg var(--surface); text var(--text); product buttons hover var(--accent) |
| States in CSS | hover (product page), disabled (min reached; Bootstrap opacity), confirm/cancel icons + spinner markup (.confirmation, .spinner-border – unstyled by theme) |
| Missing states | focus-within on the group, hover on card buttons, loading style, error |
| Other implementations | `.hd-qty` themes/m4p_theme/assets/css/custom/layout/header.css:37 – mini cart: height var(--spacing-9) 36px (32px in .hd-mc-r), r-md, buttons 30px bg var(--carousel-bg)<br>`.m4p-qty` themes/m4p_theme/assets/css/custom/layout/megamenu.css:188 – mega panel: identical copy of .hd-qty (36px, r-md, 30px buttons)<br>`.m4p-ss__qty` modules/m4p_searchsuggest/views/css/front.css:415 – search: height var(--spacing-8) 32px, r-md<br>`.m4p-reorder__qty` themes/m4p_theme/assets/css/custom/layout/home-intro.css:182 – reorder table: 40px (module) , border var(--border), r-sm<br>`.m4p-reorder__qty (module)` modules/m4p_homeintro/views/css/front.css:29 – height 40px, border #ccc literal<br>`.m4p-deal__qty (module default)` modules/m4p_dealofday/views/css/front.css:35 – 44px, 1px currentColor, radius 4px literal |

```html
<form class="product-miniature__form">
  <div class="quantity-button js-quantity-button">
    <div class="quantity-button__group input-group">
      <button class="btn decrement btn-square-icon js-decrement-button" type="button" aria-label="Zmniejsz ilość"><svg class="m4p-icon" width="18" height="18" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><use href="#i-minus"></use></svg></button>
      <input class="form-control" type="text" inputmode="numeric" pattern="[0-9]+" value="1" min="1" aria-label="Ilość">
      <button class="btn increment btn-square-icon js-increment-button" type="button" aria-label="Zwiększ ilość"><svg class="m4p-icon" width="18" height="18" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><use href="#i-plus"></use></svg></button>
    </div>
  </div>
</form>
```

### File input / drop zone (forms)

| | |
|---|---|
| Class | `#send_addproductfromfile_form … .form-group .form-control-label (drop area)` modules/m4p_b2b/views/css/m4p_b2b.css:813 |
| Context | GAP in the theme. Only m4p_b2b.css re-skins the third-party "add products from file" form: needs #send_addproductfromfile_form .send_addproductfromfile_form_content .form-group. |
| Variants | none in theme |
| Sizes | m4p_b2b: border 2px dashed, radius .75rem !important |
| Tokens | bg #f7f8f9, border #e7e9ec, hover bg #fff border #1f2937 – m4p_b2b literals, not theme tokens |
| States in CSS | hover |
| Missing states | theme component, focus, dragover, error, file list |

```html
<form id="send_addproductfromfile_form"><div class="send_addproductfromfile_form_content"><div class="form-group">
  <label class="form-control-label" for="ds-file"><svg class="m4p-icon" width="18" height="18" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><use href="#i-download"></use></svg><p>Przeciągnij plik CSV lub kliknij</p></label>
  <input id="ds-file" type="file" hidden>
</div></div></form>
```

### Field label (forms)

| | |
|---|---|
| Class | `.form-label, .form-control-label` themes/m4p_theme/assets/css/custom/layout/forms.css:27 |
| Context | none |
| Variants | default / required marker (.col-form-label.required in checkout) |
| Sizes | fs-14 semibold, margin-bottom 6px |
| Tokens | var(--text) |
| States in CSS |  |
| Missing states | disabled |
| Other implementations | `#guest-tracking … .page-content .form-label` themes/m4p_theme/assets/css/custom/layout/auth.css:95 – auth label variant<br>`.m4p-popup__field label` themes/m4p_theme/assets/css/custom/layout/popup.css:57 – fs-13, var(--text-3)<br>`:is(#checkout,…) .one-page-checkout .opc-label` themes/m4p_theme/assets/css/custom/layout/checkout.css:188 – checkout label<br>`.m4p-contact-widget__field-label` modules/m4p_contactwidget/views/css/widget.css:358 – contact widget label<br>`#product .product-variant__legend` themes/m4p_theme/assets/css/custom/layout/product.css:498 – fs-13 semibold |

```html
<label class="form-label" for="ds-nip">NIP</label>
```

### Help text (forms)

| | |
|---|---|
| Class | `.help-block, .form-text` themes/m4p_theme/assets/css/custom/layout/forms.css:79 |
| Context | none |
| Variants | default / error (.has-error .help-block) |
| Sizes | fs-13, margin-top var(--spacing-1) |
| Tokens | var(--text-2) |
| States in CSS |  |
| Missing states |  |
| Other implementations | `.m4p-popup__note` themes/m4p_theme/assets/css/custom/layout/popup.css:93 – fs-13, var(--text-3)<br>`.m4p-contact-widget__form-note` modules/m4p_contactwidget/views/css/widget.css:310 – module note |

```html
<p class="form-text">Hasło musi mieć co najmniej 8 znaków.</p>
```

### Error state (field) (forms)

| | |
|---|---|
| Class | `.form-group.has-error .form-control, .form-control.is-invalid` themes/m4p_theme/assets/css/custom/layout/forms.css:86<br>`.form-group.has-error .form-control-label, .has-error .help-block, .invalid-feedback` themes/m4p_theme/assets/css/custom/layout/forms.css:91 |
| Context | none (.form-group.has-error or .is-invalid on the control) |
| Variants | field error |
| Sizes | ring 3px |
| Tokens | border var(--danger) #e02828 + ring rgba(var(--danger-rgb),0.18); text var(--danger-strong) #c0392b (two different reds) |
| States in CSS | error |
| Missing states | error + focus combination, icon |
| Other implementations | `.m4p-popup__field .form-control[aria-invalid="true"]` themes/m4p_theme/assets/css/custom/layout/popup.css:62 – border var(--danger-strong), no ring<br>`.m4p-contact-widget__input[aria-invalid="true"]` modules/m4p_contactwidget/views/css/widget.css:376 – module error border |

Client side: a form with novalidate and data-ps-action="required-fields" shows the same .m4p-field-error under each empty required field on submit (text from data-required-<field name>), sets aria-invalid and aria-describedby, focuses the first empty field and clears the error on input (src/js/required-fields.ts; used on the login form).

```html
<div class="form-group has-error">
  <label class="form-control-label" for="ds-err">E-mail</label>
  <input class="form-control is-invalid" id="ds-err" type="email" value="jan@">
  <div class="invalid-feedback d-block">Wpisz pełny adres e-mail.</div>
</div>
```

### Tabs (navigation)

| | |
|---|---|
| Class | `.home-tabs` themes/m4p_theme/assets/css/custom/layout/product-rails.css:87<br>`.home-tabs__tab` themes/m4p_theme/assets/css/custom/layout/product-rails.css:107<br>`.home-tabs:has(#home-tab-best:checked)` themes/m4p_theme/assets/css/custom/layout/product-rails.css:138<br>`#product .product__tabs-nav` themes/m4p_theme/assets/css/custom/layout/product.css:953<br>`#product .product__tab-btn` themes/m4p_theme/assets/css/custom/layout/product.css:959<br>`#product .product__tab-btn.active` themes/m4p_theme/assets/css/custom/layout/product.css:971 |
| Context | home tabs: radio inputs with the exact ids #home-tab-best / #home-tab-specials / #home-tab-new (selectors are id-based). Product tabs: #product ancestor. |
| Variants | home section tabs (CSS-only, radio) / product page tabs (JS .active) |
| Sizes | home tab height var(--tap) 44px, gap var(--spacing-6), 2px underline; product tab padding var(--spacing-4) var(--spacing-5), 2px underline, fs-14 semibold |
| Tokens | inactive var(--text-2), hover var(--text), active var(--text) + underline var(--accent); product bar border-bottom 1px var(--border) |
| States in CSS | hover, active/checked, focus-visible (home tabs: outline on label) |
| Missing states | product tab focus-visible specific, disabled |

```html
<section class="home-tabs">
  <input class="home-tabs__input" type="radio" name="ds-tab" id="home-tab-best" checked>
  <input class="home-tabs__input" type="radio" name="ds-tab" id="home-tab-new">
  <h2 class="home-tabs__title">Produkty</h2>
  <div class="home-tabs__tabs"><label class="home-tabs__tab" for="home-tab-best">Bestsellery</label><label class="home-tabs__tab" for="home-tab-new">Nowości</label></div>
  <div class="home-tabs__panel" data-home-tab="best"><a class="home-tabs__all" href="#">Zobacz wszystkie <svg class="m4p-icon" width="16" height="16" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><use href="#i-arrow-right"></use></svg></a></div>
</section>
<div id="product"><div class="product__tabs-nav"><button class="product__tab-btn active" type="button">Opis</button><button class="product__tab-btn" type="button">Specyfikacja</button></div></div>
```

### Segmented tabs (navigation)

| | |
|---|---|
| Class | `.m4p-segmented` themes/m4p_theme/assets/css/custom/layout/segmented.css:3<br>`.m4p-segmented__option` themes/m4p_theme/assets/css/custom/layout/segmented.css:12<br>`.m4p-segmented__option:is([aria-current="page"], [aria-selected="true"])` themes/m4p_theme/assets/css/custom/layout/segmented.css:37 |
| Context | none. Page switch: <nav class="m4p-segmented" aria-label="…"> with links <a class="m4p-segmented__option">, the current page with aria-current="page". Panel switch: role="tablist" with <button class="m4p-segmented__option" role="tab" aria-selected>. Two or three options of equal width. |
| Variants | page links (aria-current) / panel tabs (role=tab, aria-selected) |
| Sizes | track padding var(--spacing-1), radius var(--r-md); option min height var(--tap) 44px, radius var(--r-sm), fs-15 medium, active semibold |
| Tokens | track var(--carousel-bg) (#efefeb; the decision names --bg-2, not in tokens.css); option var(--text), hover var(--accent); active var(--surface) + var(--accent-dark) (decision: --accent-ink, same value, not in tokens.css) + shadow 0 1px 2px rgba(var(--surface-dark-rgb), .12); focus ring 2px var(--accent) |
| States in CSS | hover, current/selected, focus-visible |
| Missing states | disabled |
| Other implementations | `.m4p-contact-widget__switch` modules/m4p_contactwidget/views/css/widget.css:318 – two-option radio choice with a 1px outline and a divider instead of a track; candidate to move to .m4p-segmented |

Used on the login and registration pages (customer/_partials/auth-switch.tpl).

```html
<nav class="m4p-segmented" aria-label="Logowanie albo rejestracja" style="max-width:430px"><a class="m4p-segmented__option" href="#" aria-current="page">Mam konto</a><a class="m4p-segmented__option" href="#">Załóż konto</a></nav>
```

### Breadcrumb (navigation)

| | |
|---|---|
| Class | `.crumbs, .breadcrumb` themes/m4p_theme/assets/css/custom/globals.css:139<br>`.breadcrumb .breadcrumb-item + .breadcrumb-item::before` themes/m4p_theme/assets/css/custom/globals.css:152<br>`.breadcrumb__wrapper` themes/m4p_theme/assets/css/custom/globals.css:160 |
| Context | none |
| Variants | .breadcrumb (template) / .crumbs (plain list) |
| Sizes | fs-14, gap var(--spacing-1) var(--spacing-2), separator "/" |
| Tokens | links var(--accent) hover var(--accent-hover); current + separator var(--text-2) |
| States in CSS | hover |
| Missing states | focus-visible specific, truncation on phone |

```html
<nav class="breadcrumb__wrapper" aria-label="breadcrumb"><div class="container"><ol class="breadcrumb">
  <li class="breadcrumb-item"><a class="breadcrumb-link" href="#"><span>Start</span></a></li>
  <li class="breadcrumb-item"><a class="breadcrumb-link" href="#"><span>Mąki</span></a></li>
  <li class="breadcrumb-item"><span>Mąka pszenna typ 650</span></li>
</ol></div></nav>
```

### Pagination (navigation)

| | |
|---|---|
| Class | `… .pagination` themes/m4p_theme/assets/css/custom/layout/listing.css:282<br>`… .page-link` themes/m4p_theme/assets/css/custom/layout/listing.css:291<br>`… .page-item.active .page-link` themes/m4p_theme/assets/css/custom/layout/listing.css:309<br>`… .page-link:hover` themes/m4p_theme/assets/css/custom/layout/listing.css:323 |
| Context | REQUIRED: <body id="category"> (or #search, #prices-drop, #best-sales, #new-products). The design page body must carry one of these ids, otherwise Bootstrap default pagination renders. |
| Variants | listing / product comments |
| Sizes | 38px square (no token), r-md, border 1px, gap var(--spacing-2), fs-14 semibold. Arrows are inline SVG in pagination.tpl, not the sprite |
| Tokens | border #e1e6eb literal (should be --border); bg var(--surface); active var(--surface-dark) + white (24.11); hover border/text var(--accent); disabled opacity .5, colour var(--text-placeholder) |
| States in CSS | hover, active, disabled |
| Missing states | focus-visible specific |
| Other implementations | `#product #product-comments-list-pagination .page-link` themes/m4p_theme/assets/css/custom/layout/comments.css:100 – 36px (--spacing-9), r-sm, border var(--border)<br>`.m4p-blog-pagination (module)` modules/m4p_blog/views/css/front.css:95 – blog pagination, module defaults |

```html
<nav class="pagination__container"><ul class="pagination">
  <li class="page-item"><button class="page-link previous disabled" disabled aria-label="Poprzednia strona"><svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" aria-hidden="true"><path d="M15 6l-6 6 6 6"></path></svg></button></li>
  <li class="page-item active"><button class="page-link" aria-current="page">1</button></li>
  <li class="page-item"><button class="page-link">2</button></li>
  <li class="page-item disabled"><span class="page-link">&hellip;</span></li>
  <li class="page-item"><button class="page-link">9</button></li>
  <li class="page-item"><button class="page-link next" aria-label="Następna strona"><svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" aria-hidden="true"><path d="M9 6l6 6-6 6"></path></svg></button></li>
</ul></nav>
```

### Menu row + mega panel (navigation)

| | |
|---|---|
| Class | `.m4p-cats` themes/m4p_theme/assets/css/custom/layout/megamenu.css:3<br>`.m4p-cats__tab, .m4p-cats__hot a` themes/m4p_theme/assets/css/custom/layout/megamenu.css:37<br>`.m4p-cats__ind` themes/m4p_theme/assets/css/custom/layout/megamenu.css:63<br>`.m4p-mshell` themes/m4p_theme/assets/css/custom/layout/megamenu.css:85<br>`.m4p-mega__in` themes/m4p_theme/assets/css/custom/layout/megamenu.css:103<br>`.m4p-mega__all` themes/m4p_theme/assets/css/custom/layout/megamenu.css:118<br>`.m4p-mg` themes/m4p_theme/assets/css/custom/layout/megamenu.css:138<br>`.m4p-mp` themes/m4p_theme/assets/css/custom/layout/megamenu.css:156<br>`.m4p-cats__scrim` themes/m4p_theme/assets/css/custom/layout/megamenu.css:263 |
| Context | .m4p-cats (nav root, position:relative). The panel shell is absolute (top:100%) and its height comes from --mh set by row.js: remove [hidden] from .m4p-mshell and .m4p-mega and give the demo enough height. Hidden below 720px. |
| Variants | tab (opens panel) / hot link (promo colour, 2nd accent) / panel with or without side card (.m4p-mega__in--full) |
| Sizes | row items min-height 46px, padding 0 9px (0 7px <=1320px), fs-14 medium; indicator 2px; panel padding var(--spacing-6) var(--gutter) var(--spacing-7), grid 1fr / 300px; side card r-lg; image 4/3 radius 8px literal |
| Tokens | row bg var(--bg), borders var(--border-soft)/var(--border); tab hover/expanded var(--accent); hot link var(--promo); indicator var(--accent); shell shadow rgb(var(--scrim-rgb)/.35); scrim rgb(var(--scrim-rgb)/.32) |
| States in CSS | hover, expanded, focus-visible, reduced motion |
| Missing states | active (current category) marker |

```html
<nav class="m4p-cats" aria-label="Kategorie">
  <div class="m4p-cats__wrap"><ul class="m4p-cats__list">
    <li class="m4p-cats__item"><button class="m4p-cats__tab" type="button" aria-expanded="true">Mąki i kasze</button></li>
    <li class="m4p-cats__item"><button class="m4p-cats__tab" type="button" aria-expanded="false">Oleje</button></li>
    <li class="m4p-cats__hot"><a href="#">Promocje</a></li>
  </ul><span class="m4p-cats__ind is-on" style="--iw:110px" aria-hidden="true"></span></div>
  <div class="m4p-mshell" style="--mh:auto"><div class="m4p-mega" style="position:relative"><div class="m4p-mega__in">
    <div class="m4p-mega__h"><a class="m4p-mega__all" href="#">Mąki i kasze <span>(48)</span><svg class="m4p-icon" width="18" height="18" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><use href="#i-chevron-right"></use></svg></a></div>
    <div class="m4p-mega__groups"><section class="m4p-mg"><a class="m4p-mg__h" href="#"><span>Mąki pszenne<small>24 produkty</small></span></a><ul><li><a href="#">Typ 450</a></li><li><a href="#">Typ 650</a></li></ul></section></div>
    <aside class="m4p-mp"><div class="m4p-mp__i"></div><div class="m4p-mp__b"><span class="m4p-mp__k">Polecane w tej kategorii</span><a class="m4p-mp__n" href="#">Mąka pszenna typ 650, 25 kg</a><span class="m4p-mp__p"><b>89,00 zł</b> <small>/ worek netto</small></span>
      <form class="m4p-mp__qa"><span class="m4p-qty"><button type="button" aria-label="Mniej"><svg class="m4p-icon" width="18" height="18" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><use href="#i-minus"></use></svg></button><input type="text" value="1" aria-label="Ilość"><button type="button" aria-label="Więcej"><svg class="m4p-icon" width="18" height="18" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><use href="#i-plus"></use></svg></button></span><button class="m4p-mp__add" type="button">Dodaj</button></form></div></aside>
  </div></div></div>
</nav>
```

### Mobile drawer (navigation)

| | |
|---|---|
| Class | `.dw` themes/m4p_theme/assets/css/custom/layout/header.css:140<br>`.dw-in` themes/m4p_theme/assets/css/custom/layout/header.css:142<br>`.dw-acc` themes/m4p_theme/assets/css/custom/layout/header.css:145<br>`.hd .dw-tools a` themes/m4p_theme/assets/css/custom/layout/header.css:150<br>`.dw-ct` themes/m4p_theme/assets/css/custom/layout/header.css:152<br>`.hd-dwscrim` themes/m4p_theme/assets/css/custom/layout/header.css:156<br>`.dw-cats :is(button, a), .dw-rows a` themes/m4p_theme/assets/css/custom/layout/megamenu.css:297<br>`.dw-hot a` themes/m4p_theme/assets/css/custom/layout/megamenu.css:343<br>`.ps-facetedsearch--mobile.offcanvas (filters drawer)` themes/m4p_theme/assets/css/custom/layout/filters.css:16 |
| Context | REQUIRED: .hd ancestor (header root: `.hd a`, `.hd .dw-tools a`, `.hd .dw-ct a`), position:relative parent; `.dw` is display:none !important at >=720px, so render it in a <=719px frame. Remove [hidden]. |
| Variants | root level / sub level with back link (.dw-back, .dw-t, .dw-rows) / logged (.dw-co, .dw-tools) / guest (.dw-acc) |
| Sizes | width min(360px, 90%), height var(--dwh, 80vh); rows min-height 56px literal, last row no border; hot links 44px r-md; tools var(--tap) r-md; contact block radius 8px literal |
| Tokens | bg var(--white); rows border var(--border-soft); hot links bg var(--carousel-bg) text var(--promo)/var(--accent); contact bg var(--surface-dark); scrim rgba(var(--surface-dark-rgb),.32) |
| States in CSS | open animation, reduced motion |
| Missing states | focus trap styling, hover on rows |
| Other implementations | `.ps-facetedsearch--mobile.offcanvas` themes/m4p_theme/assets/css/custom/layout/filters.css:16 – Bootstrap offcanvas filter drawer, separate implementation |

```html
<header class="hd" style="position:relative;min-height:600px">
  <div class="dw" role="dialog" aria-label="Menu">
    <div class="dw-in"><div class="dw-lv">
      <div class="dw-acc"><a class="hd-btn" href="#">Zaloguj się</a><a class="hd-btn hd-btn--ghost" href="#">Zostań klientem</a></div>
      <p class="dw-h">Kategorie</p>
      <ul class="dw-cats"><li><button type="button"><span>Mąki i kasze</span><svg class="m4p-icon" width="18" height="18" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><use href="#i-chevron-right"></use></svg></button></li><li><button type="button"><span>Oleje</span><svg class="m4p-icon" width="18" height="18" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><use href="#i-chevron-right"></use></svg></button></li></ul>
      <ul class="dw-hot"><li><a href="#">Promocje</a></li><li><a href="#">Nowości</a></li></ul>
      <div class="dw-ct"><b>Dział sprzedaży</b><a href="#"><svg class="m4p-icon" width="18" height="18" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><use href="#i-phone"></use></svg>22 123 45 67</a><small>pn–pt 7:30–16:00</small></div>
    </div></div>
  </div>
</header>
```

### Back link (navigation)

| | |
|---|---|
| Class | `.dw-back` themes/m4p_theme/assets/css/custom/layout/megamenu.css:323<br>`.dw-back:hover` themes/m4p_theme/assets/css/custom/layout/megamenu.css:338 |
| Context | .dw-back has no ancestor requirement |
| Variants | drawer back (.dw-back) / account back (.account-menu__back = Bootstrap .btn-outline-tertiary, no theme rule) |
| Sizes | .dw-back min-height 40px literal, padding 0 10px 0 var(--spacing-1), r-md, fs-14 semibold |
| Tokens | text var(--accent), hover bg var(--accent-wash) |
| States in CSS | hover |
| Missing states | focus-visible specific |

```html
<button class="dw-back" type="button"><svg class="m4p-icon" width="18" height="18" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><use href="#i-arrow-left"></use></svg>Wszystkie kategorie</button>
<a class="btn btn-outline-tertiary account-menu__back" href="#"><svg class="m4p-icon" width="18" height="18" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><use href="#i-chevron-left"></use></svg>Moje konto</a>
```

### Popover (overlays)

| | |
|---|---|
| Class | `.hd-pop` themes/m4p_theme/assets/css/custom/layout/header.css:84<br>`.hd-pp` themes/m4p_theme/assets/css/custom/layout/header.css:85<br>`.hd-pp-t` themes/m4p_theme/assets/css/custom/layout/header.css:92<br>`.hd .hd-acc-l a` themes/m4p_theme/assets/css/custom/layout/header.css:99<br>`.hd-mc` themes/m4p_theme/assets/css/custom/layout/header.css:109 |
| Context | REQUIRED: .hd (header root; sets --hd-pop-shadow and link colours) > .hd-pop (position:relative). Remove [hidden] from .hd-pp. |
| Variants | account popover (.hd-acc) / mini cart (.hd-mc, 400px) – both become bottom sheets <=719px |
| Sizes | width 360px (mini cart 400px), padding var(--spacing-4), gap 14px, radius var(--r-lg), offset var(--spacing-2) below trigger; menu rows min-height var(--spacing-10), r-md |
| Tokens | bg var(--white), border var(--border-soft), shadow --hd-pop-shadow (local literal: 0 4px 8px -2px rgba(surface-dark,.10), 0 24px 48px -16px rgba(surface-dark,.32)); rows hover var(--carousel-bg) |
| States in CSS | open (aria-expanded), hover rows, focus-visible |
| Missing states | arrow/caret, enter animation (desktop) |
| Other implementations | `.m4p-ss__list` modules/m4p_searchsuggest/views/css/front.css:149 – same shadow re-declared as --m4p-ss-shadow, radius r-lg<br>`.products__sort-dropdown .dropdown-menu` themes/m4p_theme/assets/css/custom/layout/listing.css:168 – r-md and shadow-md instead of r-lg + pop shadow<br>`.m4p-contact-widget__panel` modules/m4p_contactwidget/views/css/widget.css:113 – contact panel, radius var(--m4p-cw-radius) = r-lg, shadow --shadow-window |

```html
<div class="hd" style="padding-bottom:280px"><div class="hd-pop" style="display:inline-block;margin-left:360px">
  <button class="hd-tool" type="button" aria-expanded="true"><svg class="m4p-icon" width="18" height="18" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><use href="#i-user"></use></svg><span class="hd-lbl"><span>Konto</span></span></button>
  <div class="hd-pp hd-acc" role="dialog" aria-label="Konto firmowe">
    <div class="hd-acc-h"><b>Piekarnia Kowalski</b><small>NIP 525-000-00-00</small></div>
    <ul class="hd-acc-l"><li><a href="#"><svg class="m4p-icon" width="18" height="18" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><use href="#i-rotate-ccw"></use></svg>Zamówienia</a></li><li><a href="#"><svg class="m4p-icon" width="18" height="18" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><use href="#i-heart"></use></svg>Listy zakupowe</a></li></ul>
    <a class="hd-acc-o" href="#"><svg class="m4p-icon" width="18" height="18" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><use href="#i-log-out"></use></svg>Wyloguj</a>
  </div>
</div></div>
```

### Modal (overlays)

| | |
|---|---|
| Class | `.m4p-popup` themes/m4p_theme/assets/css/custom/layout/popup.css:2<br>`.m4p-popup::backdrop` themes/m4p_theme/assets/css/custom/layout/popup.css:11<br>`.m4p-popup__body` themes/m4p_theme/assets/css/custom/layout/popup.css:13<br>`.m4p-popup__title` themes/m4p_theme/assets/css/custom/layout/popup.css:40<br>`.m4p-popup__close` themes/m4p_theme/assets/css/custom/layout/popup.css:18<br>`.m4p-popup (module base)` modules/m4p_advancedpopup/views/css/front.css:13<br>`.m4p-popup__close (module, radius 50%)` modules/m4p_advancedpopup/views/css/front.css:39<br>`.modal .btn-close` themes/m4p_theme/assets/css/custom/layout/buttons.css:109<br>`.modal.show .modal-dialog` themes/m4p_theme/assets/css/custom/layout/layout-fixes.css:28 |
| Context | m4p-popup: native <dialog class="m4p-popup" open> (module front.css must load first for the base layout). Bootstrap modals: .modal.show.d-block with theme.css. |
| Variants | centred dialog (.m4p-popup) / side panel (.m4p-popup--panel) / Bootstrap .modal (product images, wishlist, comments, terms) / customer-verify modal / cookie preferences modal |
| Sizes | m4p-popup width min(640px, 100%-32px), radius var(--r-lg), padding var(--spacing-7) var(--spacing-8); close 40px (round, from module) |
| Tokens | bg var(--surface), text var(--text-2), shadow var(--shadow-window), backdrop rgb(var(--scrim-deep-rgb)/.45); close border var(--border) hover var(--surface-muted) focus var(--focus-ring) |
| States in CSS | open, close hover, close focus-visible, form done/error |
| Missing states | enter animation, loading on submit |
| Other implementations | `.product-images-modal .modal-content` themes/m4p_theme/assets/css/custom/layout/product.css:190 – fullscreen gallery modal, bg rgba(245,245,244,.97) literal<br>`.m4p-cv-modal__dialog` modules/m4p_customerverify/views/css/front.css:24 – own overlay + dialog, radius 12px literal, 64px round icon<br>`.m4p-cookies--modal .m4p-cookies__window` modules/m4p_cookies/views/css/cookies.css:90 – radius 14px, border #eef0f3 – module palette<br>`#post-product-comment-modal .modal-dialog` themes/m4p_theme/assets/css/custom/layout/comments.css:114 – review form modal |

```html
<dialog class="m4p-popup m4p-popup--dialog" open style="position:relative">
  <button type="button" class="m4p-popup__close" aria-label="Zamknij"><svg class="m4p-icon" width="18" height="18" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><use href="#i-x"></use></svg></button>
  <div class="m4p-popup__body">
    <ul class="m4p-popup__tags"><li>Nowość</li></ul>
    <h2 class="m4p-popup__title">Cennik hurtowy na 2027</h2>
    <div class="m4p-popup__content"><p>Pobierz aktualny cennik w PDF.</p></div>
    <button class="btn btn-primary m4p-popup__submit" type="button">Pobierz cennik</button>
    <p class="m4p-popup__note">Plik wyślemy na adres e-mail. <a href="#">Zasady</a></p>
  </div>
</dialog>
```

### Bottom sheet (overlays)

| | |
|---|---|
| Class | `.hd-pp, .hd-mc (<=719px)` themes/m4p_theme/assets/css/custom/layout/header.css:204<br>`.m4p-popup--panel (<=719px)` themes/m4p_theme/assets/css/custom/layout/popup.css:119 |
| Context | Only inside @media (max-width:719px): render in a phone-width frame. Header sheet needs .hd root. |
| Variants | header popovers as sheets / popup side panel as sheet / filters offcanvas (side drawer, not a sheet) |
| Sizes | header: fixed bottom, max-height 80vh, radius 12px 12px 0 0 literal, bottom padding 18px + safe-area; popup panel: radius var(--r-lg) var(--r-lg) 0 0 |
| Tokens | as popover |
| States in CSS | open |
| Missing states | drag handle, enter animation |

```html
<div class="hd"><div class="hd-pop">
  <div class="hd-pp hd-acc" role="dialog" aria-label="Konto">
    <button class="hd-pp-x" type="button" aria-label="Zamknij"><svg class="m4p-icon" width="18" height="18" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><use href="#i-x"></use></svg></button>
    <p class="hd-pp-t">Konto firmowe</p>
    <ul class="hd-acc-l"><li><a href="#"><svg class="m4p-icon" width="18" height="18" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><use href="#i-rotate-ccw"></use></svg>Zamówienia</a></li></ul>
  </div>
</div></div>
```

### Tooltip / hint (overlays)

| | |
|---|---|
| Class |  |
| Context | GAP: no tooltip or hint component in the theme or the m4p modules (Bootstrap .tooltip from theme.css is unstyled by the theme and not initialised). The closest is the contact widget bubble (.m4p-contact-widget__bubble). |
| Variants | none |
| Sizes | – |
| Tokens | – |
| States in CSS |  |
| Missing states | all |
| Other implementations | `.m4p-contact-widget__bubble` modules/m4p_contactwidget/views/css/widget.css:122 – speech bubble next to the contact FAB, width 260px |

```html

```

### Toast / notification (overlays)

| | |
|---|---|
| Class | `.m4p-toasts (#notifications)` themes/m4p_theme/assets/css/custom/layout/notifications.css:2<br>`.m4p-msg.m4p-toast` themes/m4p_theme/assets/css/custom/layout/notifications.css:14<br>`.m4p-toast.is-leaving` themes/m4p_theme/assets/css/custom/layout/notifications.css:21<br>`window.m4pToast.show() / create()` themes/m4p_theme/assets/js/toast.js:1 |
| Context | #notifications.m4p-toasts (fixed top-right; _partials/notifications.tpl renders it on every page with the server notifications inside). Each toast is the message component: .m4p-msg .m4p-msg--<type> .m4p-toast with icon, .m4p-msg__body and .m4p-msg__close. From JS: window.m4pToast.show(html, {type, title}); theme.js useToast() and the blockwishlist toast go through it. Fixed position: override for a static demo. |
| Variants | success / danger / warning / info (the message component's colours and icons); with or without a title |
| Sizes | width 320px, top/right var(--spacing-4), gap var(--spacing-2), at most 4 at once; below 720px full width with var(--spacing-4) gutters at the top; close button var(--control-h-sm) |
| Tokens | message component tokens; shadow var(--shadow-window); motion var(--duration) var(--ease-out) |
| States in CSS | enter (slide + fade), auto-hide after 5 s, pause on hover/focus of the stack, close button and Escape, stack of up to 4, prefers-reduced-motion (no animation), error role="alert", others role="status" aria-live="polite" |
| Missing states | – |
| Other implementations | `.wishlist-toast` modules/blockwishlist (Vue toast) – hidden by notifications.css; toast.js shows its text in the stack<br>`components/toast-container.tpl (#js-toast-container)` themes/m4p_theme/templates/components/toast-container.tpl – Bootstrap toast template, used by useToast() only when toast.js is missing |

```html
<div class="m4p-toasts" style="position:static;max-width:100%">
  <div class="m4p-msg m4p-msg--success m4p-toast" role="status" aria-live="polite" aria-atomic="true"><svg class="m4p-icon m4p-msg__icon" width="20" height="20" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><use href="#i-circle-check"></use></svg><div class="m4p-msg__body"><p class="m4p-msg__title">Dodano do koszyka</p><div class="m4p-msg__text">Masło extra 82% – 10 kg</div></div><button type="button" class="m4p-msg__close" aria-label="Zamknij" title="Zamknij"><svg class="m4p-icon" width="18" height="18" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><use href="#i-x"></use></svg></button></div>
  <div class="m4p-msg m4p-msg--danger m4p-toast" role="alert" aria-atomic="true"><svg class="m4p-icon m4p-msg__icon" width="20" height="20" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><use href="#i-circle-alert"></use></svg><div class="m4p-msg__body"><p class="m4p-msg__title">Nie udało się zapisać adresu</p><div class="m4p-msg__text">Sprawdź kod pocztowy.</div></div><button type="button" class="m4p-msg__close" aria-label="Zamknij" title="Zamknij"><svg class="m4p-icon" width="18" height="18" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><use href="#i-x"></use></svg></button></div>
</div>
```

### Cookie banner (overlays)

| | |
|---|---|
| Class | `.m4p-cookies (variables)` modules/m4p_cookies/views/css/cookies.css:10<br>`.m4p-cookies__window` modules/m4p_cookies/views/css/cookies.css:49<br>`.m4p-cookies__btn` modules/m4p_cookies/views/css/cookies.css:161<br>`.m4p-cookies__category` modules/m4p_cookies/views/css/cookies.css:237 |
| Context | REQUIRED: #m4p-cookies.m4p-cookies.m4p-cookies--bottom.m4p-cookies--visible (fixed, pointer-events none until visible). cookies.css is printed inline in <body>, after every head stylesheet. The theme sets none of the --m4p-cookies-* variables. |
| Variants | bottom/top bar / preferences modal (.m4p-cookies--modal) with category toggles |
| Sizes | buttons padding 11px 24px, min-width 150px, radius 10px (also get .btn min-height var(--control-h)); modal radius 14px; categories radius 10px |
| Tokens | module palette only: primary #232f3e, link #ad1f00, text #555, border #ddd, subtle #eef0f3, backdrop rgba(65,65,65,.55) |
| States in CSS | hover, focus, active, locked toggle |
| Missing states | theme colours/radii |

```html
<div id="m4p-cookies" class="m4p-cookies m4p-cookies--bottom m4p-cookies--visible" style="position:relative">
  <div class="m4p-cookies__window" role="document"><div class="m4p-cookies__view m4p-cookies__view--banner">
    <div class="m4p-cookies__body"><p class="m4p-cookies__title">Pliki cookie</p><p class="m4p-cookies__text">Używamy plików cookie do analizy ruchu. <a class="m4p-cookies__policy" href="#">Polityka prywatności</a></p></div>
    <div class="m4p-cookies__actions"><button type="button" class="btn m4p-cookies__btn m4p-cookies__btn--ghost">Ustawienia</button><button type="button" class="btn m4p-cookies__btn m4p-cookies__btn--secondary">Odrzuć</button><button type="button" class="btn m4p-cookies__btn m4p-cookies__btn--primary">Akceptuję</button></div>
  </div></div>
</div>
```

### Product card (product-miniature) (content)

| | |
|---|---|
| Class | `.product-miniature` themes/m4p_theme/assets/css/product-miniature.css:4<br>`.product-miniature.js-product-miniature` themes/m4p_theme/assets/css/product-miniature.css:18<br>`.product-miniature__image-container` themes/m4p_theme/assets/css/product-miniature.css:46<br>`.product-miniature .product-flags .badge` themes/m4p_theme/assets/css/product-miniature.css:156<br>`.product-miniature__infos` themes/m4p_theme/assets/css/product-miniature.css:200<br>`.product-miniature__title` themes/m4p_theme/assets/css/product-miniature.css:237<br>`.product-miniature__price-main` themes/m4p_theme/assets/css/product-miniature.css:277<br>`.product-miniature__actions` themes/m4p_theme/assets/css/product-miniature.css:337<br>`.products--list .product-miniature__inner (list view)` themes/m4p_theme/assets/css/product-miniature.css:480<br>`.product-miniature (m4p_b2b: radius .75rem, lift on hover – neutralised by the two-class rule)` modules/m4p_b2b/views/css/m4p_b2b.css:246 |
| Context | none for the grid card (class js-product-miniature is REQUIRED so the two-class rule beats m4p_b2b.css). List view: .products.products--list inside body#category/#search/#prices-drop/#best-sales/#new-products. Rails: .product-rail__track > .product-rail__item. |
| Variants | logged with price + qty form / logged, unavailable ("Powiadom") / guest (.product-miniature__locked + .product-miniature__login btn-outline-primary) / grid / list view / flags: default (accent), discount/on-sale (promo), out-of-stock (gray), new; deal-ends flag in .m4p-deal |
| Sizes | card border 1px, radius var(--r-sm), image 1/1; infos padding var(--spacing-3) 14px 0; actions padding 10px 14px 14px; title 2 lines fs-15/1.35; price 19px literal display font; flags 24px r-xs; add/login buttons var(--tap) |
| Tokens | bg var(--surface), border var(--border) hover var(--gray-border); image bg var(--image-bg); flags var(--accent)/var(--promo)/var(--gray); meta/unit var(--text-2) |
| States in CSS | hover (border), title hover (accent + underline), wishlist reveal on hover/focus, in-wishlist |
| Missing states | focus-within on card, loading after add, skeleton |
| Other implementations | `.m4p-deal__card` themes/m4p_theme/assets/css/custom/layout/home-deal.css:26 – deal hero card: border 2px var(--text), r-md<br>`.m4p-mp` themes/m4p_theme/assets/css/custom/layout/megamenu.css:156 – mega panel product card, r-lg, bg var(--bg)<br>`.m4p-ss__p` modules/m4p_searchsuggest/views/css/front.css:299 – search result row with price + qty |

```html
<article class="product-miniature js-product-miniature" style="max-width:260px"><div class="product-miniature__inner">
  <div class="product-miniature__top">
    <ul class="product-flags js-product-flags"><li class="badge discount">−10%</li><li class="badge new">Nowość</li></ul>
    <div class="product-miniature__image-container"><a class="product-miniature__image-link" href="#"><picture><img class="product-miniature__image" src="" alt="" width="261" height="261"></picture></a></div>
  </div>
  <div class="product-miniature__bottom"><div class="product-miniature__infos">
    <p class="product-miniature__meta"><span class="product-miniature__reference">MK-650</span><span class="product-miniature__origin"><svg class="m4p-icon" width="14" height="14" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><use href="#i-map-pin"></use></svg>Polska</span></p>
    <a class="product-miniature__title" href="#">Mąka pszenna typ 650, worek 25 kg</a>
    <p class="product-miniature__pack">worek 25 kg</p>
    <div class="product-miniature__prices"><p class="product-miniature__price"><b class="product-miniature__price-main">80,10 zł</b><span class="product-miniature__price-unit">netto / worek</span><s class="product-miniature__price-old">89,00 zł</s></p>
      <span class="m4p_pricehistory">Najniższa cena z 30 dni przed obniżką: <span class="m4p_pricehistory_lowest">84,00 zł</span></span></div>
  </div>
  <div class="product-miniature__actions"><form class="product-miniature__form"><div class="quantity-button js-quantity-button"><div class="quantity-button__group input-group"><button class="btn decrement btn-square-icon" type="button" aria-label="Mniej"><svg class="m4p-icon" width="18" height="18" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><use href="#i-minus"></use></svg></button><input class="form-control" type="text" value="1" aria-label="Ilość"><button class="btn increment btn-square-icon" type="button" aria-label="Więcej"><svg class="m4p-icon" width="18" height="18" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><use href="#i-plus"></use></svg></button></div></div>
    <button class="product-miniature__add btn btn-primary" type="button"><svg class="m4p-icon" width="16" height="16" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><use href="#i-shopping-cart"></use></svg><span class="product-miniature__add-text">Dodaj</span></button></form></div>
  </div>
</div></article>
```

### Article card (blog) (content)

| | |
|---|---|
| Class | `.m4p-blog-card` themes/m4p_theme/assets/css/custom/layout/blog.css:23<br>`.m4p-blog-card__media` themes/m4p_theme/assets/css/custom/layout/blog.css:36<br>`.m4p-blog-card__title` themes/m4p_theme/assets/css/custom/layout/blog.css:67<br>`.m4p-blog-card__meta > * + *::before` themes/m4p_theme/assets/css/custom/layout/blog.css:101<br>`.m4p-blog-card (module base)` modules/m4p_blog/views/css/front.css:22 |
| Context | none (m4p_blog front.css supplies base layout). Markup: m4p_blog _partials/post-card.tpl, used by the listing, category, author pages and the home block (headingTag h3 under the section title). |
| Variants | one card for the blog listing and the home block |
| Sizes | border 1px, radius var(--r-md), media 16/10, body padding var(--spacing-4); category var(--fs-12) 600; title Sora 600 var(--fs-18); excerpt var(--fs-14) two lines; meta var(--fs-13) |
| Tokens | bg var(--white), border var(--border-soft) (hover/focus-within var(--border)), media bg var(--image-bg); category var(--accent); excerpt and meta var(--text-2); separator / in var(--border) |
| States in CSS | hover, focus-within |
| Missing states |  |

```html
<article class="m4p-blog-card" style="max-width:360px"><a class="m4p-blog-card__media" href="#" tabindex="-1" aria-hidden="true"><img src="" alt=""></a><div class="m4p-blog-card__body"><a class="m4p-blog-card__category" href="#">Poradniki</a><h3 class="m4p-blog-card__title"><a href="#">Jak przechowywać gęsinę w chłodni</a></h3><p class="m4p-blog-card__excerpt">Temperatura, wilgotność i rotacja zapasów w kuchni restauracji.</p><p class="m4p-blog-card__meta"><span class="m4p-blog-card__author">Anna Nowak</span><span class="m4p-blog-card__reading">5 min czytania</span></p></div></article>
```

### Plain card / panel (content)

| | |
|---|---|
| Class | `.card-flat` themes/m4p_theme/assets/css/custom/globals.css:118 |
| Context | none |
| Variants | single utility |
| Sizes | border 1px, radius var(--r-md), no padding |
| Tokens | bg var(--surface), border var(--border) |
| States in CSS |  |
| Missing states | hover, selected |
| Other implementations | `.card (m4p_b2b)` modules/m4p_b2b/views/css/m4p_b2b.css:374 – Bootstrap .card re-skinned to radius .75rem, border #e7e9ec<br>`:is(#checkout,…) .one-page-checkout .opc-step` themes/m4p_theme/assets/css/custom/layout/checkout.css:62 – radius var(--checkout-radius) 18px literal<br>`#cart .cart-summary` themes/m4p_theme/assets/css/custom/layout/checkout.css:567 – radius var(--checkout-radius, 18px)<br>`#authentication … .page-content` themes/m4p_theme/assets/css/custom/layout/auth.css:61 – auth card radius var(--r-lg), border var(--border-soft), padding var(--spacing-6) (phone 18px var(--spacing-4)), no shadow<br>`#product .product__prices-block--b2b` themes/m4p_theme/assets/css/custom/layout/product.css:352 – price panel, bg var(--surface-muted), r-md<br>`.listing-toolbar` themes/m4p_theme/assets/css/custom/layout/listing.css:89 – muted bar r-md<br>`.m4p-mp` themes/m4p_theme/assets/css/custom/layout/megamenu.css:156 – r-lg |

```html
<div class="card-flat" style="padding:24px">Treść panelu</div>
```

### List row (content)

| | |
|---|---|
| Class | `.hd-mc-r` themes/m4p_theme/assets/css/custom/layout/header.css:111<br>`.hd-mc-r:last-child` themes/m4p_theme/assets/css/custom/layout/header.css:113<br>`.dw-cats li:last-child …, .dw-rows li:last-child a` themes/m4p_theme/assets/css/custom/layout/megamenu.css:315 |
| Context | .hd-mc-r inside .hd (mini cart) – rows sit in .hd-mc-l |
| Variants | mini cart row / drawer category row / spec row (zebra) / contact channel row / cart line |
| Sizes | mini cart: grid 52px / 1fr / auto, padding var(--spacing-3) 0, thumb 52px r-md; drawer rows min-height 56px |
| Tokens | divider 1px var(--border-soft); last row no divider (rule respected) |
| States in CSS | busy (.is-busy price opacity .5) |
| Missing states | hover, selected |
| Other implementations | `#product .details__item` themes/m4p_theme/assets/css/custom/layout/product.css:1008 – spec list row, zebra var(--surface-muted), last no border<br>`.cart-item` modules/m4p_b2b/views/css/m4p_b2b.css:426 – cart line (m4p_b2b)<br>`.m4p-contact-widget__channel` modules/m4p_contactwidget/views/css/widget.css:217 – contact channel row |

```html
<div class="hd"><ul class="hd-mc-l" style="max-width:400px;list-style:none;padding:0">
  <li class="hd-mc-r"><span class="hd-mc-i"></span><a class="hd-mc-n" href="#">Mąka pszenna typ 650<small>MK-650 | 25 kg</small></a>
    <div class="hd-qty"><button type="button" aria-label="Mniej"><svg class="m4p-icon" width="18" height="18" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><use href="#i-minus"></use></svg></button><input type="text" value="2" aria-label="Ilość"><button type="button" aria-label="Więcej"><svg class="m4p-icon" width="18" height="18" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><use href="#i-plus"></use></svg></button></div><span class="hd-mc-p">160,20 zł</span></li>
  <li class="hd-mc-r"><span class="hd-mc-i"></span><a class="hd-mc-n" href="#">Olej rzepakowy 10 l</a><div class="hd-qty"><button type="button"><svg class="m4p-icon" width="18" height="18" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><use href="#i-minus"></use></svg></button><input type="text" value="1"><button type="button"><svg class="m4p-icon" width="18" height="18" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><use href="#i-plus"></use></svg></button></div><span class="hd-mc-p">72,00 zł</span></li>
</ul></div>
```

### Table (content)

| | |
|---|---|
| Class | `table.m4p-table / .m4p-table > table` themes/m4p_theme/assets/css/custom/layout/table.css:3<br>`:is(.m4p-table, .grid-table) header and rows (core ARIA grids)` themes/m4p_theme/assets/css/custom/layout/table.css:32<br>`.m4p-table__num` themes/m4p_theme/assets/css/custom/layout/table.css:52<br>`.m4p-table__action` themes/m4p_theme/assets/css/custom/layout/table.css:70<br>`.doc__content table / th / td` themes/m4p_theme/assets/css/custom/layout/doc.css:154<br>`.m4p-blog-post__content table` themes/m4p_theme/assets/css/custom/layout/blog.css:197 |
| Context | none for <table class="m4p-table"> (wrap in .m4p-table-wrap for horizontal scroll). The core's ARIA grids (.grid-table, .order-history) take the same look; below 768 px they stay stacked label–value rows with lines between them. |
| Variants | <table> / core ARIA grid (account: order history, order detail, credit slips, vouchers, returns) / document content (doc.css) / blog content |
| Sizes | th padding var(--spacing-2) 10px, 12.5px medium; td padding 10px, var(--fs-14); action var(--control-h-sm) square |
| Tokens | header var(--text-2), line under it var(--border); between rows var(--border-soft); action var(--text-2), hover var(--bg) / var(--accent) |
| States in CSS | action hover |
| Missing states | hover row, sticky header |
| Other implementations | `.m4p-reorder__rows` themes/m4p_theme/assets/css/custom/layout/home-intro.css:112 – reorder board on the home page: own padding, same lines<br>`#product .discounts-table` themes/m4p_theme/assets/css/custom/layout/product.css:596 – quantity discounts on the product page |

```html
<table class="m4p-table"><thead><tr><th>Dokument</th><th>Data</th><th class="m4p-table__num">Kwota brutto</th><th>Status</th><th><span class="visually-hidden">PDF</span></th></tr></thead><tbody><tr><td><a href="#">FV/11/2026</a></td><td>19.11.2026</td><td class="m4p-table__num">2 157,38 zł</td><td><span class="m4p-label m4p-label--success">Opłacone</span></td><td><a class="m4p-table__action" href="#" aria-label="Pobierz fakturę FV/11/2026" title="Pobierz fakturę"><svg class="m4p-icon" width="20" height="20" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><use href="#i-download"></use></svg></a></td></tr><tr><td><a href="#">FV/10/2026</a></td><td>18.10.2026</td><td class="m4p-table__num">1 846,20 zł</td><td><span class="m4p-label m4p-label--warning">Czeka na płatność</span></td><td><a class="m4p-table__action" href="#" aria-label="Pobierz fakturę FV/10/2026" title="Pobierz fakturę"><svg class="m4p-icon" width="20" height="20" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><use href="#i-download"></use></svg></a></td></tr></tbody></table>
```

### Status badge / label (content)

| | |
|---|---|
| Class | `.m4p-label` themes/m4p_theme/assets/css/custom/layout/label.css:2<br>`.m4p-label--success / --info / --warning / --danger / --neutral` themes/m4p_theme/assets/css/custom/layout/label.css:18<br>`.m4p-label--flag-new / --flag-discount / --flag-out` themes/m4p_theme/assets/css/custom/layout/label.css:24<br>`:is(.product-miniature, .product__images) .product-flags .badge` themes/m4p_theme/assets/css/product-miniature.css:167 |
| Context | none for .m4p-label. Product flags keep the core markup (.badge {type}); product-miniature.css paints them as solid flags (layered !important in theme.css needs the --bs-primary-rgb route). Order statuses: tone from $m4p_order_tones (FrontController override: paid → success, unpaid → warning, preparation/shipping → info, delivered → success, refund → neutral, cancelled/payment error → danger). |
| Variants | tinted: success / info / warning / danger / neutral (default); solid flags: new (accent) / discount (danger-strong) / out of stock (ink) |
| Sizes | min-height var(--spacing-6) 24px, padding 2px var(--spacing-2), radius var(--r-sm), 12.5px semibold; long statuses wrap |
| Tokens | success var(--success-bg)/var(--success); info var(--accent-wash)/var(--accent-dark); warning var(--signal-wash)/var(--warn); danger var(--danger-bg)/var(--danger-strong); neutral var(--surface-muted)/var(--text); flags var(--accent) / var(--danger-strong) / var(--text) on var(--white) |
| States in CSS |  |
| Missing states |  |
| Other implementations | `.m4p-hero__kicker` themes/m4p_theme/assets/css/custom/layout/home-hero.css:58 – signal, r-xs, padding 5px 10px, uppercase<br>`.slider-label` themes/m4p_theme/assets/css/custom/layout/image-slider.css:36 – accent, r-xs, padding 6px 14px<br>`.m4p-reorder__flag--price` themes/m4p_theme/assets/css/custom/layout/home-intro.css:167 – signal-wash, r-xs, padding 1px 6px<br>`.product-miniature .discount-amount` themes/m4p_theme/assets/css/product-miniature.css:184 – promo, r-xs, padding 1px 6px, fs-11<br>`#product .product__b2b-save` themes/m4p_theme/assets/css/custom/layout/product.css:426 – discount label: success on color-mix tint, r-xs, padding 10px var(--spacing-5)<br>`.m4p-popup__tags li` themes/m4p_theme/assets/css/custom/layout/popup.css:31 – r-md<br>`.m4p-contact-widget__badge` modules/m4p_contactwidget/views/css/widget.css:158 – online badge with dot, r-md<br>`.opc-step-badge` themes/m4p_theme/assets/css/custom/layout/checkout.css:103 – number counter 28px, radius var(--r-pill)<br>`.hd-cnt` themes/m4p_theme/assets/css/custom/layout/header.css:78 – cart counter 18px, radius 9px literal (pill) |

```html
<span class="m4p-label m4p-label--success">Opłacone</span> <span class="m4p-label m4p-label--info">W realizacji</span> <span class="m4p-label m4p-label--warning">Czeka na płatność</span> <span class="m4p-label m4p-label--danger">Anulowane</span> <span class="m4p-label">Na stanie</span>
<span class="m4p-label m4p-label--flag-new">Nowość</span> <span class="m4p-label m4p-label--flag-discount">−10%</span> <span class="m4p-label m4p-label--flag-out">Brak</span>
```

### Chip (filter chip) (content)

| | |
|---|---|
| Class | `.ps-facetedsearch .active-filters__link.btn` themes/m4p_theme/assets/css/custom/layout/filters.css:99<br>`.subcategory-chips__chip` themes/m4p_theme/assets/css/custom/layout/listing.css:66<br>`.subcategory-chips__chip--active` themes/m4p_theme/assets/css/custom/layout/listing.css:81 |
| Context | active filter chip needs .ps-facetedsearch; the template adds Bootstrap `rounded-pill` (border-radius:50rem !important in theme.css @layer utilities) and `btn-sm`. |
| Variants | removable active filter / subcategory chip (active/inactive) / recent search chip (.m4p-ss__chips a) / blog category pill |
| Sizes | active filter: padding 6px 11px, fs-12, declared r-sm but RENDERED PILL (rounded-pill !important), min-height var(--control-h-sm) 40px from .btn-sm; subcategory: min-height var(--control-h-sm), padding 0 14px, r-sm |
| Tokens | active filter bg rgba(var(--accent-rgb),.08) hover .16, text var(--accent); subcategory bg var(--surface-muted) hover var(--gray-border), active var(--surface-dark) + white |
| States in CSS | hover, active (subcategory) |
| Missing states | focus-visible specific, remove-icon hover |
| Other implementations | `.m4p-ss__chips a` modules/m4p_searchsuggest/views/css/front.css:280 – 34px, border 1px var(--border), r-md<br>`.m4p-blog-categories__item a` themes/m4p_theme/assets/css/custom/layout/blog.css:123 – radius var(--r-pill), 1px border |

```html
<div class="ps-facetedsearch"><ul class="active-filters__list">
  <li class="active-filters__item"><a class="active-filters__link btn btn-outline-tertiary btn-sm" href="#">Typ 650 <svg class="m4p-icon" width="18" height="18" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><use href="#i-x"></use></svg></a></li>
</ul></div>
<div class="subcategory-chips"><a class="subcategory-chips__chip subcategory-chips__chip--active" href="#">Wszystkie</a><a class="subcategory-chips__chip" href="#">Mąki pszenne</a></div>
```

### Price block (net/gross, Omnibus) (content)

| | |
|---|---|
| Class | `.product-miniature__prices / __price / __price-main / __price-unit / __price-old` themes/m4p_theme/assets/css/product-miniature.css:261<br>`.product-miniature__price-note, .product-miniature__prices .m4p_pricehistory` themes/m4p_theme/assets/css/product-miniature.css:292<br>`#product .product__prices-block--b2b` themes/m4p_theme/assets/css/custom/layout/product.css:352<br>`#product .product__b2b-line--main .product__b2b-price` themes/m4p_theme/assets/css/custom/layout/product.css:389<br>`#product .product__b2b-line--secondary` themes/m4p_theme/assets/css/custom/layout/product.css:404<br>`#product .m4p_pricehistory (Omnibus)` themes/m4p_theme/assets/css/custom/layout/product.css:455<br>`.product__prices-block--b2b … (m4p_b2b defaults, partly overridden)` modules/m4p_b2b/views/css/m4p_b2b.css:264 |
| Context | card: none (inside .product-miniature for the m4p_pricehistory rule). Product page: #product ancestor REQUIRED. |
| Variants | card price (main + unit/net-gross + old + per-pack note + Omnibus) / product page panel (main/secondary line, saving label, Omnibus) / deal price / mega panel price / search price / mini cart line price / checkout dual price (.opc-dual-price) |
| Sizes | card main 19px literal (display font, semibold); product main 34px literal bold; secondary var(--fs-16); notes var(--fs-12)–var(--fs-14); panel padding 18px var(--spacing-5), r-md |
| Tokens | main var(--text); unit/old/notes var(--text-2); Omnibus var(--text-2) with lowest var(--text); saving var(--success) on color-mix(success 12%, white); panel bg var(--surface-muted) border var(--border) |
| States in CSS |  |
| Missing states | loading/updating state when the combination changes |
| Other implementations | `.m4p-deal__price` themes/m4p_theme/assets/css/custom/layout/home-deal.css:109 – b var(--fs-26), span/s var(--fs-14)<br>`.m4p-mp__p b` themes/m4p_theme/assets/css/custom/layout/megamenu.css:175 – var(--fs-18) display<br>`.m4p-ss__pr` modules/m4p_searchsuggest/views/css/front.css:377 – search price<br>`.opc-dual-price` themes/m4p_theme/assets/css/custom/layout/checkout.css:759 – checkout net/gross pair<br>`.product-miniature__price-net / -gross / -tag` modules/m4p_b2b/views/css/m4p_b2b.css:323 – unused m4p_b2b dual-price classes for cards (1.15rem/0.9rem, graphite)<br>`.m4p_pricehistory (module)` modules/m4p_pricehistory/views/css/m4p_pricehistory.css:1 – margin-top 5px, padding 5px, inline-block – overridden to 0 in cards (product-miniature.css), kept on the product page |

```html
<div id="product"><div class="product__prices"><div class="product__prices-block product__prices-block--b2b">
  <div class="product__b2b-stack">
    <div class="product__b2b-line product__b2b-line--main"><span class="product__b2b-price">80,10 zł</span><span class="product__b2b-tag">netto</span><span class="product__b2b-old">89,00 zł</span></div>
    <div class="product__b2b-line product__b2b-line--secondary"><span class="product__b2b-price">98,52 zł</span><span class="product__b2b-tag">brutto</span></div>
    <div class="product__tax-infos"><span class="m4p_pricehistory">Najniższa cena z 30 dni przed obniżką: <span class="m4p_pricehistory_lowest">84,00 zł</span></span></div>
  </div>
  <span class="product__b2b-save"><span class="product__b2b-save-label">Twój rabat</span> −10%</span>
</div></div></div>
```

### Empty state (content)

| | |
|---|---|
| Class | `.m4p-empty` themes/m4p_theme/assets/css/custom/layout/empty-state.css:2<br>`.m4p-empty__icon` themes/m4p_theme/assets/css/custom/layout/empty-state.css:13<br>`.m4p-empty__actions .btn` themes/m4p_theme/assets/css/custom/layout/empty-state.css:47<br>`.m4p-empty--compact` themes/m4p_theme/assets/css/custom/layout/empty-state.css:56<br>`p.wishlist-list-empty` themes/m4p_theme/assets/css/custom/layout/wishlist.css:394<br>`:where(.m4p-blog-empty) (module fallback)` modules/m4p_blog/views/css/front.css:70 |
| Context | none. Theme markup: templates/components/empty-state.tpl (icon, title, text, primary and secondary action); the empty cart (page and mini cart) goes through checkout/_partials/cart-empty-state.tpl. |
| Variants | page (cart, search, empty listing, order history, credit slips, vouchers, returns, blog) / --compact (mini cart) / wishlist (module <p> drawn by wishlist.css, no actions) |
| Sizes | max-width 480px, padding var(--spacing-8) var(--spacing-4); icon tile var(--control-h-sm) var(--r-sm); title Sora 600 var(--fs-17); text var(--fs-15); buttons var(--control-h-sm) |
| Tokens | tile var(--accent-wash) / icon var(--accent); title var(--text); text var(--text-2) |
| States in CSS |  |
| Missing states |  |
| Other implementations | `.m4p-ss__none` modules/m4p_searchsuggest/views/css/front.css:511 – search suggestions dropdown: one line, not the component<br>`#product #empty-product-comment` themes/m4p_theme/assets/css/custom/layout/comments.css:78 – no reviews yet: inline line, not the component<br>`.m4p-thread__empty` modules/m4p_customermanager/views/css/front.css:68 – account manager thread: inline line<br>`.cart-empty:not(body)` modules/m4p_b2b/views/css/m4p_b2b.css:548 – m4p_b2b rule, no matching markup in the theme |

```html
<div class="m4p-empty"><span class="m4p-empty__icon"><svg class="m4p-icon" width="20" height="20" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><use href="#i-shopping-cart"></use></svg></span><h2 class="m4p-empty__title">Koszyk jest pusty</h2><p class="m4p-empty__text">Zamów ponownie z historii zamówień albo przejdź do katalogu.</p><div class="m4p-empty__actions"><a class="btn btn-primary" href="#"><svg class="m4p-icon" width="20" height="20" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><use href="#i-rotate-ccw"></use></svg>Historia zamówień</a><a class="btn btn-outline-primary" href="#">Kontynuuj zakupy</a></div></div>
```

### Skeleton (content)

| | |
|---|---|
| Class |  |
| Context | GAP: no skeleton/placeholder loading component anywhere (theme or m4p modules). |
| Variants | none |
| Sizes | – |
| Tokens | – |
| States in CSS |  |
| Missing states | all |

```html

```

### Photo frame / ratio (media)

| | |
|---|---|
| Class | `.product-miniature__image-container (1/1)` themes/m4p_theme/assets/css/product-miniature.css:46<br>`.m4p-blog-card__media (16/9)` themes/m4p_theme/assets/css/custom/layout/blog.css:38<br>`.m4p-mp__i (4/3)` themes/m4p_theme/assets/css/custom/layout/megamenu.css:167<br>`.m4p-deal__media` themes/m4p_theme/assets/css/custom/layout/home-deal.css:52<br>`.m4p-deal__media (module 4/3)` modules/m4p_dealofday/views/css/front.css:21 |
| Context | none per frame (card frame clips via the card) |
| Variants | 1/1 product / 16/9 article / 4/3 mega promo and deal / 16/10 hero and about on phones / fixed thumbs 52px (mini cart), 40px (drawer), 48px (search) |
| Sizes | object-fit cover; radii: none inside cards, var(--r-md) for thumbs, 8px literal for .m4p-mp__i |
| Tokens | placeholder bg var(--image-bg) (= --surface-muted value) or var(--surface-muted) |
| States in CSS |  |
| Missing states | loading/blur-up placeholder, missing-image state (only .hd-noimg letter tile) |
| Other implementations | `.hd-mc-i` themes/m4p_theme/assets/css/custom/layout/header.css:114 – 52px thumb, r-md<br>`.dw-cats img` themes/m4p_theme/assets/css/custom/layout/megamenu.css:317 – 40px, r-md<br>`.m4p-ss__i` modules/m4p_searchsuggest/views/css/front.css:314 – search thumb<br>`.hd-noimg` themes/m4p_theme/assets/css/custom/layout/header.css:42 – letter tile when no image |

```html
<div class="product-miniature__image-container" style="width:240px"><a class="product-miniature__image-link" href="#"><img class="product-miniature__image" src="" alt=""></a></div>
<a class="m4p-blog-card__media" href="#" style="width:320px"><img src="" alt=""></a>
```

### Video with poster (media)

| | |
|---|---|
| Class | `.m4p-hero__video` modules/m4p_heroslider/views/css/front.css:13<br>`.m4p-hero__slide.is-playing .m4p-hero__video` modules/m4p_heroslider/views/css/front.css:15<br>`.m4p-about__video` modules/m4p_homeabout/views/css/front.css:15<br>`.m4p-about__toggle` modules/m4p_homeabout/views/css/front.css:30<br>`.m4p-about__toggle (theme)` themes/m4p_theme/assets/css/custom/layout/home-about.css:68 |
| Context | module structure: .m4p-hero__media / .m4p-about__media; the "poster" is the <picture> underneath, the <video> fades in on .is-playing (no poster attribute). Needs module JS to play. |
| Variants | hero slide video (autoplay, paused via hero button) / about section video with play/pause toggle |
| Sizes | about media height clamp(440px, 40vw, 620px), 16/10 on phones; toggle 44px CIRCLE (module), white .9 |
| Tokens | toggle text var(--text), hover var(--white), focus outline 2px var(--signal); module bg #1c1c1a/#fff literals |
| States in CSS | playing (.is-playing), toggle on/off, focus-visible |
| Missing states | loading/buffering, error |

```html
<div class="m4p-about__media" style="--m4p-about-inline:24px">
  <picture class="m4p-about__picture"><img src="" alt=""></picture>
  <video class="m4p-about__video" muted playsinline loop preload="none" aria-hidden="true"></video>
  <button class="m4p-about__toggle" type="button" aria-label="Odtwórz film"><svg class="m4p-about__icon-play" viewBox="0 0 24 24" width="18" height="18" aria-hidden="true"><path d="M8 5v14l11-7z" fill="currentColor"/></svg></button>
</div>
```

### Slider controls (arrows, dots, progress) (media)

| | |
|---|---|
| Class | `.m4p-hero__button` themes/m4p_theme/assets/css/custom/layout/home-hero.css:135<br>`.m4p-hero__button:hover` themes/m4p_theme/assets/css/custom/layout/home-hero.css:144<br>`.m4p-hero__step / span / i (progress dots)` modules/m4p_heroslider/views/css/front.css:20<br>`.m4p-hero__count` themes/m4p_theme/assets/css/custom/layout/home-hero.css:126<br>`.rail-controls__button` themes/m4p_theme/assets/css/custom/layout/product-rails.css:31<br>`#ps_imageslider .carousel-indicators [data-bs-target]` themes/m4p_theme/assets/css/custom/layout/image-slider.css:81 |
| Context | hero controls need .m4p-hero (dark, module base CSS) > .m4p-hero__controls > .m4p-hero__controls-row; the module front.css (priority 150) must load BEFORE home-hero.css, otherwise its 44px round button wins |
| Variants | hero arrows + pause (on photo) / product rail arrows (on page) / hero progress steps / ps_imageslider bars (unused on home) / product gallery chevrons / gallery modal arrows |
| Sizes | hero button var(--control-h) square (48/52), border 1.5px, radius var(--r-sm) – CONFIRMED same box as the secondary button declaration; rail button var(--tap) 44px, border 1px, r-sm; hero step hit area 44px, bar 3px radius 2px |
| Tokens | hero button border rgba(var(--white-rgb),0.7), transparent, hover bg var(--white) text var(--text), focus outline var(--signal); steps track rgba(255,255,255,.4) fill #fff (module literals); rail: var(--border)/var(--accent) |
| States in CSS | hover, focus-visible, paused/playing icon swap, rail disabled |
| Missing states | hero button active/disabled, hero arrow hidden at ends |
| Other implementations | `.products-carousel__arrow` themes/m4p_theme/assets/css/custom/layout/home.css:223 – 36px CIRCLE (50%) – conflicts with the r-sm arrows<br>`#product .product__carousel .carousel-control-prev/next` themes/m4p_theme/assets/css/custom/layout/product.css:60 – bare 22px chevron in 44px hit area, no chrome, visible on hover<br>`.product-images-modal .carousel-control-prev/next` themes/m4p_theme/assets/css/custom/layout/product.css:253 – 52px CIRCLE white with shadow-md<br>`#ps_imageslider .carousel-control-prev/next` themes/m4p_theme/assets/css/custom/layout/image-slider.css:87 – display:none !important (dead rules for position/hover follow)<br>`.m4p-hero__button (module default)` modules/m4p_heroslider/views/css/front.css:24 – 44px, 1px rgba(255,255,255,.55), 50% radius, rgba(28,28,26,.55) bg – overridden by home-hero.css (except bg/color) |

```html
<section class="m4p-hero" style="padding:24px"><div class="m4p-hero__controls" style="position:static"><div class="m4p-hero__controls-row">
  <span class="m4p-hero__count">01 / 03</span>
  <div class="m4p-hero__progress"><button type="button" class="m4p-hero__step" aria-current="true"><span><i style="transform:scaleX(.6)"></i></span></button><button type="button" class="m4p-hero__step"><span><i></i></span></button><button type="button" class="m4p-hero__step"><span><i></i></span></button></div>
  <div class="m4p-hero__buttons"><button type="button" class="m4p-hero__button" aria-label="Poprzedni slajd"><svg class="m4p-icon" width="18" height="18" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><use href="#i-arrow-left"></use></svg></button><button type="button" class="m4p-hero__button" aria-label="Następny slajd"><svg class="m4p-icon" width="18" height="18" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><use href="#i-arrow-right"></use></svg></button><button type="button" class="m4p-hero__button" aria-label="Wstrzymaj"><svg viewBox="0 0 24 24" width="18" height="18" aria-hidden="true" focusable="false"><rect x="6" y="5" width="4" height="14" rx="1" fill="currentColor"/><rect x="14" y="5" width="4" height="14" rx="1" fill="currentColor"/></svg></button></div>
</div></div></section>
```

### Progress bar (feedback)

| | |
|---|---|
| Class | `.hd-bar` themes/m4p_theme/assets/css/custom/layout/header.css:127<br>`.hd-bar i` themes/m4p_theme/assets/css/custom/layout/header.css:128<br>`.hd-bar.is-ok i` themes/m4p_theme/assets/css/custom/layout/header.css:129<br>`.m4p-deal__bar` themes/m4p_theme/assets/css/custom/layout/home-deal.css:132<br>`.m4p-deal__bar (module)` modules/m4p_dealofday/views/css/front.css:30<br>`.m4p-hero__step span (module, hero slide progress)` modules/m4p_heroslider/views/css/front.css:21 |
| Context | .hd-bar: none (fill width from --hd-progress); .m4p-deal__bar: module base CSS + --m4p-deal-fill on <i> |
| Variants | minimum-order meter (signal → accent when reached) / deal pool meter / hero slide progress / progress-ring component (components/progress-circle.tpl, no theme CSS) |
| Sizes | height var(--bar-h) (6px); radius var(--r-xs) (hd, deal theme), module fallbacks var(--bar-h, 6px) / var(--r-xs, 2px) (hero); m4p_dealofday base radius 3px literal |
| Tokens | track var(--surface-muted) / var(--border-soft); fill var(--signal) (hd) or var(--accent) (deal, hd .is-ok) |
| States in CSS | complete (.is-ok), animated width |
| Missing states | indeterminate, label pattern |

```html
<div class="hd-bar" style="--hd-progress:62%;max-width:320px"><i></i></div>
<div class="hd-bar is-ok" style="--hd-progress:100%;max-width:320px"><i></i></div>
<span class="m4p-deal__bar" style="display:block;max-width:320px"><i style="--m4p-deal-fill:40%"></i></span>
```

### Countdown (feedback)

| | |
|---|---|
| Class | `.m4p-countdown` themes/m4p_theme/assets/css/custom/layout/countdown.css:2<br>`.m4p-countdown__time` themes/m4p_theme/assets/css/custom/layout/countdown.css:16<br>`.hd-cut .hd-timer` themes/m4p_theme/assets/css/custom/layout/header.css:52<br>`.m4p-deal__clock (module base)` modules/m4p_dealofday/views/css/front.css:19 |
| Context | none. Header strip: the clock icon sits at the start of .hd-msg and only the time (.m4p-countdown__time) is bold white; the [1]…[/1] markers in the translation mark the time. |
| Variants | inline text (deal card, sections) / header strip on the dark band (time in var(--white)) |
| Sizes | var(--fs-14), icon 16–20 px, gap var(--spacing-2) |
| Tokens | icon var(--warn); text inherits; time var(--fw-semibold), tabular-nums |
| States in CSS | closed state (data-state, label swap), [hidden] |
| Missing states | urgent (<1h) style |

```html
<p class="m4p-countdown"><svg class="m4p-icon" width="20" height="20" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><use href="#i-clock"></use></svg>Do końca promocji <b class="m4p-countdown__time">2 h 15 min</b></p>
<p class="m4p-deal__clock m4p-countdown"><svg class="m4p-icon" width="20" height="20" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><use href="#i-clock"></use></svg><time datetime="PT3H12M45S">03:12:45</time><span>do 14:00 dziś</span></p>
```

### Loader (feedback)

| | |
|---|---|
| Class | `.m4p-loader` themes/m4p_theme/assets/css/custom/layout/loader.css:2<br>`.m4p-loader--lg` themes/m4p_theme/assets/css/custom/layout/loader.css:18<br>`.btn[aria-busy] / .btn:has(> .m4p-loader) (icon swap)` themes/m4p_theme/assets/css/custom/layout/loader.css:30<br>`.page-loader` themes/m4p_theme/assets/css/custom/layout/loader.css:43 |
| Context | none. Inside a .btn the ring replaces the .m4p-icon and the label stays; set aria-busy="true" on the button. In a panel: .m4p-loader-panel with role="status" and a visually hidden or visible text line. |
| Variants | in a button (20 px, 2px stroke; light ring on solid buttons) / panel / page loader --lg (32 px, 3px stroke) |
| Sizes | var(--spacing-5) / --lg var(--spacing-8); stroke 2px / 3px |
| Tokens | head var(--accent), track rgba(var(--accent-rgb), .2) / --lg var(--accent-wash); on solid buttons var(--white) on rgba(var(--white-rgb), .35) |
| States in CSS | aria-busy (icon hidden), prefers-reduced-motion (slower) |
| Missing states | skeleton |
| Other implementations | `.opc-cta.is-loading::after` themes/m4p_theme/assets/css/custom/layout/checkout.css:269 – ps_onepagecheckout draws its own ring in a pseudo-element; the theme gives it the same size, colours and animation<br>`.faceted-overlay { display:none }` themes/m4p_theme/assets/css/custom/layout/filters.css:384 – facets module overlay suppressed; the page loader shows instead<br>`qty-input.tpl .spinner-border` themes/m4p_theme/templates/components/qty-input.tpl:36 – kept as the hook theme.js toggles; drawn by .m4p-loader |

```html
<button class="btn btn-primary" type="button" aria-busy="true" disabled><span class="m4p-loader" aria-hidden="true"></span>Zapisywanie</button> <button class="btn btn-outline-primary" type="button" aria-busy="true" disabled><span class="m4p-loader" aria-hidden="true"></span>Sprawdzanie</button>
<div class="m4p-loader-panel" role="status"><span class="m4p-loader m4p-loader--lg" aria-hidden="true"></span><span>Wczytujemy produkty</span></div>
```

### Success / error message (inline) (feedback)

| | |
|---|---|
| Class | `.m4p-msg` + `.m4p-msg--success / --danger / --warning / --info` themes/m4p_theme/assets/css/custom/layout/messages.css:2, :21<br>`.m4p-msg__icon (sprite _partials/message-icon.tpl)` themes/m4p_theme/assets/css/custom/layout/messages.css:30<br>`.m4p-msg__body / __title / __text` themes/m4p_theme/assets/css/custom/layout/messages.css:38, :49<br>`.m4p-msg__action` themes/m4p_theme/assets/css/custom/layout/messages.css:52<br>`.m4p-msg__close` themes/m4p_theme/assets/css/custom/layout/messages.css:60<br>`.m4p-field-error (field error)` themes/m4p_theme/assets/css/custom/layout/messages.css:86 |
| Context | none. Bootstrap `.alert` / `.alert-success / -danger / -warning / -info` outside `#notifications` take the same look (module and core markup); `#notifications` toasts are not part of it |
| Variants | success / danger / warning / info; field error (13 px line under a control) |
| Sizes | padding var(--spacing-3) var(--spacing-4), gap var(--spacing-3), radius var(--r-md), no border, fs-14 / lh-relaxed; icon 20 px; close button var(--control-h-sm) square, r-sm; field error fs-13, icon 16 px |
| Tokens | bg: success var(--success-bg), danger var(--danger-bg), warning var(--signal-wash), info var(--accent-wash); icon: var(--success) / var(--danger-strong) / var(--warn) / var(--accent); title var(--text) 600, sentence after a title var(--text-2), single sentence var(--text); action var(--accent) 600 underlined; field error text var(--danger-strong) |
| States in CSS | hidden (`[hidden]`), dismiss (`data-bs-dismiss="alert"` on `.alert`), close hover; jQuery `.show()` keeps flex |
| Missing states | – |
| Other implementations | `.m4p-popup__status` modules/m4p_advancedpopup – outputs `m4p-msg m4p-msg--success/--danger`, module fallback styles under `:where()`<br>`.m4p-reorder__status` modules/m4p_homeintro – reorder board status: outputs `m4p-msg m4p-msg--info/--success/--warning/--danger` (adding / added / partly added / not added) with the cart link as `m4p-msg__action`, module fallback under `:where()`; inset in the board by home-intro.css:110<br>`.hd-mc-err` themes/m4p_theme/assets/js/header.js:160 – mini cart line error: `m4p-msg m4p-msg--danger` built by showCartError()<br>`.m4p-ss__err` modules/m4p_searchsuggest – add-to-cart error under a suggestion: outputs `m4p-msg m4p-msg--danger`, module fallback under `:where()`<br>`.m4p-contact-widget__msg / __field-error` modules/m4p_contactwidget – sending error `m4p-msg--danger`, thank-you `m4p-msg--success`; wrong phone / e-mail and missing consent as `m4p-field-error` under the control (`aria-invalid`, `aria-describedby`); module fallback under `:where()`, `--m4p-cw-error-wash`<br>`.m4p-cv-notice` modules/m4p_customerverify/views/js/notice.js:1 – one-time account notices on the home page: `alert alert-success m4p-msg m4p-msg--success` with the circle-check icon, title and sentence; placed above the home content by home.css (max 760 px, var(--spacing-2) above, var(--spacing-7) below) |

Markup: error `role="alert"`, the others `role="status"`; a field with an error carries `aria-invalid="true"` and `aria-describedby="<id>-error"` pointing to `.m4p-field-error` (`_partials/form-errors.tpl` with `field_id`).

```html
<div class="m4p-msg m4p-msg--success" role="status"><svg class="m4p-icon m4p-msg__icon" width="20" height="20" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><use href="#i-circle-check"></use></svg><div class="m4p-msg__body"><p class="m4p-msg__title">Cennik wysłany</p><p class="m4p-msg__text">Sprawdź skrzynkę podanego adresu.</p><a class="m4p-msg__action" href="#">Zobacz katalog</a></div><button type="button" class="m4p-msg__close" aria-label="Zamknij" title="Zamknij"><svg class="m4p-icon" width="18" height="18" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><use href="#i-x"></use></svg></button></div>
<div class="m4p-msg m4p-msg--danger" role="alert"><svg class="m4p-icon m4p-msg__icon" width="20" height="20" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><use href="#i-circle-alert"></use></svg><p class="m4p-msg__body">Wybierz metodę dostawy.</p></div>
<div class="m4p-msg m4p-msg--warning" role="status"><svg class="m4p-icon m4p-msg__icon" width="20" height="20" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><use href="#i-triangle-alert"></use></svg><p class="m4p-msg__body">Najpierw wybierz metodę dostawy.</p></div>
<div class="m4p-msg m4p-msg--info" role="status"><svg class="m4p-icon m4p-msg__icon" width="20" height="20" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><use href="#i-info"></use></svg><p class="m4p-msg__body">Nie masz jeszcze zamówień.</p></div>
<input class="form-control" id="ds-email" aria-invalid="true" aria-describedby="ds-email-error" value="jan@"><div class="m4p-field-error" id="ds-email-error"><svg class="m4p-icon" width="16" height="16" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><use href="#i-circle-alert"></use></svg><ul><li>Wpisz pełny adres e-mail.</li></ul></div>
```
