import json
import re
from pathlib import Path

HERE = Path(__file__).parent
PS = HERE.parents[3]  # docs/design-system -> m4p_theme -> themes -> prestashop
INV = json.loads((HERE / "inventory.json").read_text(encoding="utf-8"))
exec(re.search(r"(CONFLICTS = \[.*?\n\]\nGAPS = \[.*?\])", (HERE / "build.py").read_text(encoding="utf-8"), re.S).group(1))


def txt(v):
    if isinstance(v, (list, tuple)):
        return ", ".join(txt(x) for x in v)
    if isinstance(v, dict):
        return "; ".join(f"{k}: {txt(x)}" for k, x in v.items())
    return str(v or "–").replace("|", "/").replace("\n", " ")


tokens = (PS / "themes/m4p_theme/assets/css/custom/tokens.css").read_text(encoding="utf-8")
tok = re.findall(r"(--[\w-]+)\s*:\s*([^;]+);", tokens)
groups = {}
for name, val in tok:
    key = name.split("-")[2] if name.count("-") > 2 else name[2:]
    groups.setdefault(re.sub(r"\d+$", "", name[2:].split("-")[0]), []).append((name, val.strip()))

out = ["# Design system – m4p_theme", "",
       "Extracted from the theme code (19.11.2026). Rendered with the shop's real CSS in `components.html` "
       "(built by `build.py` from `inventory.json` and `css-files.json`). Agents read this file before designing or implementing a view; "
       "a control that matches no entry below is a system change first.", "",
       "## Status", "", "Accepted 19.11.2026: every proposal below approved by the user. The theme session unifies the code to these decisions; until then the components page shows today's state.", "",
       "## Decisions (binding for every new view and every implementation)", "",
       "- **One button shape.** Every button – text, icon-only, close, zoom, share, wishlist, remove, slider/carousel arrows, video pause – uses the button family: radius `--r-sm`, border 1.5px for secondary, height from the `--control-h` family. No `border-radius: 50%` on controls.",
       "- **Round only where listed:** radio, price-range handle, colour swatches, avatars, status dots, step numbers, the cart counter, decorative blobs.",
       "- **No pills on controls or chips.** Filter chips and blog categories use `--r-sm`; the template's `rounded-pill` goes.",
       "- **Radii only from the token scale** (2/4/6/10 px); heights only from the control-height tokens; colours and fonts only from tokens.",
       "- **m4p_b2b.css does not re-skin the theme:** its global rules for `.btn` radius, `a` colour, form inputs and `--bs-primary` / `--bs-border-radius` are removed (module keeps styles scoped to its own markup).",
       "- **Tokens are not redefined outside tokens.css:** `checkout.css:8` stops overriding `--border` on every page.",
       "- **One implementation per component:** quantity stepper, slider arrows, progress bar and pagination each keep a single implementation (the others are removed or point to it).",
       "- **Tables:** no line under the last row (`doc.css:163`).",
       "- **Contrast:** `.btn-dark-ghost` text and `.product__b2b-old` reach 4.5:1.",
       "- **Gaps get designed into the system before use:** danger button, tooltip, skeleton, loader, switch, file drop zone, empty state, custom listbox, table.",
       "- **Pagination:** one numbered pattern everywhere, the blog included (no \"page X of Y\" variant).",
       "- **Small icon buttons** (wishlist heart on cards, remove): `--control-h-sm` (40 px); no 32 px size.",
       "- **Progress bars:** height from the token `--bar-h: 6px`.",
       "- **Messages (success, error, warning, info): one component, approach A** – tinted block (success `--success-bg`, error new token `--danger-bg: #fbeceb`, warning `--signal-wash`, info `--accent-wash`), status icon in the status colour, text in `--text` / `--text-2`, title 600 + one sentence, 14 px (field error 13 px), action as a link under the text, close button `--control-h-sm`, `--r-md`, no border. Error text and field errors use `--danger-strong` (#e02828 is 4.4:1 on white). Error `role=\"alert\"`, others `role=\"status\"`; field error tied with `aria-describedby`.",
       "- **Components chosen 20.11:**",
       "  - Loader A: ring spinner, 2px stroke in the accent; inside a button it replaces the icon and the label stays (`aria-busy`), 32 px / 3px stroke in panels with a text line (`role=\"status\"`).",
       "  - Countdown A: plain text with a clock icon in `--signal`-ink, the time bold and tabular – no coloured block (replaces the yellow digit box and the time chip).",
       "  - Empty state A: centred – icon in a 40 px `--r-sm` tile, title (Sora 600 17 px), one sentence, primary + secondary button; one component for cart, search, lists, blog.",
       "  - Status badge A: tinted background + dark text, 12.5 px 600, `--r-sm`, min height 24 px (success, info, warning, danger, neutral); product flags on cards solid (new = accent, discount = `--danger-strong`, out of stock = ink).",
       "  - Table A: header 12.5 px `--text-2` with a line under it, lines only between rows (none under the last), amounts right-aligned tabular, row action as a 40 px icon button.",
       "  - Article card A: photo 16:10 on top, category text in the accent, title Sora 600, one-sentence excerpt, meta `author | read time` (no dot), white card `--r-md`, `--border-soft`.",
       "  - Cookie banner C: bottom sheet with category switches (necessary – always on, analytics, marketing) and three equal buttons (Save choice, Reject, Accept); Reject and Accept equal weight (GDPR).",
       "  - Switch (new component, from the cookie sheet): 40×24 track, `--r-sm`, knob 18 px `--r-xs`, off `--border`, on `--accent`, disabled 55% opacity, focus ring on the track.",
       "  - Toast A: the message A component floating top-right with a shadow, 320 px, auto-hide after 5 s (paused on hover/focus), close 40 px.",
       "- **Login and registration 20.11 (variant 2):**",
       "  - Segmented tabs (new component): two or three options in a `--carousel-bg` track, 4 px padding, `--r-md`; option 44 px, active option white with `--shadow-sm` and `--accent-dark` 600. Options that switch pages are links with `aria-current=\"page\"`, options that switch panels are `role=\"tab\"`. Classes: `.m4p-segmented`, `.m4p-segmented__option` (`auth.css`).",
       "  - Password field (new component): text input with a 40 px icon button (eye) inside on the right, `aria-pressed` and label Show/Hide; for a new password a 4-segment strength meter (4 px bars, `--r-xs`, red/signal/success) and one help line that changes with the score. Classes: `.m4p-password`, `.m4p-password__input`, `.m4p-password__toggle`, meter `.m4p-password-meter` (`password-field.css`, theme 2.0.32).",
       "  - Lookup result block (new component, GUS): `--accent-wash` panel `--r-md`, title with a check icon, label–value rows (lines between rows only), one link action; errors as message A under the field, never `alert()`. Classes (`auth.css`, module `m4p_getfromgus` 3.0.0): `.m4p-gus__button` (ghost, accent), `.m4p-gus__result`, `.m4p-gus__title`, `.m4p-gus__rows`, `.m4p-gus__row`, `.m4p-gus__edit`.",
       "  - Account type choice (new component, module `m4p_customerverify` 1.4.0): fieldset with legend 'Dla kogo konto?' and radio rows (radio, 18 px icon `building` / `user`, title 600 and one muted line); checked row `--accent` border with 1 px inset and `--accent-wash`. Fields only for one type carry `data-m4p-account-type-only=\"company|private\"`. Classes: `.m4p-account-type`, `__legend`, `__option`, `__icon`, `__text`, `__title`, `__desc`; form layout `.m4p-register`, `.m4p-register__pair` (first and last name side by side, stacked on phone), `.m4p-register__consents`.",
       "  - Process timeline (new component, steps list): numbered 26 px `--r-sm` tiles joined by a 1 px line; done step = success tile with a check, current = accent tile; used on the registration pending page and the home 'how to become a customer' block.",
       "- **Category and search page 24.11 (search, no results and 404 – systemowe/wyniki, variant C):**\n"
       "  - Category header: title 36 px, count, description; with a wide cover photo (m4p_core `$m4p_category.hero`) the text sits on it over a left shade and the subcategory tiles overlap its lower edge. Subcategory tile: white, `--border-soft`, `--r-md`, 64 px icon (48 on phones), name 600 and count; 4 per row, 2 on phones. Classes `.category-head`, `.category-head--photo`, `.subcat-tiles`, `.subcat-tiles--over` (`listing.css`).\n"
       "  - Listing toolbar: white panel `--r-lg`, count 600, active filters as dark chips (`.active-filters__chip`, 26 px remove button) with a 'Clear' link, sort trigger 40 px with a check on the current option, view switch as two joined 40 px buttons (active dark). Phones: 'Filters' button with a dark border.\n"
       "  - Sidebar card: one white `--r-lg` card with the category tree (`.cat-tree`) and the filters, sticky under the header with its own scroll; groups as `<details>` with a chevron, 32 px option rows with the count on the right, a search field and 'Show all (N)' over five options, the availability toggle with the delivery day. Phone drawer from the left, 400 px max, sticky header and a 48 px 'Show N products' button.\n"
       "  - Pagination: range on the left, 40 px pages in the middle (current dark `--surface-dark`), 'Per page' on the right.\n"
       "  - Not-found card (`not-found.css`): white `--r-lg` card, 28 px icon, title 28 px, one sentence, search field with the button, optional home link; under it 'Most ordered' as standard product cards, 4 per row.\n"
       "- **Customer account 20.11 (approach A):**",
       "  - Account side menu (new component): 260 px column, company + NIP head, group labels 12.5 px 600 `--text-2`, items 40 px with an 18 px icon, `--r-sm`, hover `--carousel-bg`, active `--accent-wash` + `--accent-dark` 600 + `aria-current`; sticky; below 900 px collapsed into one disclosure button 48 px.",
       "  - Account manager card (new component): `--carousel-bg` panel `--r-lg`, label, 36 px initials tile `--r-sm` (or photo), name, mail and phone rows with icons, note on `--white`, ghost sm button.",
       "  - Order status axis uses the Process timeline horizontally (4 steps, line between tiles); on phone vertical.",
       "- **Open:** colour swatches are circles on listing cards and squares on the product page – one shape to be chosen with the swatch redesign.", "",
       "## Findings that led to the decisions", "", "| Where | What |", "|---|---|"]
out += [f"| {a} | {b} |" for a, b in CONFLICTS]
out += ["", "## Gaps (no component in the theme)", ""] + [f"- {g}" for g in GAPS]
out += ["", "## Tokens (`assets/css/custom/tokens.css`)", ""]
for g, items in groups.items():
    out.append(f"- **{g}**: " + ", ".join(f"`{n}` {v}" for n, v in items))
out += ["", "## Components", ""]
for c in INV:
    out += [f"### {c['name']} ({c['group']})", "",
            "| | |", "|---|---|",
            "| Class | " + "<br>".join(f"`{s['sel']}` {s['file']}:{s['line']}" for s in c["selectors"]) + " |",
            f"| Context | {txt(c['wrapper'])} |", f"| Variants | {txt(c['variants'])} |", f"| Sizes | {txt(c['sizes'])} |", f"| Tokens | {txt(c['tokens'])} |",
            f"| States in CSS | {txt(c['states_present'])} |", f"| Missing states | {txt(c['states_missing'])} |"]
    if c.get("duplicates"):
        out.append("| Other implementations | " + "<br>".join(f"`{d.get('sel', '')}` {d.get('file', '')}{':' + str(d['line']) if d.get('line') != '' else ''} – {txt(d.get('diff'))}" for d in c["duplicates"]) + " |")
    if c.get("notes"):
        out += ["", c["notes"]]
    out += ["", "```html", c["html"].strip(), "```", ""]
(HERE / "DESIGN-SYSTEM.md").write_text("\n".join(out), encoding="utf-8")
print(len(out))
