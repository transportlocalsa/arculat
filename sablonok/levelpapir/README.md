# Fejléces levélpapír (Excel) — Antet TL

Két makrós Excel-sablon a Transport Local fejléces leveleihez és táblázataihoz, A4-es méretben.

| Fájl | Tájolás | Fejléc képe |
|---|---|---|
| `Antet_TL_-_A4_vertical.xlsm` | álló | `kepek/antet-a4-allo.png` + `kepek/antet_contact.png` |
| `Antet_TL_-_A4_orizontal.xlsm` | fekvő | `kepek/antet-a4-fekvo.png` + `kepek/antet_contact.png` |

A `kepek/` mappában lévő képek a sablonokba ágyazott fejléc- és lábléc-képek kicsinyített másolatai, átnézéshez. Az eredeti, nyomdai felbontású képek az `.xlsm` fájlokban vannak (`xl/media/`).

## Mit tud a sablon

- **Fejléc csak az első oldalon:** bal oldalt az embléma, a „TRANSPORT LOCAL / TÂRGU MUREȘ” felirat, a zöld vonal és a cégadatok (ORC, EUID, CUI, alaptőke); jobb oldalt a cím, a telefonszám, az e-mail és a honlap.
- **Lábléc csak az utolsó oldalon:** cégnév, cím, telefon, e-mail, honlap.
- **Oldalszám minden oldalon**, jobbra lent, „2 / 5” formában.
- A beépített makró (`TL_Subsol`) nyomtatáskor vagy PDF-mentéskor egy ideiglenes másolatot készít, és azon állítja be az oldalakat. Az eredeti munkalap nem változik.

## Használat

1. Nyissa meg a megfelelő `.xlsm` fájlt, és engedélyezze a makrókat.
2. Töltse ki a munkalapot.
3. Nyomtatáskor (Ctrl+P) egy kétnyelvű ablak jelenik meg:
   - **Igen / Da** — nyomtatás,
   - **Nem / Nu** — PDF mentése,
   - **Mégse** — semmi nem történik.
4. A két művelet közvetlenül is indítható: Alt+F8 → `TL_Tiparire` (nyomtatás) vagy `TL_SalvarePDF` (PDF).

Makrók nélkül (például Excel Online-ban vagy LibreOffice-ban) a fejléc az első oldalon megjelenik, de a lábléc-kép minden oldalra rákerül.

## Makró forrása

A makrók szövege a `makro/` mappában van, hogy Gitben követhető legyen a változás:

- `makro/TL_Subsol.bas` — a fő modul (fejléc/lábléc kezelése, nyomtatás, PDF).
- `makro/ThisWorkbook.cls` — a munkafüzet `Workbook_BeforePrint` eseménye, ez hívja a fő modult.

A két `.xlsm` fájlban ugyanez a makró van (ellenőrizve, 2026. december 8.). Ha a makró változik, mindkét sablonba be kell importálni, és ide is be kell hozni.

## Eltérések a kézikönyvtől (nyitott kérdések)

A sablonok a mostani állapotukban kerültek a repóba, változtatás nélkül. Az alábbiak nem egyeznek a kézikönyvvel (`README.md`, *Letterhead* sorok), ezekről a tulajdonos dönt:

1. **Oldalmargók:** a sablonban 16,3 mm oldalt, 62 mm felül; a kézikönyv 35 mm oldalmargót és 49,5 mm fejlécet ír.
2. **Szövegbetű:** a munkalap alapbetűje Calibri 11; a kézikönyv szerint Instrument Sans (levélnél 12 pt, 1,6 sorköz).
3. **Oldalszám:** Arial Bold 8 pt; a kézikönyv szerint lábléchez Reddit Mono 600, legalább 9 pt.
4. **Telefonszám:** a sablon a 0265 269 077-et használja. A régi kézikönyvben a levélpapíron más szám szerepelt (lásd `strategy/02-audit.md`, G12); ha ez a jelenlegi szám, a G12 lezárható.
5. **Nyelv:** a fejléc és a lábléc csak román. A kétnyelvűségi szabály (román elöl, magyar utána) a hivatalos cégadatokra nem feltétlenül vonatkozik; ezt érdemes rögzíteni.
