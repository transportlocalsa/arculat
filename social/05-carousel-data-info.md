# Carousels, data and practical posts

Generators: `carousel/carousel.py` for the explainer carousel, and `data/data.py` for the data master, practical information and personal / author families. Both run strict: any rule broken raises an error, and nothing is drawn over its budget.

## Explainer carousel

### Grammar (the same on every slide, 1080 × 1350)

| Element | Rule |
|---|---|
| Margins | 72 px |
| Header | Baseline 100. Slide index `02 / 06` (Reddit Mono 500 30 ⚑ 30 vs 36, `02`; caps, tracking 0.08 ⚑, tabular figures) in a 148 px index column. Chapter label at x 220: Reddit Mono caps, RO 700 40, HU 600 40 on the next line (788 px: 28 characters per line, `08`) |
| Hairline / content / footer | Hairline at y 184. Content zone y 236–1154. Footer band y 1202–1278 |
| Cover | The label is the **topic** (`Familie · Család`). Footer: metadata `EXPL 031 · 22.09.2026 · LINIA 23` + emblem 76 |
| Inner slides | The label is the **chapter** (from the genre set). The signature slot holds a 60 px next-cue arrow in the technical-layer colour |
| Last slide | Genre's closing label + emblem |
| Signal | One per slide, audited: green rule 120 × 10 above the key line (`SPEC.md` ⚑ the generator draws 96 × 10) · green bus dot (tech) · highlighted table row · paper quote mark · emblem arc (active) |
| Type | Cover and inner key line in Plus Jakarta Sans down the headline ladder (`02`: `SPEC.md` 104 → 86 → 72 ⚑ the generator steps cover 104 → 76, inner key line 92 → 76, list and table headings 84 / 76, ≤ 2 lines). Lead 52 only on band slides. Body Instrument Sans 46/58 (`SPEC.md` ⚑ the generator uses 1.36). List and table text 42/54 (`SPEC.md`). Pull-quote 60. Data labels 42. Figures Reddit Mono 700 (⚑ the generator draws 300; the `SPEC.md` big figure is 180–210). Technical layer Reddit Mono 30 (⚑ 30 vs 36, `02`), ≤ 3 short lines. The fits of every element in this row are in `08-measured-budgets.md` (key line: 36 · 42 · 52 characters on 3 lines at 104 · 86 · 72; body 37 per line; list and table text 40; table cell 17 per language) |

Layouts (11): `cover_photo` (accepts `('ph', ro, hu)`, `solid=True` over busy livery) · `cover_type` · `fullbleed` · `band` (band / inset / bottom) · `statement` (top / centre / bottom anchor, `body_col='right'`, `art`, `art='arc'`) · `quote` · `listing` · `table` (two-column or `stacked`) · `steps` · `bignum` · `note`.

### Genre label sets (`GENRES`)

| Genre | Inner labels, in order | Closing label | Mode |
|---|---|---|---|
| `explainer` | *Ce s-a întâmplat? · Mi történt?* → *De ce contează? · Miért fontos?* → *Ce înseamnă pentru dumneavoastră? · Mit jelent ez Önnek?* → *Un exemplu · Egy példa* | *Ce urmează? · Mi következik?* | free |
| `howto` | by role: *Pasul N · N. lépés* (auto-numbered), *Ce vă trebuie · Amire szüksége van*, *Atenție la · Figyeljen erre* | *Pe scurt · Röviden* | paper |
| `story` | *Cine · Ki* → *Unde · Hol* → *Cum · Hogyan* | *De ce contează? · Miért fontos?* | free |

- A custom label `(ro, hu)` is content, **≤ 28 characters per language** (`08`: the 40 px caps line from x 220 holds 28). ⚑ decision: the explainer set's own *Ce înseamnă pentru dumneavoastră?* is 33 characters and does not fit that slot; the finished `KaruszelLepes` board sets its label at 30 px on one line from x 72 instead, where `RO · HU` pairs up to 43 characters fit. Either the label moves to x 72 or that label gets a short form.
- **A label may never repeat the key line.** `label_repeats()` matches stems: *pas / pasul*, *loc / locul*, *lépés / lépésről*.
  Rejected in the test: *Pas cu pas* over *Pe telefon, pas cu pas*; *La capăt* over a key line about the terminus.
- A how-to slide without a role raises `RuleError`.

### Ladder and capacity

1. Shrink the image slot in 20 px steps, down to 360 px, keeping the copy.
2. Use the short copy.
3. Split the items onto a continuation slide. It keeps the numbering and has no heading. Example: 4 steps → *Pașii 1–2* / *Pașii 3–4*.
4. `FitError`.

Capacity: lists ≤ 5 items (a list line beside the 56 px icon holds 37 characters per language, `08`). Steps ≤ 3 stations per diagram, with gaps ≥ 56 px. Table rows that need 2 + 2 lines switch to the `stacked` table (a 422 px label cell holds 17 characters per language on one line, `08`).

### Rhythm rules (`rhythm_audit`, per carousel)

- **≤ 3 consecutive slides on one base.** The bases are: paper, dark (`deep` + `navy`), green, photo. Tested: an all-paper carousel B and an all-dark carousel C were both rejected.
- **≤ 2 flat statement or quote slides in a row.**
- No layout is repeated with the same anchor **and** mode. When two slides share a layout, they differ in anchor, column or art.
- **How-to:**
  - paper by default, with **at least one real photo**
  - never the tech frame, the route cover or coordinates
  - never more dark slides than paper slides
- Variety comes from layout, not from colour.

### Visual modes

| Mode | Example | Use |
|---|---|---|
| Documentary / human | A *O zi pe linia 23* (story set): photo cover, bands, full-bleed | people and places, with real photos only |
| Paper / editorial | B *Primul drum singur cu autobuzul*: statement with a right body column, quote (navy), listing, note | advice, family, school |
| Tech / structured | C *Cum funcționează urmărirea în timp real*: route art, steps diagram, stacked table, big number | **mechanism only** ("how the system works"). Use transit-map language: route lines, stations, the green bus dot, a dashed accuracy radius. A tick ruler on the header rule, and Târgu Mureș coordinates as the technical layer. No screens, cards, dashboards or mock app |
| Rhythm | D *Cine decide orarul?*: photo, paper, dark, photo band + table, active arc, paper | explainers that alternate temperature |

## Data master

**Six layers, always in this order:** insight → key number → supporting data → explanation → **source** → metadata.
The conclusion card is the one exception. It shows the numerical contrast first, then *Aceasta înseamnă · Ez azt jelenti* and the conclusion.

| Layer | Rule |
|---|---|
| Insight | Plus Jakarta Sans 76 px (⚑ a step of the old ladder, `02`), **1 line per language, ≤ 22 characters** (`08`: 22 at the `SPEC.md` 72 px, 21 at 76 px; 2 lines hold 37). ⚑ decision: five of the six finished data boards run the Romanian insight on two lines (29–44 characters); either 2 + 2 at ≤ 37 becomes the normal case or the insights are rewritten to ≤ 22. A sentence with a verb and a finding, never a label. *Călătorii pe tip de abonament* read as a dashboard panel |
| Key number | Reddit Mono 700, tabular figures: hero 300–330, ratio 230, inside a chart 130–190 ⚑ not reconciled with the `SPEC.md` big figure 180–210 (`02`). The number is the hero, not the sentence |
| Explanation | Instrument Sans 46 px, 1 line, **≤ 37 characters** (`08`; typical copy gets 41–43): what the number means or how it was counted. On the square hero post it moves to the caption |
| Source | `SURSA · FORRÁS` label + **short citation, ≤ 2 lines per language** (both in the technical layer, Reddit Mono) (e.g. `Eurostat 2024 · Transport Local 2025`) + an optional caveat (a movable layer). The **full reference goes in the caption** (`source_full`); a full reference placed on the post raises `ContentError`. Until verified, the source line reads exactly `EXEMPLU · PÉLDA — date ilustrative / illusztratív adatok`. It is 56 characters and never fits one line at 30 px on a 1080 board (52 in the full column, 47 beside the emblem; `08`): the boards break it after the em dash ⚑ decision: make the two-line form the rule or shorten the fixed string. When a verified source replaces it, the layout does not change |

Archetypes and capacity:

| Archetype | Holds | Above capacity |
|---|---|---|
| Hero number | 1 figure. Feed, square and story (the only multi-format archetype) | — |
| Ratio | unit chart of 10 | — |
| Proportional bars | 4 rows (compact variant) | ranked list (default) or carousel |
| Range | 3 rows (compact); 4 coarse ticks at 42 px; values beside the bar | ranked list |
| Two-type contrast | A \| B unit grid | — |
| Conclusion | then → now (`change`) or A vs B (`versus`) | — |
| Ranked list | 5 rows, sorted: value + RO / HU label + short bar, **no grid** | carousel |

- **`approx` is a required content field.** Print `≈` (at 55 % of the figure size) only for estimates, and round them. An exact count prints exact: *34*, not *≈ 34*.
- **`comparison` is a required content field:**
  - `change`: arrow, before → after
  - `versus`: hairline divider, no arrow. Place vs place is never shown as a change over time
  - `rank`: ranked list
  A missing field raises `ContentError`.
- **Labels are direct**: Instrument Sans ≥ 42 px, `RO · HU` inline in their own colours, or stacked when too wide; the value beside a label is Reddit Mono. **At most 34 characters per language when stacked** beside a value (32 in the ranked list); **inline `RO · HU` on one line only when the two together are ≤ 32** beside a value (30 in the ranked list) — *Călătorii gratuite · Ingyenes utazás* (18 + 15) stays inline, *Autobuze în circulație · Forgalomban lévő buszok* (22 + 25) stacks (`08`). Over the stacked budget, both languages take the approved `SHORT_LABELS` (*Pensionari · Nyugdíjasok*).
- **No dashboard:**
  - one chart per post
  - no legend, no gridlines, no axes
  - labels above the bars, values at the bar end
  - no cards, rounded panels or KPI tiles
  - at most one figure pair, and it carries *vs* or →
- **Colour:** the focus is `navy` on paper and `green` on deep only; context is `mist`. **Green is never a data colour on paper** (1.9:1). The signal is the dot (paper), the rule (deep), or the focus bar when the chart has one, and then there is no rule.
- **Formats:** square moves the explanation to the caption through the ladder. Story keeps all six layers inside the 250 / 340 px safe zones, and uses the extra space for air, not copy. The other archetypes are feed-only (OPEN — decision).
- **Europe and country content:** one comparison and one named source. No targets (*"one more trip and we reach the EU average"*), no call to action, no green ground. Put the name of a campaign week in the caption.

## Practical information

- Header grammar as in the data posts (topic + bilingual headline). Then **one hero** people screenshot: a numeral list of 3, a date (deadline), a place name, tick boxes (documents), an hours figure, before → after, or a calendar.
- No icons, cards, UI chrome or green ground. The deadline post moved from green to deep with a practical tip (*Nu lăsați pe ultima zi…*).
- When ADI or Primăria decides, add the attribution line. Only known facts appear as facts; everything else carries a verify flag ⚑.

**Calendar layout (`practical_calendar`), for holiday and event timetables:**
- Dates are **explicit numeric `DD.MM.YYYY`** in Reddit Mono, in a language-neutral column. A date without a year raises `ContentError`.
- **Weekday names are derived from the dates, never typed.** The test caught *Marți* for 30.09.2026, which is a Wednesday.
- Consecutive days with the same timetable are grouped, in **≤ 3 group rows**, then a resume row: *Din marți · Keddtől DD.MM*.
- **The tradition is named in both languages, with its date, and printed first** (`tradition` is required).
  Example: *02.05.2027 Paștele ortodox · ortodox húsvét*.
- **Coinciding holidays and the other Easter are listed with their dates**:
  - *01.05.2027 Ziua Muncii · a munka ünnepe*
  - *28.03.2027 Paștele catolic / reformat · katolikus / református húsvét*
  *Húsvéti menetrend* alone would point Hungarian readers to the wrong Easter.
- Weekday labels are data labels (42 px). A label sits beside the date when it fits, otherwise on its own line.

## Personal / author-led

| Format | Ground · signal | Content |
|---|---|---|
| Portrait-led observation | photo · „ | Generic, unattributed only (the 2023 driver, `voice='generic'`, no byline). The photo is zoomed 1.2× with the face in the upper third. Type starts below the chin on a steep scrim (from 520 px, 88 % at 28 %) |
| Observation + byline | paper · „ | Author portrait slot + byline, a one-line quote per language |
| 3 lessons | deep · rule | Title + 3 items; portrait beside the title |
| Behind the scenes (*Culise · Kulisszák*) | deep · rule | Full-width photo slot with a precise brief |
| Authored note | paper · rule over the signature | Title + letter (≤ 4 lines at 46–52 px; 4 lines at 46 hold 140 characters per language, `08`) + signature row with a **230 px portrait**. The role is on one line if it fits, otherwise on an RO line and an HU line |

- The „ mark is the low-9 opening quote, correct for both RO and HU. Its baseline is placed at +0.16 em so it does not touch the first letter.
- Quotes stay short (1 line per language) and need consent.
- **Consent rule:** a post in a person's voice uses only a consented photo **of that person** (`author_photo_consent = {photo, person == byline, record}`). Otherwise the build raises `ConsentError`. Name and role stay as `[Prenume] · [Keresztnév], rol · szerep` until written consent exists (`03`).
- Type codes: `OBS` for authored notes, `FOTO` for photo-led posts. Topic: `Oameni · Emberek` or `Culise · Kulisszák`.
