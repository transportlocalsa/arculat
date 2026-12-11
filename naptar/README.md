# Calendar triptic 2027 – háromtömbös falinaptár

A 2027-es háromtömbös falinaptár tervei, a Design vászonról exportálva (2026-12-11), a betűhasználat a kézikönyv szerint javítva.

- Élő vászon (a projekt saját másolata): https://claude.ai/artifact/Fbf9fH5kxV17bBPZdzYMGe
- Eredeti vászon (2026-12-08): https://claude.ai/artifact/TMW1uWhZT6hMWjKuAewdpJ

## Fájlok
- `canvas.json` — a vászon tartalomjegyzéke (lapok sorrendje, mérete, címe).
- `Main.dc.html` — 1. lap (2027. január) és egyben a havi lap sablonja; a `F2027-02…12.dc.html` lapok ezt hívják `month` paraméterrel.
- `ds/transportlocal/tokens.json` — a Design System tokenjei abban az állapotban, ahogy a vászonra kerültek.

Ha a vásznon változik valami, ide is be kell hozni, és fordítva.

## Vektoros változat (`vektor/`)
- `pdf/` — minden lap külön PDF-ben, valódi méretben, teljesen vektoros (nincs benne pixelkép), a betűk beágyazva. Az összefűzött PDF egy fájlban adja a lapokat. CorelDRAW-ban: Fájl › Importálás vagy Megnyitás.
- `svg/` — ugyanezek SVG-ben, a betűk görbére alakítva (nem kell hozzá betűtípust telepíteni, de a szöveg így nem szerkeszthető szövegként).
- `elonezet/` — PNG előnézet.

A PDF-ek a vászonról készültek (2026-12-11). Ha a vásznon változik valami, újra kell exportálni.
