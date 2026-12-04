-- A lightweight UI smoke test. The actual layout still needs a Forever client.
local widgets, buttons = {}, {}
local prototype = {}
function prototype:SetScript(name, fn) self.scripts[name] = fn end
function prototype:SetText(value) self.value = value end
function prototype:GetText() return self.value or '' end
function prototype:SetShown(value) self.shown = not not value end
function prototype:IsShown() return self.shown end
function prototype:Show() self.shown = true end
function prototype:Hide() self.shown = false end
function prototype:SetChecked(value) self.checked = value end
function prototype:GetChecked() return self.checked end
function prototype:CreateTexture() return newWidget('Texture') end
function prototype:CreateFontString() return newWidget('FontString') end
local fallback = function() end
function newWidget(kind, template)
  local widget = setmetatable({scripts = {}, kind = kind}, {__index = function(_, key) return prototype[key] or fallback end})
  widgets[#widgets + 1] = widget
  if kind == 'Button' and template == 'UIPanelButtonTemplate' then buttons[#buttons + 1] = widget end
  return widget
end
function CreateFrame(kind, _, _, template) return newWidget(kind, template) end
UIParent = newWidget('Frame')
GameTooltip = newWidget('Tooltip')
C_Item = {GetItemInfo = function() return 'Linen Cloth', nil, 1, 1, nil, 'Trade Goods', 'Cloth', nil, nil, 1 end}
ITEM_QUALITY_COLORS = {[1] = {hex = '|cffffffff'}}
ITEM_QUALITY1_DESC = 'Common'
ThePriceIsFlightDB = {}
local ns = {itemPool = {}}
for i = 1, 10 do ns.itemPool[i] = i end
ns.Pricing = {available = function() return true end, get = function() return 100 end}
assert(loadfile('ThePriceIsFlight/Game.lua'))('ThePriceIsFlight', ns)
assert(loadfile('ThePriceIsFlight/UI.lua'))('ThePriceIsFlight', ns)
ns.UI.show()
local submit, nextRound, start, hint = buttons[1], buttons[2], buttons[3], buttons[4]
start.scripts.OnClick()
assert(hint:IsShown())
hint.scripts.OnClick()
assert(hint:GetText() == 'Hint shown')
ns.UI.hide(); ns.UI.show()
assert(hint:GetText() == 'Hint shown')
for i = 1, 10 do
  submit.scripts.OnClick()
  assert(not hint:IsShown())
  nextRound.scripts.OnClick()
  if i < 10 then assert(hint:IsShown() and hint:GetText() == 'Hint (0 points)') end
end
assert(ThePriceIsFlightDB.highScore == 0)
ns.UI.hide()
ns.UI.toggle()
print('UI round and results smoke test passed.')
