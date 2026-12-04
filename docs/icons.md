# Ikony

Zestaw SVG motywu. Artwork pochodzi z [Lucide](https://lucide.dev) (ISC, część ikon MIT
po projekcie Feather); obie noty są w `LICENSE.lucide` i muszą zostać z motywem.

## Użycie

```smarty
{include file='_partials/icon.tpl' icon='truck'}
{include file='_partials/icon.tpl' icon='x' icon_size=18 icon_class='js-search-clear'}
{include file='_partials/icon.tpl' icon='check' icon_label='Zrobione'}
```

| Parametr | Domyślnie | Znaczenie |
| --- | --- | --- |
| `icon` | – | slug symbolu, bez przedrostka `i-` |
| `icon_size` | `20` | bok kwadratu w px (`width` i `height`) |
| `icon_class` | – | dodatkowe klasy na `<svg>` |
| `icon_label` | – | nazwa dla czytników ekranu; bez niej ikona jest dekoracyjna |

Kolor bierze się z `currentColor`, więc ikona dziedziczy kolor tekstu kontrolki.
Rozmiar ustawia `icon_size`; w regułach responsywnych nadpisuje się `width` i `height`
selektora `.m4p-icon`, nie `font-size`.

Ikona bez `icon_label` nie ma nazwy dostępnej – przycisk, w którym siedzi, musi mieć
`aria-label` albo widoczny tekst.

### Dobór rozmiaru przy zamianie Font Awesome

Glif Font Awesome zajmuje część kwadratu `font-size`, ikona Lucide wypełnia swoje pole
inaczej – ten sam `font-size` daje inny rozmiar optyczny. `icon_size` liczy się z rysunku:
wysokość tuszu glifu FA przy danym `font-size` dzielona przez udział tuszu ikony Lucide
w jej polu (wraz z grubością obrysu). Ikony pełnoformatowe (`mail`, `phone`, `tag`,
`pencil`) wypadają blisko `font-size`, strzałki o kilka px wyżej, a szewrony mniej więcej
półtora raza wyżej, bo `chevron-*` zajmuje tylko połowę swojego pola.

## Dostępne symbole

Ta lista to jedyne ikony motywu. Przed dodaniem ikony – w szablonie, CSS albo JS – wybiera się
slug stąd; nowy symbol tylko wtedy, gdy żaden nie pasuje: wpis w `ICONS` generatora, wiersz tutaj,
uruchomienie generatora. Fontów ikon (Material Icons, Font Awesome) motyw nie ładuje, także w
markupie budowanym przez JS – tam `window.m4pIcon('<slug>', <px>)` z `assets/js/custom.js`.

| Slug | Przeznaczenie |
| --- | --- |
| `bike` | rower (ikony menu, branża rowerowa) |
| `mountain` | teren, góry (menu) |
| `route` | trasa, dostawa po trasie |
| `map-pin` | adres, pochodzenie produktu, lokalizacja |
| `wrench` | serwis, naprawa |
| `toolbox` | narzędzia, zestaw |
| `settings` | ustawienia, konfiguracja |
| `hard-hat` | BHP, odzież robocza |
| `shield-check` | gwarancja, bezpieczeństwo, weryfikacja |
| `zap` | szybko, energia, elektryka |
| `shirt` | odzież |
| `glasses` | okulary, akcesoria |
| `globe` | język sklepu (przełącznik języka w pasku nad nagłówkiem) |
| `package` | paczka, opakowanie, wysyłka |
| `boxes` | zamówienie hurtowe, szybkie zamówienie, magazyn |
| `truck` | dostawa, transport |
| `store` | sklep, punkt odbioru |
| `building` | firma, konto firmowe |
| `clock` | godzina, termin, cut-off |
| `tag` | cena, promocja |
| `tags` | kategorie cen, rabaty |
| `percent` | rabat procentowy |
| `credit-card` | płatność kartą |
| `shopping-bag` | zakupy, koszyk (alternatywa) |
| `shopping-cart` | koszyk, dodaj do koszyka |
| `star` | ocena, wyróżnienie |
| `award` | nagroda, jakość |
| `gift` | prezent, gratis |
| `phone` | telefon |
| `mail` | e-mail |
| `headphones` | obsługa klienta, infolinia |
| `users` | klienci, grupa |
| `heart` | ulubione (lista życzeń) |
| `lock` | cena po zalogowaniu, zabezpieczenie |
| `menu` | menu na telefonie (hamburger) |
| `layout-grid` | „Kategorie” w niskim nagłówku po przewinięciu |
| `x` | zamknij, usuń filtr, usuń pozycję z mini koszyka |
| `check` | potwierdzenie, wybrane |
| `plus` | zwiększ ilość, dodaj |
| `pencil` | edytuj |
| `trash-2` | usuń |
| `search` | wyszukiwarka |
| `user` | konto, logowanie |
| `log-out` | wyloguj |
| `contact-round` | dane kontaktowe, opiekun |
| `calendar` | data, dzień dostawy |
| `printer` | drukuj |
| `message-circle-more` | czat, wiadomość |
| `circle-question-mark` | pomoc, FAQ |
| `triangle-alert` | ostrzeżenie |
| `external-link` | link zewnętrzny |
| `chevron-down` | rozwiń |
| `chevron-left` | poprzedni (mały) |
| `chevron-right` | dalej, następny (mały) |
| `arrow-right` | link „Wszystkie”, następne w szynie |
| `eye` | podgląd, pokaż hasło |
| `arrow-left` | wstecz, poprzednie w szynie |
| `circle-user` | profil, konto w nagłówku |
| `file-text` | dokument, faktura, PDF, zamówienie z pliku |
| `download` | pobierz |
| `map-pin-plus` | dodaj adres |
| `receipt` | paragon, rachunek |
| `rotate-ccw` | zamów ponownie, historia zamówień |
| `info` | informacja |
| `circle-check` | sukces, spełniony warunek |
| `chevron-up` | zwiń |
| `list-filter` | filtry |
| `list` | widok listy produktów |
| `circle-alert` | błąd |
| `house` | strona główna |
| `user-cog` | ustawienia konta |
| `thumbs-up` | przydatne (opinie) |
| `thumbs-down` | nieprzydatne (opinie) |
| `flag` | zgłoś |
| `circle-plus` | dodaj nowy element |
| `minus` | zmniejsz ilość |
| `copy` | kopiuj do schowka (belka demo) |
| `key-round` | dostęp, konta testowe (belka demo) |
| `code` | kod źródłowy, open source (belka demo) |
| `snowflake` | przechowywanie w chłodni (fakt na karcie produktu, wybierany w `m4p_core`) |
| `landmark` | płatność przelewem (ikona metody płatności, wybierana w `m4p_core`) |
| `hand-coins` | płatność przy odbiorze (ikona metody płatności, wybierana w `m4p_core`) |
| `warehouse` | odbiór w magazynie (ikona przewoźnika, wybierana w `m4p_core`) |
| `truck-cold` | dostawa z chłodnią – własny symbol: ciężarówka Lucide ze śnieżynką w skrzyni (`CUSTOM` w generatorze; ikona przewoźnika, wybierana w `m4p_core`) |
| `history` | historia zamówień (menu konta: Zamówienia) |
| `bell` | powiadomienia o dostępności (menu konta) |
| `key` | klucz API (menu konta, dropshipping) |
| `repeat` | zamów ponownie (pulpit konta, lista zamówień) |
| `thermometer` | temperatura przechowywania (fakt na karcie produktu, wybierany w `m4p_core`) |
| `scale` | sprzedaż na wagę (nota w boksie zakupu) |

## Generator

Jedna lista slugów obsługuje trzy pliki. Generator leży w `guidelines/open-source/`:

```
python3 guidelines/open-source/make_lucide_icons.py
```

| Plik | Zawartość |
| --- | --- |
| `modules/m4p_megamenu/classes/M4pMegaMenuIcons.php` | ikony pickera w back office, jako wewnętrzny markup SVG |
| `themes/m4p_theme/templates/_partials/icons-sprite.tpl` | sprite motywu, `<symbol id="i-<slug>">` |
| `themes/m4p_theme/modules/m4p_megamenu/views/templates/front/_partials/menu-icon.tpl` | slugi, które menu bierze ze sprite'a zamiast z własnego markupu |

W liście `ICONS` każdy wpis ma slug, cel (`m` – moduł, `t` – motyw, `mt` – oba) oraz klasy
Font Awesome, które zastąpił. Wersja `lucide-static` jest przypięta, więc ikony modułu
i motywu zawsze pochodzą z tego samego zestawu.

Sprite dołącza się raz na stronę w `layouts/layout-both-columns.tpl`.

## Budżet sprite'a

Generator przerywa pracę i nie zapisuje niczego, gdy:

- szablon motywu woła slug, którego nie ma na liście,
- slug jest na liście motywu, ale nie używa go żaden szablon ani nie jest dzielony
  z modułem (menu rysuje slugi wybrane w back office, więc `mt` wystarcza za użycie),
- z listy modułu znika slug, który wygenerowany `M4pMegaMenuIcons.php` jeszcze ma –
  wiersze menu trzymają slug w bazie, więc usunięcie potwierdza się `--allow-drop`.

Za użycie liczy się też `acc_icon='…'` przekazany do wiersza menu konta
(`components/account-menu-link.tpl`, także przez `$accLink`).

Po dodaniu albo usunięciu ikony w szablonie trzeba uruchomić generator; samo dopisanie
`{include}` nie powiększa sprite'a.

## Material Icons

Zniknął. Font motywu classic nie jest już ładowany ani preloadowany: 101 glifów w 52 szablonach
zastąpił sprite (mapa kodów: `material-na-lucide.md`), pole ilości bierze slugi zamiast kodów,
a serduszko `blockwishlist`, jedyne wystąpienie poza motywem, jest rysowane maską w
`custom/layout/wishlist.css`.

## Font Awesome

Font Awesome zostaje załadowany. Ikony renderowane poza motywem biorą klasy FA, których
motyw nie kontroluje:

| Źródło | Co renderuje |
| --- | --- |
| `m4p_homefeatures`, `m4p_homebanner`, `m4p_homecategories` | klasy FA z `ps_configuration` (`M4P_HF_*_ICON`, `M4P_HB_ICON`, `M4P_HC_*_ICON`) – 13 ikon na stronie głównej |
| `ets_blog` (`single_post.tpl`, `list_helper.tpl`) | szablony front modułu, bez nadpisania w motywie |

Odpowiedniki Lucide dla klas, które zostają: `fa-truck-fast` → `truck`,
`fa-box-open` → `package-open`, `fa-percentage` → `percent`, `fa-undo-alt` → `rotate-ccw`,
`fa-star` → `star`, `fa-check-circle` → `circle-check`, `fa-shopping-bag` → `shopping-bag`,
`fa-tags` → `tags`, `fa-cogs` → `settings`, `fa-award` → `award`, `fa-reply` → `reply`,
`fa-trash` → `trash-2`, `fa-pencil` → `pencil`.

Zdjęcie Font Awesome wymaga wcześniej: pola ikon w trzech modułach `m4p_home*` na slugi
Lucide (z migracją wartości w `ps_configuration`) i nadpisania dwóch szablonów `ets_blog`
w motywie.

## Następny krok

Lista slugów ma trafić do wspólnej biblioteki `nicecode/presta-ui`, instalowanej przez
composer jako zależność deweloperska; generator będzie ją czytał zamiast trzymać u siebie.
Biblioteka jeszcze nie istnieje – do tego czasu źródłem prawdy jest `ICONS`
w `guidelines/open-source/make_lucide_icons.py`.
