# The Price is Flight

A small World of Warcraft: Forever addon for guessing Auction House prices on flight paths. Each game draws ten different items from a curated pool of over 250, with up to 1,000 points per round and a personal best to beat.

## Requirements

- World of Warcraft: Forever (interface 16001)
- [Auctionator](https://www.curseforge.com/wow/addons/auctionator), installed and enabled for Forever
- Recent Auctionator scan data for at least ten items in the curated pool

The game reads Auctionator's local cached prices; it does not scan the Auction House. Prices more than seven days old and items without usable prices are skipped. The price is per item, captured at the start of the round. Auctionator can store fractional copper when dividing a stack price; this addon rounds it to the nearest copper.

## Install

Copy the `ThePriceIsFlight` folder into your Forever client's `Interface/AddOns` folder, alongside `Auctionator`. Restart the game or run `/reload`, and enable both addons on the character selection screen. In Auctionator's Auction House tab, run a full scan to populate prices.

## Play

The window opens when you take a flight path and hides when you land. Closing it during a flight won't interrupt the game. Your current session stays in memory between flights, including your current round; it resets on logout or reload. High score and the automatic opening preference are saved across sessions.

- `/tpif` toggles the window at any time.
- Uncheck **Open on flights** to disable automatic opening. Landing still hides the window.
- Enter a per-item price in gold, silver and copper, then lock it in.
- Use **Hint (0 points)** for a broad price range when you're unsure. A hinted round earns no points; other rounds score normally. The results show how many hinted rounds you played and their excluded points.
- Prices and item tooltips are revealed only after you submit. Other addons or chat links outside this window may still show prices.

Points are `round(1000 × max(0, 1 − |guess − price| / price))`. A perfect guess earns 1,000; a guess at least 100% away earns zero.

## Manual testing in Forever

1. Enable Lua errors (`/console scriptErrors 1`), enable both addons, and run an Auctionator full scan. Open `/tpif`, start a game, and confirm item names and icons load.
2. Enter prices, including zero and an exact match, and check the reveal and score. Confirm item tooltips don't appear before submission and appear afterwards.
3. Play all ten rounds and check that items don't repeat, the results and high score are correct, and the high score survives `/reload`.
4. Begin a game during a flight, land, and confirm the window hides. Take another flight and confirm the same round returns. Close it mid-flight and reopen with `/tpif`.
5. Disable **Open on flights** and confirm the setting survives reload, the window stays closed on takeoff, and landing hides a manually opened window.
6. Disable Auctionator and reload: `/tpif` should explain the dependency. With no fresh prices, it should explain how to get them. If prices disappear during a game, the retry screen preserves the score.

## Development

The item pool, pricing adapter, game state, UI and flight detection live in separate Lua files. With Lua installed, run `lua tests/test.lua`, `lua tests/flight.lua`, and `lua tests/ui.lua` from the repository root. Tests cover scoring, price validation and game-state transitions; in-game behavior requires the Forever client.
