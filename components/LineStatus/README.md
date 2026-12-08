# Line status

Service status per route on the website home page and in the app: one row per route, status word + icon + colour, details in both languages.

- **Consumer provides:** per route: ID, status (`ok`, `delay`, `disruption`, `planned`), and for any status other than ok, one sentence per language answering *what · where · when*; the update time.
- **States:** good service `ok` + check · delays `delay-ink` text / `delay` fill + clock · diversion or suspension `disruption` + alert · planned works `ink-heading` / `surface-brand` + info. Never colour alone.
- **Rows** with a problem get the matching tint (`delay-tint`, `disruption-tint`); sort problems to the top in production.
- **Words:** use the status list in the README's *Voice* section exactly, so web, app, screens and social say the same thing.
- **Themes:** follows the page theme (light / dark / high contrast); all pairs checked.
- Example data only — streets and dates are illustrative.
