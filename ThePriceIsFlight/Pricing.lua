local _, ns = ...
local P = {}
ns.Pricing = P
P.maxAgeDays = 7

function P.available()
  local api = Auctionator and Auctionator.API and Auctionator.API.v1
  return api and type(api.GetAuctionPriceByItemID) == 'function'
    and type(api.GetAuctionAgeByItemID) == 'function'
end

function P.valid(price, age)
  return type(price) == 'number' and price == price and price > 0 and price < math.huge
    and type(age) == 'number' and age == age
    and age >= 0 and age <= P.maxAgeDays
end

function P.get(id)
  if not P.available() then return nil end
  local api = Auctionator.API.v1
  local okPrice, price = pcall(api.GetAuctionPriceByItemID, 'ThePriceIsFlight', id)
  local okAge, age = pcall(api.GetAuctionAgeByItemID, 'ThePriceIsFlight', id)
  if okPrice and okAge and P.valid(price, age) then
    local copper = math.floor(price + 0.5)
    if copper > 0 then return copper end
  end
end
