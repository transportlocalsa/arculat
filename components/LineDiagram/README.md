# Line diagram

A strip map of one route: stops in order, the current stop marked, interchange routes under each stop. Used above vehicle doors, on stop panels and on the web.

- **Consumer provides:** ordered stop list with Romanian (official) and Hungarian (approved list) names, index of the current stop (or none on a stop panel), interchange routes per stop, direction (terminus).
- **Line:** `navy`, `line-route` (6 px) on screens, 4 mm printed. Stops: white fill, navy 3 px outline; termini 4 px and bold labels. Passed stops (vehicle screens): line in `line-strong`.
- **You are here:** `green` dot on a `navy` halo — the only place green marks information, and it never stands alone on white.
- **Labels:** DIN / `font-display` 500; rotate 40° only when horizontal labels do not fit; never smaller than 12 px on screen or 10 pt printed. Hungarian name as a second line in `accent-ink` where it differs; ⚑ the sample shows Romanian names only until the approved list arrives. ⚑ Test rotated vs horizontal with older riders.
- **Heading:** route badge + direction in both languages (*Spre / Irány*).
- **Why:** the manual's green line on white (p.20) is 1.95:1, below the 3:1 needed for graphics that carry meaning.
