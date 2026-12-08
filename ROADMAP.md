# My Scout roadmap

Requests recorded 2026-12-08. Status is updated as items ship.

## Accounts and saved views (per login)
- [ ] Separate "My Board" tab, apart from the overall stats board
- [ ] Draft boards: create as many as you want, each with a name (for example "Draft board 2026")
- [ ] Draft boards: drag players up and down, not just sort
- [ ] Draft boards: tier breaks
- [ ] Draft boards: choose which players are on them
  - [ ] Add one player from his row or profile ("Add to draft board")
  - [ ] Select several players and add them at once
  - [ ] Import a whole draft class
  - [ ] Import all favorites, or all favorites from one draft class
- [ ] Favorites: a star next to a player's name
- [ ] Saved weights: save model weights in named slots, and export or import them as a file
- [ ] Tags: default tags plus your own
  - Defaults: Plus arm, Plus athleticism, Weak arm, Poor athleticism, Plus leadership
  - Plus arm and Plus athleticism give a grade boost (size to be agreed)

## Look and feel
- [x] Rename "Scouting Board" to "My Scout"
- [x] Accent color choice in Settings: green, blue, purple, yellow, orange, red (light and dark mode for each)

## Board and filters
- [x] Toggle stats between percentile scores and raw numbers, for passing, production and rushing (rushing shows rush yards)
- [x] Filters work on raw numbers (for example "Y/A (raw) greater than 8.5"); raw filters are always available
- [x] "Clear all filters" button
- [x] Filter wording: "greater than" and "less than" instead of "at least" and "at most"

## Model
- [ ] Bo Nix and Jaxson Dart grade too low for their production: find why (age?) and fix
  - Found: Nix loses about 1 SD to the behind-LOS penalty (Oregon screens) and 0.5 to the age-23 penalty. Removing the age penalty raises draft fit (AUC 0.916 to 0.927); awaiting approval. Dart is 12th of all QBs at 87.7, close to his pick.
- [ ] Size: bigger penalty for small QBs who are not elite producers (Lopez, Mensah, Sayin); smaller for elite producers (Kyler Murray)
  - Size scaling by best pass grade added in Settings (off). It barely moves Mensah or Sayin, because each had a 92 pass-grade season; fit gain is small (rho +0.005).
- [ ] Breakout age: weigh it more, together with the other stats
  - Weight 50 (from 25) raises rho 0.537 to 0.545 alongside the age change; awaiting approval. Fixed a bug: breakout age counted tiny samples (Sellers' 4-pass 2023 season).
- [ ] Deal-breakers: a non-elite producer with a deal-breaker stat (for example 0 size, very high behind-LOS share) should not climb on other strengths; a QB with no deal-breakers and elite traits should stand out
  - Deal-breaker penalty added in Settings (off): it lowers draft fit at every setting tested (AUC 0.927 to 0.918 or lower).
- [ ] Rushing floor relative to passing ability, with credit for rushing production against strong competition (SEC)
- [ ] Specific cases to check: Arch Manning (elite Y/A, AY/A, EPA, good breakout age and size) below Jared Curtis; Drew Mestemaker below Tyree Davis (West Florida); LaNorris Sellers (elite breakout age and rushing)
  - Under the current defaults Arch (65.7) is above Curtis (59.7) and Mestemaker (64.9) above Ty'ray Davis (63.1); no Tyree Davis (West Florida) in the data. Sellers never reached an 80 pass grade on 150+ attempts, so he has no breakout.

## Done
- [x] Team strength share of competition set to 0
