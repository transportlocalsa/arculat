# Photography and crops

Photography carries the documentary side of the brand. The stress test showed that it is also the **weakest part of the system today**: six photos, all from 2023, three of them with pandemic-era masks, and eleven required shots missing.

## Direction

- **Documentary.** Real passengers, drivers, stops and streets of Târgu Mureș, with people doing the thing: boarding, waiting, driving, checking. Use natural light, and show the bus in the city.
- **Show the work.** A thank-you or seasonal post shows drivers on shift, not decorations.
- **One subject per full-bleed frame.** A scene with two subjects (two buses) becomes a band.
- **Avoid:**
  - stock smiles, and generic people presented as "our" people
  - robots, AI brains, holograms, device mock-ups, neon
  - flags, festive clip-art, staged handshakes
  - masks in current-season content
  - children's faces
  - personal data on screens
  - legible line numbers that contradict the post
- **A generic person is never used as the author of a post.**

## The six photos we have

All six come from the company's 2023 brand manual (`masters/images/` in the package). No person in them is identified, and there is no model release on file ⚑. Use them **for generic, unattributed content only**. Keep-clear boxes are in `brand.PHOTOS` (fractions x0, y0, x1, y1). The carousel adds extra boxes in `FACES_EXTRA`.

| Key · file · px | What is in it | Keep-clear boxes | Limits | Good for |
|---|---|---|---|---|
| `boarding` · tl-photo-passenger-boarding.jpg · 1754 × 1600 | older man in a cap pointing into a bus door; a second man reflected in the glass; "HYBRIDE BUS" decal; flowers in the foreground; leaf season | face .66 .22 .86 .35 · **pointing hand** .60 .51 .75 .58 · reflection .45 .26 .58 .41 | the hand sits where bottom headlines go, so use a 0–1600 slot (reel) or a band. The decal says hybrid: **never use it for electric-bus posts**. Face identifiable: generic use only | independence, older passengers, boarding |
| `stop` · tl-photo-stop-waiting.jpg · 1536 × 1226 | older people waiting at a stop, seen from behind; a bus in the distance; leaf season | 3 heads at y .19–.33 | the heads are high, so the headline goes below them (XS 76 on reel and carousel covers). No stop name is legible | waiting, stops, "who decides where the stop is" |
| `driver` · tl-photo-driver.jpg · 2200 × 1119 | driver at the wheel in a **surgical mask**; bare trees outside | face .07 .14 .22 .42 (use fx 0.20) | mask = dated: **not for current-season or thank-you content**. `PHOTO_RIGHTS['driver'] = generic`: never a byline, name or quote. Landscape: ~1.7× upscale in 9:16 | unattributed observations about the work |
| `city` · tl-photo-city-two-buses.jpg · 2200 × 1123 | two buses; displays legibly show **lines 18 and 27**; traffic; leaf season | — | never in a post about another line. Two subjects: use a letterboxed band. HU green text over the green livery disappears, so use a solid deep panel | city traffic, bunching (as a band) |
| `livery` · tl-photo-bus-livery.jpg · 2200 × 1124 | green-and-white bus, three-quarter view; driver behind the windscreen in a mask; windscreen notice "Urcarea numai pe ușa din față" | windscreen .36 .33 .44 .47 | the mask and the front-door-only notice are pandemic-era: **never use it in boarding or pram content, or in a crop where the notice is legible**. Metadata over the LED display in white, not mist | fleet, identity, a line-agnostic "our bus" |
| `street` · tl-photo-street-crossing.jpg · 1724 × 1581 | bus in **blue-and-white livery** showing another route; pedestrian in a mask; winter coats | pedestrian .03 .52 .20 .62 | livery differs from the other photos ⚑ confirm the vehicle before presenting it as ours (open question: fleet and liveries). Masks: dated | public space, stops and street context (S07) |

## The keep-clear box rule

- Type never touches a face, a head, the pointing hand, a reflection or a windscreen face. The audits fail on `ON-FACE` / `ON-POINTING-HAND` and on any text box that intersects a keep-clear box.
- **The headline budget starts 40 px under the lowest keep-clear box in the text column** (`FACE_GAP`) and runs down to the last baseline. It is computed *before* fitting, in `statement.py`, reel `place_bottom`, carousel `face_floor`, and data portrait placement.
- A topic or metadata label that sits on a face moves to just above the headline.
- A keep-clear box must lie **fully inside or fully outside** a slot or band. Never slice a head.
- Move the slot rather than only cropping it, so that faces land where they should (`fy_bias`, `fx`). Examples: the reel cover driver slot starts at y 285; the boarding slot runs y 150 / h 1366.

## Crops

| Crop | When | Numbers |
|---|---|---|
| **Face-safe full-bleed** | one subject carries the frame (driver, stop, livery, street) | the headline sits below the lowest box + 40. Scrim (statement feed): from (headline top − 380) to the bottom, 0 → 96 % deep |
| **Text-safe scrims** (reel) | type over footage | top: 0–600 px, 78 % → 55 % at y≈330 → 0. Subtitle C: 860 → 1920, 0 → 72 % at y≈1000 → 86 % at y≈1185 |
| **Split crop** | the copy cannot clear the faces even with short copy | statement: photo on top at **52 %** of the height (feed) / **50 %** (square), deep text field below, 300 px scrim at the photo's bottom edge, headline M / S / XS with ≤ 3 lines per language (≤ 2 on square). Reel: photo band bottoms tried at 1100 → 700 (`SPLIT_BANDS`); heads never cut, never under the platform header. **Story: no split, so rewrite or choose another crop** |
| **Fade (photo darkening)** | the copy needs a dark field, but a hard edge between the photo and a block is unwanted | see *Fade instead of the solid block* below: full-bleed photo, one gradient from `deep` or `navy` to transparent, type only where the layer is ≥ 88 % |
| **Band / letterbox** | two-subject scenes; placeholders on covers | reel and cover bands **≥ 420 px** (`MIN_BAND`), otherwise the cover switches to the bottom layout by itself. Two buses in 9:16: a band of 1080 × 560–600. Carousel slots are elastic down to **360 px** (`MIN_SLOT`) |
| **Vertical video (9:16)** | Reels | a landscape source upscales ~1.7×, so use full-bleed only for a single subject. For covers, faces and text go inside the centre 1:1 crop (y 420–1500) |
| **Feed and grid crops** | the profile grid | 4:5 in the 3:4 grid loses ≈ 34 px per side (inside the margin). The legacy 1:1 grid cuts 135 px top and bottom, which removes the footer (a known limit). Reel covers are safe in 1:1, 4:5 (y 285–1635) and 3:4 (y 240–1680) |

## Fade instead of the solid block

`SPEC-FADE.md` adds a second way to put type on a photo. `SPEC.md` keeps type off faces and hands by setting it on a solid block under the photo or on a dark band. On a fade layout there is no hard edge: the photo runs full-bleed and the darkening fades onto it. Everything else in `SPEC.md` still applies.

- **One gradient, one colour.** The layer is a `linear-gradient` from one dark ground (`deep` #0b1a36 or `navy` #122e60) to transparent, with intermediate stops so that it does not band. The reference stops in `SPEC-FADE.md`, from the bottom: 1.0 at 0 % → 0.96 at 28 % → 0.72 at 44 % → 0.28 at 62 % → 0 at 78 %. A gradient between two brand colours is still forbidden, and so is a gradient as decoration (`06`).
- **Type stands only where the layer is ≥ 88 %.** The top of the text block never rises above the point where the alpha reaches 0.88.
- **The photo stays a photo.** On at least 35 % of the image the darkening is under 0.15.
- **One fade per layout.** Never top and bottom together. The one exception is a short fade under the top label, up to 0.55, for the label's legibility.
- **One element.** The photo and the fade are one element's background (`background-image: linear-gradient(...), url(...)`, `background-size: cover, cover`, `background-position` on the photo's focus point), and the type is that element's normal flex content. Nothing is layered, nothing overlaps.
- **Type on a fade:** the roles, the ladder and the tabular figures of `02` are unchanged. HU is `green` on the darkened photo. The signal is the green rule or one green highlighted word, never both.
- **Checks before publishing:** the text block's top sits below the 0.88 point; the covered luminance of the image in the band behind white type does not exceed 40 % (measured, not judged by eye); no type on a face, a head or a hand (the keep-clear rule above still applies).
- The generator scrims in the table above (statement 0 → 96 % deep, reel top scrim and subtitle C) are the same idea in the SVG families. ⚑ Their stops and the fade's stops differ, and whether the generators meet the 0.88 rule at the text block's top is not checked (OPEN — code fix).

## Placeholder briefs

When a topic needs a photo we do not have, put a placeholder slot with a precise brief in RO and HU. Never use a fake or generic person.
- The brief states: the subject, the place, the light, the framing, the consent, and what to exclude.
  Example: *Părinte cu cărucior urcând pe ușa din mijloc…, rampa vizibilă, fără fața copilului.*
- On the canvas: `FOTO NECESAR · / FOTÓ SZÜKSÉGES ·` + **≤ 3 lines per language** (the clauses up to `;`), at ≥ 36 px.
  - Placed in the **image-safe top third** of the slot (statement: `text_top = 0.16 × image height`), or below the top stack in reels (y ≥ 330).
  - It never touches the headline.
  - The full brief goes into the notes or the caption file.
- `brand.placeholder` sets its brief at 36 px (fixed upstream after the stress test).
- Every brief declares its image need up front: **real photo required** or **type-only acceptable**.
- **A placeholder never ships.** A reel with a placeholder frame cannot be published.

## Author-photo consent

- A post written in a person's voice uses **only a consented photo of that person**: `author_photo_consent = {photo, person == byline, record}`. Without it the build raises `ConsentError`.
- Generic photos (`PHOTO_RIGHTS … use='generic'`, the 2023 driver) may illustrate only **unattributed** observations: `voice='generic'`, with no byline, name or quote.
- Names and roles stay as placeholders until written consent exists:
  - posts: `[Prenume] · [Keresztnév], rol · szerep`
  - reels: `[Prenume Nume] · [Név]`
- The same real face appears at most once in 10 posts. Children are shown without faces. Screens show no personal data.

## Season and date tags

- Every photo record should carry: year, visible season, masks yes / no, identifiable people yes / no, consent record, and legible line numbers. `brand.PHOTOS` does not have these fields yet. Only `data.PHOTO_RIGHTS` flags the driver (OPEN — decision).
- Seasonal and holiday content needs a **real seasonal photo** or a **type-only paper** treatment.
- Current-season posts show no masks. Of the six photos, `driver`, `livery` and `street` fail this test.

## Photos still required (commission list from the issue logs)

| # | Shot | Needed by |
|---|---|---|
| 1 | Driver at the wheel on a winter evening, city lights in the windscreen, face in profile or from behind, written consent, **no mask** | share reel, thanks at Christmas (R1) |
| 2 | Parent with a pram boarding at the middle door, ramp visible, child's face not shown | family statement (S05), family carousel F |
| 3 | Pram or wheelchair space inside the bus | family carousel F |
| 4 | Hand holding a phone with the live map of line 23 at a stop, plus a 9:16 screen recording of the tracking page ⚑ URL | tech how-to carousel T, tech reel |
| 5 | A stop with a legible name sign | explainer reel R2 (who decides where the stop is) |
| 6 | Line 23 at Plasmaterm with a readable display | carousel A05 |
| 7 | Vásárhelyi Forgatag at night: people boarding near the stage, warm light, faces from behind or in profile, consent | identity statement (S01) |
| 8 | Dispatcher at the desk at night, no personal data on screens | personal note (q1), `pers-3-lucruri` |
| 9 | Author portraits: the driver with 20 years at the wheel, the dispatcher (written consent) | personal (q2), `pers-observatie` |
| 10 | Depot at 4:30: mechanic checking a wheel with a torch, hands and tools in front, face only with consent, vertical 4:5, no passengers | `pers-culise` |
| 11 | Lost-property / information desk at Autogara Transport Local | practical (p2) |
