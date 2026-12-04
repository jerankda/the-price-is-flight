local _, ns = ...
local events = CreateFrame('Frame')
local onTaxi
local elapsedTime = 0

local function updateFlight()
  if type(UnitOnTaxi) ~= 'function' then return end
  local current = not not UnitOnTaxi('player')
  if current ~= onTaxi then
    onTaxi = current
    if current then
      if ThePriceIsFlightDB.autoOpen ~= false then ns.UI.show() end
    else
      ns.UI.hide()
    end
  end
end

events:RegisterEvent('ADDON_LOADED')
events:RegisterEvent('PLAYER_ENTERING_WORLD')
events:RegisterEvent('PLAYER_CONTROL_LOST')
events:RegisterEvent('PLAYER_CONTROL_GAINED')
events:SetScript('OnEvent', function(_, event, addon)
  if event == 'ADDON_LOADED' then
    if addon ~= 'ThePriceIsFlight' then return end
    if type(ThePriceIsFlightDB) ~= 'table' then ThePriceIsFlightDB = {} end
    if ThePriceIsFlightDB.autoOpen == nil then ThePriceIsFlightDB.autoOpen = true end
    SLASH_THEPRICEISFLIGHT1 = '/tpif'
    SlashCmdList.THEPRICEISFLIGHT = function() ns.UI.toggle() end
  elseif ThePriceIsFlightDB then
    updateFlight()
  end
end)
events:SetScript('OnUpdate', function(_, elapsed)
  if not ThePriceIsFlightDB then return end
  elapsedTime = elapsedTime + elapsed
  if elapsedTime >= 0.5 then elapsedTime = 0; updateFlight() end
end)
