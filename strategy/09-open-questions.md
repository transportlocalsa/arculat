# 9. Needs testing, validation or information

## Opened on 27 September 2026

### Still open

- ⚑ **Do the patterns survive video?** No pattern is used on reels, on the assumption that platform compression scatters a 5 % texture into visible noise. That is a judgement, not a measurement: export one reel with each pattern, upload it, and look at what comes back down.

### Closed on 27 September 2026

- **`ok` (#006b54) is retired; the green family carries *on time*.** The colour was specified so that *on time* would stay apart from *disruption* for colour-blind riders. Measured, the three candidates have almost the same relative luminance — `green-deep` 0.104 · `ok` 0.112 · `disruption` 0.123 — so none of them separates by the property that survives colour blindness, and the stated reason does not hold. The separation stays where the book always put it: the word and the icon.
- **The book's master stays English; a Romanian and a Hungarian summary are added.** Three full editions would start three separate lives and within half a year nobody would know which one is current. One master is edited; beside it *Rezumat — zece reguli* and *Összefoglaló — tíz szabály* carry what anyone inside the company needs. A bilingual company cannot have only the Romanian one.

### Closed on 28 September 2026

- **One brand colour per gradient; the two never run into each other.** This overrides the 27 September answer, which allowed both colours on one surface and kept a two-colour contour. Measured in sRGB, `green` (hue 76°) and `navy` meet at an olive midpoint — `#a2c73b` into `#122e60` passes through `#5a7a4e`, `navy` into `green-deep` through `#2b4936` — and no angle or stop position removes it, because the midpoint is the mix itself. Five gradients remain, three green and two navy; a green one ends on `#2f7d32`, never on `green-deep` (#44640d), which is itself in the olive band at hue 82°.
- **The contour exception is withdrawn.** A gradient on a 1.5 px outline is legible as nothing but the two colours meeting, so it cannot mark rank without breaking the rule above. The primary button keeps its solid fill; the one highlighted card on a surface takes a solid `accent-ink` (#44640d) border, 6.8:1 on white. The `#3f85bd` finding above stands as a reason not to invent a colour that lives only inside an outline.
- **The site's hero gradient changes** from green-through-white-into-navy to `#e8edf5` into `#ffffff`, reversing the 27 September answer. One line, in the first mechanical step of the migration (see *Web* in the brand book).
- **The light sheets get the pattern too.** The same four drawings, in brand navy: route web 12 % with `#44640d` nodes at 20 %, stop dots 18 %, hatching 8.5 %, emblem watermark 5 %; on the green ground the watermark is white at 10 %. Seven sheets were patched — diversion and holiday timetable take the route web, tickets the dots, quote, post and holiday greeting the watermark, the carousel slide the hatching. The reel source card stays plain, because reels carry no pattern. The estimate of 5–6 % that stood here was not measured; the values above were, and then corrected by eye where the shape's size made the number mislead.

### Closed on 29 September 2026

- **The gradient contour comes back, as a pair of its own.** The 28 September withdrawal was right about the two brand colours and wrong to take the control with it. Measured: `accent`→`brand` passes through `#5a7a4e` (hue 104°, olive) because brand's relative luminance is 0.029; `accent`→`control-accent` #3b82c4 (luminance 0.209) passes through `#6ea480`, hue 140°. Three button sets are available — solid, contour, filled — and solid is the default.
- **A filled control needs a darker pair on a light surface.** No text colour survives the bright ramp, so light uses `#2f7d32 → #1c5f96` with white text (worst point 5.1:1) and dark uses `#a2c73b → #5aa0d8` with a navy label (4.7:1).
- **The button corner stays 8 px.** No exception to the radius ladder; the contour's 2 px line is what separates it from a 1 px field, and the full pill keeps its one meaning — status. The problem reporter's sign-in button moves from a pill to 8 px.
- ⚑ **Newly open: the three live sites do not share one language.** Measured the same day on the public site, the planning tool and the problem reporter: three different blues and eight greens between them, eight radius values on the public site alone, and no dark theme anywhere. The problem reporter is the closest to this system; the other two still carry `#032f62` and their own greens.

## Passenger testing ⚑

- The wordmark at a distance: the two names are the same size, so the Hungarian line is 30 % longer. Read as balanced, or as lopsided? Hungarian- and Romanian-speaking panels.

- Route badge (solid vs ring) and stop-name sizes at real distance, day and night, with older riders. Every value in the print and signage table is a starting value, derived from the new faces.
- Status colours and icons with colour-blind riders (normal, delay, diversion).
- Line diagram: rotated vs horizontal stop names; "you are here" marker.
- Polite address (*dumneavoastră* / *Ön*) on social media — **Decided (22 Sept 2026)**; test only whether it reads as warm rather than stiff.
- Reddit Mono for times and route numbers on phones at 13–16 px and on printed timetables: does a monospaced face read as fast as a proportional one, for older riders in particular?
- The narrow cut of Instrument Sans: the one width value for long stop names, tested on the longest names in the network — no value is set yet.

## Technical validation ⚑

- Character set of the three faces: comma-below ș ț and double-acute ő ű at every weight in use, in Plus Jakarta Sans, Instrument Sans and Reddit Mono.
- Tabular figures (`tnum`) in Plus Jakarta Sans and Instrument Sans, for the digit that lands in a headline or a sentence.
- Fonts off the web: print suppliers, vehicle-film suppliers and Office templates need the files installed locally. The OFL allows it; agree the path (each party installs from Google Fonts, nothing is shipped from this system) and the Arial fallback on machines without them.
- Physical colour matching: Pantone C and U, RAL, vehicle vinyl; green on uncoated stock.
- LED and TFT displays: character set (ș ț ő ű), colours, fonts (can the controllers render Instrument Sans and Reddit Mono, or only a built-in face), pixel height.
- Vehicle templates per model and length; door and wheel-arch positions for the arcs.
- Embroidery minimum size for the emblem.
- Emblem render test at 16/24/32 px (favicon, app icon).
- Stop-panel materials: UV stability, anti-glare lamination, frame sizes of the existing poles.
- The fade: the method and tool to measure the covered brightness under text (40 % at most), so it is checked, not judged by eye.
- Platform safe areas: the Facebook cover's phone crop, the YouTube channel-art central strip and the story bands, measured against the platforms' current templates before each export.

## Information not in the supplied materials

- The live website, app (if any), social accounts beyond one 2022 post, notices actually posted at stops.
- Current fleet list and liveries; which photos in the manual show vehicles in service.
- Current ticket products (paper, card, SMS, app) and prices.
- Which phone numbers are current (0265-250 702, 0771-383 979, 0265-269 077).
- The approved list of Hungarian stop names (the decision to show them is made).
- Who owns the brand internally and who approves new materials.
- Which stop panels and vehicle films still carry DINMittelEFEL, and their normal replacement cycle — the typeface changes with it, on no schedule of its own.
