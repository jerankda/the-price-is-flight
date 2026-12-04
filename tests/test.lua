local ns = {}
assert(loadfile('ThePriceIsFlight/Pricing.lua'))('ThePriceIsFlight', ns)
assert(loadfile('ThePriceIsFlight/Game.lua'))('ThePriceIsFlight', ns)
local P, G = ns.Pricing, ns.Game
local function eq(actual, expected) assert(actual == expected, tostring(actual) .. ' ~= ' .. tostring(expected)) end

eq(G.score(100, 100), 1000)
eq(G.score(50, 100), 500)
eq(G.score(150, 100), 500)
eq(G.score(0, 100), 0)
eq(G.score(300, 100), 0)
eq(G.score(1, 3), 333)
for _, example in ipairs({{1, 1, 9}, {9, 1, 9}, {10, 10, 99}, {40, 10, 99}, {100, 100, 999}, {500000, 100000, 999999}}) do
  local low, high = G.priceRange(example[1])
  eq(low, example[2]); eq(high, example[3])
end
assert(P.valid(100, 0) and P.valid(1, 7) and P.valid(1.5, 1))
assert(not P.valid(0, 0) and not P.valid(-1, 0) and not P.valid(5, 8))
assert(not P.valid(5, nil) and not P.valid(5, -1) and not P.valid(0/0, 0))
Auctionator = {API = {v1 = {
  GetAuctionPriceByItemID = function(_, id) return id == 1 and 42.6 or nil end,
  GetAuctionAgeByItemID = function() return 7 end,
}}}
eq(P.get(1), 43)
eq(P.get(2), nil)
Auctionator.API.v1.GetAuctionAgeByItemID = function() error('unavailable') end
eq(P.get(1), nil)
Auctionator = nil
assert(not P.available())

local pool = {}; for i = 1, 10 do pool[i] = i end
local game = G.new(pool, function() return 100 end, function() return 1 end)
assert(not G.submit(game, 100))
for i = 1, 10 do
  assert(G.next(game)); eq(game.round, i); eq(game.item, i); eq(game.state, 'guessing')
  assert(not G.next(game)); assert(not G.submit(game, -1)); assert(G.submit(game, 100))
  assert(not G.submit(game, 100)); eq(game.score, i * 1000)
end
assert(G.next(game)); eq(game.state, 'finished'); assert(not G.next(game))
local mixed = G.new(pool, function() return 100 end, function() return 1 end)
for i = 1, 10 do
  assert(G.next(mixed))
  if i == 6 then mixed.hintShown = true end
  assert(G.submit(mixed, 100))
  eq(mixed.points, i == 6 and 0 or 1000)
end
assert(G.next(mixed))
eq(mixed.score, 9000)
eq(mixed.hintRounds, 1)
eq(mixed.hintPoints, 1000)
local available = true
local waiting = G.new({1}, function() if available then return 100 end end, function() return 1 end)
available = false; assert(not G.next(waiting)); eq(waiting.state, 'waiting')
available = true; assert(G.next(waiting)); eq(waiting.state, 'guessing')
print('All pricing, scoring and game-state tests passed.')

local items = {}
assert(loadfile('ThePriceIsFlight/Items.lua'))('ThePriceIsFlight', items)
local seen = {}
for _, id in ipairs(items.itemPool) do
  assert(type(id) == 'number' and id > 0 and not seen[id], 'invalid or duplicate item ID: ' .. tostring(id))
  seen[id] = true
end
assert(#items.itemPool >= 250, 'item pool unexpectedly small')
print('Item pool contains ' .. #items.itemPool .. ' unique IDs.')
