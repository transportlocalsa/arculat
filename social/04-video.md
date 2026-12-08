# Reels and video

Canvas 1080 × 1920 (9:16). Generator: `reel/reel.py`. `build_reel(rid, seq, genre, strict=True)` raises on any audit failure, so a failing frame is never written. The generator also writes `<reel>-caption.txt` (the full source references) and copies linked images to `svg/images/`.

## Safe zones

| Zone | px on 1080 × 1920 | Meta guidance | Rule |
|---|---|---|---|
| Top | y 0–270 | ≈ 14 % | platform header (account, audio, close): no text |
| Bottom | y 1248–1920 (672 px) | ≈ 35 % | caption, username, CTA, audio: no critical text |
| Sides | x 0–65 and 1015–1080 | ≈ 6 % | the editorial margin is 72 |
| Right rail | x 960–1080, y 700–1248 | — | like / comment / share: no text. The text column ends at **x 936** in this band |
| Subtitle band | baselines y 1000–1236 | — | subtitles only |

- The zones follow Meta's published guidance for Reels (≈ 14 % top, ≈ 35 % bottom, ≈ 6 % sides) plus the interaction rail. They are stored in `sm.REEL_ZONES` and `sm.REEL_SUB_BAND`. ⚑ Re-check them whenever Meta changes its UI.
- The text column is x 72–1008 above y 700, and x 72–936 inside the rail band.
- The top stack (topic · metadata · chapter) has its first baseline at **330** (cap top ≈ 304). The last headline baseline is **1210** (descenders end ≈ 1227).
- **Footage and plates may run into the zones; text may not.** Check with `qa.reel_safe_sheet` (clean frame | overlay).

## The 13 components

| # | Component | Function | Rules |
|---|---|---|---|
| 1 | Hook (first frame) | `hook(c)` | Layouts: `bottom` (full-bleed + scrim, face-aware), `top` (headline + photo band), `center` (type only, slightly above the optical centre). Content: one topic label **or** one green rule, and one bilingual headline. Size from XL 120 down the headline ladder (`02` ⚑ the ladder is being reconciled with `SPEC.md`, which has no XL step), the same for both languages, ≤ 2 lines per language (the 864 px column holds 15 characters per language on 2 lines at 120, 20 at 104, 24 at 92, 27 at 86, 37 at 72; `08`); ≤ 3 lines in total only while the size is ≥ 92 (⚑ a step of the old ladder). **No metadata, no emblem.** It must read as a still with the sound off |
| 2 | Subtitles | `subtitle(fr, c, style)` | Styles A / B / C, below |
| 3 | Lower third | `lower_third(fr, c)` | A full introduction for 3 s: green rule 120 × 10 (`SPEC.md` ⚑ the generator draws 96 × 10), name Instrument Sans 700 64, role RO / HU Instrument Sans 600 42 (a name and a role are information, not voice), place in the technical layer: Reddit Mono 30 caps (⚑ 30 vs 36, `02`). Set on a scrim. It takes the subtitle slot for its 3 s, and the subtitles resume after |
| 4 | Speaker ID | `speaker_id(fr, c)` | Name Instrument Sans 700 56 + one bilingual role line (Reddit Mono 30 caps ⚑ 30 vs 36, `02`), baselines 982 / 1034. It sits directly above the subtitle plate, below the face, and runs **with** the subtitles |
| 5 | Topic label | `topic_label` | `RO · HU`, Reddit Mono caps; the green dot is the frame's signal |
| 6 | Metadata line | `meta_line` | `VIDEO {NNN} · {DD.MM.YYYY} · {LINE}`. White on photos, `mist` on deep, `muted` on paper |
| 7 | Chapter marker | `chapter_marker` | Corner `02 / 05` + ticks, set on footage. The current tick is green and is the signal. Prefer it to a chapter card |
| 8 | Chapter card | `chapter_card` | A full frame: progress ticks, `NN / NN` Reddit Mono 500 56 `mist`, the question in Plus Jakarta Sans from 104 down the ladder (`02` ⚑) |
| 9 | Source card | `source_card` | Paper; `SURSA · FORRÁS`; institution short name ≤ 2 lines at 64; short citation ≤ 2 lines per language at 46; optional note. Full reference in the caption. **No citable document (`ref`) → `RuleError`**: use a key-thought card instead |
| 10 | Data card | `data_card` | Deep; at most 2 numbers; the highlighted number is green and is the signal. Labels Instrument Sans 46 (≤ 2 lines per language, 69 characters; `08`). Number Reddit Mono 700, 250 → 160 (≤ 200 when a label runs 2 lines) ⚑ not reconciled with the `SPEC.md` big figure 180–210 (`02`). Until the data is verified, `EXEMPLU · PÉLDA` + *Date ilustrative · Illusztratív adatok* appear **inside the frame** |
| 11 | Quote / key-thought card | `quote_card` | Attributed quote: the „ glyph is the signal, the quote in Plus Jakarta Sans, attribution Reddit Mono 30 caps (⚑ 30 vs 36, `02`), consent required. Key thought: label *Idee-cheie · Kulcsgondolat* + rule. Up to 104 px, ≤ 3 lines per language. **Paper ground for thank-you and seasonal content.** Never an invented quote |
| 12 | Outro | `outro(c)` | A quiet end card: emblem 132 or lockup 520 wide, left-aligned inside the safe area. Optional editorial line (Instrument Sans 600 56, ≤ 30 characters on one line; `08`). Optional CTA as a plain sentence after a hairline (46). Metadata at baseline 1210. Deep or paper. **Never lockup + slogan** |
| 13 | Cover | `cover(c)` | Built for the profile grid (below) |

- Every text component is measured against its height budget and accepts short copy (`ro_s`, `role_*_s`, `cite_*_s`, `note_*_s`, `line_*_s`, `cta_*_s`, `institution_s`). The order is always: long copy → short copy → next layout → stop.
- `mid(c)` assembles mid-video frames: footage + a top element + subtitles or a lower third. `safe_diagram()` and `overlay_frame()` are QA frames, not components.
- **Emblem:** only on the cover and the outro (audited).
- **Signal:** one per frame (audited by counting `id="signal*"`).

## Subtitle system

| Style | Use it on | Plate | RO | HU |
|---|---|---|---|---|
| **A** (dark) | most footage | `deep` plate at 90 % | white | `green` |
| **B** (light) | light or busy footage | `paper` plate at 96 % | `navy` | `gdeep` |
| **C** (image) | calm, dark footage | no plate; scrim 860 → 1920 (0 → 72 % at y≈1000 → 86 % at y≈1185) | white | `green` |

- Instrument Sans 600, **60 px**, line height 76. **Exactly 1 line RO (baseline 1134) + 1 line HU (baseline 1210).**
- The text starts at x 72. The plate starts at x 44 (padding 28 × 22) with square corners, and ends before the rail.
- **Budget: ≤ 828 px = 24 characters per language** at 60 px (`08-measured-budgets.md`: the count that holds for every line in both languages with a 4 % margin; typical copy gets 28–29 and the build decides). Never shrink and never wrap. Split the line into the next cue, or rewrite it and log the rewrite.
  Examples from the tests, re-measured at 60 px:
  - *Numărul liniei, sus, pe afișaj. / A járat száma fent, a kijelzőn.* — 31 characters each: 788 px and 805 px, the Hungarian line fits without the safety margin only
  - *De Crăciun, autobuzul circulă. / Karácsonykor is jár a busz.* — the Romanian line (30 characters, 835 px) **no longer fits** and must be split or rewritten; the Hungarian (27, 734 px) fits
- ⚑ decision: the finished `ReelFelirat` and `ReelFeliratKet` boards draw the subtitle at 46 px, line height 58, in an 860 px plate, where 34 characters fit per language; 46 px is under the 60 px house rule and the 58 px phone minimum of `02`. Either the rule moves to what the boards draw or the boards move to 60 px with 24-character cues (`08`).
- Subtitles pause while a card owns the frame. The voice reads the card text verbatim.

## Lower third vs speaker ID

| | Lower third | Speaker ID |
|---|---|---|
| When | the first time a person speaks, for a proper introduction | every later appearance, or a short clip |
| Duration | 3 s, then the subtitles resume | runs for the whole shot |
| Position | the subtitle slot (last baseline 1222) | above the subtitle plate (baselines 982 / 1034) |
| Content | rule + name 64 + role RO / HU 42 + place 30 ⚑ (30 vs 36, `02`) | name 56 + one role line 30 ⚑ |
| Name | `[Prenume Nume] · [Név]` until written consent ⚑ | same |
| Never | bars, boxes, swooshes, a logo bug, TV styling | on the face (the v1 draft sat on the driver's cap) |

## Card rules (reel audit `audit_reel`)

- **At most 2 full-frame cards per reel** (chapter, source, data, quote), **never back to back** (`MAX_CARDS`).
- **Explainer reels: at least 50 % footage frames** (`MIN_FOOTAGE_EXPLAINER`).
- **At most 3 consecutive frames on the same base colour** (`MAX_SAME_BASE`).
- **Cover ≠ hook.** They may not share both the same photo and the same headline.
- A reel never ships with a placeholder frame.
- Outro variants do not rotate yet (OPEN — decision). Until they do, vary the outro by hand: paper for personal and city reels, deep for identity and tech reels.

## Covers

- The headline and the footer sit inside the **centre 1:1 crop (y 420–1500)**. This keeps them safe in the 4:5 grid crop (y 285–1635) and in the 3:4 grid crop (y 240–1680).
- The headline's last baseline is ≤ 1296. The footer is the short metadata (`VIDEO 012`) + emblem 76 at y 1360–1436, bottom-right of the square crop.
- Photo slots move so that faces land inside the square (driver slot from y 285; boarding slot y 150 / h 1366). The fit is face-aware, exactly as on the hook.
- `top` layout: the band gets what the 1:1 crop leaves. A band **< 420 px**, or one that cuts a head, switches to the `bottom` layout automatically.
- Covers are not shown with the playback UI, so the reel zones do not apply to them. The hook is the first frame the viewer sees.

## Four art-direction modes

⚑ The sizes in this table are steps of the old ladder (`02`). The fits are measured (`08`): in the 864 px hook column, 2 lines hold 15 characters per language at 120 px and 24 at 92 px; at 120 px *dumneavoastră* and *kedvezményes* do not fit on one line.

| Mode | Build | Do | Don't |
|---|---|---|---|
| **Identity / human / share** | full-bleed hook on `stop` (people from behind), e.g. *O zi pe linia 23 · Egy nap a 23-as vonalon* at 120 px; mid frame with subtitle A; deep lockup outro with a share line | show real work and real places; set the thank-you as a paper key thought | a slogan on flat navy; lockup + slogan; exclamation marks; decorations; the masked 2023 driver in current-season content |
| **Technology / explain** | deep, type-led; phone-in-hand and screen-recording shots (real footage required); chapter marker + subtitle B; deep outro *link in description* (URL ⚑) | transit-map language; say only what is verified (*near real time, not to the second*) | neon, device mock-ups, "AI" imagery, dashboards, monospace outside the technical layer, product-tutorial tone, feature claims (ETA, update interval) |
| **Personal / warm** | the person dominates; headline 92 px, 2 lines, below the chin; lower third in the subtitle slot; paper outro with a thank-you line, no CTA | written consent before any name, face or quote | text on the face; a generic photo presented as the speaker |
| **Discussion / city** | the full question at 92 px (e.g. *De ce vin două autobuze deodată la ora 8?*) over a letterboxed photo of two buses; chapter marker + subtitle A; paper outro asking for observations (line + time) | name who decides; ask for facts, not opinions | blame; a campaign call to action; two subjects in full-bleed; a source card without a citable document (bunching source: TCQSM page ⚑) |
