local _, ns = ...
local G = {}
ns.Game = G
G.rounds = 10

function G.score(guess, actual)
  local deviation = math.abs(guess - actual) / actual
  return math.floor(1000 * math.max(0, 1 - deviation) + 0.5), deviation * 100
end

-- Show the order of magnitude without disclosing the exact price.
function G.priceRange(actual)
  local lower = 1
  while actual >= lower * 10 do lower = lower * 10 end
  return lower, lower * 10 - 1
end

function G.new(pool, getPrice, random)
  return { pool = pool, getPrice = getPrice, random = random or math.random,
    used = {}, round = 0, score = 0, hintRounds = 0, hintPoints = 0, state = 'ready' }
end

function G.eligible(game)
  local items = {}
  for _, id in ipairs(game.pool) do
    if not game.used[id] and game.getPrice(id) then items[#items + 1] = id end
  end
  return items
end

function G.next(game)
  if game.state ~= 'ready' and game.state ~= 'revealed' and game.state ~= 'waiting' then return false end
  if game.round == G.rounds then game.state = 'finished'; return true end
  local candidates = G.eligible(game)
  while #candidates > 0 do
    local index = game.random(#candidates)
    local id = table.remove(candidates, index)
    local price = game.getPrice(id)
    if price then
      game.round = game.round + 1
      game.used[id] = true
      game.hintShown = false
      game.item, game.price, game.state = id, price, 'guessing'
      return true
    end
  end
  game.state = 'waiting'
  return false
end

function G.submit(game, guess)
  if game.state ~= 'guessing' or type(guess) ~= 'number' or guess < 0 or guess ~= math.floor(guess) then return false end
  local potential
  potential, game.deviation = G.score(guess, game.price)
  game.points = game.hintShown and 0 or potential
  if game.hintShown then
    game.hintRounds = game.hintRounds + 1
    game.hintPoints = game.hintPoints + potential
  end
  game.guess = guess
  game.score = game.score + game.points
  game.state = 'revealed'
  return true
end
