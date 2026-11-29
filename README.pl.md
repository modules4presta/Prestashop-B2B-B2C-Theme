# M4P – motyw PrestaShop B2B i B2C

[English](README.md)

**Darmowy motyw open source dla PrestaShop 9 do sklepów B2B i B2C.** Hurt i detal działają na jednym motywie: jedno ustawienie przełącza sklep między trybem B2B, B2C i mieszanym, w którym firmy i klienci prywatni kupują w tym samym sklepie.

![Strona główna w widoku B2B na komputerze i B2C na telefonie](docs/screenshots/home-b2c-b2b.webp)

**Sklep demo:** [BRAK: https://demo.modules4presta.io po migracji]

| Dostęp | Login | Hasło |
|---|---|---|
| Klient B2C | [BRAK] | [BRAK] |
| Klient B2B (ceny netto) | [BRAK] | [BRAK] |
| Panel, sandbox: [BRAK: adres panelu] | [BRAK] | [BRAK] |

## Tryby sprzedaży

| Tryb | Co widzi klient |
|---|---|
| **B2B** | Ceny netto. Gość widzi ceny po zalogowaniu. Konto firmowe. |
| **B2C** | Ceny brutto dla wszystkich. Konto prywatne bez danych firmy. |
| **Mieszany** | Klient z grupy firmowej widzi sklep B2B, pozostali sklep B2C. |

Po instalacji sklep działa w trybie B2C. Sklep, który aktualizuje m4p_core ze starszej wersji, zostaje przy swoim trybie (B2B, jeśli żadnego nie miał). Tryb ustawia się w **M4P › Ustawienia wspólne › Model sprzedaży** ([m4p_core](https://github.com/modules4presta/m4p_core)).

## Szybkość i dostępność

- Obraz LCP ładowany z wyprzedzeniem, krytyczny CSS w nagłówku strony.
- Miniatury w WebP z zapasowym JPEG. Przy włączonym limicie rozmiaru zdjęć w M4P Core żaden plik zdjęcia produktu nie przekracza 200 KB.
- Skrypty niepotrzebne do pierwszego widoku czekają na pierwszą interakcję.
- Każdy obraz ma wymiary, więc układ nie przeskakuje podczas ładowania.
- Jeden H1 na stronę; animacje zatrzymują się przy `prefers-reduced-motion`.
- Kolory, rozmiary i odstępy jako tokeny w jednym pliku `assets/css/custom/tokens.css`; ikony SVG z [Lucide](https://lucide.dev), bez fontów ikon; obsługa motywów potomnych.

[BRAK: tabela Lighthouse – jak w README.md]

Motyw nie dodaje `noindex` do żadnej strony. Sklep demo ukrywa przed wyszukiwarkami swój przykładowy katalog własnym modułem demo; pomiary zrobiono z wyłączonym tym ustawieniem.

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

1. Skopiuj pliki z nowej paczki do `themes/m4p_theme/`, bez katalogu `dependencies/`.
2. Usuń `config/themes/m4p_theme/shop<id>.json`, potem kliknij **Zaawansowane › Wydajność › Wyczyść pamięć podręczną**. Przycisk czyści też `themes/m4p_theme/assets/cache/` i zmienia nazwy paczek CSS i JS, więc przeglądarki i CDN pobiorą nowe; `bin/console cache:clear` tego nie robi.
3. Moduł zaktualizujesz, wgrywając paczkę z jego wydania w **Moduły › Menedżer modułów › Załaduj moduł**; PrestaShop sam uruchomi aktualizację.
4. Własne zmiany trzymaj w motywie potomnym, żeby aktualizacja ich nie nadpisała.

Wersje modułów w paczce: [README.md](README.md#modules-in-release-100).

Wymagania: PrestaShop 9.1.x, PHP zgodne z PrestaShop 9.1, moduł [m4p_core](https://github.com/modules4presta/m4p_core) (jest w paczce). Lista modułów sekcji i instrukcja dla programistów: [README.md](README.md#modules).

## Licencja

[AFL-3.0](LICENSE). Motyw powstał na bazie motywu PrestaShop Hummingbird – szczegóły w [NOTICE](NOTICE).

## Modules4Presta

Motyw tworzy [Modules4Presta](https://modules4presta.io) (Nice Code sp. z o.o.): darmowe i płatne moduły PrestaShop oraz wdrożenia sklepów B2B na PrestaShop. [Gotowy sklep B2B na tym motywie]([BRAK: adres oferty]) ma zainstalowane i skonfigurowane moduły. Filmy: [YouTube](https://www.youtube.com/@Modules4Presta-h2t).
