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
- [ ] Size: bigger penalty for small QBs who are not elite producers (Lopez, Mensah, Sayin); smaller for elite producers (Kyler Murray)
- [ ] Breakout age: weigh it more, together with the other stats
- [ ] Deal-breakers: a non-elite producer with a deal-breaker stat (for example 0 size, very high behind-LOS share) should not climb on other strengths; a QB with no deal-breakers and elite traits should stand out
- [ ] Rushing floor relative to passing ability, with credit for rushing production against strong competition (SEC)
- [ ] Specific cases to check: Arch Manning (elite Y/A, AY/A, EPA, good breakout age and size) below Jared Curtis; Drew Mestemaker below Tyree Davis (West Florida); LaNorris Sellers (elite breakout age and rushing)

## Done
- [x] Team strength share of competition set to 0
