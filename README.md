**In Romanian and Hungarian:** the ten rules anyone inside the company needs are in *Rezumat — zece reguli* and *Összefoglaló — tíz szabály*. This book is the master and decides where they differ.

The Transport Local identity, refined: the same emblem, the same navy and green, made clearer, calmer and accessible for every passenger, in Romanian and Hungarian. Labels used throughout: **Existing** = rule from the January 2023 *Manual de identitate vizuală* (page cited) · **Refined** = existing rule, changed · **Proposed** = new. Proposed rules marked ⚑ need passenger testing or technical validation before they are final (see *Open questions*).

## Principles

1. **Information before decoration.** White ground, navy text, generous space carry information. Green and the emblem's arcs carry character, never data.
2. **Two languages, one voice.** Romanian first, Hungarian second, same size, same care, same diacritics.
3. **Colour never works alone.** Every status has a word and an icon; every pair of text and ground meets WCAG 2.2 AA (4.5:1, or 3:1 at 24px+ and for icons, lines and borders).
4. **Built from the emblem.** Arcs, the signal corner and the round route badge all come from the mark; nothing is borrowed from trends.
5. **Honest when things go wrong.** Say what happened, what it means for the passenger, what to do, and when the next update comes.

## Logo

- **The emblem is Existing and unchanged** (city arteries, a wheel, a steering wheel, p.11). Never redraw or retype it.
- **The wordmark was rebuilt — Decided (27 Sept 2026).** It is now set type, not the manual's drawn italic DIN, and it carries **the two company names and nothing else**: `TRANSPORT LOCAL` on the first line, `KÖZSZÁLLÍTÁSI VÁLLALAT` on the second. The city names and every descriptor are out. Romanian first; the order is fixed.
- **Setting:** Plus Jakarta Sans 800, upright, all caps, letter-spacing `0.03em`, line-height `1.3`. **The two languages are equal:** same size, same letter-spacing. Their different lengths leave the right edge ragged; that is accepted and may not be corrected by sizing or tracking one name differently.
- **Proportion:** text size = 15.5 % of the emblem diameter, gap = 23.8 %. The lockup is one artwork, scaled — the proportion is the same at every size.
- **Two base variants:** horizontal (wordmark left-aligned beside the emblem) and stacked (emblem above, wordmark centred below).
- **Files** (group *Logos*): the emblem in `color`, `reverse`, `on-green`, `black`, `white`, plus `tl-app-icon.svg`. The full lockup has no shipped file yet — build it from the emblem and the type until the wordmark is converted to outlines. The manual's own lockup files are retired.
- **Colourways:** emblem and wordmark always carry the same ink. `color` on `surface` (white) · `reverse` on `surface-brand` (navy) · on `surface-accent` (green) navy throughout · `black` / `white` for one-colour production.
- **Clear space:** one unit, **X = half the emblem's diameter**, on all four sides. Beside a partner logo, keep **2X** between the marks and align both marks' heights to the emblem.
- **Minimum size — Decided (27 Sept 2026):** the wordmark is used from an emblem diameter of **58 px** (`lockup-min`). Below that the emblem goes alone, min **20 px** (`emblem-min`) — website header, favicon, app icon, social avatar.
- **Placement:** top-left on documents, web headers and notices; bottom-left on posters; on social images the emblem alone, 76 px, bottom-right (see *Social system*); on vehicles, stops and uniforms follow the touchpoint cards. One logo per surface.
- **On photographs:** use `white` or `reverse` inside a navy band, never the colour lockup directly on a busy photo.
- **Don't:** slant the wordmark — there is no italic version and none may be made; set the wordmark in the brand green; swap the order of the two names; put a city name or a descriptor back into the lockup.

## Colour

| Token | Value | Role |
|---|---|---|
| `navy` | #122e60 | **Existing.** Primary. Text on white 13.2:1; ground for white and green. |
| `green` | #a2c73b | **Existing.** Accent. A field with navy on it, or an accent on navy. **Never text, lines or icons on white (1.95:1).** |
| `navy-deep` | #0b1a36 | **Proposed.** Night surface, dark displays. |
| `green-deep` | #44640d | **Proposed.** Green that reads as text on white (6.8:1). |
| `navy-tint` · `green-tint` | #e8edf5 · #eef4dc | **Proposed.** Row banding, "good to know" boxes, status surfaces. |
| `delay` · `disruption` | #f5b301 · #b8300a | **Proposed.** Saturated status fills, for printed notices, vehicle-side notices and the top band of a disruption sheet. Always with a word and an icon. |
| `ok` | ~~#006b54~~ | **Retired 27 Sept 2026.** *On time* is carried by the green family — `green-tint` surface, `green-deep` ink. See the note below. |
| `delay-tint` · `delay-ink` · `delay-line` | #fdf3d7 · #8a5300 · #e6c97a | **Added 27 Sept 2026.** The amber surface, its text and its border. This pair was missing: the planning tool had improvised a #ffd21f of its own. |
| `disruption-tint` · `disruption-line` | #fdf0ec · #f0c2b4 | **Added 27 Sept 2026.** The red surface and its border; the text on it is `disruption`. |
| `line` · `line-strong` | #d4dbe6 · #6b788f | **Added 27 Sept 2026.** The hairline between rows and around cards; the stronger rule under a table header. |
| `surface-sunken` | #f2f5f9 | **Added 27 Sept 2026.** An inset panel inside a card — the one recess in a flat system. |

- **Proportion:** white 60–70% · navy 20–30% · green ≤ 10% · status colours only where there is a status.
- **Accessible pairs** (all tokens name their grounds): `ink` / `ink-heading` on `surface` · `on-brand` (white) and `on-brand-accent` (green) on `surface-brand` · `on-accent` (navy) on `surface-accent` · `accent-ink` for green words on white · `on-delay` on `delay` · `on-disruption` on `disruption`.
- **Status surfaces on screen — Added 27 Sept 2026.** A status chip or row uses a tint with its own ink and border, never a saturated fill: **normal** `green-tint` / `green-deep` / #cadb95 · **warning** `delay-tint` / `delay-ink` / `delay-line` · **disruption** `disruption-tint` / `disruption` / `disruption-line` · **neutral** `navy-tint` / `navy` / #c9d4e6. The saturated `delay` and `disruption` stay for print, vehicle-side notices and the top band of a disruption sheet.
- **Why `ok` was retired — Decided (27 Sept 2026).** #006b54 was specified as a blue-green so that *on time* would stay apart from `disruption` for colour-blind riders. Measured, the three candidates have almost the same relative luminance: `green-deep` 0.104 · `ok` 0.112 · `disruption` 0.123. None of them separates from the others by lightness, which is the property that survives colour blindness — so the stated reason for a fourth status colour does not hold. The separation is carried by the word and the icon, as this chapter has always required. One colour fewer, and the one already in use on all three products.
- **Status colours:** `delay` (amber) is a fill only; as text use `delay-ink`. Colour never carries a state on its own — every status is a colour **and** a word **and** an icon, and a notice printed in black and white must still say what happened.
- **Themes — Proposed:** *Light* is the default everywhere. *Dark (night)* is a **web-only** theme — the website and the signed-in web surfaces, nothing else; its rules and its four corrections are in *Dark theme* below. *High contrast* is an added theme: text 7:1 or more, surfaces separated by borders.
- **Grayscale safety:** notices must still work printed on an office black-and-white printer; green prints as light grey, so it never carries a word.
- ⚑ **Physical references are missing:** the manual gives CMYK, RGB and HEX only (p.17). Match Pantone (coated and uncoated), RAL (painted poles, depot signs) and a vinyl reference (vehicles) from printed samples. The same PDF already shows three greens on screen — #a2c73b stated, #8cd12e where its CMYK is shown uncorrected, #99ca45 in RGB elements — so one master swatch per medium is needed.

## Dark theme — Decided (29 Sept 2026)

**Where it applies — and only there.** Dark is the night view of the **website and the signed-in web surfaces**, and of nothing else. It does not reach social sheets, printed notices, vehicles, stop panels or LED displays. A social sheet on a dark ground is not "the dark theme": that is the brand's own dark surface, and it is dark by day too. Every value in this section is set on the web root and applies inside it.

Dark is a real theme, not the light theme with the colours flipped. Measured on a built dark screen, **text contrast was never the problem** — all thirty token pairs pass — and **separation was**: on a `surface-raised` card (#13264a) the navy tint and the green tint were 1.00:1 apart from each other and 1.02:1 from the card, the hairline was 1.39:1, and the raised shadow was 1.22:1. A theme where nothing can be told apart from anything else reads as one flat field, however good its text contrast is.

- **The two tints have to separate from each other.** `green-tint` dark moves #1d2d14 → **#2d461f**. Against `navy-tint` dark (#16284a) that is 1.40:1 instead of 1.00:1, and against the card 1.43:1 instead of 1.02:1. Text on it is unaffected: `ink` 9.6:1, `ink-muted` 5.7:1, `accent-ink` 5.4:1.
- **The brand band has to lift off the page.** `surface-brand` dark moves #122e60 → **#1e4790**. Brand navy is only 1.30:1 against the dark page, so a navy header on a dark page is invisible as a band. At #1e4790 it is 1.94:1 against the page and 1.68:1 against a card, and the text on it still passes: white 8.9:1, `on-brand-accent` 4.6:1.
- **In dark a card is bordered by `line-strong`, not by `line`.** The card itself is 1.16:1 against the page, so the border is what draws it. `line` is 1.39:1 on a card — a hairline nobody sees; `line-strong` is 3.87:1, which is the 3:1 a non-text boundary owes.
- **A floating surface is a surface plus a border, never a shadow.** `shadow-raised` dark is retired to `none`: on a dark ground the shadow measured 1.22:1, i.e. it does no work at all. Menus, sheets and dialogs are separated the same way the high-contrast theme separates them — by a `line-strong` border.
- **Dark status chips are carried by the word, not by the fill.** The dark tint fills sit 1.02–1.09:1 against the card, so the fill is decoration; the status is the word and its ink (`delay-ink`, `disruption`, `accent-ink`). This is the same rule as on light — status = colour **and** word **and** icon — but on dark it is the only thing left standing.
- **The theme does not change the structure.** Same layout, same corners, same spacing, same type ladder. Only the token values change, and only those listed above changed.
- ⚑ **Open:** dark on the web. The three live sites have no dark theme at all today; see *Web*.

## Gradients — Decided (27 Sept 2026)

A gradient is a large-surface device: at least card-size, at most three stops, `160deg` or vertical. It is never decoration on a control.

- **One brand colour per gradient — Decided (28 Sept 2026).** Navy into navy, green into green, either into white. **The two brand colours never run into each other**, in any strength, at any size, including a 1.5 px outline. Measured, that is where the trouble was: mixed in sRGB, `green` (hue 76°) and `navy` meet at an olive or swamp midpoint — `#a2c73b` into `#122e60` passes through `#5a7a4e`, `navy` into `green-deep` through `#2b4936`. No angle or stop position removes it, because the midpoint is the mix itself. Three or more colours was already a rainbow; the status colours never appear in a gradient, because they carry meaning and meaning does not fade.
- **Green darkens away from olive.** `green-deep` (#44640d) is itself in the olive band at hue 82°, so a green gradient must not end on it: it ends on a clean deep green (`#2f7d32`, hue 92°), which keeps the yellow out of the middle. `green-deep` stays what it is — a text colour on white — and is not a gradient stop.
- **The five that remain.** Green — light `160deg, #eef4dc → #a2c73b` · green — vivid `#d7e9a8 → #7ba428` · green — deep `#a2c73b → #2f7d32` · navy — light `#e8edf5 → #ffffff` · navy — deep `#1e4790 → #13326a 45% → #060f26`. Nothing else is a brand gradient.
- **Card-size or larger:** hero, cover, dark panel, empty state, chart fill, photo scrim, the fade at the bottom of a cut list. Nowhere else.
- **Never on type**, and never on a disabled control.
- **Controls have their own pair — Decided (29 Sept 2026).** Everything above is about the two brand colours on a surface. A control may carry a gradient, built from `green` and `control-blue` (#3b82c4) — a lighter blue that keeps the midpoint at `#6ea480`, hue 140°, instead of the olive `#5a7a4e` that brand navy produces. Three button sets exist and all three are available; **solid is the default**. Values and contrasts in *Buttons*.
- **Strength — Decided:** *quiet* · *medium* · *bold*. **Bold is the default** on surfaces that carry the brand. At bold strength the text turns white and the surface becomes a colour block, so **one per page**.
- **Social sheets use single-colour gradients** (navy into navy): the green there is the accent and a green ground would swallow it. This is now the rule everywhere, not a social exception. See *Gradients* in the components.
- **The website hero follows it too.** It ran from a green tint through white into a navy tint — two colours and four stops. It is now one colour: `#e8edf5` into `#ffffff`.

## Patterns — Decided (27 Sept 2026)

The background pattern is not decoration: it says which family a sheet belongs to before a word is read. Four drawings, one role each. The drawing is the same on every ground; only the ink changes — white at 5.5–8.5 % on the navy gradient, brand navy on the light grounds (white on green).

- **Route web** — service sheets (disruption, diversion, timetable change, service restored, holiday timetable). What is about the network carries the network.
- **Stop dots** — practical sheets (tickets, documents, deadlines, conduct, how-to). A calm rhythm under a list.
- **Emblem watermark** — statements and covers. When the company speaks in its own voice. It scales with the board (72 % of its height), never a fixed pixel size.
- **Diagonal hatching** — data sheets and carousel slides. Dense with figures, so the quietest texture.

**On a light ground — Decided (29 Sept 2026).** The same four drawings carry the cream, white and green sheets too: route web `#122e60` at 12 % with `#44640d` nodes at 20 %, stop dots at 18 %, hatching at 8.5 %, watermark at 5 % — and on the green ground the watermark's ink is white at 10 %, because navy run into green gives the olive the gradient rule keeps out. The values were set to read at the same strength as on the dark sheets, then corrected by eye where the shape's size made the number lie: the watermark is one large solid form, so it needed cutting back; the dot is tiny, so it needed more.

**One pattern per sheet**, and the pattern is part of the background, not a layer over the content. **No pattern** on photo sheets, on video frames and reels, or on interface surfaces — on light grounds too. Exact values in the *Patterns* component.

## Typography

- **Three typefaces — Decided (24 Sept 2026):** one face per role, on every surface — vehicles, stop panels, tickets, print, screens and social. The face follows what the text does, not where it appears, and the three roles never mix on one line.
  - **Voice — Plus Jakarta Sans.** The sentence that speaks: headline, slogan, quote. 700 for the Romanian line, 600 for the Hungarian line directly under it. It stops at the headline: no running text, no lists, no numbers.
  - **Information — Instrument Sans.** Explanatory text, lists, tables, destinations, stop names, buttons, labels and captions. 400 for reading text, 500 for captions, 600 for titles, subtitles and labels. Its narrow cut (`font-stretch`) is for one thing: a long stop name or destination that must fit on one line — never for running text, never on a headline. ⚑ The narrow width is not fixed yet: one value, tested on the longest names in the network.
  - **Technical layer — Reddit Mono.** Every number, time, date, route number, fleet number, code, source line and small label, wherever it appears — a badge, a timetable, a ticket, a caption, a data figure. 700 in route badges and for big figures, 600 for times, 500 in timetable grids. Small labels uppercase, letter-spaced .08em (the top label of the social sheets). A number is never set in the other two faces.
- **Bilingual:** Romanian first, Hungarian second, same size, same face, in every role; colour and weight of the second language as in *Bilingual rules*.
- **Tabular figures everywhere a number appears:** `font-variant-numeric: tabular-nums` on every style that can hold a digit. Reddit Mono is tabular by construction; the declaration stays so that columns of times and dates align in every face and every renderer. ⚑ Confirm the `tnum` feature in Plus Jakarta Sans and Instrument Sans at the weights in use, for the odd digit inside a headline or a sentence.
- **Licence:** all three are free for commercial use under the SIL Open Font License. They load from Google Fonts and are referenced, never distributed: neither this design system nor the social package stores or ships font files. A print or vehicle-film supplier who needs the files installs them from Google Fonts under the same licence.
- **DINMittelEFEL — Retired from new work.** Nothing new is set in it, and Barlow (the digital companion proposed earlier) is withdrawn with it. Existing stop panels and vehicle films keep DIN until they are replaced in their normal cycle; nothing is reprinted for the typeface alone. **The logo wordmark no longer uses it:** since 27 Sept 2026 it is set in Plus Jakarta Sans 800, upright (see *Logo*). Never set text in italic DIN.
- **Retired:** Minion Pro (p.19). A serif for "secondary, informative" text is the weakest choice for timetables, screens and older readers, and it is a second licence to manage. Replace it in the letterhead at the next template update.
- **Hierarchy** (tokens in *Display*, *Text*, *Transit data*): Plus Jakarta Sans — `display-xl` 64/64 · `display-lg` 44/48 · `headline` 32/36. Instrument Sans — `title` 22/28 · `subtitle` 18/26 · `body-lg` 18/28 · `body` 16/24 · `label` 14/20 · `caption` 13/18 (the minimum on screens) · `destination` 22/26. Reddit Mono — `route-number` 20/20 · `time` 20/24 · `timetable` 15/22, all with tabular figures.
- **Case:** sentence case for every message. Capitals only for single words or short labels (a route destination on a sign, *BILET*) and for the small technical label in Reddit Mono. No all-caps sentences (p.33).
- **The floor is not the hierarchy, and 9 pt is the floor — Decided (29 Sept 2026).** Two rules that the table above had let drift apart. *First:* every value in the table is the minimum below which a glyph stops being readable; it never sets what is bigger than what. A heading is never smaller than the body it heads, whatever the floor allows — the brand book's own size table had been read that way and printed a 9 pt headline over 14 pt body text. *Second:* on anything printed, nothing goes under **9 pt** in any of the three faces. The 2 mm cap-height rule of thumb times the 1.15 audience factor is 2.3 mm, and 9 pt is exactly where our faces reach it (8 pt gives 2.06 mm). This is the audience, not a preference: a municipal transport operator writes to people who are often old, and a 8 pt field label is precisely what the reader it is addressed to cannot read.
- **Diacritics — mandatory:** Romanian ș ț with comma below (U+0219, U+021B), never cedilla ş ţ (the manual uses cedilla on pp.35–38 and mixes both elsewhere); Hungarian ő ű with double acute, never õ û. No text without diacritics (p.22 "SOFER", p.33). ⚑ Confirm the comma-below and double-acute forms in all three faces at every weight in use before the first print run.
- **Print and signage sizes — Proposed starting values ⚑, re-derived 24 Sept 2026 for the new faces.** The sizes below come from the reading distance and the measured cap height of each face, not from the values once set for DINMittelEFEL (see *How these were derived*). Each value is a floor: the minimum cap height the rule of thumb gives at the far end of the reading distance, raised by the 1.15 audience factor the phone minimums use, then rounded up. The mock-up sets the working size above it. No value below is confirmed.

| Surface | Reading distance | Element | Face | Required cap height | Size in that face | Note |
|---|---|---|---|---|---|---|
| Stop flag | 10–30 m | Stop name, RO line and HU line at the same size | Instrument Sans 600 (the narrow width only for a name that does not fit; the cap height is the same at every width) | 34.5 mm (30 mm at 30 m × 1.15) | 136 pt = 48 mm em; cap 34.5 mm, x-height 24.5 mm | Stop names are mostly lowercase, and the x-height of this face is 71 % of its cap height, so judge the mock-up on a lowercase name. ⚑ Derived from the cap height and the rule of thumb, still to be validated by mock-up at real distance, day and night. |
| Stop flag | 10–30 m | Route number in the badge | Reddit Mono 700 | 34.5 mm (30 mm at 30 m × 1.15) | 136 pt = 48 mm em; digit height 34.5 mm (digits sit on the cap height in this face) | The badge is drawn around the number with the padding of the *Route badge* card; its height follows from the number, not the other way round. ⚑ Derived from the cap height and the rule of thumb, still to be validated by mock-up at real distance, day and night. |
| Stop timetable | 0.5–1.5 m | Times | Reddit Mono 500, tabular | 2.3 mm (2 mm print rule × 1.15; the signage rule at 1.5 m gives 1.5 mm, so 2 mm covers both) | 9.5 pt = 3.35 mm em; digit height 2.4 mm | The far end, 1.5 m, is beyond arm's length: check the grid standing there, not at the desk. ⚑ Derived from the cap height and the rule of thumb, still to be validated by mock-up at real distance, day and night. |
| Stop timetable | 0.5–1.5 m | Route number / heading | Reddit Mono 700 / Instrument Sans 600 | ≥ 2.3 mm — the rule sets one floor for every glyph on the panel and no separate value for a heading | ≥ 9.5 pt in either face (both have a 0.72 cap); the step above the times is a hierarchy decision, set on the mock-up, not a legibility value | ⚑ Derived from the cap height and the rule of thumb, still to be validated by mock-up at real distance, day and night. |
| A4 notice | 0.5–1 m | Headline, RO line 700 / HU line 600 | Plus Jakarta Sans | ≥ 2.3 mm — the same floor as every other glyph on the sheet | ≥ 9 pt (its taller cap, 0.745, needs fewer points than the other two faces for the same cap height); the step above the body is a hierarchy decision, set on the mock-up | ⚑ Derived from the cap height and the rule of thumb, still to be validated by mock-up at real distance, day and night. |
| A4 notice | 0.5–1 m | Body | Instrument Sans 400 | 2.3 mm from the rule (2 mm × 1.15); the accessibility checklist's floor of 14 pt is higher and applies | 14 pt = 4.9 mm em; cap 3.6 mm, x-height 2.5 mm (the rule alone would allow 9.5 pt) | ⚑ Derived from the cap height and the rule of thumb, still to be validated by mock-up at real distance, day and night. |
| Letterhead, letter | 0.3–0.5 m | Subject | Plus Jakarta Sans 700 | ≥ 2.3 mm | **16 pt**; cap 4.3 mm | Set on the sheet as the landing point, on a `navy-tint` band with a `green` rule at its left edge — the one place a letter carries a tinted surface. **Added 29 Sept 2026.** |
| Letterhead, letter | 0.3–0.5 m | Body, addressee | Instrument Sans 400 | ≥ 2.3 mm | **12 pt**; cap 3.1 mm; leading 1.6 | A letter is read in the hand, so the A4-notice floor of 14 pt does not apply — but 12 pt with 1.6 leading is the working value, not 9 or 10. At 12 pt a full-measure line on A4 is ~72 characters, which is why the measure needed no separate rule. **Added 29 Sept 2026.** |
| Letterhead, letter | 0.3–0.5 m | Contact block in the head | Reddit Mono 600 | ≥ 2.3 mm | **10 pt**; cap 2.6 mm | **Added 29 Sept 2026.** |
| Letterhead, letter | 0.3–0.5 m | Field label, footer | Reddit Mono 600, uppercase, .09em | ≥ 2.3 mm | **9 pt**; cap 2.31 mm — the floor itself | Uppercase and letter-spaced, so it reads larger than its size; it may sit on the floor, nothing may sit under it. **Added 29 Sept 2026.** |
| Vehicle | 5–20 m | Fleet number | Reddit Mono 700 | 23 mm (20 mm at 20 m × 1.15) | 91 pt = 32 mm em; digit height 23.1 mm | ⚑ Derived from the cap height and the rule of thumb, still to be validated by mock-up at real distance, day and night. |

**How these were derived.** The three faces were measured with fontTools from the installed variable fonts, instanced at the weights above, on the outlines of H, x and the digits (`typography-metrics.md` has every number). Cap height as a share of the em: **Plus Jakarta Sans 0.745** (600 and 700), **Instrument Sans 0.720** (400, 500, 600, and the narrow width 75), **Reddit Mono 0.720** (500, 600, 700). X-height: 0.541–0.544, 0.510 and 0.519–0.523. In all three the flat digits (1, 4, 7) stand exactly on the cap height, so a number needs the same size as a capital. A point size is therefore `cap height in mm ÷ ratio ÷ 0.3528`: 3.81 pt per millimetre of cap height in Plus Jakarta Sans, 3.94 pt in the other two — the same cap height is a smaller point size in Plus Jakarta Sans than in Instrument Sans or Reddit Mono, and two faces set at the same point size do not read the same. The required cap height comes from a rule of thumb, not from a measurement of the old face: for signage, **a minimum cap height of about 1 cm per 10 m of reading distance**, applied at the far end of each range (30 m for the flag, 20 m for the vehicle); for print at arm's length, **a minimum cap height of about 1.5–2 mm**, of which the upper value is used. Both are rules of thumb; both are floors for a normal-sighted reader in good light, not comfortable reading sizes — at the far distance the signage letters subtend about 4 minutes of arc, the timetable digits about 5.5. As with the phone minimums (*Social* 02), the floor is multiplied by 1.15 for the older audience and the house value is rounded up to the next half point (print) or whole point (signage). **DINMittelEFEL could not be measured:** there is no font file, its cap-height ratio is unknown, and none of the earlier values were carried over, scaled or reconstructed; the earlier signage values were larger than these floors, which says only that they were not set by this rule. The rule gives no hierarchy: where an element is bigger than its neighbour by role (headline, heading, route number on a timetable) the table gives the floor it must clear and leaves the step to the mock-up.

## Bilingual rules

- **Order — Decided (22 Sept 2026):** **Romanian first, Hungarian second**, on every passenger-facing surface (as the Facebook caption already does, p.33).
- **Same size and the same weight for both — Decided (28 Sept 2026).** Position and colour are what separate the two languages, never weight: first language `ink-heading`, second language `accent-ink` on light grounds; `on-brand` / `on-brand-accent` on navy — the same white/green split the logo's lockup uses. Until this date the second line ran one step lighter (700 against 800 on the social sheets, 600 against 700 on the A4 notice), which contradicted the first principle of the book: the second language is not a translation tacked on the end. Forty-five layouts were corrected to the heavier value, so the headline's weight is unchanged and only the two languages have been levelled.
- Short labels: `Plecări · Indulások` joined by a middle dot. Long text: two blocks, each headed by a text label **RO** / **HU**. Never flags as language markers (p.33): flags name countries, not languages, and screen readers read them out as "flag".
- **Stop names — Decided (22 Sept 2026): in both languages.** Official Romanian name first, Hungarian name directly under it, same size, in the second-language colour (`accent-ink` on light grounds, `on-brand-accent` on navy). Where both names are identical (*Plasmaterm*, *Cosmos*) show it once. Hungarian running text uses the Hungarian name. Hungarian names come from one approved list only — never translated case by case. ⚑ The approved list is still needed.

## Iconography and pictograms — Proposed

- 24 px grid, 2 px stroke, round caps and joins, single colour (`ink-heading`, `on-brand`, or a status colour). Files in group *Icons*: bus, stop, clock (delay), alert (disruption), check (good service), info, ticket, accessible, detour, live (real-time), walk, arrow.
- The manual defines no icons. ⚑ This set is a placeholder drawn for this system: commission or adopt a full set before print runs. For access symbols follow the internationally recognised forms (ISO 7001 family) rather than inventing new ones.
- Icons never replace words on passenger information; they sit before the word.
- Route badges are not icons: see the *Route badge* card.

## Graphic elements

- **Emblem arcs — Existing, Refined:** the arcs cut from the emblem are the brand's supergraphic (vehicle livery p.27–29, letterhead watermark p.21, the manual's page headers). One arc composition per surface, always bleeding off an edge, never behind text, times or maps.
- **The navy band — Existing:** a full-width `surface-brand` band holds the logo and page title (the manual's own page header). Use it on documents, notices, web and app headers.
- **Retired:** the decorative dot grid (cover, business cards, folder, pp.1, 22, 23) — dots mean *stops* in line diagrams; the selective-colour photo treatment (pp.4, 6, 8, 9); the signal corner, a rectangle with one rounded corner at bottom-right taken from the manual's swatches (p.17) and caption boxes (p.33) — no layout in this system uses it, and it contradicts *Corner radius*, where every corner of an element carries the same value. Route badges are rounded rectangles at `radius-control`, never circles or pills.

## Layout and spacing

- 4 px base, 8 px rhythm: `space-1` … `space-9`. Side gutter `space-4` on phones, `space-5` on desktop.
- **Screens:** 4 columns (phone), 8 (tablet), 12 (desktop, 1200 px content max). Touch targets `target-min` (48 px).
- **A4 notice:** 15 mm margins, 6 columns, 5 mm gutter, 30 mm navy band with the reversed lockup; Romanian block, then Hungarian block; footer with phone, web and QR code. See *Service notice*.
- **Letterhead — Existing:** 35 mm side margins, 49.5 mm header (p.21); body text moves from Minion Pro to Instrument Sans 10.5/15 pt ⚑ (a value set for the previous face; check it on a printed proof), ragged right instead of justified. Working Excel templates (A4 portrait and landscape, with the first-page header and last-page footer macro): [`sablonok/levelpapir/`](sablonok/levelpapir/README.md); their open deviations from this section are listed there.
- **Stop panels:** 5 mm base unit; white ground; content in the order *stop name → routes → next departures → timetable → help*.

## Corner radius — Decided (28 Sept 2026)

The radius is chosen by the element's **rendered height**, never by what the element is called. Before this rule the system held fifteen different values: the same card measured 16, 18, 20 and 24 px on four different boards, the same button 8, 10 and 12, and one phone screen alone carried seven values.

| What | On screen | On a 1080-wide social sheet |
|---|---|---|
| Full-bleed band, table, rule, bleeding photo | 0 | 0 |
| Anything under 72 px tall — button, field, route badge, small plate | 8 | 24 |
| Anything 72 px and over — card, panel, box, image, caption plate | 16 | 44 |
| Status chip and dot, and nothing else | full (`999px`) | full (`999px`) |

- **Why the social sheet is 2.8×.** A 1080 px sheet is never shown at 1080: on a phone it fills the screen width, roughly a third of its pixel size. Multiplying the ladder by 2.8 makes the corner *look* the same there as 8 and 16 do on the website. The thresholds scale with it, so 72 px on screen is about 200 px on the sheet.
- **A radius never exceeds half the element's height** — past that the browser silently rounds it to a pill. Within one row, every element takes the value its tallest member gets, so neighbours never differ.
- **Print and vehicles carry no radius.** There the corner is the corner of the paper or the panel.
- **Chart bars** are their own rule, not a ladder step: the free end is rounded to half the bar's thickness, the end that sits on the axis stays square (`0 999px 999px 0` for a horizontal bar). This settles the open question on the ranked-bar and proportional-bar sheets.
- The departure display is **not** an exception: it is a screen, so it takes the screen ladder.

Six values in total, and every one of them is derivable — nothing is chosen by feel.

## Photography and illustration

- **Keep** full-colour, natural photographs of real passengers and staff in real Târgu Mureș streets (pp.14, 28–30, 32): people first, vehicle second.
- Show the whole rider base: older riders, parents with prams, wheelchair users, students, both communities, all seasons, evening light. Model releases for every recognisable person; no identifiable children without guardian consent.
- **Retire** selective colour (grey city, coloured bus) — it greys out the city and spotlights liveries that are not the brand's (pp.4, 9). Replace pandemic-era masked portraits (p.32) as new photography becomes available.
- **Illustration — Proposed:** flat, geometric, navy + green + tints, for explaining (how to buy, validate, board with a pram). Never decorative filler.

## Photo darkening (the fade) — Proposed

The default stays: text sits on a solid block under the photo or on a navy band (see *Logo* and *Photography*). Where a photo carries the text directly, the photo is darkened by a fade, and these rules apply.

- **One colour into transparency — and here that rule holds.** The darkening is a soft gradient from one dark brand colour — `navy` or `navy-deep` — into full transparency, with intermediate stops so it does not band. Never a hard edge between photo and colour on these surfaces, and **never a second colour in this gradient**. The social sheets fade `navy-deep` from opaque at the bottom edge to clear at about 78 % of the height, with stops at 0.96, 0.72 and 0.28 between.
- **Why a photograph is stricter still.** *Gradients* already allows only one brand colour on a surface. A photo scrim is narrower again: one dark brand colour into transparency, and nothing else. Its job is to darken the picture, not to colour it — a second hue over a photograph shifts the skin tones, the sky and the vehicle liveries underneath, and the contrast the text needs can no longer be measured against a known value.
- **Text only where the darkening is dense.** The top of the text block never goes above the point where the layer reaches 0.88. Under white text the covered brightness of the photo stays below 40 % — measured, not judged by eye. Text never sits on a face or a hand.
- **A good part of the photo stays clear.** On at least 35 % of the image the darkening is below 0.15, so the place, the vehicle or the person stays recognisable.
- **One darkening per surface.** Never from the top and the bottom at once. The one exception is a short fade of 0.55 at most behind the top label, for its legibility.
- **Photo and fade are one element.** The gradient and the image are the two backgrounds of the same box (`background-image: linear-gradient(…), url(…)`, both `cover`, positioned on the photo's focus point); the text is that box's normal content in the flow, never a layer placed on top. On these surfaces the photo fills the whole board, with no solid field under it.
- **Typography on a fade is unchanged:** voice, information and technical roles, the size ladder of the *Social* sections, tabular figures. The second language is `on-brand-accent` green on the darkened photo. The signal is either the green rule or one green word, never both.

## Voice

- **Plain, friendly, accountable.** Short sentences, active voice, the passenger as the subject. Consistent polite address: Romanian *dumneavoastră* (p.33 mixed *tu* and *dumneavoastră* in one post), Hungarian *Ön*.
- **Every service message answers:** what is happening · which lines and stops · from when to when · what to do instead · when the next update comes. Apologise specifically when we are responsible.
- **Formats:** times 07:45 (24-hour, tabular); Romanian dates *sâmbătă, 3 octombrie*; Hungarian *október 3., szombat*; line names *linia 23* / *a 23-as járat*. The figure is written once: the words around it are bilingual, the figure is shared.
- **Capitals and diacritics — Decided (29 Sept 2026).** Never all caps, not in a headline and not for emphasis: a word in capitals has no shape, so it reads slower, and it sounds like shouting. Diacritics are always set — Romanian ș ț ă î â, Hungarian ő ű á é í ó ú — including on LED destination displays. *Târgu Mureș* without them is a different word. If a display controller cannot render them, that is a fault of the controller, to be fixed or replaced; the text is not stripped to fit it.

| Instead of | Write |
|---|---|
| DACA ESTI PENSIONAR AL MUNICIPIULUI TARGU MURES, ITI POTI FACE CONT… (p.33) | Sunteți pensionar și locuiți în Târgu Mureș? Cereți online cardul gratuit de călătorie. |
| Ne cerem scuze pentru eventualele neplăceri. | Ne pare rău că drumul durează mai mult. Revenim cu informații la ora 12:00. |
| Elnézést kérünk az esetleges kellemetlenségekért. | Sajnáljuk, hogy tovább tart az út. 12 órakor újabb tájékoztatást adunk. |

- **Social media:** the tested *Social system* — six families (Statement, Reel, Explainer carousel, Data, Practical info, Personal / author) that replace the earlier five templates. Content types, formats, type sizes, copy-fit, photography, video, feed rhythm and the stress-test log are in the *Social* sections 01–07; the sheets are in the *Social system* asset group and card; the finished layouts on the shared canvas (*Where the layouts live*). Polite address, RO block then HU block in every caption, alt text in both languages. ⚑ Photography is the open item: 11 photos to commission with written consent.
- **Status words:** Circulație normală · Menetrend szerint · *Good service* — Întârzieri · Késések · *Delays* — Traseu ocolitor · Terelés · *Diversion* — Circulație suspendată · Szünetel · *Suspended* — Lucrări programate · Tervezett munkálatok · *Planned works*.

## Platform formats — Proposed

Sizes in pixels. Every format keeps the grid and type ladder of the *Social* sections (72 px margin, one signal, one headline pair, the emblem alone 76 px bottom-right); the wide format scales them. Romanian first, Hungarian second on every board except the wide ones.

| Format | Size | Rule |
|---|---|---|
| Feed | 1080 × 1350 | The default post: the full ladder, both languages on one board. |
| Square | 1080 × 1080 | Same rules as the feed with less room: short copy only. |
| Story and reel | 1080 × 1920 | Keep everything inside 250 px from the top and 340 px from the bottom; the platform's own bands cover the rest. |
| Wide 16:9 | 1920 × 1080 | One language per file. Every size × 1.78 from the 1080-wide ladder. Screens, video and presentations. |
| Facebook page cover | 1640 × 624 | The profile picture covers the left part; phones crop the sides tighter. Nothing that must be read goes in the covered part or near the edges. ⚑ Measure the covered and cropped zones against the platform's current preview before each export. |
| YouTube thumbnail | 1280 × 720 | Very few words. The bottom-right corner stays clear for the running time. |
| YouTube channel art | 2560 × 1440 | Only the central strip is visible on every device; the rest shows on wide screens alone. Logo and words in the strip only. ⚑ Check the strip against the platform's current template before each export. |

## Sheet density — Decided (28 Sept 2026)

A sheet is judged by what it leaves out. Three measurable rules, checked on the rendered board, not on the source:

- **Bottom margin, 72 px.** No content comes closer than that to any edge. A board that does not fit loses copy; it never loses margin. Three boards were found breaking this — the fare-deadline, the schedule-change and the holiday-schedule sheets overflowed their frame by 68, 53 and 32 px, and the clipping was invisible in the editor because the root div hides the overflow.
- **One clear band of at least 120 px.** Every sheet keeps one unbroken empty strip that size or larger. It is the sheet's breath, not leftover room. Before this rule the crowded sheets had 45–96 px; the calm ones have 200–800 px.
- **No fact stated twice.** Whatever the figure panel, the table or the footer already says, the body copy does not repeat. This is what caused every one of the overflows: a headline, a comparison panel and a paragraph all carrying the same sentence in both languages.

Text covering more than about 70 % of the inner area is a warning, not a verdict — a single large numeral covers a lot of ground and still reads calm. The three rules above decide.

A related consequence: a still image carries no pressable control, so a button drawn on a social sheet is decoration. The instruction goes in words, in both languages, and the button is dropped.

Nine boards do not meet the second rule yet — their widest band measures between 52 and 118 px: the departure-display imitation, the three disruption sheets (header band plus a live list), the carousel table, the documents list, the ranked-bar sheet, the main statement and the big-figure sheet. Several of them are dense by their nature and may end up as a named exception; until that is decided they are a pending pass, not an exemption.

## Where the layouts live

Finished layouts live on a shared working canvas with four tabs — **Social** (about 60 sheets in the families the *Social* sections describe: Statement, Reel, Explainer carousel, Data, Practical info, Personal / author, plus covers and previews), **Website**, **Logo** and **Interface**. The brand book carries the rules; the canvas carries the drawings. A new layout starts from the canvas skeleton, never from a blank file, and a rule that changes here changes there.

The Interface tab holds the working sheets behind three chapters of this book: the audit of the two visual languages, the synthesis, the gradient rules and the strength ladder. What is decided there is written here; the sheets themselves are working material, not the specification.

## Interface language — Decided (27 Sept 2026)

Three products carry this identity on screen — the passenger website, the planning tool (ROTA) and the problem reporter — and they were speaking two different visual languages. This is the one they share: flat, but not flat-footed. Depth exists where something really floats, and nowhere else.

1. **Depth has a job.** Content does not cast a shadow; cards, tables and panels carry a 1 px line. Only a menu, a dropdown, a dialog or a toast floats, and there is exactly one shadow in the system: `0 16px 40px rgba(11,26,54,.12)`.
2. **Radius follows size:** `10` control · `16` card · `22` large surface · `999` pill.
3. **Rules, not boxes.** Tables have horizontal rules only — no grid, no frame, no striping; the header rule is the stronger one.
4. **Green is a signal, not a surface.** It marks one thing, and is never text on white.
5. **Numbers are a face.** Every figure, time and code is the technical face with tabular figures.

**Controls:** 48 px default · 40 px dense (mouse only) · 32 px inline; never below 44 px on touch. **Focus:** a 3 px ring with a 2 px gap, navy on light, green on dark.

**Per product:** the planning tool moves to the corrected colours, the three typefaces, shadow only on what floats and tables without a grid; the website takes the corrected colours (already handed over) and the three typefaces; the problem reporter moves card corners 12 → 16 and gets the floating shadow back on menus.

Values and examples in the *Interface language* component.

## Web — Decided (25 Sept 2026)

The passenger website is built and maintained in its own project. **The brand book carries the rules; the site carries the pages.** No page designs live here, and none are planned here: what crosses over is the token layer and the rules above it.

- **What is handed over:** the colour tokens in all three themes, the three typefaces with their roles, the size ladder, spacing, radii, sizes, the bilingual rules and the accessibility checklist — as a CSS token file whose every variable is prefixed `--tl-`, so nothing collides with the variables the site already has. The handover package also carries a proof page built from the tokens alone.
- **Light is the default theme on the web.** Dark (night) and high contrast do not switch on by themselves; they are set on the root element. **The web is the only place dark exists** — see *Dark theme*.
- **The three roles apply unchanged.** Every number, time, date, route number and reference code on the site is Reddit Mono with tabular figures — including the timetable grid, the minutes-to-go, the fleet and report numbers and the fares.
- **Fonts are referenced, never stored.** No font file goes into the site's repository.
- **Order of migration:** the mechanical before the judged — tokens bound in with no visible change, then numbers, then reading text, then headlines, then colour page by page, then the accessibility pass. Each step verified on its own before the next.
- **The hero gradient changes — Decided (28 Sept 2026).** The site's existing hero faded green through white into navy: two brand colours and four stops, which *Gradients* no longer allows. It becomes one colour, `#e8edf5` into `#ffffff`. The change is a one-line edit and belongs in the first, mechanical step of the migration.
- ⚑ **Open:** the one narrow width for long stop names, measured on the longest names in the network. (Whether the web gets a dark theme is settled — it does, and it is the only surface that does; none of the three live sites has it switched on yet.)

## Accessibility checklist

- Text contrast AA in every theme (checked for all token pairs); icons, lines and borders 3:1.
- Nothing communicated by colour alone; status = word + icon + colour.
- Body text ≥ 16 px on screens, ≥ 14 pt on A4 notices; tabular figures in all times.
- Focus: 2 px gap in the surface colour, then a 3 px `focus` ring; on navy use `on-brand-accent`.
- Every image posted online has alt text in both languages; every PDF notice also exists as a web page.
- Matte, non-reflective finishes on stop panels; lit or retro-reflective stop flags. ⚑ Test on site at night.
