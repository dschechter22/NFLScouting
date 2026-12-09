# My Scout roadmap

Requests recorded 2026-12-08. Status is updated as items ship.

## Accounts and saved views (per login)
Stored per user in the user_data table (supabase/user_data.sql), including each login's own model settings and tier cutoffs; the shared app_state settings are only the starting point for a new login.
- [x] Separate "My Board" tab, apart from the overall stats board
- [x] My Board uses the main board stat layout (Stats for picker, Scores or Raw), notes column, Tier button per row, tier breaks added at top
- [x] Player card notes and scouting report (saved per user)
- [x] Not draft eligible players listed in their first eligible class (HS year + 3)
- [x] Start screen with My Board, All, position boards and the guide; Glossary has a How to use tab
- [x] My Boards: position view, scrolling, Tier and remove beside the player, Delete tier, Tiers from grades, grade tier editor, position-specific imports
- [x] Columns menu (hide or show stat columns per position); nav counts follow filters and the board shown
- [x] Tags under the position line, denser board, font and text size in Settings
- [x] Draft boards: create as many as you want, each with a name (for example "Draft board 2026")
- [x] Draft boards: drag players up and down, not just sort
- [x] Draft boards: tier breaks (defaults: Generational 102, Elite 98, Top 10 pick 90, Round 1 85, Round 2 80, Day 2 70, Day 3 55, UDFA; tag boosts can push grades above 100)
- [x] Default tags for drafted QBs 2019 to 2026 and the 2027 class
- [x] Draft boards: choose which players are on them
  - [x] Add one player from his row or profile ("Add to draft board")
  - [x] Select several players and add them at once
  - [x] Import a whole draft class
  - [x] Import all favorites, or all favorites from one draft class
- [x] Favorites: a star next to a player's name
- [x] Saved weights: save model weights in named slots, and export or import them as a file
- [x] Tags: default tags plus your own
  - Defaults: Elite arm, Elite athleticism, Plus arm, Plus athleticism, Weak arm, Poor athleticism, Plus leadership, Plus creation OOS, Poor creation OOS (OOS = out of structure)
  - Plus arm and Plus athleticism give a grade boost (size to be agreed) (set: Elite arm +4, Plus arm +2, Elite athleticism +3, Plus athleticism +1, Weak arm and Poor athleticism -3, creation OOS +/-3, Plus leadership +2 (Weak arm, Poor athleticism -3); one tag per tool; editable on My Board)
- [x] Automatic "Not draft eligible" tag (fewer than 3 years since high school from high school class or date of birth; otherwise fewer than 3 seasons logged by PFF)
- [x] Filter on tags (+ Filter, "has" or "does not have")
- [x] Weight Lab: tag grade boosts, included in its fit and ranking, saved with Apply
- [x] Default tags for everyone (shared, loaded as default_tags rows), each login can change them; Restore default tags for one player, selected players or the whole board
- [x] Default tags loaded for 76 drafted QBs (2019 to 2026 classes, tag_proposals.md as confirmed)

## Look and feel
- [x] Rename "Scouting Board" to "My Scout"
- [x] Accent color choice in Settings: green, blue, purple, yellow, orange, red (light and dark mode for each)

## Board and filters
- [x] Pages of 20, 50, 100 or 200 players with Previous and Next
- [x] Keyboard: arrows move, space selects, Enter opens
- [x] Select all (across pages) and Select draft eligible
- [x] Toggle stats between percentile scores and raw numbers, for passing, production and rushing (rushing shows rush yards)
- [x] Filters work on raw numbers (for example "Y/A (raw) greater than 8.5"); raw filters are always available
- [x] "Clear all filters" button
- [x] Filter wording: "greater than" and "less than" instead of "at least" and "at most"

## Model
- [x] Bo Nix and Jaxson Dart grade too low for their production: find why (age?) and fix
  - Found: Nix loses about 1 SD to the behind-LOS penalty (Oregon screens) and 0.5 to the age-23 penalty. Age penalty removed (v46); behind-LOS penalty kept in full by choice. Nix 72 to 75. Dart is 12th of all QBs at 87.7, close to his pick.
- [x] Size: bigger penalty for small QBs who are not elite producers (Lopez, Mensah, Sayin); smaller for elite producers (Kyler Murray)
  - Shipped in v46: size weight 90, scaled by the overall grade (3x at 85 or less, 0.5x at 89+). Mensah 84 to 82, Sayin 80 to 77, Lopez 83 to 80, Young 92, Murray 90 to 87.
- [x] Breakout age: weigh it more, together with the other stats
  - Weight 50 (from 25), shipped in v46. Fixed a bug: breakout age counted tiny samples (Sellers' 4-pass 2023 season).
- [ ] (Discussing) Deal-breakers: a non-elite producer with a deal-breaker stat (for example 0 size, very high behind-LOS share) should not climb on other strengths; a QB with no deal-breakers and elite traits should stand out
  - Deal-breaker penalty added in Settings (off): it lowers draft fit at every setting tested (AUC 0.927 to 0.918 or lower).
- [ ] Rushing floor relative to passing ability, with credit for rushing production against strong competition (SEC)
- [ ] Specific cases to check: Arch Manning (elite Y/A, AY/A, EPA, good breakout age and size) below Jared Curtis; Drew Mestemaker below Tyree Davis (West Florida); LaNorris Sellers (elite breakout age and rushing)
  - Under the current defaults Arch (65.7) is above Curtis (59.7) and Mestemaker (64.9) above Ty'ray Davis (63.1); no Tyree Davis (West Florida) in the data. Sellers never reached an 80 pass grade on 150+ attempts, so he has no breakout.

## Done
- [x] Team strength share of competition set to 0

## WR (v1 shipped)
- [x] PFF receiving 2018 to 2026 loaded as compact WR seasons (50+ routes; 150+ routes to be graded), with team shares from every receiving row
- [x] WR bio: date of birth and draft slot (nflverse, then CFBD), recruiting class (CFBD), roster height and weight
- [x] Model: yards per route run leads (weight 150), PFF route grade 100, YAC/rec 40, dominator 20, drops 10, contested catch 10, breakout age 10, weight 60; FCS x0.6, Group of 5 x0.8; age multiplier 20. Fit against draft slot (2019 to 2026 classes): drafted AUC 0.94, round 1 AUC 0.985, rank correlation 0.58
- [x] WR tags (no boost yet): speed, route running, hands, contested catch, YAC, release
- [ ] WR default tags and tag boosts
- [x] WR model refit to NFL production (best season receiving yards per game, 2019 to 2025 classes): YPRR 200, route grade 100, dominator 60, breakout age 80 (15% dominator), contested catch 10, age +/-60%, size/YAC/drops 0. Late-round hit AUC 0.52 to 0.60
- [x] WR ages: 95% of graded WRs (date of birth, recruiting class by roster link or name, JUCO class, or an estimate from the first college season)
- [x] WR v2 (state v50): drops, contested catches, avoided tackles and YAC measured against expectation for the WR's target depths (PFF depth splits, aDOT before 2019) and shrunk by volume; weights refit to NFL production plus draft slot: YPRR 250, route grade 100, dominator 40, contested 20, drops 20, size 20, aDOT 20, avoided tackles 10, breakout 80, age +/-40%; grades bend toward 100 above 85 (no ties at 100)
- [x] Tested and not adopted: peak/sustained two-path for WRs (no better than best + final), middle aDOT (no signal), raw drop rate (runs backwards: better WRs see more deep targets)
- [x] WR archetypes from usage and skills (Complete, Slot, Vertical X, Field stretcher, RAC weapon, Screen and gadget, Contested catch winner, Possession, Balanced outside): board column, filter, player page, glossary
- [x] Stat tags, no boost: Elite/Plus/Poor route running (career route grade +2/+1/-1 SD), Elite/Plus athlete (nflverse combine)
- [x] WR rows trimmed to players with a 20-catch season (3,381 players, 8,900 seasons)
- [x] WR v51: breakout weight 160, small-WR size penalty (3 pts per SD under average size, full at grade 80, gone by 90) in place of the size weight, level of play FCS x0.8 and Group of 5 x0.9
- [x] Tested and not adopted: size bonus for big WRs (hurts late-round ranking: big undrafted WRs rise too), best season counting more than 50%, YAC share of yards as a negative (no signal; high-YAC 80+ WRs hit more often)
- [x] WR v52: competition from each team's full schedule (opponents' Sports-Reference adjusted pass defense, same source as the QB competition), up to +/-30% per season at 2 SD, FCS x0.7; replaces the flat Group of 5 discount. Fit 2.520 to 2.580, holds in both halves of the data
- [x] Big 12 discount x0.9 tried in v53 and removed in v54 (it also cut CeeDee Lamb). Per-conference multipliers for every conference tested and rejected: fit on one half, they made the other half worse.
- [x] Earlier note: Big 12 discount x0.9 (confMult): still adds a little on top of the schedule (2.580 to 2.592); Big 12 schedules rate about average for Power 4 by pass defense, so the cause is unclear
- [ ] QB archetypes
- [ ] QB rows: skip players who never threw 100 passes in a season (about half the passing rows); needs a check that QB grades do not move
- [ ] Combine for 2027 prospects (after the February 2027 combine); pro days are not in nflverse
- [ ] PFF data for BYU, Liberty and New Mexico State 2018 to 2022 is missing (no receiving or passing): Puka Nacua, Zach Wilson, Malik Willis
- [ ] Combine testing (40 time) if a source is added

## WR v55 (fit on the 2020-2025 classes, checked in both halves)
- [x] RAS-style athletic score (0-10, drill percentiles vs every combine WR since 2000, no size), weight 80; untested after the combine = 4
- [x] Size stat uses height and weight; small-WR penalty (3 pts per SD) at every grade
- [x] FCS seasons x0.8 (was x0.7)
- [x] Breakout in the first season of the data at 20+ = unknown, not late (stopgap until 2014-2017 PFF data is loaded)
- Rejected: aDOT penalty, multiplier cap, one-season penalty, lightweight penalty, harsher untested/poor-testing penalties, weight-only size, full weight refit (overfit to 2018-21)
- [ ] Load 2014-2017 PFF WR seasons (fixes 2019-2021 class breakout ages properly)
- [ ] Load 2027 combine results after the combine

## WR v56
- Done: athletic score on a fixed scale (mean 5, SD 2), weight 160, untested WRs left out (v55's imputed 4s shrank the SD to 0.81 and maxed out decent testers). 2020-22 / 2023-25 objective: 2.8707 / 2.6321 (no athletic score: 2.8550 / 2.6110).
- Rejected: linear slot penalty (cfg.slotAdj, removed, waived for elite YPRR and route grade). Helps the 2020-22 classes only with a 70%+ threshold, and hurts 2023-25 at every setting (Parker Washington, Josh Downs, Egbuka and Waddle produced from the slot). The YPRR waiver also spares Tutu Atwell and Jaelon Darden (4.3 YPRR misses).

## WR v57
- Done: slot ceiling (cfg.slotCap). Over 75% slot and above 80: keep 50% of the grade above 80 (25% over 85% slot); the cut starts at 75 when career route grade < 85 or AVT over expected < 0; waived for career YPRR > 3.5 and route grade > 90. 2020-22 / 2023-25: 2.8928 / 2.6333 (v56 2.8707 / 2.6321). A floor of 70 hurt 2023-25 (Parker Washington).

## WR Alpha type
- Done: Alpha archetype, checked first: a 150+ route season with YPRR > 2.5, AVT over expected > 0, aDOT 8+, DOM 25%+ or route grade > 88; plus 180+ lb and model grade 80+. 23 WRs; 14 of 17 with NFL data reached 55+ yds/game (misses Bateman, Ross, Wallace, all injury-affected).
- Rejected: +3 SD Complete exception (Alpha covers JSN), teammate-adjusted breakout, less age double-counting (both split the 2020-22 and 2023-25 halves).
