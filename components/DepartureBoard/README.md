# Departure board

Real-time departures on screens at busy stops and terminals, in the dark theme so it stays readable at night and does not glare.

- **Consumer provides:** clock, rows of {route, destination (Romanian name; Hungarian name as a second line where it differs), minutes or *acum · most*, live or scheduled}, and at most one active disruption message in both languages.
- **Always dark:** wrap in `data-theme="dark"`; route badges `green` with navy numerals; destination `font-display` 600 at 26 px+; minutes right-aligned, tabular.
- **Live vs timetable:** the *live* icon (in `ok`) marks real-time predictions; rows without it are timetable times.
- **Disruption row:** `disruption` fill, `on-disruption` text, alert icon, Romanian then Hungarian; one line each.
- **Minimum sizes:** destination 26 px per 3 m viewing distance as a starting point. ⚑ Validate on the actual hardware (resolution, brightness, diacritics support).
- ⚑ The sample destinations are Romanian only until the approved Hungarian list arrives.
- **Don't** scroll text horizontally; rotate long messages between pages instead.
