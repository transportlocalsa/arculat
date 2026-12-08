# Feed rhythm and drift checklists

Run this file before a post is scheduled. The feed rules decide what the next post may look like. The two drift checklists catch the two ways the system failed in the stress test: posts that read as a **campaign**, and posts that read as **SaaS, a dashboard or a developer tool**.

## Feed rhythm rules

Check them with `qa.feed_sheet(qa.interleave(paths), 'feed.jpg')`: pass the last 9 published tiles plus the planned ones, on the 3:4 grid.

| # | Rule | Enforced |
|---|---|---|
| 1 | **Alternate the grounds**: paper / deep / photo (green is rare, see 2). Never more than **3 consecutive posts on the same base**; aim for ≤ 2 | by hand in the feed; in code inside carousels and reels (`rhythm_audit`, `audit_reel`) |
| 2 | **Green `active` tile: at most 1 in every 9 grid tiles, never adjacent** (not side by side, not above or below in the 3-column grid). Reel covers count as tiles | by hand |
| 3 | **Never the same layout with the same place or hero value twice in 10 posts.** Tested: *Ați uitat ceva în autobuz?* repeated the place, the hours and the layout of *Unde depuneți cererea* | by hand |
| 4 | Inside a carousel or reel: ≤ 3 consecutive slides or frames on the same base; ≤ 2 flat statement slides in a row; ≤ 2 cards per reel, never back to back | in code |
| 5 | The same real face at most once in 10 posts | by hand |
| 6 | Data and practical posts change their hero form from post to post: unit chart, bars, range, A \| B, then → now, numerals, date, place, tick boxes, hours, before → after | by hand |
| 7 | Service posts (disruption, update, planned works, timetable, holiday) are never held back for the rhythm. Repair the rhythm around them *(carried over)* | — |
| 8 | At most one non-service post a day, and none on a day with a major disruption *(carried over; ⚑ proposed, adjust to staff capacity)* | — |
| 9 | Weekly slots ⚑ proposed: Monday how-to or tickets · Wednesday people or fleet · Friday series or travel rules | — |

A feed linter for rules 1–3 and 5 does not exist yet (OPEN — decision).

## NO-CAMPAIGN checklist

A public-service feed informs and explains. It does not sell, rally or blame. Answer every line with *no* before publishing.

| # | Does the post… | The rule that prevents it |
|---|---|---|
| 1 | accuse or blame a group? (*Mașinile parcate în stație întârzie tot autobuzul*) | **Public-issue posts state the benefit, never accuse.** Rewritten as *O stație liberă înseamnă o urcare sigură · A szabad megálló biztonságos felszállást jelent* |
| 2 | set a slogan on flat colour? | Thank-you and seasonal content **shows the work** (real footage of people on shift). At most one key-thought card per reel, on **paper** (`quote_card(bg=paper)`) |
| 3 | use exclamation marks, all-caps sentences, emoji or flags? | Sentence case. Caps only in the technical layer. No exclamation marks, no decorative emoji, no flags |
| 4 | pair the lockup with a slogan? | Posts carry the emblem only. The lockup appears only on a reel outro and never with a slogan |
| 5 | use green as a promotion ground (deadline, price, Europe, thank-you)? | `active` green: ≤ 1 in 9 tiles, only for a real launch or the one event that earns it. Deadlines go on deep with a practical tip |
| 6 | set a target or call to action (*"one more trip and we reach the EU average"*)? | Europe and country content = **one comparison + a named source**. No targets, no calls to action. Campaign-week names go in the caption |
| 7 | brand a series like a campaign (campaign tag, own colour, own logo)? | A series is identified by its type code + number and a caption line. The green Campaign template is retired (⚑ decision to confirm) |
| 8 | use decoration: gradient-as-decoration, badges, swooshes, clip-art, TV bars? | Scrims only where they serve legibility. The lower third is a rule + type, with no bars or logo bug |
| 9 | push a button-style CTA? | A CTA is a plain sentence after a hairline (reel outro), or a link in the caption |
| 10 | promise a service change that is not verified? | Service-change claims need the `INFO` type and a verified source, checked by a second person (not yet in code) |
| 11 | put words in someone's mouth? | No invented quotes: use a key-thought card. Quotes only with written consent |

## NO-SAAS checklist (SaaS, app, dashboard, developer tool)

| # | Does the post… | The rule that prevents it |
|---|---|---|
| 1 | set a sentence, a headline or a list in monospace, or use code-like labels? | The one monospace is the technical layer: Reddit Mono caps + tabular figures for numbers, dates, codes, sources and small labels, ≤ 10 % of the type. Outside it there is no monospace |
| 2 | look like a dashboard (legend, gridlines, axes, KPI tiles, rounded cards)? | One chart per post, no legend, direct labels, 4 coarse ticks only on range posts, at most one figure pair carrying *vs* or →. The data headline is a sentence with a verb and a finding |
| 3 | look like a Gantt chart or sprint board (floating pills + gridlines)? | Ranges: ≤ 3 in the compact layout; beyond that, a **ranked list** (sorted, short bars, no grid) |
| 4 | look like app onboarding (dark UI palette, numbered steps + screenshot, coordinates)? | **How-to = paper + ≥ 1 real photo**. No tech frame, route cover or coordinates. Never more dark slides than paper slides (`GENRES['howto']`, `rhythm_audit`) |
| 5 | show coordinates or tick rulers on an instruction? | Coordinates and rulers are allowed only on mechanism slides ("how the system works") |
| 6 | show device mock-ups, UI screens, neon, "AI" imagery? | Show a real phone in a real hand at a real stop (photo required). Use transit-map language only: route line, stations, bus dot, dashed accuracy radius |
| 7 | use icons, cards or UI chrome for practical information? | One typographic hero per post: numeral, date, place, tick boxes, hours, before → after |
| 8 | show a "NEW" pill, badge or button? | The kicker label `Nou · Új` in the technical layer, on `active` mode only |
| 9 | claim product features? | Say only what is verified. Tracking = *near real time, not to the second*. No ETA or update interval claimed |
| 10 | stay dark from start to end? | ≤ 3 consecutive slides on one base. Every tech carousel includes a paper or photo slide |

## FINAL QUALITY TEST

The 13 questions of the brief, answered against the delivered files (QA re-run 22.09.2026: `sheets/readability_*`, `sheets/final_*`).
Verdicts: **PASS** · **PASS WITH CONDITIONS** · **NOT YET**.
⚑ The re-run was made with the old typefaces. Questions 1, 4, 5 and 7 must be re-checked after the change to Plus Jakarta Sans, Instrument Sans and Reddit Mono; the sizes quoted below are the generators' values (see `02` for the reconciliation with `SPEC.md`).

| # | Question | Verdict | Evidence / missing piece |
|---|---|---|---|
| 1 | Can I immediately recognise the brand in a mixed feed? | PASS | `final_contact_mixed.jpg` / `final_feed_mixed.jpg`: 18 posts from six families share the paper · deep · navy · green palette, one headline face (⚑ the sheets show the old face; re-render with Plus Jakarta Sans), one green signal, the emblem signature and the technical layer. |
| 2 | Do different topics have different emotional temperatures? | PASS | Four statement modes (photo, dark, active, paper) and four video modes (identity, technology, personal, city) — e.g. the older passenger (warm, photo) vs "Orarul îl decide ADI" (dark, factual) vs Mobility Week (active). |
| 3 | Does photography feel real? | NOT YET | Rules are real (documentary only, keep-clear boxes, consent in code), but the library is six 2023 photos, three with pandemic masks, no model releases on file; 11 required shots are missing (`03`). Photo-led, personal and share posts wait for them. |
| 4 | Can the content be read comfortably on a phone? | PASS WITH CONDITIONS | Minimums raised 15 % for the older audience (headline 76, body 46, subtitle 60, metadata 36 on 1080 ⚑ the canvas sets metadata at 30, `02`; ×1.78 on 1920). QA: statement 70 texts, 0 failures; the reel/carousel/data failures are documentation sheets (safe-zone diagram, data-rules sheet) and 42 px data labels that the checker classes as body. Condition: test one phone screenshot per family on a real phone with older readers. |
| 5 | Does the system support very short and moderately long copy? | PASS | Copy-fit ladder L → M → S → XS ⚑ (old ladder; re-measure, `02`) → short copy → split crop / move to caption → carousel → rewrite; Hungarian compounds break via `wrap_hu`; long-copy test sheet in the carousel family; 16:9 = one language per file. |
| 6 | Does it avoid looking like a political campaign? | PASS WITH CONDITIONS | NO-CAMPAIGN checklist; public-issue rule (state the benefit, never accuse — S07 before/after); green ≤ 1 tile in 9; no giant face + slogan. Condition: the checklist is run by a person; nothing enforces it in the feed yet. |
| 7 | Does it avoid looking like SaaS? | PASS | Monospace only in the technical layer (Reddit Mono, ≤ 10 % of the type ⚑ re-check after the typeface change); no cards/dashboards; how-to content uses paper + real photo (rule in code); data has no legends, grids or KPI tiles. |
| 8 | Does it avoid generic AI imagery? | PASS | Only real photos or labelled placeholders with a precise brief; robots, brains, holograms, stock smiles and flags are excluded in the photo rules. |
| 9 | Does the logo remain recognisable without dominating? | PASS | Emblem only, 76 px bottom-right (reverse / colour / on-green), omitted on mid-video frames; the full lockup appears only on video outros. |
| 10 | Can a designer produce tomorrow's post from these assets? | PASS WITH CONDITIONS | Editable SVG masters with live text, layer ids and image slots; step list in `01`. Condition: the generators are Python — either name who runs them or rebuild the masters as locked templates for non-technical staff (decision). |
| 11 | Can a video editor use the Reel system without inventing a new design? | PASS WITH CONDITIONS | 13 components, subtitles A/B/C, exact safe zones, card and rhythm rules, covers with grid crops. Condition: the components are still frames (SVG); a motion/timing spec for the editing software is not built. |
| 12 | Can data be shown clearly without building a dashboard? | PASS | Six archetypes, one insight each, six-layer hierarchy, capacity table (4 bars, 3 ranges, else ranked list/carousel), approx/comparison as content fields, short citation + caption. |
| 13 | Can 10–20 pieces appear together without looking repetitive? | PASS WITH CONDITIONS | The 18-post mixed feed alternates photo, paper, dark, green, data, people and reel covers. Condition: two posts in the sample share one topic ("Primul drum singur…") — the 10-post no-repeat rule must be checked by hand until a feed linter exists. |

Result: **7 PASS · 5 PASS WITH CONDITIONS · 1 NOT YET (photography).** Type-led posts (paper, dark, data, practical) can go into production once their facts are verified; photo-led, personal and share posts wait for the photo commission.
