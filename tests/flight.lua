local ns = { UI = {} }
local count = {show = 0, hide = 0, toggle = 0}
for _, name in ipairs({'show', 'hide', 'toggle'}) do ns.UI[name] = function() count[name] = count[name] + 1 end end
local frame = {scripts = {}}
function frame:RegisterEvent() end
function frame:SetScript(name, fn) self.scripts[name] = fn end
function CreateFrame() return frame end
local taxi = false
function UnitOnTaxi() return taxi end
SlashCmdList = {}
assert(loadfile('ThePriceIsFlight/Core.lua'))('ThePriceIsFlight', ns)
frame.scripts.OnEvent(frame, 'ADDON_LOADED', 'ThePriceIsFlight')
frame.scripts.OnEvent(frame, 'PLAYER_ENTERING_WORLD')
taxi = true; frame.scripts.OnUpdate(frame, 0.6); assert(count.show == 1)
frame.scripts.OnUpdate(frame, 0.6); assert(count.show == 1)
taxi = false; frame.scripts.OnUpdate(frame, 0.6); assert(count.hide == 2)
ThePriceIsFlightDB.autoOpen = false
taxi = true; frame.scripts.OnUpdate(frame, 0.6); assert(count.show == 1)
SlashCmdList.THEPRICEISFLIGHT(); assert(count.toggle == 1)
taxi = false; frame.scripts.OnUpdate(frame, 0.6); assert(count.hide == 3)
print('Flight opening and landing tests passed.')
