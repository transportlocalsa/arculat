# Agendă A5 2027 – határidőnapló

A 2027-es A5 határidőnapló tervei, a Design vászonról exportálva (2026-12-11), a betűhasználat a kézikönyv szerint javítva.

- Élő vászon (a projekt saját másolata): https://claude.ai/artifact/K1mPhRfa8NFr48CS2Gmnoy
- Eredeti vászon (2026-12-08): https://claude.ai/artifact/83gBmhGgryZZGDHyyYiQ8u

## Fájlok (oldalak szerint)
- Borító: `Main.dc.html` (A borító – az év mint buszvonal), `SpateA.dc.html` (A hátlap), `CopertaB.dc.html` (B borító – a falinaptár párja), `SpateB.dc.html` (B hátlap).
- Belső borító: `HartaLinii.dc.html` (hálózat), `ListaLinii.dc.html` (járatlista).
- Belső oldalak: `Date.dc.html` (személyes adatok), `An.dc.html` (éves naptár), `Sarbatori.dc.html` (ünnepnapok), `Notite.dc.html` (jegyzetek), `Saptamana.dc.html` + `S01dr.dc.html` (1. hét), `S53st.dc.html` + `S53dr.dc.html` (53. hét).
- `canvas.json` — a vászon tartalomjegyzéke; `ds/transportlocal/tokens.json` — a Design System tokenjei.

Ha a vásznon változik valami, ide is be kell hozni, és fordítva.

## Vektoros változat (`vektor/`)
- `pdf/` — minden lap külön PDF-ben, valódi méretben, teljesen vektoros (nincs benne pixelkép), a betűk beágyazva. Az összefűzött PDF egy fájlban adja a lapokat. CorelDRAW-ban: Fájl › Importálás vagy Megnyitás.
- `svg/` — ugyanezek SVG-ben, a betűk görbére alakítva (nem kell hozzá betűtípust telepíteni, de a szöveg így nem szerkeszthető szövegként).
- `elonezet/` — PNG előnézet.

A PDF-ek a vászonról készültek (2026-12-11). Ha a vásznon változik valami, újra kell exportálni.

## Hálózati térkép (első belső borító)
2026-12-11-től valódi várostérképen: a vonalak a weboldal hálózati adataiból (`retea-v459.json`), az utcák az OpenStreetMapből (`marosvasarhely-terkep.json.gz`) jönnek. Újragenerálás: `terkep-generalo/gen.py` (a feliratok helye a `labels.json`-ban). Plaza M = az European Retail Park megálló környéke.

A borító nyomdai sorrendben is megvan (`vektor/pdf/agenda-2027-borito-A|B-valtozat-4-oldal.pdf`): borító eleje, első belső borító (térkép), hátsó belső borító (járatlista), hátlap.
