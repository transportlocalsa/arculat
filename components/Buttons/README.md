# Buttons

**Decided 29 Sept 2026.** Three sets, all three available; **solid is the default**. A product picks one set and keeps it — the three are not mixed on one screen.

| Set | Light surface | Dark surface | Text contrast |
|---|---|---|---|
| **A · Solid** (default) | `navy` #122e60 fill | `green` #a2c73b fill | 13.3:1 white on navy · 6.8:1 navy on green |
| **B · Contour** | white fill, 2 px `110deg, #a2c73b → #3b82c4` border | surface fill, same border | 13.3:1 navy on white · 17.3:1 white on navy-deep |
| **C · Filled** | `110deg, #2f7d32 → #1c5f96`, white text | `110deg, #a2c73b → #5aa0d8`, navy text | worst point 5.1:1 light · 4.7:1 dark |

- **The control gradient is its own pair, not the two brand colours.** Green meets `control-blue` (#3b82c4), a lighter blue. That is what keeps the middle clean: measured, `navy` has a relative luminance of 0.029 and `control-blue` 0.209, so a green→navy ramp drops to a dull `#5a7a4e` at hue 104° (the olive band), while green→control-blue stays at `#6ea480`, hue 140°, a clean sea green. It is not the hue that saves it, it is the lightness of the blue end. **This does not reopen the surface rule:** a surface gradient still carries one brand colour, and the two gradients are never swapped for each other.
- **The filled set has to be darkened on a light surface.** On the bright pair white text runs from 1.95:1 (green end) to 4.06:1 (blue end) and navy text fails at the blue end — no text colour survives the whole ramp. The deep pair `#2f7d32 → #1c5f96` keeps white above 5.1:1 everywhere, and its midpoint `#266e64` sits at hue 172°, well clear of olive.
- **On a dark surface the bright pair comes back**, because there the text is navy: `#a2c73b → #5aa0d8`, worst point 4.70:1. A lighter blue than #5aa0d8 is not needed; a darker one drops below 4.5:1.
- **Heights are unchanged:** 48 px base, 40 px dense (mouse only), 32 px inline; 44 px is the touch minimum. Focus is a 3 px ring with a 2 px gap — brand on light, green on dark.
- **Disabled** is a flat surface-tint fill with `#98a2b3` text on light, `#1b2d4f` with `#6b788f` on dark. A disabled control never carries a gradient.
- **The corner is 8 px — Decided (29 Sept 2026).** No exception to the radius ladder. What separates the contour button from an input is the line, not the shape: 2 px of gradient against the field's 1 px `line`. The full pill stays what the ladder says it is — a status chip or a dot — and a button shaped like one would empty that meaning. Measured on the live sites the same day: eight different radii on the public site, six on the planning tool; every one of them was an exception that looked reasonable on its own. The problem reporter's sign-in button changes from a pill to 8 px.
- **A button that has to shout uses set C**, not a rounder corner.
- **Consumer provides:** the label, and a control at least 44 px high.
