import html
import json
import re
from pathlib import Path

HERE = Path(__file__).parent
PS = HERE.parents[3]  # docs/design-system -> m4p_theme -> themes -> prestashop
INV = json.loads((HERE / "inventory.json").read_text(encoding="utf-8"))
FILES = json.loads((HERE / "css-files.json").read_text(encoding="utf-8"))
e = html.escape

GROUPS = [("buttons", "Akcje"), ("forms", "Formularze"), ("navigation", "Nawigacja"), ("overlays", "Nakładki"), ("content", "Treść"), ("media", "Media"), ("feedback", "Informacja zwrotna")]
PHONE_ONLY = ("Mobile drawer", "Bottom sheet")


def css_bundle():
    parts = []
    for f in FILES:
        p = PS / f
        if not p.exists():
            continue
        css = p.read_text(encoding="utf-8", errors="replace")
        css = re.sub(r"@font-face\s*{[^}]*}", "", css)
        css = re.sub(r"url\((?!['\"]?data:)[^)]*\)", "none", css)
        css = css.replace("</style", "<\\/style")
        parts.append(f"/* {f} */\n{css}")
    return "\n".join(parts)


def sprite():
    t = (PS / "themes/m4p_theme/templates/_partials/icons-sprite.tpl").read_text(encoding="utf-8")
    t = re.sub(r"\{\*.*?\*\}", "", t, flags=re.S)
    return t.replace("<svg ", '<svg style="display:none" ', 1)


def meta(c):
    sel = "".join(f'<li><code>{e(s["sel"])}</code> <span>{e(s["file"].split("/")[-1])}:{s["line"]}</span></li>' for s in c["selectors"][:6])
    more = f'<li class="ds-more">i {len(c["selectors"]) - 6} innych</li>' if len(c["selectors"]) > 6 else ""
    def txt(v):
        if isinstance(v, (list, tuple)):
            return ", ".join(txt(x) for x in v)
        if isinstance(v, dict):
            return "; ".join(f"{k}: {txt(x)}" for k, x in v.items())
        return str(v or "")
    dup = len(c.get("duplicates") or [])
    rows = [("Klasa", f"<ul>{sel}{more}</ul>"), ("Warianty", e(txt(c["variants"]))), ("Rozmiary", e(txt(c["sizes"]))), ("Tokeny", e(txt(c["tokens"]))),
            ("Stany w CSS", e(txt(c["states_present"]))), ("Brakuje stanów", e(txt(c["states_missing"]))), ("Kontekst", e(txt(c["wrapper"])))]
    if dup:
        rows.append(("Inne wersje", f"{dup} – lista w DESIGN-SYSTEM.md"))
    return "<dl class=\"ds-meta\">" + "".join(f"<div><dt>{k}</dt><dd>{v}</dd></div>" for k, v in rows if v) + "</dl>"


def is_gap(c):
    return str(c.get("wrapper") or "").upper().startswith("GAP") or c["name"] in ("Button – danger",) and "unthemed" in str(c)


def section(c, i):
    gap = is_gap(c)
    demo = c["html"] or ""
    if c["name"].startswith(PHONE_ONLY):
        demo = f'<p class="ds-note">Komponent działa tylko poniżej 720 px – podgląd w ramce telefonu na dole strony.</p>'
    flag = '<span class="ds-gap">brak w motywie</span>' if gap else ""
    return (f'<section class="ds-c" id="c{i}"><div class="ds-ch"><h3>{e(c["name"])}</h3>{flag}</div>'
            f'<div class="ds-demo">{demo}</div>{meta(c)}</section>')


CONFLICTS = [
    ("m4p_b2b.css:67–68", "`.btn{border-radius:.5rem}` – każdy przycisk bez własnego promienia ma 8 px zamiast --r-sm (CTA hero, sortowanie, filtr)"),
    ("m4p_b2b.css:33", "`a{color:#1f2937}` – zwykłe linki grafitowe zamiast --accent"),
    ("m4p_b2b.css:362–371", "pola: promień 8 px, ramka #e7e9ec, grafitowy focus – inny system niż forms.css"),
    ("m4p_b2b.css:18–24", "--bs-primary grafitowy, --bs-border-radius .5rem – nadpisuje kolor i promień Bootstrapa"),
    ("checkout.css:8", "`:root{--border:…}` ładowane na każdej stronie – --border to #e7e9ec zamiast #d5d5cd z tokens.css"),
    ("home.css:226", "strzałki karuzeli produktów okrągłe (50%) – inne niż strzałki hero (r-sm)"),
    ("product.css:111, 223, 259, 918", "zoom, zamknięcie i strzałki galerii, przyciski udostępniania – okrągłe"),
    ("wishlist.css:333, 358; product-miniature.css:91, 131", "przyciski listy i usuwania – okrągłe"),
    ("m4p_advancedpopup front.css:50", "zamknięcie popupu okrągłe"),
    ("m4p_homeabout front.css:30", "przycisk pauzy filmu okrągły"),
    ("filtry: szablon aktywnego filtra", "Bootstrap `rounded-pill !important` wygrywa z --r-sm z filters.css:108 – chip pigułka"),
    ("blog.css:129", "kategorie bloga jako pigułki"),
    ("filters.css:251 / product-miniature.css:313 vs strona produktu", "kolory wariantów: kółka na liście, kwadraty r-md na karcie produktu"),
    ("promienie poza skalą", "checkout.css:3 (18 px), :371 (12 px); auth.css:46 (12 px); header.css:204 (12 px); megamenu.css:167 (8 px); cookies.css (14/10 px)"),
    ("wysokości przycisków poza --control-h", "home.css:225 (36), listing.css:294 (38), :437 (42), megamenu.css:190, 225 (36), header.css:67 (56), m4p_searchsuggest 48/36/34/32, product.css 48/52"),
    ("kolory na sztywno mimo tokenu", "listing.css:297, 403, 443, 445; image-slider.css:49; product.css:119, 195; header.css:7–8; cookies.css:10–20"),
    ("czcionki na sztywno", "product.css:749 ('Sora'), cms.css:10 ('Montserrat')"),
    ("wiele wersji jednego komponentu", "stepper ilości, strzałki sliderów, paski postępu, paginacja – po 2–6 implementacji o różnych rozmiarach"),
    ("doc.css:163", "dolna linia pod ostatnim wierszem tabeli (zasada: linie dzielą wiersze)"),
    ("kontrast: .btn-dark-ghost", "tekst #1f2937 na #1c1c1a (1,2:1) – link z m4p_b2b.css:33 przebija kolor przycisku na ciemnym tle"),
    ("kontrast: .product__b2b-old", "stara cena #6b7280 na #e5e5df (3,8:1, potrzeba 4,5:1)"),
]
GAPS = ["przycisk danger (tylko domyślny Bootstrap)", "podpowiedź / tooltip", "skeleton",
        "pole pliku / strefa upuszczania", "własna lista wyboru zamiast natywnego select"]

DS_CSS = """
.ds-wrap { max-width: 1240px; margin: 0 auto; padding: 32px max(16px, env(safe-area-inset-left, 0px)) 80px; display: grid; gap: 32px }
.ds-hd h1 { font-family: var(--font-heading, 'Sora'), sans-serif; font-size: 34px; margin: 0 0 8px }
.ds-hd p { max-width: 68ch; margin: 0 0 8px; color: #55554f }
.ds-box { padding: 20px 24px; background: #fff; border: 1px solid #e6e6e0; border-radius: 8px }
.ds-box h2 { font-size: 20px; margin: 0 0 12px }
.ds-conf { margin: 0; padding: 0; list-style: none; display: grid }
.ds-conf li { display: grid; grid-template-columns: minmax(0, 260px) minmax(0, 1fr); gap: 12px; padding: 8px 0; border-bottom: 1px solid #e6e6e0; font-size: 14px }
.ds-conf li:last-child { border-bottom: 0 }
.ds-conf b { font-family: ui-monospace, monospace; font-size: 12.5px; font-weight: 500; color: #9b3412 }
.ds-gaps { display: flex; flex-wrap: wrap; gap: 6px; margin: 0; padding: 0; list-style: none }
.ds-gaps li { padding: 3px 8px; border-radius: 6px; background: #fbe9e1; color: #9b3412; font-size: 13px }
.ds-nav { position: sticky; top: 0; z-index: 50; display: flex; flex-wrap: wrap; gap: 6px; padding: 8px 0; background: var(--bg, #f8f8f5) }
.ds-nav a { padding: 6px 10px; border-radius: 6px; background: #fff; border: 1px solid #e6e6e0; font-size: 13.5px; text-decoration: none; color: #1c1c1a }
.ds-g { display: grid; gap: 16px }
.ds-g > h2 { font-size: 24px; margin: 8px 0 0 }
.ds-c { display: grid; grid-template-columns: minmax(0, 1.2fr) minmax(0, 1fr); gap: 0; background: #fff; border: 1px solid #e6e6e0; border-radius: 8px; overflow: hidden }
.ds-ch { grid-column: 1 / -1; display: flex; align-items: center; gap: 10px; padding: 12px 18px; border-bottom: 1px solid #e6e6e0 }
.ds-ch h3 { margin: 0; font-size: 16px }
.ds-gap { padding: 2px 8px; border-radius: 6px; background: #fbe9e1; color: #9b3412; font-size: 12.5px; font-weight: 600 }
.ds-demo { position: relative; transform: translateZ(0); min-height: 120px; padding: 24px; background: var(--bg, #f8f8f5); overflow: auto; border-right: 1px solid #e6e6e0 }
.ds-demo > * + * { margin-top: 12px }
.ds-note { color: #55554f; font-size: 14px }
.ds-meta { margin: 0; padding: 14px 18px; display: grid; gap: 8px; font-size: 13px; align-content: start }
.ds-meta div { display: grid; grid-template-columns: 110px minmax(0, 1fr); gap: 8px }
.ds-meta dt { color: #55554f }
.ds-meta dd { margin: 0; overflow-wrap: anywhere }
.ds-meta ul { margin: 0; padding: 0; list-style: none; display: grid; gap: 2px }
.ds-meta code { font-size: 12px; background: #f1f1ec; color: #1c1c1a; padding: 0 4px; border-radius: 3px }
.ds-meta li span { color: #55554f }
.ds-phone { width: 390px; max-width: 100%; height: 760px; border: 1px solid #d5d5cd; border-radius: 12px; background: #fff }
@media (max-width: 860px) { .ds-c { grid-template-columns: minmax(0, 1fr) } .ds-demo { border-right: 0; border-bottom: 1px solid #e6e6e0 } .ds-conf li { grid-template-columns: minmax(0, 1fr) } }
"""


def build():
    css = css_bundle()
    spr = sprite()
    idx = {c["name"]: i for i, c in enumerate(INV)}
    nav = "".join(f'<a href="#g-{g}">{t}</a>' for g, t in GROUPS) + '<a href="#g-phone">Telefon</a>'
    groups = []
    for g, t in GROUPS:
        cs = [c for c in INV if c["group"] == g]
        groups.append(f'<div class="ds-g" id="g-{g}"><h2>{t} ({len(cs)})</h2>{"".join(section(c, idx[c["name"]]) for c in cs)}</div>')
    phone_html = "".join(f'<div style="margin:16px">{c["html"]}</div>' for c in INV if c["name"].startswith(PHONE_ONLY))
    phone_doc = (f'<!doctype html><html lang="pl"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">'
                 f'<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Onest:wght@400;500;600;700&family=Sora:wght@500;600;700&display=swap"><style>{css}</style></head>'
                 f'<body id="category">{spr}{phone_html}</body></html>')
    conf = "".join(f"<li><b>{e(a)}</b><span>{e(b).replace('`', '')}</span></li>" for a, b in CONFLICTS)
    gaps = "".join(f"<li>{e(x)}</li>" for x in GAPS)
    page = f"""<!doctype html>
<html lang="pl">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>m4p_theme – Design system</title>
<link rel="preconnect" href="https://fonts.googleapis.com"><link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Onest:wght@400;500;600;700&family=Sora:wght@500;600;700&display=swap">
<style>{css}
/* design-system page chrome */{DS_CSS}</style>
</head>
<body id="category" class="ds">
{spr}
<div class="ds-wrap">
<header class="ds-hd"><h1>Design system motywu m4p_theme</h1>
<p>Komponenty wyrenderowane prawdziwym CSS sklepu: tokens.css, Bootstrap theme.css, sekcje motywu w kolejności ładowania i CSS modułów m4p – {len(FILES)} plików, tak jak ładuje je front. Co tu widać, to dziś widzi klient.</p>
<p>Każdy komponent ma klasę, która go realizuje (plik:wiersz), warianty, rozmiary, tokeny i stany. Stany najechania i fokusu działają po najechaniu i tabulatorem. Konflikty i braki wymagają decyzji, zanim ujednolicimy kod.</p></header>
<section class="ds-box"><h2>Do decyzji: konflikty ({len(CONFLICTS)})</h2><ul class="ds-conf">{conf}</ul></section>
<section class="ds-box"><h2>Braki w motywie ({len(GAPS)})</h2><ul class="ds-gaps">{gaps}</ul></section>
<nav class="ds-nav" aria-label="Grupy komponentów">{nav}</nav>
{"".join(groups)}
<div class="ds-g" id="g-phone"><h2>Tylko na telefonie: szuflada menu i dolny arkusz</h2><iframe class="ds-phone" title="Komponenty telefonu" srcdoc="{e(phone_doc)}"></iframe></div>
</div>
</body>
</html>"""
    (HERE / "components.html").write_text(page, encoding="utf-8")
    print(len(page))


build()
