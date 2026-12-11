# Transport Local — arculati kézikönyv (Claude indító)

Ez a repó a Transport Local arculati kézikönyvének egyetlen forrása. A négy platform (honlap, Pilot, ROTA, panaszkezelő) ehhez igazodik.

## Mi hol van
- `README.md` — a teljes márkakönyv (angol).
- `osszefoglalo-hu.md`, `rezumat-ro.md` — tíz szabály magyarul és románul.
- `tokens.json`, `design-system.json`, `typography-metrics.md` — színek, betűk, méretek gépi formában.
- `components/` — komponensenként leírás (README.md) és minta (preview.html).
- `social/`, `strategy/` — közösségi média és arculati stratégia.
- `naptar/`, `agenda/` — a 2027-es falinaptár és A5 határidőnapló vásznainak exportja (élő vászon linkje a mappa README-jében).
- `logok/` — a platformokon használt logók és ikonok (a Pilot `public/arculat` mappájából).

Az élő, kattintható változat: https://claude.ai/artifact/E736PxwSb9ZzS81MZJM7rY (Design System). Ha ott változik valami, ide is be kell hozni, és fordítva.

## Szabályok
- A felhasználói szöveg (HU és RO) mindig magázó. Román elöl, magyar utána, azonos méretben.
- Képernyő- vagy arculatváltozás csak renderelt kép (valódi képernyőkép) és a tulaj jóváhagyása után.
- Nyomtatott és képernyős felület ugyanazokból a tokenekből; állapot = szín + szó + ikon (fekete-fehérben is érthető).
- Betűk szerep szerint: Plus Jakarta Sans főcím; Instrument Sans szöveg, táblázat, címke; Reddit Mono minden szám.
- Titok (jelszó, kulcs) Gitbe, naplóba, chatbe tilos.
- A git a NAS-on nincs a PATH-on: `/var/packages/Git/target/bin/git`.

## Nyitott
- A Pilotban mindenhol Plus Jakarta Sans van; szövegre Instrument Sans, számokra Reddit Mono kell (külön, jóváhagyott lépésben, képpel).
