# Interface language

**Decided 27 Sept 2026.** Three products carry this identity on screen — the passenger website, the planning tool (ROTA) and the problem reporter — and they were speaking two different visual languages. Measured: the live site and the planning tool share one set of values (`#032f62`, 22 px corners, a `0 12px 28px rgba(15,23,42,.06)` shadow on everything, one typeface); the problem reporter and the new site design use the corrected brand values (`#122e60`, no shadow, three typefaces). This is the language they now share.

**Five rules**

1. **Depth has a job.** Content does not cast a shadow. Cards, tables and panels sit on the page and carry a 1 px line. Only what really floats — a menu, a dropdown, a dialog, a toast — gets a shadow, and there is exactly one shadow value in the system: `0 16px 40px rgba(11,26,54,.12)`.
2. **Radius follows the element's height, not its name** — under 72 px `8`, 72 px and over `16`, status chips and dots full, full-bleed bands and tables `0`. Every element in a row takes the value its tallest member gets. See *Corner radius* in the brand book for the full ladder and the social-sheet multiplier.
3. **Rules, not boxes.** A table has horizontal rules only — no grid, no outer frame, no striping. The header rule (`line-strong`) is stronger than the row rules (`line`). A table is read down a column; a grid fights that.
4. **Green is a signal, not a surface.** Green marks one thing on a surface. As text on white it is never used (1.95:1).
5. **Numbers are a face.** Every figure, time, date, route number and code is the technical face with tabular figures.

**Controls**

- Heights: **48 px** default everywhere · **40 px** only on a dense screen a mouse drives · **32 px** only inside a line of text. On touch nothing goes below 44 px.
- **Focus:** a 3 px ring with a 2 px gap — brand navy on light grounds, brand green on dark.
- The primary button is a solid fill; the gradient it may carry goes on its outline (`#a2c73b` into `#122e60`), never on the fill (see *Gradients*).

**Status pairs**

| Role | Surface | Ink | Line |
|---|---|---|---|
| Normal | `#eef4dc` | `#44640d` | `#cadb95` |
| **Warning — new** | `#fdf3d7` | `#8a5300` | `#e6c97a` |
| Disruption | `#fdf0ec` | `#b8300a` | `#f0c2b4` |
| Neutral | `#e8edf5` | `#122e60` | `#c9d4e6` |

The warning pair did not exist in the system: the planning tool had improvised a `#ffd21f` of its own. The *normal* pair is the brand green family: the separate `ok` (#006b54) was retired on 27 Sept 2026, because measured, the three status colours have almost the same lightness (0.104 · 0.112 · 0.123) and none of them separates by the property that survives colour blindness. Every status carries a word and an icon — colour never works alone.

**What changes in each product**

- **Planning tool (ROTA):** colours to the corrected values, the three typefaces, shadow only on what floats, tables without a grid.
- **Passenger website:** colours to the corrected values (already in the web handover), the three typefaces.
- **Problem reporter:** cards to `16`, buttons and chips to `8`, and the floating shadow back on menus.

**Consumer provides:** a light or dark theme surface, and the token layer named in *Colour*.
