# Typography metrics — the three brand faces

Measured 24 Sept 2026 with fontTools 4.62.1 from the installed variable fonts (`localfonts/*.ttf`, the same builds Google Fonts serves), so that the print and signage sizes in the brand book (*Typography → Print and signage sizes*) can be checked. Each font was instanced at the weights the brand book uses with `fontTools.varLib.instancer`, and the heights were read from the glyph outlines with a `BoundsPen`: cap height = top of **H** (checked against **I**), x-height = top of **x** (checked against **z**), figure height = top of each digit. Advance widths are from `hmtx`. The OS/2 `sCapHeight` / `sxHeight` values are listed beside the measured ones; they agree at the default weight, but only the outlines show what changes with weight and width. **DINMittelEFEL is not in this file: there is no font file to measure, and no value for it has been assumed.**

## Files

- **Plus Jakarta Sans** — `PlusJakartaSans.ttf (wght 200–800)`, `Version 2.071;gftools[0.9.30]`, 1000 units per em.
- **Instrument Sans** — `InstrumentSans.ttf (wght 400–700, wdth 75–100)`, `Version 1.000;gftools[0.9.28]`, 1000 units per em.
- **Reddit Mono** — `RedditMono.ttf (wght 200–900)`, `Version 1.014`, 2048 units per em.

## Measured metrics per weight

Heights in font units; ratios are the height divided by the units per em. "Flat" digits are 1 4 7 (and 3 5 6 in some faces), "round" digits overshoot like O.

| Face | Weight · width | Units/em | Cap (H) | OS/2 cap | x-height (x) | OS/2 x | Digits flat / round | cap ÷ em | x ÷ em | x ÷ cap | Avg lowercase advance (em) | Avg uppercase advance (em) | Digit advance |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Plus Jakarta Sans | 600 | 1000 | 745 | 745 | 541.0 | 541 | 745 / 757 | **0.7450** | 0.5410 | 0.726 | 0.555 | 0.678 | 392–716 (proportional by default) |
| Plus Jakarta Sans | 700 | 1000 | 745 | 745 | 543.5 | 544 | 745 / 757 | **0.7450** | 0.5435 | 0.730 | 0.562 | 0.683 | 403–708 (proportional by default) |
| Instrument Sans | 400 · wdth 100 | 1000 | 720 | 720 | 510.0 | 510 | 720 / 730 | **0.7200** | 0.5100 | 0.708 | 0.525 | 0.688 | 391–666 (proportional by default) |
| Instrument Sans | 500 · wdth 100 | 1000 | 720 | 720 | 510.0 | 510 | 720 / 730 | **0.7200** | 0.5100 | 0.708 | 0.534 | 0.690 | 389–671 (proportional by default) |
| Instrument Sans | 600 · wdth 100 | 1000 | 720 | 720 | 510.0 | 510 | 720 / 730 | **0.7200** | 0.5100 | 0.708 | 0.543 | 0.692 | 387–677 (proportional by default) |
| Instrument Sans | 500 · wdth 75 | 1000 | 720 | 720 | 510.0 | 510 | 720 / 730 | **0.7200** | 0.5100 | 0.708 | 0.398 | 0.461 | 313–472 (proportional by default) |
| Instrument Sans | 600 · wdth 75 | 1000 | 720 | 720 | 510.0 | 510 | 720 / 730 | **0.7200** | 0.5100 | 0.708 | 0.410 | 0.471 | 330–484 (proportional by default) |
| Reddit Mono | 500 | 2048 | 1474 | 1474 | 1063.5 | 1063 | 1474 / 1490 | **0.7197** | 0.5193 | 0.721 | 0.562 | 0.562 | 1152 (all) |
| Reddit Mono | 600 | 2048 | 1474 | 1474 | 1067.0 | 1067 | 1474 / 1490 | **0.7197** | 0.5210 | 0.724 | 0.562 | 0.562 | 1152 (all) |
| Reddit Mono | 700 | 2048 | 1474 | 1474 | 1071.3 | 1071 | 1474 / 1490 | **0.7197** | 0.5231 | 0.727 | 0.562 | 0.562 | 1152 (all) |

What the table says:

- **Cap height does not move with weight** in any of the three faces, and in Instrument Sans it does not move with width either (720 at wdth 75 and 100). One cap-height ratio per face is therefore enough: Plus Jakarta Sans **0.745**, Instrument Sans **0.720**, Reddit Mono **0.7197** (1474 / 2048).
- **x-height grows slightly with weight** in Plus Jakarta Sans (541 → 543.5) and Reddit Mono (1063.5 → 1071.3); it is fixed at 510 in Instrument Sans. Instrument Sans has the smallest x-height relative to its cap (0.708), Plus Jakarta Sans the largest (0.726–0.730): at the same cap height, lowercase in Instrument Sans reads a little smaller than in the other two.
- **Flat digits stand exactly on the cap height** in all three faces (745 / 720 / 1474); round digits overshoot by 10–16 units, as O does. A number therefore needs the same size as a capital of the same face, and the cap-height rule applies to Reddit Mono unchanged.
- **Advance width:** the narrow width of Instrument Sans (wdth 75) cuts the average lowercase advance by about 24–25 % (0.534 → 0.398 em at 500; 0.543 → 0.410 em at 600) without touching the heights. Reddit Mono is monospaced at 1152 / 2048 = 0.5625 em for every glyph, including every digit, so its figures are tabular by construction. Plus Jakarta Sans and Instrument Sans ship proportional digits by default (advances 392–716 and 387–677 units); all three fonts carry the `tnum` feature (Reddit Mono also `pnum`, `lnum`, `onum`), which answers the brand book's open flag on `tnum` for the digits inside a headline or a sentence — the feature exists; whether every renderer honours it is still the mock-up's job.

## Converting a cap height into a point size

1 pt = 25.4 / 72 = 0.352778 mm. Point size = required cap height (mm) ÷ cap ratio ÷ 0.352778; em in mm = pt × 0.352778.

| Face | cap ÷ em | pt per 1 mm of cap height | cap height of 1 pt | x-height of 1 pt (weight in use) |
|---|---|---|---|---|
| Plus Jakarta Sans | 0.7450 | 3.805 pt | 0.2628 mm | 0.1909–0.1917 mm |
| Instrument Sans | 0.7200 | 3.937 pt | 0.2540 mm | 0.1799 mm |
| Reddit Mono | 0.7197 | 3.939 pt | 0.2539 mm | 0.1832–0.1845 mm |

Same cap height, different point sizes: 10 mm of cap height is 38.1 pt in Plus Jakarta Sans and 39.4 pt in Instrument Sans or Reddit Mono. Set to the same point size, Plus Jakarta Sans is 3.5 % taller in the capitals than the other two.

## The rule of thumb and the derived sizes

The required cap height does **not** come from the old face. The old table was set for DINMittelEFEL, which cannot be measured here, so the sizes were re-derived from the brand book's own reading-distance column with two published rules of thumb:

- **Signage:** minimum cap height of about **1 cm per 10 m** of reading distance (1 mm per metre), applied at the far end of each range. It is a rule of thumb and a floor, not a measurement of any face.
- **Print at arm's length:** minimum cap height of about **1.5–2 mm**; the upper value, 2 mm, is used for every print row. For the stop timetable, whose far end (1.5 m) is beyond arm's length, the signage rule would give 1.5 mm, so 2 mm covers both rules.
- **Audience factor × 1.15**, the same factor the phone minimums use for an older audience (`social/02-foundation-rules.md`, `sm.AUDIENCE_BOOST`), then **rounded up** to the next 0.5 pt (print) or whole pt (signage) — the small margin above the floor, as in the phone table.
- **Hierarchy is not derived.** The rule gives one floor per surface; a headline, heading or route number on a timetable is bigger than its neighbours by role, and the step is set on the mock-up. Where the accessibility checklist already sets a higher floor (A4 body ≥ 14 pt) that floor applies.

| Surface | Distance (far end used) | Element | Face · weight | cap ÷ em | Rule minimum | × 1.15 | Exact pt | House pt | em (mm) | Cap (mm) | x-height (mm) | Angle at the far end |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Stop flag | 10–30 m (30 m) | Stop name | Instrument Sans 600 | 0.7200 | 30 mm (30 m × 1 mm/m) | 34.50 mm | 135.83 | **136 pt** | 47.98 | 34.54 | 24.47 | 4.0′ |
| Stop flag | 10–30 m (30 m) | Route number in the badge | Reddit Mono 700 | 0.7197 | 30 mm (30 m × 1 mm/m) | 34.50 mm | 135.88 | **136 pt** | 47.98 | 34.53 | 25.10 | 4.0′ |
| Stop timetable | 0.5–1.5 m (1.5 m) | Times | Reddit Mono 500 | 0.7197 | 2 mm (print, upper value) | 2.30 mm | 9.06 | **9.5 pt** | 3.35 | 2.41 | 1.74 | 5.5′ |
| Stop timetable | 0.5–1.5 m (1.5 m) | Route number | Reddit Mono 700 | 0.7197 | 2 mm (print, upper value) | 2.30 mm | 9.06 | **9.5 pt** | 3.35 | 2.41 | 1.75 | 5.5′ |
| Stop timetable | 0.5–1.5 m (1.5 m) | Heading | Instrument Sans 600 | 0.7200 | 2 mm (print, upper value) | 2.30 mm | 9.06 | **9.5 pt** | 3.35 | 2.41 | 1.71 | 5.5′ |
| A4 notice | 0.5–1 m (1 m) | Headline (RO line) | Plus Jakarta Sans 700 | 0.7450 | 2 mm (print, upper value) | 2.30 mm | 8.75 | **9 pt** | 3.17 | 2.37 | 1.73 | 8.1′ |
| A4 notice | 0.5–1 m (1 m) | Headline (HU line) | Plus Jakarta Sans 600 | 0.7450 | 2 mm (print, upper value) | 2.30 mm | 8.75 | **9 pt** | 3.17 | 2.37 | 1.72 | 8.1′ |
| A4 notice | 0.5–1 m (1 m) | Body | Instrument Sans 400 | 0.7200 | 2 mm (print, upper value) | 2.30 mm | 9.06 | **9.5 pt** | 3.35 | 2.41 | 1.71 | 8.3′ |
| Vehicle | 5–20 m (20 m) | Fleet number | Reddit Mono 700 | 0.7197 | 20 mm (20 m × 1 mm/m) | 23.00 mm | 90.59 | **91 pt** | 32.10 | 23.11 | 16.79 | 4.0′ |
| A4 notice | 0.5–1 m (1 m) | Body — checklist floor | Instrument Sans 400 | 0.7200 | checklist ≥ 14 pt (house rule, above the 2 mm rule) | — | — | **14 pt** | 4.94 | 3.56 | 2.52 | 12.2′ |

The angle column is the visual angle the cap height subtends at the far end of the range (arctan of cap height over distance), given so that the floor can be compared with any other convention or with a vision-test figure without recomputing; it is geometry, not a legibility claim.

## Reproducing the measurement

```python
"""Measure cap height, x-height, figure height and average lowercase advance
of the three brand faces at the weights the brand book uses.
Run: python3 measure_fonts.py
"""
import json, statistics
from fontTools.ttLib import TTFont
from fontTools.varLib.instancer import instantiateVariableFont
from fontTools.pens.boundsPen import BoundsPen

FONTS = {
    'Plus Jakarta Sans': ('localfonts/PlusJakartaSans.ttf', [{'wght':600},{'wght':700}]),
    'Instrument Sans':   ('localfonts/InstrumentSans.ttf',  [{'wght':400,'wdth':100},{'wght':500,'wdth':100},{'wght':600,'wdth':100},
                                                             {'wght':500,'wdth':75},{'wght':600,'wdth':75}]),
    'Reddit Mono':       ('localfonts/RedditMono.ttf',      [{'wght':500},{'wght':600},{'wght':700}]),
}

def bounds(font, gs, gname):
    pen = BoundsPen(gs)
    gs[gname].draw(pen)
    return pen.bounds  # xMin,yMin,xMax,yMax

def measure(path, loc):
    vf = TTFont(path)
    f = instantiateVariableFont(vf, loc, inplace=False, updateFontNames=False)
    upem = f['head'].unitsPerEm
    cmap = f.getBestCmap()
    gs = f.getGlyphSet()
    hmtx = f['hmtx']
    def top(ch):
        return bounds(f, gs, cmap[ord(ch)])[3]
    cap_H = top('H')
    cap_I = top('I')
    x_x = top('x')
    x_z = top('z')
    fig = {d: top(d) for d in '0123456789'}
    lower = [hmtx[cmap[ord(c)]][0] for c in 'abcdefghijklmnopqrstuvwxyz']
    upper = [hmtx[cmap[ord(c)]][0] for c in 'ABCDEFGHIJKLMNOPQRSTUVWXYZ']
    digits = [hmtx[cmap[ord(c)]][0] for c in '0123456789']
    os2 = f['OS/2']
    return {
        'location': loc, 'upem': upem,
        'os2_capHeight': os2.sCapHeight, 'os2_xHeight': os2.sxHeight,
        'cap_H': cap_H, 'cap_I': cap_I, 'x_x': x_x, 'x_z': x_z,
        'fig_min': min(fig.values()), 'fig_max': max(fig.values()),
        'cap_ratio': cap_H/upem, 'x_ratio': x_x/upem, 'fig_ratio': fig['0']/upem,
        'x_over_cap': x_x/cap_H,
        'avg_lower_adv': statistics.mean(lower), 'avg_lower_adv_ratio': statistics.mean(lower)/upem,
        'avg_upper_adv': statistics.mean(upper), 'avg_upper_adv_ratio': statistics.mean(upper)/upem,
        'digit_adv': sorted(set(digits)),
        'ascender_hhea': f['hhea'].ascent, 'descender_hhea': f['hhea'].descent,
    }

out = {}
for name,(path,locs) in FONTS.items():
    out[name] = [measure(path, loc) for loc in locs]
    for m in out[name]:
        print(f"{name:18} {str(m['location']):32} upem {m['upem']:5} capH {m['cap_H']:7.1f} (I {m['cap_I']:.0f}, OS/2 {m['os2_capHeight']}) "
              f"x {m['x_x']:6.1f} (z {m['x_z']:.0f}, OS/2 {m['os2_xHeight']}) fig0 {m['fig_min']:.0f}-{m['fig_max']:.0f} "
              f"| cap/em {m['cap_ratio']:.4f} x/em {m['x_ratio']:.4f} x/cap {m['x_over_cap']:.3f} "
              f"| avg lc adv {m['avg_lower_adv']:.1f} ({m['avg_lower_adv_ratio']:.3f} em) digit adv {m['digit_adv']}")
json.dump(out, open('font_metrics.json','w'), indent=1)
```
