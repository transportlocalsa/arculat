# Social foundation rules

These rules apply to every family. They are the values in `sm.py`, `brand.py` and `statement.py`, and in the family generators, after the stress test. Where an older rule (`FOUNDATION.md`, the old plan) conflicts with this file, this file wins.

## Typography roles

Type families: three, all free (SIL OFL), loaded from Google Fonts and never shipped as files. **Plus Jakarta Sans** is the voice: headlines, slogans, quotes, at 700 for Romanian and 600 for Hungarian (⚑ the weights are carried over from the old face; `SPEC.md` leaves them open as `voiceBold` / `voiceSoft`, so confirm them on the canvas; the budgets in `08` hold at both 700 / 600 and the boards' 800 / 700). **Instrument Sans** is the information: explanatory text, leads, lists, table cells, subtitles, destinations and stop names, at 500 for Romanian and 600 for Hungarian; its narrow cut (`font-stretch`) squeezes a long name that would not otherwise fit. **Reddit Mono** is the technical layer: every number, time, date, route number, code, source line and small caps label, always with tabular figures. The technical layer **is a monospace**, and it is the only place a monospace appears. Barlow and Barlow Semi Condensed are retired. The character budgets were re-measured with the new faces on 24.09.2026 (`08-measured-budgets.md`: method, widths, both languages, typical values); the sizes derived from the old ladder keep their ⚑ below.
The phone column converts canvas px to CSS px on a phone 390 px wide. A 1080 canvas is divided by 2.77, a 1920 canvas by 4.92.

| Role | Font | 1080 canvas (px) | 1920 canvas (px, ×1.78) | On the phone (CSS px) |
|---|---|---|---|---|
| Display: reel hook, reel cover | Plus Jakarta Sans 700 RO / 600 HU | XL 120, then the headline ladder ⚑ (XL 120 is not in `SPEC.md`; the generators step 120 → 104 → 92 → 84 → 76) | not used | 43.3 → 26.0 |
| Statement headline | Plus Jakarta Sans 700 RO / 600 HU | 104/112 (short copy) · 86/94 · 72/80 (long copy), size/line height as in `SPEC.md` ⚑ the generators step L 104 · M 92 · S 84 · XS 76 at line height 1.04; not reconciled | 168 · 150 · 136 (one language) ⚑ derived from the old ladder; re-derive from the `SPEC.md` ladder × 1.78 | 37.6 → 26.0 · wide 34.1 → 27.6 |
| Carousel headline | Plus Jakarta Sans 700 / 600 | the headline ladder ⚑ (`SPEC.md` has one ladder for every 1080 board; the generators step cover 104 → 76 · inner key line 92 → 76 · list and table headings 84 / 76, ≤ 2 lines) | not used | 37.6 → 26.0 |
| Body / lead | Instrument Sans 500 RO / 600 HU, line height 58 (`SPEC.md` 46/58 ⚑ the generators use 1.36) | 46 (lead 52 only on carousel band slides; reel outro line 56) | 82 | 16.6 |
| Subtitle | Instrument Sans 600, line height 76 | 60 | 107 (derived, not built) | 21.7 |
| List / table text, destinations, stop names | Instrument Sans 500 RO / 600 HU; the narrow cut for a long name | 42/54 (`SPEC.md`) | 75 | 15.2 |
| Attribution line (ADI, Primăria) | Instrument Sans | 38 (`SPEC.md`) | 68 | 13.7 |
| Label (topic, kicker, chapter) | Reddit Mono, caps, tracking 0.08 (`SPEC.md` ⚑ the generators use 0.06), muted | 30 (`SPEC.md`) ⚑ the generators set 36, see the note under the next table (kicker and carousel chapter label 40; reel chapter number 56) | 53 (30 × 1.78 ⚑; kicker 71) | 10.8 (⚑) – 14.4 |
| Metadata | Reddit Mono 500, caps, tracking 0.08 ⚑, tabular figures, muted | 30 (`SPEC.md`) ⚑ the generators set 36 | 53 ⚑ | 10.8 ⚑ |
| Source | Reddit Mono 500 | 30 (`SPEC.md`) ⚑ the generators set 36 (reel source-card citation 46) | 53 ⚑ | 10.8 ⚑ |
| Number | Reddit Mono 700, tabular figures | big figure 180–210 (`SPEC.md`) ⚑ the generators draw hero 300–330 · ratio 230 · inside a chart 130–190 · reel data card 250 → 160 (≤ 200 when a label runs 2 lines); not reconciled · `≈` at 55 % | not built | 65–76 (big figure) |
| Data label | Instrument Sans 600 for the words; the value beside them is Reddit Mono | 42 (feed); 46 on reels | 75 | 15.2 |

## Phone minimums for an older audience

The minimums are `sm.MIN_PHONE × sm.AUDIENCE_BOOST` (1.15, because the audience skews older) on a 390 CSS-px phone. The house rules add a small margin above them. **Nothing goes below the house rule, ever.**

| Role | Phone minimum (CSS px) | Minimum 1080 | Minimum 1920 | **House rule 1080** | **House rule 1920** |
|---|---|---|---|---|---|
| Headline | 25.3 | 71 | 125 | **76** | **136** |
| Subtitle | 20.7 | 58 | 102 | **60** | **107** |
| Body | 16.1 | 45 | 80 | **46** | **82** |
| Data label | 15.2 | 42 | 75 | **42** | **75** |
| Metadata, label, source | 12.65 | 36 | 63 | **36** ⚑ canvas 30 | **64** ⚑ canvas 53 |

**Settled: 30 vs 36.** The topic label and the source line are 36 px, the metadata code line is 30 px (decision 1 above). The `SPEC.md` long-copy headline step of 72 px stands: it is above the 71 px phone minimum.

- **Wide canvases scale ×1.78, not ×1.6.** On a phone a 1920 canvas shows 1920 / 1080 = 1.78 times smaller. At ×1.6 the QA run found 13 failures: metadata at 58 px = 11.8 CSS px, headlines at 122 px = 24.8 CSS px (`qa/readability_statement.md`). The ×1.78 files pass: headline 168 → 34.1 px, metadata 64 → 13.0 px. `FOUNDATION.md` rule 1 (×1.6) is superseded. ⚑ The saved report predates the fix, so re-run `python3 qa.py statement`.
- Metadata has almost no headroom on a phone: 36 px is +3 % above the minimum, and the canvas's 30 px is under it (⚑ above). Never put it on a busy photo area. On photos, metadata is **white**. Mist failed on light façades in the reel test. The only exception is metadata on a ≥ 90 % deep scrim (the statement footer), which may stay `mist`. ⚑ `SPEC.md` sets metadata `muted` on every solid ground (#8fa2c4 on dark, #5a6880 on paper); the white-on-photo rule stands, and mist versus muted on deep is not reconciled.
- The old plan's "nothing smaller than 32 px" and its 80 / 48 / 40 px template sizes are retired.
- To check, run `qa.readability_report` (0 failures required) and `qa.mobile_sheet` (look at the post at arm's length).

## The technical layer

- **What it covers:** every number, time, date, route number and code; the metadata line; source lines and citations; the slide index `02 / 06`, chapter numbers and the small caps labels (topic, kicker, chapter); coordinates (on mechanism slides only).
- **How it is set:** Reddit Mono (500 for metadata, sources and labels; 700 for the big figure), labels and metadata in UPPERCASE with tracking 0.08 (`SPEC.md` ⚑ the generators use 0.06), always with tabular figures (`font-variant-numeric: tabular-nums`). At most ~10 % of visible type. At most 3 short lines per carousel slide (index + a 2-line note).
- **Why a monospace:** the technical layer **is the one monospace in the brand**. It gives numbers, times and codes the timetable register, and tabular figures keep dates and indices aligned. The dev-tool risk (posts that read as code, a developer tool or a dashboard) is managed by the boundary, not by the face: the monospace never sets a sentence, a headline or a list, and it stays under ~10 % of the visible type. Outside the technical layer there is no monospace.
- Gap: `carousel.py` and `data.py` set tabular figures, but `brand.meta` (Statement) and the reel `meta_line` do not (OPEN — code fix).
- Gap: the generators still write the retired `font-family` values (`01`, Production files) (OPEN — code fix).
- OPEN — a number inside a headline or a body sentence: `SPEC.md` makes every number technical; whether that holds inside running text is not decided.

## Eight decisions — 24.09.2026

The social chapters and the canvas rulebook (`SPEC.md`) disagreed on eight points. They are settled here; the canvas layouts and this book now say the same thing.

| # | Was in dispute | Decided | Why |
|---|---|---|---|
| 1 | Smallest technical size, 30 or 36 px | **36 px** for the topic label and the source line; **30 px** only for the metadata code line (`{TYPE} {NNN} · {DD.MM.YYYY}`) | 30 px is 10.8 px on a phone. The label and the source are read; the code line is a reference, not reading matter. 61 elements on 39 layouts were raised to 36 and re-rendered. |
| 2 | Green rule 120 × 10 or 96 × 10 | **120 × 10** on every static post; **96 × 10** in the reel lower third only | The lower third is a smaller element inside a moving frame. |
| 3 | Headline ladder | **104/112 · 86/94 · 72/80** (`SPEC.md`), nothing between the steps | It is what the 55 finished layouts are drawn to. The generators' 104 · 92 · 84 · 76 is legacy tooling — OPEN, code fix. |
| 4 | Voice weights | **800 for Romanian, 700 for Hungarian** | Plus Jakarta Sans at 700 is lighter than the old face at 700; the drawn layouts use 800/700 and they hold the hierarchy. |
| 5 | Metadata colour | **muted** on a solid ground (`#8fa2c4` on dark, `#5a6880` on paper); **mist** `#c9d3e3` over a photo | Muted does not carry over an image. |
| 6 | Big figure size | **180–210 px** on a 1080 canvas | The generators' 300–330 came from a layout that no longer exists. |
| 7 | Label tracking | **0.08 em** | The value the layouts are drawn with. |
| 8 | Body line height | **46/58** | Fixed line height, not a ratio: it keeps the baselines of two languages aligned. |

Where the tooling still holds the old values, it is marked OPEN — code fix in `07`.

## Copy-fit ladder

Both languages always use **the same size**. Never go below the role minimum. Never condense, stretch or letter-space to fit (the narrow cut of Instrument Sans is for long names in lists and tables, not a fitting step; it buys about 40 %: a 323 px route cell holds 17 characters instead of 13, `08`). Never break a word mid-stem. **Log every rewrite.**

Every character count in this section was measured with Plus Jakarta Sans, Instrument Sans and Reddit Mono in a browser, with real bilingual copy, on 24.09.2026. The full table — width, lines, RO and HU counts, typical values — is `08-measured-budgets.md`; the figures here are the budgets from it (the worse of the two languages, with a 4 % safety margin). The size steps and line counts keep their own flags.

1. **Size steps.** 104 → 86 → 72 (`SPEC.md`: short copy 104/112, 86/94, long copy 72/80). One 936 px line holds **14 · 17 · 22** characters per language at the three steps, two lines 22 · 27 · 37, three lines 36 · 42 · 52 (`08`). At 104 a Hungarian word of 17 letters no longer fits on a line. ⚑ the generators step L 104 → M 92 → S 84 → XS 76; the reel hook's XL 120 and the 16:9 steps 168 → 150 → 136 come from the old ladder and are not in `SPEC.md`. The RO and HU line counts may differ by at most 1.
2. **Short copy.** Use `ro_s` / `hu_s` and every `<field>_s` (lead, explanation, caveat, items, roles, citation, CTA…).
3. **Layout rung.**
   - Photo posts: **split crop** (photo on top, deep text field below; see `03`).
   - Data, practical and personal posts: **move a layer to the caption**, in this order: caveat → explanation → lead. The move is written to the caption file.
   - Carousel: shrink the image slot in 20 px steps down to 360 before touching the copy.
4. **Carousel.**
   - Split the items onto a continuation slide. It keeps the numbering and has no heading.
   - Above capacity, data becomes a ranked list or a carousel.
5. **Rewrite.** The build stops with `FitError` / `AssertionError`, and a writer shortens the copy.

Family specifics:

| Family | Lines per language | Specific rule |
|---|---|---|
| Statement feed / square / story | 3 / 2 / 4 (dark +1, paper story +1) — at 86: 42 / 27 / 56 characters per language (`08`) | photo mode: face-aware budget first. Story has no split crop, so it goes straight to a rewrite |
| Statement 16:9 | ≤ 3 | short copy is used first; ≤ 6 words (`CAPACITY['headline_words_wide']`) — in characters, 3 lines hold 36 at 185 px, 42 at 153, 52 at 128 (`08`) |
| Reel hook | ≤ 2 (≤ 3 in total only while the size is ≥ 92 ⚑ a step of the old ladder; otherwise 4 lines at the larger size). The 864 px hook column holds 20 characters on 2 lines at 104, 27 at 86, 37 at 72 (`08`) | then short copy, then split crop, then `FitError` |
| Reel subtitle | exactly 1 | 60 px fixed, ≤ 828 px = **24 characters** per language (`08`; typical copy gets 28–29, the guarantee is 24). Never shrink or wrap: split into the next cue or rewrite. ⚑ decision: the finished `ReelFelirat` boards draw the subtitle at 46 px in an 860 px plate, where 34 characters fit, but 46 is under the 60 px house rule (`08`) |
| Carousel | cover ≤ 3, key line ≤ 2–3 (3 lines hold 36 · 42 · 52 characters at 104 · 86 · 72, 2 lines 22 · 27 · 37; `08`) | slot shrink → short copy → split → `FitError` |
| Data, practical, personal | headline 1 + 1 preferred (≤ 22 characters per language at 72 px; 2 + 2 holds 37; `08`) | whole-post fit (`fit_post`). **Fewer lines beats a bigger size**: 1 + 1 is tried at every step before 2 + 2 |

**Widows.** A widow is a one-word last line under 8 characters, or under 30 % of line 1. The data family's test is one short word, or ≤ 4 characters. A widow is rebalanced on a narrower measure first. If that fails, the ladder tries the next step or the short copy. A widow is accepted only after that, and the acceptance is logged.

## Character budgets (`sm.CAPACITY` + families)

Every count in this table was measured with the new faces on 24.09.2026 (`08-measured-budgets.md` has the widths, the line counts and the typical values). The constants in `sm.CAPACITY` still hold the old values until the code is updated (OPEN — code fix).

| Slot | Budget |
|---|---|
| Data headline | 1 line per language, **≤ 22 characters** at 72 px (21 at the generators' 76 px); 2 lines hold 37 |
| Data explanation | 1 line, **≤ 37 characters** at 46 px (typical copy gets 41–43) |
| Chart label, carousel custom label | Chart label **≤ 34 characters per language, stacked** beside a value (32 in the ranked list); inline `RO · HU` on one line only when RO + HU ≤ 32 beside a value (30 in the ranked list, 37 across the full column). Carousel custom label **≤ 28 per language** at 40 px caps from x 220 (`05`). `label_chars` still holds 22 in code. Over budget, both languages switch to `SHORT_LABELS` |
| Reel subtitle | **≤ 24 characters** per language at 60 px in 828 px (`reel_line_chars` still holds 30 in code) |
| 16:9 headline | ≤ 6 words (`headline_words_wide`) and ≤ 3 lines: **36 characters at 185 px, 42 at 153, 52 at 128** (one language; one line holds 14 · 17 · 22) |
| Source citation on the image | ≤ 2 lines per language; the full reference goes in the caption |
| Capacity per post | bars 4 rows · ranges 3 · ratio 10 units · list or ranked list 5 · steps 3 per diagram (1 per full slide) · calendar 3 groups |
| Writer's guidance (not enforced; the build decides) | reel hook **≤ 20 characters per language** on 2 lines at 104 (27 at 86, 37 at 72; the hook column is 864 px) · carousel cover **≤ 36** on 3 lines at 104 (42 at 86, 52 at 72) · list / steps heading **≤ 27** on 2 lines at 86 (37 at 72) · metadata ≤ 46 characters, source line ≤ 52 (47 beside the emblem), top label ≤ 46 at 30 px. HU runs 5–15 % longer and its compounds are the first to fail, so **measure the HU string** |

## Hungarian compounds (`sm.wrap_hu`)

- HU text wraps only through `sm.wrap_hu`, and RO text through `sm.wrap`. In the families this means reel `wrap_lang`, carousel `fit_pair_hu` and data `bwrap`.
- A long word (> 55 % of the measure) listed in `sm.HYPHENATION` breaks at its compound boundary, and **the hyphen prints**: *diszpécser- / szolgálaton*, *menetrend- / változás*, *busz- / megálló*, *bérlet- / típus*, *nyugdíj- / szelvénye*, *kis- / gyermekes*, *felszállás- / kor*.
- A word that has its own hyphen breaks after it: *Megállóhely- / áthelyezés*.
- An unlisted compound that does not fit means **rewrite**. Add a break point to the list only after a language check ⚑.
- Known bug: a listed compound that already contains a hyphen (*parkolóhely-keresés*) prints two hyphens (*parkolóhely- / -keresés*). Avoid such words in headlines until the code is fixed (OPEN).

## Bilingual rules

| Ground | RO (headline) | HU (headline) | Body RO / HU |
|---|---|---|---|
| `deep`, `navy`, photo | white 700 | `green` 600 | white or `mist` / `green` |
| `paper`, white | `navy` 700 | `gdeep` 600 | `ink` 500 / `gdeep` 600 |
| `green` (active) | `navy` 700 | `navy` 500 (weight, not colour, separates the languages) | `navy` 600 / `navy` 500 |

- RO comes first and HU second, at the same size, and the facts are identical.
- Use polite address: *dumneavoastră* / *Ön*. Use full diacritics: ș and ț with the comma below; ő and ű. Use sentence case, 24-hour times, and stop names in both languages from the approved list ⚑.
- Bilingual labels are `RO · HU` on one line (`Oraș · Város`). When that does not fit, set an RO line and then an HU line.
- **16:9 is one language per file.** The RO and HU files have the same layout. The metadata ends `· RO` / `· HU`.
- Caption: an RO block, then an HU block, each opened by **RO** / **HU**. Write the HU for Hungarian readers *(carried over)*.
- Holidays are named for each tradition in both languages, with the date (`05`).

## Colour roles

| Social name | Hex | Design-system token | Role |
|---|---|---|---|
| `paper` | #f4efe6 | — (social only) | calm ground: explainers, practical, personal, source cards |
| `deep` | #0b1a36 | `navy-deep` | serious ground, photo scrims, subtitle plate A |
| `navy` | #122e60 | `navy` | type on paper and green; quote-card ground |
| `green` | #a2c73b | `green` | **the signal**; the `active` ground; HU text on dark. Never small text or data on paper or white (1.9:1) |
| `gdeep` | #44640d | `green-deep` | HU text on paper |
| `ink` / `muted` on paper | #1b2437 / #5a6880 (`SPEC.md`) ⚑ the generators use #556178 for `muted` | `ink` / `ink-muted` | body and metadata on paper |
| `mist` / `muted` on dark | #c9d3e3 / #8fa2c4 (`SPEC.md`) | — (social only) | context data on deep / metadata on deep per `SPEC.md` (⚑ the generators set metadata `mist` on deep) |
| hairline on paper / on dark | #d6cfc2 / #23365c (`SPEC.md`) ⚑ the generators' `rule` is #d8d1c4 | — (social only) | hairlines |
| `red` / `amber` / `ok` | #b8300a / #f5b301 / #006b54 (`SPEC.md`) | `disruption` / `delay` / — | **status only**: disruption, delay and restored posts, always with a word. Type on them: white on red and ok, `navy` on amber |

- **Green `active` tile: at most 1 in every 9 grid tiles, never adjacent.** Use it for a real launch (`Nou · Új`) or for the one event that earns it. Never use it for deadlines, Europe comparisons or thank-yous.
- Allow **one green role** per composition besides the HU language colour: a rule, a dot, a focus bar or an arc.
- Chart focus data is `navy` on paper and `green` on deep only. Context data is `mist`.
- On dark slides the green HU text can become the loudest element. The proposed cap, 4 HU-green body lines per slide with the slide moving to paper beyond that, is not in code (OPEN — decision).

## One primary signal

Each composition has **exactly one** signal. The reel and carousel audits count `id="signal*"`. When a layout's art or table row already carries the signal, the layout drops the rule (`art_signal`).

| Signal | Spec | Where |
|---|---|---|
| Green dot | r 12 (×1.78 wide), beside the topic label | paper Statement, paper data and practical posts, reel topic label |
| Green rule | 120 × 10 above the headline (`SPEC.md`) ⚑ the generators draw 96 × 10; bring them in line (OPEN — code fix) | photo and dark Statements, covers, key-thought card, deep data posts |
| One highlighted element | table row bar, chart focus bar, highlighted number, current chapter tick, green bus dot (tech) | carousels, data, reels |
| Emblem arc | navy emblem, R 820 (feed, square) / 1150 (story) / 950 (wide), cut by the top-right corner | `active` mode only |
| Opening quote mark „ | `green` on dark, `gdeep` on paper, measured placement | personal quotes, attributed quote card |

The signature emblem is not a signal.

## Signature

- Use the **emblem only** on posts, 76 px (135 on 16:9), bottom-right, 72 px from the edges (128 on 16:9). Metadata sits bottom-left on the same centre line.
- The metadata must be narrower than W − 2 × margin − emblem − 40 px. The Statement footer asserts it.
- Variants: `reverse` on dark and photo, `color` on paper and white, `on-green` on green. The `navy` variant is used only as the active-mode arc.
- **Top-right** is the alternative when the bottom of the image holds critical content. On static stories the footer sits above the 340 px reply zone.
- **Where it is not shown:**
  - Reel hooks and mid frames: the emblem appears only on the cover (76 px, bottom-right of the 1:1 crop) and the outro (emblem 132 or lockup 520, inside the safe area).
  - Carousel inner slides: they carry a 60 px next-cue arrow instead. The emblem appears on the cover and the last slide.
- **The lockup appears only on a reel outro, never paired with a slogan**, and never on a feed image.

## Metadata grammar

`{TYPE} {NNN} · {DD.MM.YYYY}` · optional ` · {LINE / PLACE}` · on 16:9 add ` · RO` or ` · HU`. Examples:
- `OBS 017 · 22.09.2026`
- `EXPL 031 · 22.09.2026 · LINIA 23`
- `INFO 062 · 16–22.09.2026`
- `VIDEO 012` (reel cover)
- `OBS 017 · 22.09.2026 · RO` (16:9)

| Code | Use |
|---|---|
| OBS | observation, authored note |
| INFO | service and practical information |
| EXPL | explainer (statement, carousel) |
| DATA | data post |
| FOTO | photo-led personal post |
| VIDEO | reel |

**Topic labels** are bilingual and separate from the metadata. They appear with the dot or as a cover label: `Oraș · Város` · `Oameni · Emberek` · `Tehnologie · Technológia` · `Școală · Iskola` · `Familie · Család` · `Bilete · Jegyek` · `Europa · Európa` · `Țară · Ország` · `Culise · Kulisszák`. Photo and dark Statements carry no topic label, because the rule is their signal.

`NNN` is a running number per type code. ⚑ Name the person who keeps the number register. The date is the publishing date. A date range uses an en dash (`16–22.09.2026`).
