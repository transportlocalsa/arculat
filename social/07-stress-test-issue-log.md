# Stress test and issue log

The system was run on 14 real topics across all six families. Each family ran twice: **v1**, the content through the family code unchanged, which showed the failures; and **v3**, the same content after the fixes were made system rules in code. Outputs are in `toolkit/stress/ (outputs in sheets/ and masters/stress/)` (`statement/`, `reel_carousel/`, `reel_v3/`, `carousel_v3/`, `data_personal/`, `data_v3/`), with the per-family logs in `reel/CHANGES.md`, `carousel/CHANGES.md` and `data/CHANGES.md`. All figures in the test content are illustrative (EXEMPLU · PÉLDA).

## The 14 stress topics

| # | Topic | Test content (RO) | Family · output | What it proved |
|---|---|---|---|---|
| 1 | Identity / community: Vásárhelyi Forgatag | *Forgatag: mergem acasă împreună, după ultimul concert.* | Statement photo feed · `S01-identity-forgatag` (placeholder) | The placeholder brief collided with the headline, so briefs now go in the top third. A real event photo is required. Late service ⚑ |
| 2 | Technology / data | *Datele ne arată unde se adună întârzierile. Orarul rămâne decizia ADI.* | Statement dark feed + square · `S02`, `S02b` | Square takes the short copy; the note is dropped when too tall; naming who decides works |
| 3 | Practical technology: live tracking | *Cum vedeți în timp real unde e autobuzul* | Carousel T (how-to) · reel tech mode · Statement active *Nou · Új* | v1: steps off the slide, wrong labels, SaaS look. v3: `howto` genre, paper, stop photo on the cover. The phone photo and the URL ⚑ are missing |
| 4 | Children / education: school start | *De la 15 septembrie, dimineața autobuzele sunt mai pline.* | Statement paper feed · `S04` | Type-only paper works; the date is ⚑ |
| 5 | Family: pram / small child | *Cu căruciorul, urcați pe ușa din mijloc.* · carousel *Cu copilul mic în autobuz* | Statement photo `S05` (placeholder) · Carousel F | v1: 0 signals, a 9-line brief, 0 usable photos. v3 fixed the system; the photos are missing. The boarding rule is ⚑ |
| 6 | City / transport: bunching | *De ce vin două autobuze deodată la ora 8?* | Reel discussion / city mode (hook, cover, chapter marker, source) | The fitter dropped *la ora 8* at 76 px, which led to the "≥ 92 px for 3 lines" rule. Two buses go in a band. The TCQSM page is ⚑ |
| 7 | Local public issue: parked cars at stops | before *Mașinile parcate în stație întârzie tot autobuzul.* → after *O stație liberă înseamnă o urcare sigură.* | Statement photo · `S07a`, `S07b` (`street`) | An accusation reads as a campaign, which led to the benefit rule |
| 8 | Country level: free student travel | *Elevii circulă gratuit. Ce trebuie să aibă la ei?* | Statement paper · `S08` | It fits with the lead. The legal basis and the document list are ⚑ |
| 9 | Europe / world: Mobility Week, EU comparison | *Săptămâna europeană a mobilității: o zi fără mașină.* · *Suntem la 4 puncte de media UE.* | Statement active story + feed `S09`, `S09b` · Data `d4-insight-europa` | Two adjacent green tiles led to the 1-in-9 rule. Target wording led to the comparison rule. The citation was too long, so it became a short citation plus the caption |
| 10 | Personal reflection: dispatcher night | *O noapte în dispecerat* · *3 lucruri … în 20 de ani la volan* | Personal `q1` authored note · `q2` 3 lessons | The HU compound needed a break point. The note + portrait archetype was missing. Using the 2023 driver as the author now raises `ConsentError` |
| 11 | Practical info: Easter timetable, lost property | *Programul de Paște* · *Ați uitat ceva în autobuz?* | Practical `p1` calendar · `p2` place | The Easter trap led to the calendar archetype. `p2` repeated `info-unde`, which led to the 10-post no-repeat rule |
| 12 | Data: electric buses, 5 categories, ranges | 34 of 120 electric buses · trips by pass type (5 rows) · time to the centre from 4 districts | Data `d1` hero (feed, square) · `d2` → ranked list / carousel · `d3` → ranked list | The `approx` field; the capacity table; 22-character labels; the ranked list |
| 13 | Share reel: thanks to drivers at Christmas | *Mulțumim șoferilor… de Crăciun* | Reel R1: cover, hook, mid, key thought, outro | v1: faces covered, slogan look. v3 passes the audit but still uses the masked 2023 photo and a placeholder mid frame, so it cannot be published |
| 14 | Explainer reel: who decides where the stop is | *Cine decide unde e stația? · Ki dönt a megálló helyéről?* | Reel R2: cover, hook, 2 mid frames, source, data, outro | v1: cards back to back, a source card with no document. v3: 2 separated cards, 3 of 6 timeline frames footage, cites Legea 92/2007 (the article is ⚑) |

## Consolidated issue table

Families: ST Statement · RE Reel · CA Carousel · DA Data · PR Practical · PE Personal. Severity: **H** = a wrong or unreadable post would ship · **M** = the system degrades or needs manual work · **L** = cosmetic. Source references: RC = `stress/reel_carousel/ISSUES.md`, DP = `stress/data_personal/ISSUES.md`, and the family NOTES issue logs.

| # | Family | Issue | Category | Sev | System change made (rule · where in code) | Status |
|---|---|---|---|---|---|---|
| 1 | ST RE CA PE | Copy-fit ignored faces and hands: headline on the driver's face, topic on his cap, headline on the pointing hand, quote on the vest (ST; RC 1; reel log 1–3; carousel log 1, 3; data log 5) | photo essential | H | Budget from the lowest keep-clear box + 40 px, then short copy, then split crop. The top stack moves off faces. `statement.statement()` photo branch (`keep_clear_rects`, split fallback), `reel.place_bottom` / `stack_on_face` / `split_bg`, `carousel.face_floor` | FIXED IN SYSTEM |
| 2 | RE CA DA | Failed fits still rendered. The fit was per block but the overflow per post. Components had no short-copy input. Slot heights were fixed (RC 2, 11; DP 1, 2) | copy too long | H | Strict builds (`FitError`, `RuleError`, `ContentError`); whole-post ladder; `_s` on every field; elastic slots down to 360. `reel.fit_head`, `carousel.fit_stack` / `Slide.ladder`, `data.fit_post` / `Rung` / `T()` | FIXED IN SYSTEM |
| 3 | ST RE CA DA | ⚑ flags printed in the artwork and the metadata. An in-flow flag reflowed the post when deleted. Data posts had no flag (ST; RC 9; DP 9) | fact safety | H | Non-printing overlay, stripped at export; the audit fails on a printed ⚑. `sm.verify_overlay` / `strip_verify`, `reel.Frame.verify`, `carousel.prepare`, `data.flag_text` / `production` | FIXED IN SYSTEM |
| 4 | ST | Bilingual 16:9 unreadable at phone size; ×1.6 left 13 elements below the phone minimum (`qa/readability_statement.md`) | too small | H | One language per 16:9 file, ×1.78, short copy first, 168 / 150 / 136 (⚑ derived from the old ladder, see 47). `statement.wide()`, `K['wide']` | FIXED IN SYSTEM |
| 5 | ST | Accusatory public-issue post read like a campaign (S07a) | campaign drift | H | Public-issue posts state the benefit, never accuse (`06` NO-CAMPAIGN 1). Checked in review, not in code | FIXED IN SYSTEM (rule) |
| 6 | ST RE CA | Placeholder briefs collided with headlines and topics, up to 9 lines, at 34 px (ST; RC 12; reel log 8; carousel log 9) | copy too long | M | Brief in the image-safe top third (`text_top = 0.16 × image height`), ≤ 3 lines per language, ≥ 36 px, full brief to the notes. `statement.py`, `reel.Frame.placeholder`, `carousel.brief_lines`, `data.slot` | FIXED IN SYSTEM (incl. `brand.placeholder` 36 px) |
| 7 | ST | Paper posts with short copy looked unfinished | template overuse | M | Optical centring: the block sits at 38 % of the free space (paper), 42 % (dark). `statement.py` paper / dark branches | FIXED IN SYSTEM |
| 8 | ST | Two green `active` tiles in a row dominated the grid (S09 + S09b) | colour dominance | M | ≤ 1 green tile per 9, never adjacent (`06` rule 2), checked with `qa.feed_sheet` | FIXED IN SYSTEM (rule, manual check) |
| 9 | RE CA DA | One base dominated: 8 / 11 reel frames deep, tech carousel 5 / 5 dark, family carousel 5 / 5 paper, 9 / 13 data posts deep (RC 14; DP 16) | colour dominance | M | ≤ 3 consecutive frames or slides on one base; ≤ 2 flat statements in a row. `reel.audit_reel` (`MAX_SAME_BASE`), `carousel.rhythm_audit`. Feed: `06` rule 1 | FIXED IN SYSTEM (feed: manual) |
| 10 | CA DA | HU green text was the loudest element on dark; green played three roles on one post (RC 14b; DP 23) | colour dominance | M | One green role besides HU. Cap HU-green body at 4 lines on dark (proposed) | OPEN — decision |
| 11 | CA DA | Green on green (HU over the livery); green bars on paper at 1.9:1; two signals on a slide, or 0 on a placeholder cover (carousel log 4, 7; data log 8; RC 10) | colour dominance | M | `cover_photo(solid=True)`; focus data navy on paper; signal count audited; `art_signal` declared explicitly | FIXED IN SYSTEM |
| 12 | RE | Slideshow look: 4 cards back to back, footage only on the cover and hook (RC 13) | repetition | M | ≤ 2 cards, never adjacent; explainer ≥ 50 % footage. `reel.audit_reel` | FIXED IN SYSTEM |
| 13 | RE | Same photo and same headline on the cover and the hook (RC 6) | repetition | M | `COVER-EQUALS-HOOK` audit | FIXED IN SYSTEM |
| 14 | RE | Outro identical across reels (RC 13) | repetition | L | Rotate outro variants by topic (paper / deep / photo still) | OPEN — decision |
| 15 | CA | Four identical top-anchored statements in carousel D (carousel log 13) | repetition | M | No layout repeated with the same anchor and mode; vary the anchor, column or art | FIXED IN SYSTEM (design rule) |
| 16 | PR | The same archetype, place and hours block appeared twice (`p2` vs `info-unde`) (DP 15) | repetition | M | Never the same layout and place twice in 10 posts (`06` rule 3). A variable hero for `practical_place` (proposed) | FIXED IN SYSTEM (rule, manual) · variable hero: OPEN — decision |
| 17 | DA | Template wall: every post opened with the same topic line and a 76 px headline at y≈160 (DP 16; data log 10) | template overuse | M | One hero form per post; ground rotation. Data headline below the chart in a series (proposed) | FIXED IN SYSTEM (hero variety) · headline position: OPEN — decision |
| 18 | CA | Chapter labels were hard-wired to the news explainer, and labels repeated the key line (RC 3) | template overuse | H | Genre sets; custom labels ≤ 22 characters; `label_repeats()`. `carousel.GENRES`, `plan_labels` | FIXED IN SYSTEM |
| 19 | CA | Steps ran off the slide; lists and tables were too tall (RC 4; carousel log 6, 8) | copy too long | H | Height budget in every layout; ≤ 3 steps per diagram, gaps ≥ 56; split; `stacked` table. `carousel.steps`, `SplitNeeded` | FIXED IN SYSTEM |
| 20 | DA | Capacity: bars held 3 rows and ranges 2; the story format did not help (DP 6) | template overuse | H | Bars 4, ranges 3, ranked list 5, calendar 3; above that, a ranked list or a carousel. `sm.CAPACITY`, `data.data_chart`, `ranked_list` | FIXED IN SYSTEM |
| 21 | DA | Floating range pills with gridlines read as a Gantt chart; a label left the margin (DP 18, 8) | dev-tool drift | M | > 3 ranges become a ranked list; labels are measured. `data.ranges`, `ranked_list` | FIXED IN SYSTEM |
| 22 | DA | Label-style titles and two KPI figures read as a dashboard (DP 17; data log 9) | SaaS drift | M | No legend, grid or cards; the `comparison` field; the headline is a sentence with a verb and a finding | FIXED IN SYSTEM · verb linter: OPEN — decision |
| 23 | CA | The tech how-to read as app onboarding: dark UI, coordinates, a screenshot slot (RC 15) | SaaS drift | M | How-to = paper + ≥ 1 real photo; no tech frame, route cover or coordinates. `GENRES['howto']`, `rhythm_audit` | FIXED IN SYSTEM · phone-in-hand photo: OPEN — needs photo |
| 24 | RE | Seasonal thank-you as a 104 px slogan on navy, then a lockup outro: read like a holiday ad (RC 16) | campaign drift | M | Key thought on paper, ≤ 1 per reel, no "!", no lockup + slogan, show the work. `reel.quote_card(bg=paper)` | FIXED IN SYSTEM · footage: OPEN — needs photo |
| 25 | DA | The EU comparison was worded as a target; the campaign-week name overflowed (DP 19) | campaign drift | L | One comparison + a named source; no targets, CTA or green; the week goes in the caption. `comparison='versus'` | FIXED IN SYSTEM |
| 26 | PR | The deadline on green read as a promotion (data log 11) | campaign drift | L | Deadline on deep with a practical tip | FIXED IN SYSTEM |
| 27 | RE CA DA | Widows: *volan*, *liniștit*, *zi.*, *UE.* (RC 17; DP 21; carousel log 14) | copy too long | L | Detect → rebalance → next step → short copy. `reel.is_widow`, `carousel.wrap_bal`, `data.widow` | FIXED IN SYSTEM |
| 28 | all | Long HU compounds could not break; lopsided RO / HU blocks; HU runs 5–15 % longer (RC 18; DP 3) | copy too long | M | `sm.wrap_hu` + `HYPHENATION`; line counts ±1; budgets measured on the HU string | FIXED IN SYSTEM (incl. breaking after an existing hyphen, printed once) |
| 29 | DA PR | The fitter chose more lines at a bigger size: M84 2 + 2 over S76 1 + 1, 194 px over (DP 4) | copy too long | M | Fewer lines beats a bigger size. `data.fit_pair_hu` | FIXED IN SYSTEM |
| 30 | RE | Subtitles ran into the rail (975 px) (reel log 5) | copy too long | M | 1 line per language, ≤ 828 px ≈ 30 characters; split the cue or rewrite. `reel.subtitle`, `CAPACITY['reel_line_chars']` | FIXED IN SYSTEM |
| 31 | RE | The city hook fell to 76 px and lost *la ora 8* (reel log 6) | copy too long | M | ≤ 3 lines only while the size is ≥ 92 px. `reel.fit_head` | FIXED IN SYSTEM |
| 32 | RE CA PE | Photography essential: the masked, off-season driver photo; no usable photo for the family carousel; the how-to needs a phone photo; 6 / 37 frames were placeholders (RC 5; DP 11) | real image required | H | Every brief declares its image need; no reel with a placeholder; seasonal content uses a real seasonal photo or type-only paper; commission list in `03` | OPEN — needs photo |
| 33 | PE | The 2023 driver photo was used as the author of *20 de ani la volan*: misattribution and a consent risk (DP 10) | real image required | H | Only a consented photo of that author. `data.PHOTO_RIGHTS`, `check_photo` → `ConsentError` | FIXED IN SYSTEM · author portraits: OPEN — needs photo |
| 34 | RE CA | Keep-clear boxes were coarse or wrong; the extra boxes (reflection, windscreen, pedestrian) exist only in the carousel (reel log 2; carousel log 2) | photo essential | M | Measured boxes in `brand.PHOTOS`; move `carousel.FACES_EXTRA` upstream | FIXED IN SYSTEM · `FACES_EXTRA`: OPEN — decision |
| 35 | RE | The cover band clamp sliced heads with a 280 px strip (RC 7) | photo essential | M | `MIN_BAND` 420; keep-clear boxes fully in or out, otherwise the bottom layout. `reel.cover`, `band_cuts` | FIXED IN SYSTEM |
| 36 | CA | The city and street photos show legible numbers of other lines (carousel log 5) | fact safety | M | Never use a photo whose legible line or route contradicts the post; a line-specific shot becomes a placeholder brief | FIXED IN SYSTEM (rule) |
| 37 | RE CA DA | Too small or low contrast: overlay labels at 30 px (⚑ `SPEC.md` now sets small labels at 30, see 47); reel data labels at 42 read as footnotes; `mist` metadata on light façades (reel log 8, 9; RC 20) | too small | M | Reel data labels 46, number ≤ 200 with 2-line labels; metadata white on photos; top scrim 78 % | FIXED IN SYSTEM |
| 38 | RE | A bottom-right signature would sit under the caption UI (reel log 11) | too small | M | Outro signature inside the safe area; cover emblem inside the 1:1 crop. `reel.outro`, `reel.cover` | FIXED IN SYSTEM |
| 39 | RE | The source card had no height budget and no document (RC 8) | fact safety | M | No card without `ref`; institution ≤ 2 lines; citation ≤ 2 lines per language; full reference in the caption. `reel.source_card` | FIXED IN SYSTEM · Legea 92/2007 article: OPEN — needs verification |
| 40 | DA | The source line was unmeasured (a 1492 px citation), and the caveat `assert` crashed the post (DP 5) | fact safety | H | Short citation ≤ 2 lines + the EXEMPLU line; full reference in the caption; labels measured. `data.source_lines`, `data_footer`, `label_pair` | FIXED IN SYSTEM |
| 41 | DA | `≈` and the arrow were hard-coded: an exact count printed as *≈ 34*; place vs place drawn as a change (DP 7) | fact safety | H | `approx` and `comparison` are required. `sm.DATA_FIELDS`, `data.need` | FIXED IN SYSTEM |
| 42 | PR | Easter trap: HU *Húsvéti menetrend* points to another Easter; Labour Day coincides; a wrong weekday was typed (DP 12, 13; data log 12) | fact safety | H | CALENDAR: DD.MM.YYYY dates, weekdays derived, the tradition first in both languages, coinciding holidays listed. `data.practical_calendar`, `pdate` | FIXED IN SYSTEM |
| 43 | PR PE | Missing archetypes: day → timetable; an author note with a title and a portrait (DP 13, 14) | template overuse | M | `practical_calendar`; `personal_note` with a title + a 230 px portrait | FIXED IN SYSTEM |
| 44 | CA | The fitter checks geometry, not meaning: a false "timetable change" heading would have shipped (RC 19) | fact safety | M | Headlines carry a claim type; service-change claims need `INFO` + a verified source (proposed). A second person checks meanwhile | OPEN — decision |
| 45 | DA | Only the hero archetype takes `fmt` (DP 22) | template overuse | M | Every archetype takes `fmt`; dropped layers are logged to the caption (proposed) | OPEN — decision |
| 46 | all | Facts in the test content are unverified (register below) | fact safety | H | A verify overlay for each fact; EXEMPLU for figures | OPEN — needs verification |
| 47 | all | Typeface change: three faces (Plus Jakarta Sans, Instrument Sans, Reddit Mono) replace the two old ones. Every fit, line count, character budget and readability report in `02`, `04`, `05` and `06` was measured with the old faces; the generators still write the retired `font-family` values; the canvas (`SPEC.md`) and the generators disagree on the green rule (120 vs 96 × 10), the smallest label (30 vs 36, see 37), the headline ladder (104 / 86 / 72 vs 104 / 92 / 84 / 76) and the big figure (180–210 vs 300–330) | too small · copy too long | H | Re-measure the ladder, the budgets and the readability with the new faces; change the generators' `font-family`; decide each disagreement (`02` carries the SPEC value and a ⚑) | OPEN — re-measure with the new faces |

Tooling fixes that are not design issues:
- The build copies linked images (RC 21).
- Missing glyphs (⚑, ☐, arrows) are drawn as paths (data log 13).
- Scrims are drawn before overlays (reel log 4).
- The „ is placed by measurement (data log 6).
- Text roles are declared on elements for the audit (DP 20).

Still open in tooling:
- `sm.verify_overlay` sits at y 24–100, where a long flag covers the topic label; the requested change is y ≤ 16 or height 64.
- `brand.meta` and the reel metadata lack tabular figures.
- The generators write the retired `font-family` values; the three faces in `02` must replace them.
- The green rule is 96 × 10 in the generators and 120 × 10 on the canvas (`SPEC.md`).
- The technical layer is 36 px in the generators and 30 px on the canvas; issue 37 logged 30 px overlay labels as too small, so the two findings contradict each other (`02`).

## Verification register (OPEN — needs verification)

| Fact | Used in | Who can confirm |
|---|---|---|
| Live-tracking URL; "near real time" wording | carousel T, reel tech outro, Statement active | Transport Local web / IT |
| Cashier hours *Luni–Vineri 7–16*, weekend closure, location; where to apply (Autogara Transport Local, end of line 23) | `info-program`, `info-unde`, `p2` | ticket office |
| Pass renewal deadline 30.09.2026; document list for the pensioners' free card | `info-termen`, `info-documente` | ticket office / Primăria |
| Lost property at the information desk | `p2` | Transport Local |
| Easter 2027 timetable for each day (the dates 02.05.2027 and 28.03.2027 are calendar facts) | `p1` | ADI |
| School start on 15 September; fuller morning buses | `S04` | dispatch; school calendar |
| Free travel for pupils, the required documents, the page on transportlocal.ro | `S08` | legal basis; web |
| Mobility Week 16–22.09.2026 and a car-free day in Târgu Mureș | `S09` | Primăria |
| Service after the last Forgatag concert | `S01` | ADI / dispatch |
| Prams board at the middle door | `S05`, carousel F | Transport Local rules |
| Legea nr. 92/2007: the article on stops | reel R2 source card | legal |
| TCQSM 3rd ed. (TCRP Report 165, 2013): chapter and page on bunching | reel city mode | editor |
| Every figure: 34 / 120 electric buses and night charging; pass-type shares; travel-time ranges; the EU comparison (Eurostat 2024; TL count 09.2025); ≈ 60 000 trips per weekday; 9 in 10 low-floor; 8 000 → 14 000 pensioner cards | data posts | Transport Local data; ADI |
| First bus at 4:30; the depot at 4:30 | `q1`, `pers-culise` | dispatch |
| Stop-panel rollout date | `info-ce-se-schimba` | Primăria |
| Every name, quote and portrait | personal posts, reels | the person, with written consent |
| Hungarian stop names (approved list not received) | all | Primăria / ADI |
