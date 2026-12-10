# M4P – motyw PrestaShop B2B i B2C

[English](README.md)

**Darmowy motyw open source dla PrestaShop 9 do sklepów B2B i B2C.** Hurt i detal działają na jednym motywie: jedno ustawienie przełącza sklep między trybem B2B, B2C i mieszanym, w którym firmy i klienci prywatni kupują w tym samym sklepie.

![Strona główna w widoku B2B na komputerze i B2C na telefonie](docs/screenshots/home-b2c-b2b.webp)

**Sklep demo:** [demo.modules4presta.io](https://demo.modules4presta.io)

| Dostęp | Login | Hasło |
|---|---|---|
| Klient B2C | `klient@example.com` | `Demo-B2C-ba8d34` |
| Klient B2B (ceny netto) | `firma@example.com` | `Demo-B2B-0c75b5` |
| [Panel](https://demo.modules4presta.io/admin19023u8918hwo1123), sandbox | `test@modules4presta.io` | `mnEDe8IuVwyDHJfgzcbXijL5qY0=` |

## Tryby sprzedaży

| Tryb | Co widzi klient |
|---|---|
| **B2B** | Ceny netto. Gość widzi ceny po zalogowaniu. Konto firmowe. |
| **B2C** | Ceny brutto dla wszystkich. Konto prywatne bez danych firmy. |
| **Mieszany** | Klient z grupy firmowej widzi sklep B2B, pozostali sklep B2C. |

Po instalacji sklep działa w trybie B2C. Sklep, który aktualizuje m4p_core ze starszej wersji, zostaje przy swoim trybie (B2B, jeśli żadnego nie miał). Tryb ustawia się w **M4P › Ustawienia wspólne › Model sprzedaży** ([m4p_core](https://github.com/modules4presta/m4p_core)).

## Maile w wyglądzie motywu

Potwierdzenie i statusy zamówienia, płatność, konto, hasło, kontakt i newsletter, maile do sklepu oraz maile modułów m4p, `ps_emailalerts` i `ps_emailsubscription` – po polsku i angielsku, z układem na telefon i trybem ciemnym. Dane sklepu, numer przesyłki, wiersz VAT i zdanie w stopce z adresem odbiorcy dostarcza m4p_core.

## Szybkość i dostępność

- Obraz LCP ładowany z wyprzedzeniem, krytyczny CSS w nagłówku strony.
- Miniatury w WebP z zapasowym JPEG. Przy włączonym limicie rozmiaru zdjęć w M4P Core żaden plik zdjęcia produktu nie przekracza 200 KB.
- Skrypty niepotrzebne do pierwszego widoku czekają na pierwszą interakcję.
- Każdy obraz ma wymiary, więc układ nie przeskakuje podczas ładowania.
- Jeden H1 na stronę; animacje zatrzymują się przy `prefers-reduced-motion`.
- Kolory, rozmiary i odstępy jako tokeny w jednym pliku `assets/css/custom/tokens.css`; ikony SVG z [Lucide](https://lucide.dev), bez fontów ikon; obsługa motywów potomnych.

Lighthouse 13.5.0 na [demo.modules4presta.io](https://demo.modules4presta.io), motyw 1.0.1, 30 listopada 2026. Mediana z trzech pomiarów każdej strony; pomiary na telefon w domyślnej emulacji Lighthouse ze spowolnioną siecią i procesorem.

PageSpeed Insights dla strony głównej, 1 grudnia 2026:

| Telefon | Komputer |
|---|---|
| ![PageSpeed Insights na telefonie: wydajność 99, dostępność 100, dobre praktyki 100, SEO 100, LCP 2,1 s, TBT 20 ms, CLS 0](docs/screenshots/pagespeed-home-mobile.webp) | ![PageSpeed Insights na komputerze: wydajność 99, dostępność 100, dobre praktyki 100, SEO 100, LCP 0,8 s, TBT 20 ms, CLS 0,018](docs/screenshots/pagespeed-home-desktop.webp) |

**Telefon**

| Strona | Wydajność | Dostępność | Dobre praktyki | SEO | LCP | CLS | TBT |
|---|---|---|---|---|---|---|---|
| Strona główna | 93 | 100 | 100 | 100 | 3,1 s | 0 | 122 ms |
| Lista kategorii | 85 | 100 | 100 | 100* | 4,4 s | 0 | 20 ms |
| Karta produktu | 92 | 100 | 100 | 100* | 3,3 s | 0 | 40 ms |
| Koszyk | 95 | 100 | 100 | 100* | 3,0 s | 0 | 22 ms |
| Wpis na blogu | 91 | 100 | 100 | 100* | 3,5 s | 0 | 19 ms |

**Komputer**

| Strona | Wydajność | Dostępność | Dobre praktyki | SEO | LCP | CLS | TBT |
|---|---|---|---|---|---|---|---|
| Strona główna | 99 | 100 | 100 | 100 | 0,8 s | 0,02 | 0 ms |
| Lista kategorii | 100 | 100 | 100 | 100* | 0,5 s | 0,01 | 0 ms |
| Karta produktu | 100 | 100 | 100 | 100* | 0,7 s | 0,01 | 0 ms |
| Koszyk | 98 | 100 | 100 | 100* | 1,1 s | 0 | 0 ms |
| Wpis na blogu | 98 | 100 | 100 | 100* | 1,0 s | 0 | 0 ms |

\* Bez audytu „Strona zablokowana przed indeksowaniem”.

Motyw nie dodaje `noindex` do żadnej strony. Sklep demo ukrywa przed wyszukiwarkami swój przykładowy katalog własnym modułem demo, dlatego wynik SEO powyżej pomija jedyny audyt, którego to ustawienie nie przechodzi.

## Zrzuty ekranu

**Listing kategorii z filtrami**

![Listing kategorii z filtrami i cenami netto](docs/screenshots/listing.webp)

**Karta produktu**

![Karta produktu z ceną netto, jednostką i terminem dostawy](docs/screenshots/product.webp)

**Koszyk**

![Koszyk z odliczaniem do godziny zamówień](docs/screenshots/cart.webp)

**Kasa**

![Kasa na jednej stronie z danymi firmy i adresami dostawy](docs/screenshots/checkout.webp)

**Panel klienta B2B**

![Panel klienta B2B z ostatnimi zamówieniami i ponownym zamówieniem](docs/screenshots/account-b2b.webp)

**Telefon**

![Menu, strona główna i karta produktu na telefonie](docs/screenshots/mobile.webp)

## Instalacja

1. Pobierz `m4p_theme-<wersja>.zip` z [najnowszego wydania](https://github.com/modules4presta/Prestashop-B2B-B2C-Theme/releases/latest). Archiwum „Source code” nie instaluje się jako motyw.
2. W panelu otwórz **Wygląd › Motyw i Logo › Dodaj Szablon › Importuj ze swojego komputera**, wybierz plik i kliknij **Zapisz**. Wgranie kopiuje moduły potrzebne motywowi (`dependencies/modules/`) do `modules/`.
3. Kliknij **Użyj tego szablonu** i potwierdź **Tak**. Trwa to ok. 30 sekund; ten krok instaluje i włącza moduły.
4. Wygeneruj ponownie istniejące zdjęcia w **Wygląd › Zdjęcia › Wygeneruj ponownie miniatury**. Motyw dodaje własne rozmiary zdjęć: od `default_xs` do `default_xl`, `product_main`, `product_main_2x`, `category_cover` i `category_cover_2x`.
5. Wybierz tryb w **M4P › Ustawienia wspólne › Model sprzedaży**.

> **Uwaga:** jeśli sklep ma już któryś z modułów motywu, wgranie paczki zastąpi jego pliki kopiami z paczki, a **Użyj tego szablonu** go nie zaktualizuje. Starszy moduł z paczki cofnie pliki poniżej wersji zapisanej w bazie; nowszy zostawi w bazie starą wersję, dopóki nie wgrasz paczki z jego wydania w **Moduły › Menedżer modułów › Załaduj moduł**. W sklepie z tymi modułami motyw aktualizuje się według sekcji „Aktualizacja”.

Motyw startuje z neutralnymi tekstami. Zdjęcie, tytuł i tekst sekcji newslettera ustawia się w **M4P Core**; bez zdjęcia sekcja ma układ tekstowy. Miniatury kategorii generują się przy pierwszym wyświetleniu kategorii.

## Aktualizacja

Motywu o tej samej nazwie nie da się wgrać drugi raz, a aktywnego nie da się usunąć, więc aktualizacja jest ręczna:

1. Najpierw zaktualizuj moduły, m4p_core przed pozostałymi: wgraj paczkę z wydania każdego modułu, którego wersja w tabeli w README.md jest nowsza niż Twoja, w **Moduły › Menedżer modułów › Załaduj moduł**; PrestaShop sam uruchomi aktualizację. Szablony motywu korzystają z funkcji tych wersji, więc ze starszymi modułami karta produktu i koszyk przestaną działać.
2. Skopiuj pliki z nowej paczki do `themes/m4p_theme/`, bez katalogu `dependencies/`.
3. Usuń `config/themes/m4p_theme/shop<id>.json`, potem kliknij **Zaawansowane › Wydajność › Wyczyść pamięć podręczną**. Przycisk czyści też `themes/m4p_theme/assets/cache/` i zmienia nazwy paczek CSS i JS, więc przeglądarki i CDN pobiorą nowe; `bin/console cache:clear` tego nie robi.
4. Własne zmiany trzymaj w motywie potomnym, żeby aktualizacja ich nie nadpisała.

Wersje modułów w paczce: [README.md](README.md#modules-in-release-131).

Wymagania: PrestaShop 9.1.x albo 9.2.x, PHP zgodne z tą wersją PrestaShop, moduł [m4p_core](https://github.com/modules4presta/m4p_core) 1.31.1 lub nowszy (jest w paczce). Lista modułów sekcji i instrukcja dla programistów: [README.md](README.md#modules).

## Licencja

[MIT](LICENSE). Motyw powstał na bazie motywu PrestaShop Hummingbird; kod Hummingbirda w plikach z niego ([LICENSE.hummingbird.files](LICENSE.hummingbird.files)) zostaje na AFL-3.0 ([LICENSE.hummingbird](LICENSE.hummingbird)), szczegóły w [NOTICE](NOTICE).

## Modules4Presta

Motyw tworzy [Modules4Presta](https://modules4presta.io) (Nice Code sp. z o.o.): darmowe i płatne moduły PrestaShop oraz wdrożenia sklepów B2B na PrestaShop. [Gotowy sklep B2B na tym motywie](https://modules4presta.io/i/18-sklep-internetowy-b2b-prestashop) ma zainstalowane i skonfigurowane moduły. Filmy: [YouTube](https://www.youtube.com/@Modules4Presta-h2t).
