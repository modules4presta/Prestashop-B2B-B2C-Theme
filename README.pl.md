# M4P – motyw PrestaShop B2B i B2C

[English](README.md)

**Darmowy motyw open source dla PrestaShop 9 do sklepów B2B i B2C.** Jedno ustawienie przełącza sklep między trybem B2B, B2C i mieszanym, w którym firmy i klienci prywatni kupują w tym samym sklepie.

![Strona główna w widoku B2B na komputerze i B2C na telefonie](docs/screenshots/home-b2c-b2b.webp)

**Sklep demo:** [demo.modules4presta.io](https://demo.modules4presta.io)

| Dostęp | Login | Hasło |
|---|---|---|
| Klient B2C | `klient@example.com` | `Demo-B2C-ba8d34` |
| Klient B2B (ceny netto) | `firma@example.com` | `Demo-B2B-0c75b5` |
| [Panel](https://demo.modules4presta.io/admin19023u8918hwo1123), sandbox | `test@modules4presta.io` | `mnEDe8IuVwyDHJfgzcbXijL5qY0=` |

## Funkcje

| Tryb | Co widzi klient |
|---|---|
| **B2B** | Ceny netto. Gość widzi ceny po zalogowaniu. Konto firmowe. |
| **B2C** | Ceny brutto dla wszystkich. Konto prywatne bez danych firmy. |
| **Mieszany** | Klient z grupy firmowej widzi sklep B2B, pozostali sklep B2C. |

- **Maile w wyglądzie motywu** – zamówienia, konto, kontakt, newsletter i moduły m4p, po polsku i angielsku, z układem na telefon i trybem ciemnym ([docs/mail-theme.md](docs/mail-theme.md)).
- **Szybkość** – PageSpeed Insights 99 dla strony głównej na telefonie i na komputerze ([docs/performance.md](docs/performance.md)).
- **Kasa na jednej stronie** PrestaShop 9.2 w wyglądzie motywu ([docs/one-page-checkout.md](docs/one-page-checkout.md)).
- **Dostępność** – Lighthouse 100 w dostępności, jeden H1 na stronę, animacje zatrzymują się przy `prefers-reduced-motion`.
- **Łatwa zmiana wyglądu** – kolory, rozmiary i odstępy jako tokeny w `assets/css/custom/tokens.css`, ikony SVG z [Lucide](https://lucide.dev), motywy potomne.

## Zrzuty ekranu

| | | |
|---|---|---|
| ![Listing kategorii z filtrami i cenami netto](docs/screenshots/listing.webp) | ![Karta produktu z ceną netto, jednostką i terminem dostawy](docs/screenshots/product.webp) | ![Koszyk z odliczaniem do godziny zamówień](docs/screenshots/cart.webp) |
| Listing kategorii | Karta produktu | Koszyk |
| ![Kasa na jednej stronie z danymi firmy i adresami dostawy](docs/screenshots/checkout.webp) | ![Panel klienta B2B z ostatnimi zamówieniami i ponownym zamówieniem](docs/screenshots/account-b2b.webp) | ![Menu, strona główna i karta produktu na telefonie](docs/screenshots/mobile.webp) |
| Kasa | Panel klienta B2B | Telefon |

## Instalacja

1. Pobierz `m4p_theme-<wersja>.zip` z [najnowszego wydania](https://github.com/modules4presta/Prestashop-B2B-B2C-Theme/releases/latest). Archiwum „Source code” nie instaluje się jako motyw.
2. Otwórz **Wygląd › Motyw i Logo › Dodaj Szablon › Importuj ze swojego komputera**, wybierz plik i kliknij **Zapisz**. Moduły potrzebne motywowi trafią do `modules/`.
3. Kliknij **Użyj tego szablonu** i potwierdź. W ciągu minuty motyw instaluje swoje moduły i wyłącza moduły PrestaShop, które zastępują, np. `ps_mainmenu` ([lista](docs/modules.md#disabled-by-the-theme)).
4. Wygeneruj ponownie zdjęcia w **Wygląd › Zdjęcia › Wygeneruj ponownie miniatury**.
5. Wybierz tryb w **M4P › Ustawienia wspólne › Model sprzedaży**. Nowy sklep działa w trybie B2C.

Sklep startuje z przykładową treścią: menu z kategoriami najwyższego poziomu, slajdy, sekcje strony głównej i dwa wpisy na blogu, po polsku i angielsku. Treść zmienia się w konfiguracji każdego modułu i w **Wygląd › Mega menu**.

> **Uwaga:** w sklepie, który ma już któryś z modułów motywu, wgranie paczki zastąpi jego pliki, a **Użyj tego szablonu** go nie zaktualizuje. Tam motyw aktualizuje się według sekcji [Aktualizacja](#aktualizacja).

## Aktualizacja

Motywu o tej samej nazwie nie da się wgrać drugi raz, więc aktualizacja jest ręczna. Własne zmiany szablonów i CSS trzymaj w motywie potomnym, żeby aktualizacja ich nie nadpisała.

1. Zrób kopię bazy, `themes/m4p_theme/` i katalogów `modules/m4p_*`.
2. Zaktualizuj moduły, najpierw m4p_core. Moduły wydania i ich wersje są w `.github/dependencies.txt` jego [tagu](https://github.com/modules4presta/Prestashop-B2B-B2C-Theme/tags); paczka każdego modułu jest na jego stronie wydań, `https://github.com/modules4presta/<moduł>/releases`. Wgraj każdy moduł nowszy niż wersja w **Moduły › Menedżer modułów** przez **Załaduj moduł**; jego ustawienia i treści zostają. Ze starszymi modułami karta produktu i koszyk przestaną działać.
3. Rozpakuj paczkę motywu (nie ma katalogu nadrzędnego) i skopiuj wszystko oprócz `dependencies/` do `themes/m4p_theme/`, zastępując pliki. Pliki należą do użytkownika, jako który działa PHP, jak reszta sklepu.
4. Zapisz układy stron zmienione w **Wygląd › Szablon i logo › Wybierz układy**. Usuń `config/themes/m4p_theme/shop<id>.json` (po jednym na sklep w multistore) i kliknij **Zaawansowane › Wydajność › Wyczyść pamięć podręczną**; przycisk zmienia też nazwy paczek CSS i JS dla przeglądarek i CDN. Układy stron wracają do ustawień motywu – ustaw swoje ponownie.
5. Aktualizacja nie wprowadza ustawień, które przy nowej instalacji robi **Użyj tego szablonu** (opisanych w `CHANGELOG.md`); te, które chcesz, ustaw ręcznie.

## Wymagania

| | |
|---|---|
| PrestaShop | 9.1.x albo 9.2.x, z wymaganą przez nią wersją PHP |
| Moduły | w paczce; m4p_core jest wymagany, pozostałe zasilają sekcje ([lista](docs/modules.md)) |
| Node.js | 20 lub nowszy, tylko do przebudowy JavaScriptu |

## Dla programistów

```bash
git clone https://github.com/modules4presta/Prestashop-B2B-B2C-Theme.git m4p_theme
cd m4p_theme && npm ci && npm run build
```

Build kompiluje `src/` do `assets/js/theme.js`. Arkusze w `assets/css/custom/` są serwowane tak, jak je zapisano, i zarejestrowane w `config/theme.yml`. Motyw potomny ustawia `parent: m4p_theme` w swoim `config/theme.yml` i zwykle ma własny `tokens.css` oraz kilka szablonów.

## Zgłoszenia i zmiany

Zgłoszenia błędów i pull requesty są mile widziane; najpierw [CONTRIBUTING.md](CONTRIBUTING.md). Luki bezpieczeństwa zgłasza się mailem: [SECURITY.md](SECURITY.md).

## Licencja

[MIT](LICENSE). Pliki przejęte z motywu PrestaShop Hummingbird ([LICENSE.hummingbird.files](LICENSE.hummingbird.files)) zostają na AFL-3.0 ([LICENSE.hummingbird](LICENSE.hummingbird)); [NOTICE](NOTICE) opisuje pochodzenie plików. Fonty: SIL Open Font License 1.1 ([LICENSE.fonts](LICENSE.fonts)); ikony Lucide: ISC ([LICENSE.lucide](LICENSE.lucide)).

## Modules4Presta

Motyw tworzy [Modules4Presta](https://modules4presta.io) (Nice Code sp. z o.o.): darmowe i płatne moduły PrestaShop oraz sklepy B2B na PrestaShop. [Gotowy sklep B2B na tym motywie](https://modules4presta.io/i/18-sklep-internetowy-b2b-prestashop) ma zainstalowane i skonfigurowane moduły. Więcej: [YouTube](https://www.youtube.com/@Modules4Presta-h2t), [moduły open source](https://github.com/modules4presta).
