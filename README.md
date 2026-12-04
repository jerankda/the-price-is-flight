# The Price is Flight

A small World of Warcraft: Forever addon for guessing Auction House prices while you're on a flight path. Pick a price, lock it in, and see how close you came.

![The Price is Flight open during a flight path in World of Warcraft: Forever](docs/images/in-flight.png)

## How it works

Each game has 10 rounds drawn from a curated pool of over 250 items. Guess the price of one item in gold, silver and copper. After you lock in your guess, the addon reveals Auctionator's cached price, your percentage deviation and your points.

- Earn up to **1,000 points per round** and try to beat your personal best.
- Need a starting point? **Hint (0 points)** shows a broad price range. That round won't add points to your score; the others still count. The results show your hinted rounds and the points excluded.
- The window opens when you take a flight path and hides when you land. Your game stays in progress between flights.
- Type **`/tpif`** to open or close the window manually. Uncheck **Open on flights** to disable automatic opening.

Your high score and auto-open preference are saved across sessions. An unfinished game lasts until you log out or reload the UI.

## Requirements

- World of Warcraft: Forever (interface 16001)
- [Auctionator](https://www.curseforge.com/wow/addons/auctionator), installed and enabled for Forever
- Recent Auctionator prices for at least 10 items in the pool

The addon uses Auctionator's local cached prices; it does not scan the Auction House. It skips missing or invalid prices and prices more than seven days old. Each round uses the per-item price captured when the round starts. Fractional copper prices are rounded to the nearest copper.

## Installation

1. Install and enable the Forever version of [Auctionator](https://www.curseforge.com/wow/addons/auctionator).
2. Copy the `ThePriceIsFlight` folder from this repository into your Forever client's `Interface/AddOns` folder, alongside `Auctionator`.
3. Restart WoW or type `/reload`. Check that both addons are enabled on the character selection screen.
4. Visit an Auction House, open Auctionator's tab and run a **Full Scan** to populate its price cache.
5. Take a flight path or type `/tpif` to start playing.

If the addon says there aren't enough fresh prices, run another Auctionator scan. Prices and item tooltips in the game window are revealed only after you submit; other addons and chat links may still show prices elsewhere.

## Scoring

An unassisted round uses:

```text
points = round(1000 × max(0, 1 − |guess − price| / price))
```

A perfect guess earns 1,000 points. A guess that's at least 100% away from the price earns zero. Hinted rounds always add zero points. The percentage is relative to the actual price: guessing 1 copper when the price is 40 copper is 97.5% off.

## Development and testing

The item pool, pricing adapter, game state, UI and flight detection live in separate Lua files. With Lua installed, run these from the repository root:

```sh
lua tests/test.lua
lua tests/flight.lua
lua tests/ui.lua
```

The tests cover scoring, price validation, game states, flight transitions and a UI smoke test. To check changes in Forever:

1. Enable Lua errors with `/console scriptErrors 1`, run an Auctionator full scan and start a game with `/tpif`.
2. Check names and icons, submit guesses, and confirm item tooltips are hidden before the reveal.
3. Use a hint in one round and verify it earns zero points; finish all 10 rounds and check the results and saved high score.
4. Land during a game and take another flight to check that the window hides and the same round returns.
5. Test the auto-open checkbox, `/tpif`, missing Auctionator and an empty or stale price cache.
