# Patterns

**Decided 27 Sept 2026, extended to light grounds 29 Sept 2026.** The background pattern is not decoration: it says which family a sheet belongs to before a word is read. Four drawings, one role each. The drawing is the same on every ground; only the ink and its opacity change.

| Pattern | Family | On a dark ground | On a light ground |
|---|---|---|---|
| **Route web** | Service sheets — disruption, diversion, timetable change, service restored, holiday timetable | SVG route lines, rounded corners, `stroke #ffffff` at `0.075`, `stroke-width 7`, nodes `#a2c73b` at `0.16`, sized `cover` | `stroke #122e60` at `0.12`, nodes `#44640d` at `0.20` |
| **Stop dots** | Practical sheets — tickets, documents, deadlines, conduct, how-to | `radial-gradient(rgba(255,255,255,0.085) 1.7px, transparent 1.8px)` on a `36px` grid | the same grid, `rgba(18,46,96,0.18)` |
| **Emblem watermark** | Statements and covers — statement, quote, public question, job ad, correction, story and channel covers | The emblem, `fill #ffffff` at `0.075`, height **72 % of the board**, offset `right -19.2 %` / `bottom -18.5 %` of the board height so it crops off the corner | `fill #122e60` at `0.05` on cream and white; on the green ground `fill #ffffff` at `0.10` |
| **Diagonal hatching** | Data sheets and carousel slides | `repeating-linear-gradient(135deg, rgba(255,255,255,0.055) 0 2px, transparent 2px 24px)` | the same, `rgba(18,46,96,0.085)` |

- **One pattern per sheet.** The pattern names the family; two of them on one sheet says nothing.
- **The pattern is part of the background, not a layer over the content** — the gradient (or the flat ground) and the pattern are the two backgrounds of the same box (`background: <pattern>, <ground>`). Nothing is added to the structure, and the pattern can never come between the reader and the text.
- **The watermark scales with the board**, never a fixed pixel size: the same drawing has to sit the same way on a 1080×1350 sheet, a 1080×1920 story and a 2560×1440 channel header.
- **The light values are measured, not guessed — Decided (29 Sept 2026).** They were set so that each pattern reads at the same strength as on the dark sheets (contrast against its own ground: route web and watermark 1.24, dots 1.28, hatching 1.17). Matching the number is not enough on its own, because the same local contrast is louder on a large solid shape than on thin lines: the watermark was cut back by eye from 12 % to 5 %, and the dots — a tiny mark — were raised to 18 %. On the green ground every value goes one step up, and the watermark's ink turns white, because navy run into green gives the olive that the gradient rule keeps out.
- **The light grounds are** cream `#f4efe6`, white `#ffffff` and green `#a2c73b`. On green the ink is white; on cream and white it is `brand` (#122e60), with the route web's nodes in `accent-ink` (#44640d).
- **Where no pattern goes:** photo sheets (there the photo is the surface), video frames and reels (compression scatters a faint pattern into noise), and interface surfaces (a pattern behind a table or a form is decoration on data). This is unchanged on light grounds: the reel source card stays plain.
- **Consumer provides:** a ground — one of the two social gradients, `surface-brand` / `navy-deep`, or one of the three light grounds above.
- ⚑ **Open:** whether a faint pattern survives video compression at all. No pattern is used on reels on that assumption, which is a judgement, not a measurement.
