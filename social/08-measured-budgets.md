# Measured character budgets

Measured on 24.09.2026 in Chromium 141 (Playwright) with the three brand faces as Google Fonts serves them — Plus Jakarta Sans 2.071, Instrument Sans 1.000 (width axis 75–100) and Reddit Mono 1.014 — loaded as variable fonts, at the sizes of `SPEC.md` and the widths of the finished `.dc.html` boards (936 px text column on a 1080 board, 1664 px on 16:9, 864 px in the reel hook column, 828 px subtitle plate, 422 px table cell, 323 / 218 px route cells). The copy is real: 3 256 Romanian and 3 018 Hungarian strings built from the text on the 55 boards plus ninety further sentences, labels and stop names per language, with full diacritics, cut at every word boundary so that every length from 3 to 230 characters is covered. Each string was laid out by the browser's own wrapping. **A budget is the largest character count at which every string of that length or shorter still fits in the allowed lines, with 4 % of the width kept free** (37 px on 936) for font-version and rendering differences. "Typical" is what a sentence of average letters gets (the width divided by the mean advance per character); a writer may exceed the budget up to the typical value and let the build decide, never beyond. The two languages are measured separately and **the budget is the worse of the two**; the headline rows were also checked at the canvas weights 800 / 700 (the boards are drawn heavier than the 700 / 600 of `02`) and the budget holds at both. The harness reproduces the finished boards line for line (`Adat`, `Main`, `ReelHook`, `ReelFelirat`, `KaruszelLepes`, `Tereles`, `AdatSavok`, `Dokumentumok`, `Szelesvasznu`). Scripts and results are in `scratchpad/budgets/`: `measure_budgets.py`, `measure_budgets_extra.py`, the corpus `budget_corpus.py`, `budget_results.json`, `budget_results_extra.json` and the `validate_*.png` renders of the checked boards.

Counts are characters including spaces and punctuation; a diacritic letter is one character.

## Voice — Plus Jakarta Sans 700 RO / 600 HU

Per language. "Word" is the longest single word that still fits on one line; a longer Hungarian compound must be on the `sm.HYPHENATION` list or the copy is rewritten. Romanian words in the corpus never exceed 13 letters and always fit, except in the XL and the narrowest cells.

| Step (size/line height) | Where, width | Lines | RO | HU | **Budget** | Typical per line | Word RO / HU |
|---|---|---|---|---|---|---|---|
| 104/112 (short copy) | 1080 board, 936 px | 1 | 14 | 15 | **14** | 18 | 15 / 16 (*Menetrendváltozás*, 17, does not fit) |
| | | 2 | 23 | 22 | **22** | | |
| | | 3 | 36 | 36 | **36** | | |
| | | 4 (story) | 49 | 47 | **47** | | |
| 86/94 | 1080 board, 936 px | 1 | 17 | 18 | **17** | 22 | 15 / 20 (*diszpécserszolgálaton*, 21, does not fit) |
| | | 2 | 33 | 27 | **27** | | |
| | | 3 | 44 | 42 | **42** | | |
| | | 4 (story) | 65 | 63 | **56** (at 800/700) | | |
| 72/80 (long copy) | 1080 board, 936 px | 1 | 23 | 22 | **22** | 26 | every corpus word fits (HU up to 21) |
| | | 2 | 41 | 37 | **37** | | |
| | | 3 | 60 | 52 | **52** | | |
| | | 4 (story) | 84 | 78 | **72** (at 800/700) | | |
| 104/112 | reel hook column, 864 px | 1 | 13 | 13 | **13** | 17 | 14 / 14 |
| | | 2 | 23 | 20 | **20** | | |
| | | 3 | 31 | 32 | **31** | | |
| 86/94 | reel hook column, 864 px | 1 | 17 | 16 | **16** | 20 | 15 / 18 |
| | | 2 | 30 | 27 | **27** | | |
| | | 3 | 36 | 38 | **36** | | |
| 72/80 | reel hook column, 864 px | 1 | 21 | 20 | **20** | 24 | 15 / 21 |
| | | 2 | 37 | 37 | **37** | | |
| | | 3 | 60 | 50 | **50** | | |
| 185/199 (104 × 1.78) | 16:9 board, 1664 px, one language | 1 | 14 | 15 | **14** | 18 | 15 / 16 |
| | | 2 | 23 | 22 | **22** | | |
| | | 3 | 36 | 36 | **36** | | |
| 153/167 (86 × 1.78) | 16:9 board, 1664 px | 1 | 17 | 19 | **17** | 22 | 15 / 20 |
| | | 2 | 34 | 27 | **27** | | |
| | | 3 | 51 | 42 | **42** | | |
| 128/142 (72 × 1.78) | 16:9 board, 1664 px | 1 | 23 | 23 | **22** (at 800/700) | 26 | 15 / 21 |
| | | 2 | 41 | 37 | **37** | | |
| | | 3 | 60 | 52 | **52** | | |

The 16:9 board is the 1080 board scaled by 1.78 in every dimension, so its budgets are the 1080 budgets step for step; the `02` rule "≤ 6 words" on 16:9 is, in characters, 3 lines of the row above. The `Szelesvasznu` board (153 px, *Pe drum în fiecare zi, pentru oraș.*, 35 characters) runs on 2 lines, as the table predicts.

Steps that are not in `SPEC.md` but are drawn or coded (measured for reference, the ladder flag in `02` stands):

| Step | Where, width | 1 line | 2 lines | 3 lines | Typical per line |
|---|---|---|---|---|---|
| XL 120/128 (reel hook) | 864 px | RO 12 · HU 12 → **12** | 19 · 15 → **15** | 28 · 29 → **28** | 14 — *dumneavoastră* (13) and *kedvezményes* (12) do not fit on a line |
| 92/100 (`Main`, `ReelHook`) | 936 px | 17 · 17 → **17** | 30 · 27 → **27** | 39 · 38 → **38** | 21 |
| 92/100 | reel hook, 864 px | 14 · 16 → **14** | 24 · 25 → **24** | 36 · 38 → **36** | 19 |
| 84/92 | 936 px | 18 · 19 → **18** | 34 · 31 → **31** | 53 · 46 → **46** | 22 |
| 76/84 (data insight in `05`) | 936 px | 21 · 21 → **21** | 37 · 37 → **37** | 60 · 52 → **52** | 25 |

## Information — Instrument Sans 500 RO / 600 HU

| Field (size/line height) | Where, width | Lines | RO | HU | **Budget** | Typical per line |
|---|---|---|---|---|---|---|
| Body, explanation, reel data-card label 46/58 | 1080 board, 936 px | 1 | 39 | 37 | **37** | 43 |
| | | 2 | 76 | 69 | **69** | |
| | | 3 | 115 | 103 | **103** | |
| | | 4 (authored note) | 153 | 140 | **140** | |
| Body 82/103 (46 × 1.78) | 16:9 board, 1664 px | 1 | 39 | 37 | **37** | 43 |
| | | 2 | 76 | 69 | **69** | |
| List item 42/54 beside a 56 px icon | 856 px (`Dokumentumok`) | 1 | 39 | 37 | **37** | 43 |
| | | 2 | 76 | 69 | **69** | |
| List / table text 42/54, full column | 936 px | 1 | 40 | 43 | **40** | 48 |
| | | 2 | 80 | 81 | **80** | |
| Table label cell 42/54 | 422 px (`KaruszelTabla`: column 456 − padding 24 − row bar 10) | 1 per language | 17 | 17 | **17** | 21 |
| Half column 42/54 | 456 px | 1 | 18 | 19 | **18** | 23 |
| Data label 42, Instrument Sans 600, stacked (RO line, HU line) | beside a 4-character value, 816 px | 1 per language | 34 | 36 | **34** | 41 |
| Data label, stacked | ranked list (index column + 3-digit value), 752 px | 1 per language | 32 | 33 | **32** | 38 |
| Data label, stacked | full column, 936 px (label above a bar, no value beside it) | 1 per language | 40 | 43 | **40** | 47 |
| Data label inline `RO · HU` on one line | beside a value, 816 px | 1 | RO + HU together ≤ **32** | | | 38 together |
| | ranked list, 752 px | 1 | RO + HU together ≤ **30** | | | 34 together |
| | full column, 936 px | 1 | RO + HU together ≤ **37** | | | 44 together |
| Attribution line 38/50 | 936 px | 1 | 45 | 45 | **45** | 52 |
| | | 2 | 90 | 89 | **89** | |
| Reel subtitle 60/76, Instrument Sans 600 | 828 px plate | 1 | 24 | 26 | **24** | 29 |
| Reel subtitle as the boards draw it: 46/58 in the 860 px plate (`ReelFelirat`) | 860 px | 1 | 34 | 34 | **34** | 39 |
| Reel outro editorial line 56/70, 600 | 936 px | 1 | 31 | 30 | **30** | 35 |

**The narrow cut** (`font-stretch: 75%`, Instrument Sans 500, 42/50) buys about 40 % more characters than the regular cut in the same cell. Destination and stop-name cells:

| Cell | Width | Narrow cut RO / HU → **budget** | Regular cut → budget | Longest word narrow RO / HU |
|---|---|---|---|---|
| Route diagram, wide cell (1.45 fr in `Tereles`) | 323 px | 17 / 19 → **17** | 13 / 13 → 13 | 15 / 20 |
| Route diagram, 1 fr cell | 218 px | 12 / 12 → **12** | 8 / 8 → 8 | 12 / 11 |
| Table label cell | 422 px | 24 / 26 → **24** | 17 / 18 → 17 | all fit |
| Half column | 456 px | 27 / 27 → **27** | 18 / 19 → 18 | all fit |
| Full column | 936 px | 57 / 58 → **57** | 40 / 43 → 40 | all fit |

Stop names checked in the narrow cut: *Piața Trandafirilor* (19) fits the wide cell at 258 px because its letters are narrow, but is over the 17-character guarantee; *Combinatul Azomureș* (19) fits only without the safety margin (319 of 323 px); *Voiajor autóbusz-állomás* (24) and *Azomureș vegyikombinát* (22) do not fit the wide cell; nothing over 12 characters fits a 1 fr cell.

## Technical — Reddit Mono

A monospace, so the count is exact: the advance is 0.5625 em, which Chromium lays out at whole pixels — 17 px at 30 px, 20 at 36, 23 at 40, 24 at 42, 26 at 46, 30 at 53. Tracking adds 0.08 em per character (2.4 px at 30). The budgets keep the 4 % margin.

| Field | Where, width | Tracking | **Budget** (characters on one line) |
|---|---|---|---|
| Top label 30, caps | 936 px | 0.08 | **46** |
| Metadata 30, caps | 820 px (W − 2 × margin − emblem − 40, `02`) | 0 | **46** |
| Metadata 30, caps | 820 px | 0.08 | **40** |
| Source line 30 | 936 px | 0 | **52** |
| Source line 30 beside the emblem | 836 px (`Adat`, `AdatSavok`) | 0 | **47** |
| Top label / metadata / source at 36 (the 30-vs-36 flag in `02`) | 936 / 820 / 936 px | 0.08 / 0 / 0 | **39 / 39 / 44** |
| Carousel chapter label 40, caps, RO 700 / HU 600, one line per language | 788 px (from x 220, `05`) | 0.08 | **28** per language |
| Carousel label as `KaruszelLepes` draws it: 30 caps, `RO · HU` on one line | 936 px | 0.08 | **46** in total, so RO + HU ≤ **43** |
| Top label 53, caps (16:9) | 1664 px | 0.08 | **46** |
| Metadata 53 (16:9) | 1486 px (beside the 135 px emblem) | 0 | **47** |

## The chapters' own examples, re-checked

| String | Characters | Where the chapter puts it | Result |
|---|---|---|---|
| *Numărul liniei, sus, pe afișaj.* | 31 | subtitle 60 px in 828 px | 788 px: fits |
| *A járat száma fent, a kijelzőn.* | 31 | subtitle 60 px | 805 px: fits without the safety margin only |
| *De Crăciun, autobuzul circulă.* | 30 | subtitle 60 px | 835 px: **does not fit** |
| *Karácsonykor is jár a busz.* | 27 | subtitle 60 px | 734 px: fits |
| *Orașul se mișcă cu autobuzul.* (`Adat`) | 29 | data insight, 1 line at 72 px | 1034 px: 2 lines |
| *Mai multe autobuze în trafic.* (`AdatValtozas`) | 29 | data insight, 1 line at 72 px | 992 px: 2 lines |
| *A havi bérlet viszi az utak felét.* (`AdatSavok`) | 34 | data insight, 1 line at 72 px | 1043 px: 2 lines |
| *Busszal mozdul a város.* | 23 | data insight at 72 px | 812 px: fits on 1 line |
| `EXEMPLU · PÉLDA — date ilustrative / illusztratív adatok` | 56 | source line 30 px in 936 px | 1011 px: **2 lines on every 1080 board** (952 px beside the emblem, 1019 px with the 0.04 tracking of `Tereles`) |
| *Ce înseamnă pentru dumneavoastră?* | 33 | chapter label 40 px caps from x 220 (788 px) | 865 px: **does not fit**; at 30 px on one line from x 72 (as `KaruszelLepes` draws labels) it is 640 px and fits |
| *Călătorii gratuite · Ingyenes utazás* | 18 + 15 | inline label beside a value, 816 px | 667 px: fits |
| *Autobuze în circulație · Forgalomban lévő buszok* | 22 + 25 | inline label beside a value | 952 px: **must stack** |

## Where the layout, not the copy, is the problem

1. **Reel subtitle.** At the 60 px of `02` and `04`, the 828 px plate holds 24 characters — four or five spoken words — and one of the chapter's own example cues overflows. The finished `ReelFelirat` and `ReelFeliratKet` boards are drawn at 46/58 in an 860 px plate, where 34 characters fit, but 46 px is under the subtitle house rule (60, phone minimum 58) in `02`. ⚑ decision: keep 60 px and write 24-character cues, or lower the subtitle rule to what the boards draw.
2. **Data insight on one line.** At 72 px one line holds 22 characters (21 at the generators' 76 px). Of the six finished data boards, only `AdatNegyzet` (19 / 22 characters) keeps both insight lines on one line; the Romanian insight of the other five runs on two lines (29–44 characters), and so does the Hungarian of `AdatSavok` and `AdatRangsor`. The rule "1 line per language" is a 22-character rule; two lines hold 37. ⚑ decision: keep 1 + 1 as the preference of the ladder and accept 2 + 2 at ≤ 37 as the normal case.
3. **The fixed source line.** `EXEMPLU · PÉLDA — date ilustrative / illusztratív adatok` is 56 characters and never fits one line at 30 px on a 1080 board (52 in the full column, 47 beside the emblem). The boards already wrap it or break it after the em dash. ⚑ decision: make the two-line form (break after `—`) the rule, or shorten the fixed string.
4. **Carousel chapter label.** The `05` grammar (40 px caps from x 220) holds 28 characters per line; the explainer genre's own label *Ce înseamnă pentru dumneavoastră?* is 33. The `KaruszelLepes` board sets the label at 30 px on one line from x 72 instead, where `RO · HU` pairs up to 43 characters fit. ⚑ decision: move the label to x 72 or give that label a short form.
5. **104 px and XL 120.** At 104 px a line holds 14 characters and a Hungarian word of 17 letters (*menetrendváltozás*) does not fit on a line at all; at XL 120 in the hook column, *dumneavoastră* does not fit. The short-copy step is for two- or three-word headlines only.
6. **Route diagram cells.** A 1 fr cell (218 px) holds 12 characters even in the narrow cut; the wide cell holds 17. Stop names over 17 characters (*Piața Trandafirilor*, *Combinatul Azomureș*, every *autóbusz-állomás*) need the wide cell, a second line, or a shorter approved name ⚑ (the approved stop list in `02`).
7. **Inline label pairs.** Beside a value, `RO · HU` on one line works only when the two labels together are ≤ 32 characters; the generators' 22-per-language budget was never an inline budget. Stacked, a label may run to 34 characters.

## Not measured (no finished layout gives the column)

⚑ The carousel `statement` layout with `body_col='right'` (its column width is not on any board), the lead 52 on band slides, the pull-quote 60, the reel chapter-card question and the quote card, and the source-card institution line at 64. Their budgets stay open until a board is drawn; the per-character advances above (Plus Jakarta Sans ≈ 0.47 em, Instrument Sans ≈ 0.45 em at 500 / 0.47 em at 600, 0.33 em in the narrow cut, Reddit Mono 0.5625 em) give an estimate only.
