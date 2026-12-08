# Social media system

This book covers the social-media system of SC Transport Local SA, the municipal bus operator of Târgu Mureș / Marosvásárhely. Every post is bilingual: Romanian first, Hungarian second. Six families of templates are generated as editable SVG by the Python generators in the `toolkit/` folder of the production package. The family generators audit sizes, zones and signals before they write a file, and `qa/qa.py` checks readability on a phone. The 55 finished layouts on the working canvas (`dcanvas/`, drawn to `SPEC.md` and `SPEC-FADE.md`) are the current reference for what a post looks like. Where the canvas and the generators disagree, this book carries the canvas value and marks the generator value ⚑.
The system was stress-tested on 14 real topics (see `07-stress-test-issue-log.md`). This book lists **only the rules that survived that test**. Rules taken over from the earlier plan (`ds/project/strategy/10-social-media.md`) are marked *(carried over)*.

Markers used throughout: **⚑** = must be verified before publishing · **OPEN** = the system does not solve this yet.

## Families

| Family | Generator | Modes / layouts | Use it for | Signal |
|---|---|---|---|---|
| **Statement master** | `statement.py` → `statement(mode, fmt, c)` | 4 modes: `photo`, `dark`, `active`, `paper` × 4 formats | observations, corrections, announcements, public-issue posts | green rule (photo, dark), topic dot (paper), emblem arc (active) |
| **Reel / video master** | `reel/reel.py` → `build_reel(rid, seq, genre, strict=True)` | 13 components, 4 art-direction modes, genres `share` / `explainer` | short vertical video, covers | one per frame (see `04-video.md`) |
| **Explainer carousel** | `carousel/carousel.py` → `build_carousel(cid, slides, genre)` | 11 layouts; genres `explainer`, `howto`, `story` | how-to, "how it works", day-in-the-life stories | one per slide |
| **Data master** | `data/data.py` → `fit_post()`, `data_chart()` | hero number, ratio, bars, range, contrast, conclusion, ranked list | one number or one comparison, with a source | rule (deep) / dot (paper) / focus bar |
| **Practical information** | `data/data.py` | list of 3, deadline, place, documents, hours, before → after, calendar | service facts people screenshot | rule (deep) / dot (paper) |
| **Personal / author** | `data/data.py` | generic portrait observation, observation + byline, 3 lessons, behind the scenes, authored note | a named colleague's voice (only with consent) | green opening quote mark „ or rule |

The four Statement modes:
- `photo`: a real photo, full-bleed, under a deep scrim, with the headline at the bottom. The fit is face-aware; when the copy cannot clear the faces, the post falls back to a split crop.
- `dark`: `deep` ground and a green rule. An optional source note is dropped automatically when it does not fit.
- `active`: `green` ground, with the navy emblem arc as the signal and a kicker label (e.g. `Nou · Új`). Use at most 1 in every 9 grid tiles.
- `paper`: `paper` ground with the topic dot, topic label, headline and a lead. The lead is dropped on the square format. The block is optically centred.

## Formats

| Format | Canvas | Use | Rules |
|---|---|---|---|
| Feed 4:5 | 1080 × 1350 | default for every feed post and every carousel slide | margins 72 px |
| Square 1:1 | 1080 × 1080 | Statement, data hero | the ladder moves the lead or explanation to the caption |
| Vertical 9:16 | 1080 × 1920 | Reels (including the captioned frames, `04`), Stories | Reels: `sm.REEL_ZONES`. Static stories: 250 px top and 340 px bottom kept clear |
| Wide 16:9 | 1920 × 1080 | LinkedIn, YouTube thumbnail, link shares | **one language per file** (`…-wide.svg` RO, `…-wide-hu.svg` HU), type ×1.78, short copy first, headline 168 → 150 → 136 px ⚑ (steps derived from the old ladder; re-derive from the `SPEC.md` ladder × 1.78, `02`), ≤ 3 lines, ≤ 6 words ⚑ (measured with the old face), metadata ends `· RO` / `· HU` |
| Facebook page cover | ⚑ size not in `SPEC.md`; take it from the canvas layout | the page header | canvas layout only (`dcanvas/`); ⚑ bilingual or one file per language is not established |
| YouTube channel art | ⚑ size not in `SPEC.md`; take it from the canvas layout | the channel header | canvas layout only; ⚑ the area shown on every device is not in `SPEC.md` |

Only the Statement master exists in 16:9; the YouTube thumbnail is that Statement, one file per language. 16:9 video and the 1200 × 630 link preview from the old plan are **not built** (OPEN). The Facebook page cover and the YouTube channel art exist only as canvas layouts, not as generators (OPEN — decision).

## Content types → family

The 14 content types of the old plan are merged with the new types proven in the stress test (15–20). The old five templates (Status, Explainer, Photo, Campaign, Statement) are replaced by the families above. The only exception is **Status**, which was not rebuilt.

| # | Content type | Family · mode | Type code | Status |
|---|---|---|---|---|
| 1 | Disruption now | **Status** template from the old plan, unchanged (card *Social status*); status colours allowed | INFO | not stress-tested; OPEN — rebuild as a family |
| 2 | Update / service restored | no new image: edit the original post and comment *Actualizare {ora}* / *Frissítés {óra}*; never delete the original *(carried over)* | — | carried over |
| 3 | Planned works, diversion | Practical · before → after (deep); Statement `paper` story as a reminder the day before | INFO | map / line diagram not built (OPEN) |
| 4 | Timetable or route change | Practical + attribution line *Decizie ADI Transport Târgu Mureș · Az ADI Transport Târgu Mureș döntése* | INFO | needs a verified ADI source ⚑; the claim check is not in code (OPEN) |
| 5 | Holiday and event schedule | Practical · CALENDAR (`practical_calendar`) | INFO | tested (Easter 2027) |
| 6 | Tickets and passes | Practical (list of 3, deadline, place, documents, hours) on paper or deep; **never on green** | INFO | tested; every fact ⚑ |
| 7 | How-to | Carousel · `howto` genre (paper, ≥ 1 real photo) | EXPL | tested; the real photos are missing |
| 8 | Travel rules and courtesy | Statement `paper` or `photo`: state the benefit, never accuse | OBS / INFO | tested (parked cars at stops) |
| 9 | People | Personal / author (consented photo of that person) or Reel · personal mode | FOTO / VIDEO | rule tested; no consented portrait yet |
| 10 | Fleet and investment | Data · hero number or Statement `photo`; name the funding source exactly | DATA | tested with EXEMPLU data |
| 11 | Recruitment | Statement `photo` (real, consented) | INFO | not stress-tested |
| 12 | Series (was "Series and campaigns") | Statement (any mode) or Carousel · `story`. The series name goes in the caption. The opening post may be `active` | OBS | the green Campaign template is retired (OPEN — decision to confirm) |
| 13 | Correction | Statement `dark`: *Precizare: {fapt}* / *Pontosítás: {tény}*, with the source in the note line | INFO | dark mode tested; correction wording not tested |
| 14 | Replies to comments and messages | no image; reply in the commenter's language with polite address *(carried over)* | — | carried over |
| 15 | Observation | Statement `photo` / `paper` | OBS | tested |
| 16 | Explainer ("who decides", "how it works") | Statement `dark`, Carousel · `explainer`, Reel · explainer | EXPL | tested |
| 17 | Data insight, country or Europe comparison | Data master (`comparison='versus'`), never on green | DATA | tested |
| 18 | Personal reflection, behind the scenes | Personal · authored note / behind the scenes | OBS / FOTO | tested; the photos are missing |
| 19 | Thank-you / share reel | Reel · `share`, identity or personal mode | VIDEO | tested; seasonal footage missing |
| 20 | Event / community (Forgatag, Mobility Week) | Statement `photo` (real event photo) or `active` (the one green tile in 9) | OBS / INFO | tested; the event photo is missing |
| 21 | Facebook page cover | Statement `photo` with the fade (`03`) or `dark`, in the page-cover format | — | exists as a canvas layout (`dcanvas/`); no generator (OPEN — decision); ⚑ size and the areas Facebook covers with its own UI are not in `SPEC.md` |
| 22 | YouTube thumbnail | Statement 16:9, **one file per language** (`…-wide.svg` RO, `…-wide-hu.svg` HU) | EXPL / INFO | canvas layout; the generator builds it (`statement.wide()`) |
| 23 | YouTube channel art | canvas layout | — | exists as a canvas layout; no generator (OPEN — decision); ⚑ size, the area shown on every device and the language handling are not in `SPEC.md` |
| 24 | Captioned reel frames (subtitles burnt in for sound-off viewing) | Reel · mid frame with subtitle A / B / C (`04`) | VIDEO | canvas layouts; the reel generator builds them (`subtitle`) |

Rows 21–24 are formats rather than content types. They exist as finished canvas layouts and are listed here so that a post's format is picked from one table.

## Platform application

⚑ The old plan confirms only the **Facebook page** as a channel. Add another channel only when someone can run it every day. Apply the system per platform as follows:

| Platform | Formats | Editorial use | Caption and links |
|---|---|---|---|
| Facebook | 4:5 feed, multi-image carousels, Stories, Reels, page cover (canvas layout) | service first (types 1–5 are never held back), then explainers, practical posts, people | RO block, then HU block, each opened by **RO** / **HU**. Link to the timetable site. Alt text in both languages |
| Instagram feed | 4:5 posts shown in the 3:4 profile grid (≈ 34 px of each side cropped, inside the 72 px margin) | the grid is the brand surface: apply the feed rhythm rules in `06` strictly | captions carry no clickable links: put the URL in the profile or a Story link |
| Reels / Stories | 1080 × 1920 | Reels: explain and share, always subtitled for sound-off viewing (the captioned reel frames on the canvas are these subtitled mid frames). Stories: service reminders, static Statement `story` | Reels: the full source reference goes in the caption field (`<reel>-caption.txt`) |
| LinkedIn | 16:9 Statement, 4:5 | institutional: fleet and investment, recruitment, who decides what | 16:9 = separate RO and HU files. Post both images, or one post per language (OPEN — decision) |
| YouTube | 16:9 thumbnail (Statement, one file per language), channel art (canvas layout) | longer explainers only | horizontal video templates not built; the subtitle size is derived (60 × 1.78 = 107 px), not tested (OPEN) |

## Production files

- **Two versions per design.** The preview embeds its images (`preview=True`) and is rendered to PNG by `sm.render_svgs`. The production file links them (`preview=False`, `href="images/<file>"`), and the build copies every linked image into `svg/images/`.
- **Editable text.** Every word is `<text>` / `<tspan>`: never outlines, never raster.
- **Layer ids.** `background`, `image-slot` (with `clip-image-slot`), `scrim`, `signal` / `signal-arc`, `topic`, `label`, `headline-ro`, `headline-hu`, `lead-ro/-hu`, `key-number`, `datalabel-*`, `source-*`, `subtitle-plate`, `subtitle-ro/-hu`, `lt-*`, `metadata`, `signature` / `lockup`. The QA roles are read from these ids, so do not rename them.
- **Fonts referenced, not embedded.** `font-family="Plus Jakarta Sans"` (voice), `"Instrument Sans"` (information) and `"Reddit Mono"` (technical layer), with no `@font-face` and no font files in the package. All three are free (SIL OFL) and come from Google Fonts; the machine that exports installs them from there. ⚑ The generators still write the retired `font-family` values (OPEN — code fix).
- **The verify layer never prints.** `sm.verify_overlay` adds `<g id="verify-flag" data-print="no">` to previews only, and `sm.strip_verify` removes it at export. The audits fail on a printed ⚑ or on a verify layer left in a production file.
- **Caption files.** `<name>.caption.txt` (data, practical, personal) and `<reel>-caption.txt` hold the full source reference, any layers moved off the image and the production notes.
- **Strict builds.** `FitError`, `RuleError`, `ContentError` and `ConsentError` stop the build. Nothing ships silently.
- **QA.** Run `qa/qa.py` for the phone mock-up, the readability report, the feed/grid sheet and the reel-safe sheet (see `qa/README.md`).

## How to make tomorrow's post

1. **Pick the content type** in the table above. It gives the family, mode and type code. A service post goes out at once and is never held back for the plan.
2. **Check the feed.** Run `qa.feed_sheet` on the last 9 tiles and the planned post. Check the green count, the grounds, and the layout and place of the last 10 posts (`06`).
3. **Write RO and HU together.** Write the Hungarian for Hungarian readers, not word for word. Use polite address, full diacritics, sentence case and 24-hour times. Write a short version (`ro_s` / `hu_s`, `<field>_s`) of every text field. Check the budgets against the **HU** string (`02`; ⚑ the budgets are being re-measured with the new faces).
4. **Declare the image need.** Mark the post *real photo required* or *type-only acceptable*. Use one of the six photos only within its limits (`03`). If the photo does not exist, write a placeholder brief and **stop**: a placeholder never ships.
5. **Mark the facts.** Put every unverified fact in the `verify` field. Give every unverified figure the EXEMPLU line. Give every source a short citation plus the full reference for the caption.
6. **Build strictly.** Run the family generator. On a `FitError`, follow the ladder in `02`. Never lower a size and never edit the SVG by hand.
7. **Run QA.** The readability report must show **0 failures**. Look at the phone mock-up at arm's length. For 9:16, run the reel-safe sheet.
8. **Clear every ⚑** with its owner (dispatch, ADI, Primăria, ticket office). Remove the `verify` entry only when the fact is confirmed.
9. **Export.** The production SVG must have the verify layer stripped (`grep ⚑` returns nothing). Render the PNG at canvas size. For 16:9, export both the RO file and the HU file.
10. **Write the caption.** RO block, then HU block, each labelled RO / HU. Add the full source, the link, alt text in both languages, and stop names from the approved list ⚑.
11. **Second check.** For non-urgent posts, a second person checks the facts and language parity. Urgent service posts are checked right after publishing *(carried over)*. ⚑ The approver and the evening and weekend cover are not named yet.
