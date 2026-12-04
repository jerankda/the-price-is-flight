local _, ns = ...
local UI = {}
ns.UI = UI
local G, P = ns.Game, ns.Pricing
local frame, game
local goldColor = '|cffffd27f'

local function text(parent, font, x, y, width, justify)
  local t = parent:CreateFontString(nil, 'OVERLAY', font)
  t:SetPoint('TOPLEFT', x, y)
  t:SetWidth(width)
  t:SetJustifyH(justify or 'LEFT')
  return t
end

local function button(parent, label, width, x, y)
  local b = CreateFrame('Button', nil, parent, 'UIPanelButtonTemplate')
  b:SetSize(width, 25)
  b:SetPoint('TOPLEFT', x, y)
  b:SetText(label)
  return b
end

local function money(copper)
  local g = math.floor(copper / 10000)
  local s = math.floor(copper / 100) % 100
  local c = copper % 100
  return ('|cffffd100%dg|r  |cffc7c7cf%ds|r  |cffd7935d%dc|r'):format(g, s, c)
end

local function shortMoney(copper)
  local g = math.floor(copper / 10000)
  local s = math.floor(copper / 100) % 100
  local c = copper % 100
  local parts = {}
  if g > 0 then parts[#parts + 1] = g .. 'g' end
  if s > 0 then parts[#parts + 1] = s .. 's' end
  if c > 0 or #parts == 0 then parts[#parts + 1] = c .. 'c' end
  return table.concat(parts, ' ')
end

local function field(parent, x, label, maxLength)
  local e = CreateFrame('EditBox', nil, parent, 'InputBoxTemplate')
  e:SetSize(64, 24)
  e:SetPoint('TOPLEFT', x, -175)
  e:SetAutoFocus(false)
  e:SetNumeric(true)
  e:SetMaxLetters(maxLength)
  e:SetText('0')
  e:SetScript('OnEscapePressed', function(self) self:ClearFocus() end)
  e:SetScript('OnEditFocusGained', function(self) self:HighlightText() end)
  local l = text(parent, 'GameFontNormalSmall', x, -201, 64, 'CENTER')
  l:SetText(label)
  return e, l
end

local function itemInfo(id)
  local name, _, quality, level, _, itemType, subtype, _, _, icon = C_Item.GetItemInfo(id)
  if not name and C_Item.RequestLoadItemDataByID then C_Item.RequestLoadItemDataByID(id) end
  return name, quality, level, itemType, subtype, icon
end

local function resetInputs()
  for _, e in ipairs(frame.inputs) do e:SetText('0'); e:ClearFocus() end
end

local function render()
  local f = frame
  if not f then return end
  local state = game and game.state or 'ready'
  local inRound = state == 'guessing' or state == 'revealed'
  f.round:SetText(inRound and ('ROUND %d / %d'):format(game.round, G.rounds) or 'YOUR IN-FLIGHT GAME')
  f.score:SetText(goldColor .. 'SCORE  ' .. (game and game.score or 0) .. '|r')
  f.icon:SetShown(inRound)
  f.iconBorder:SetShown(inRound)
  f.itemPanel:SetShown(inRound)
  f.name:SetShown(inRound)
  f.detail:SetShown(inRound)
  f.prompt:SetShown(inRound)
  for _, widget in ipairs(f.inputWidgets) do widget:SetShown(state == 'guessing') end
  f.submit:SetShown(state == 'guessing')
  f.hint:SetShown(state == 'guessing')
  f.next:SetShown(state == 'revealed' or state == 'waiting')
  f.start:SetShown(state == 'ready' or state == 'finished')
  f.message:SetText('')
  f.reveal:SetText('')
  f.guessLabel:SetText('')
  for i, marker in ipairs(f.markers) do
    if state == 'finished' or (inRound and i < game.round) then
      marker:SetColorTexture(0.78, 0.56, 0.24, 1)
    elseif inRound and i == game.round then
      marker:SetColorTexture(1, 0.82, 0.4, 1)
    else
      marker:SetColorTexture(0.35, 0.29, 0.21, 0.7)
    end
  end
  if inRound then
    local name, quality, level, itemType, subtype, icon = itemInfo(game.item)
    f.icon:SetTexture(icon or 134400)
    local color = quality and ITEM_QUALITY_COLORS and ITEM_QUALITY_COLORS[quality]
    f.name:SetText((color and color.hex or '|cffffffff') .. (name or 'Loading item...') .. '|r')
    local rarity = quality and _G['ITEM_QUALITY' .. quality .. '_DESC'] or ''
    local category = subtype and subtype ~= '' and subtype or (itemType or '')
    f.detail:SetText(rarity .. (rarity ~= '' and category ~= '' and '  /  ' or '') .. category)
    if state == 'guessing' then
      if game.hintShown then
        local low, high = G.priceRange(game.price)
        f.prompt:SetText('HINT: ' .. shortMoney(low) .. ' - ' .. shortMoney(high))
      else
        f.prompt:SetText('WHAT IS ONE WORTH?')
      end
      f.hint:SetText(game.hintShown and 'Hint shown' or 'Hint (0 points)')
    else
      local verdict = game.deviation == 0 and 'PERFECT GUESS!'
        or game.deviation <= 10 and 'SO CLOSE!'
        or game.deviation <= 35 and 'NICE GUESS!'
        or 'BETTER LUCK NEXT ROUND!'
      f.prompt:SetText(verdict .. '   ·   AUCTIONATOR PRICE')
      local pointsText = game.hintShown and '+0 points (hint)' or ('+' .. game.points .. ' points')
      f.reveal:SetText(money(game.price) .. ('\n|cffe3d7bd%.1f%% off   ·   |cffffd27f%s|r'):format(game.deviation, pointsText))
      f.guessLabel:SetText('Your guess: ' .. money(game.guess))
    end
  elseif state == 'finished' then
    local hintSummary = game.hintRounds > 0 and
      ('\n%d hinted %s · %d points excluded'):format(game.hintRounds, game.hintRounds == 1 and 'round' or 'rounds', game.hintPoints)
      or '\nNo hints used'
    f.message:SetText(('FLIGHT COMPLETE\n\n%s%d |r / 10,000 points\n\nPersonal best: %d%s'):format(goldColor, game.score, ThePriceIsFlightDB.highScore or 0, hintSummary))
    f.start:SetText('Play again')
  elseif state == 'waiting' then
    f.message:SetText('No more fresh prices available.\n\nScan the Auction House with Auctionator, then try again. Your score is saved for this session.')
    f.next:SetText('Try again')
  else
    f.start:SetText('Start game')
    if not P.available() then
      f.message:SetText('Auctionator is needed to play.\n\nInstall and enable its Forever version, then reload your interface.')
    else
      local count = #G.eligible(G.new(ns.itemPool, P.get))
      if count < G.rounds then
        f.message:SetText(('Only %d of 10 fresh item prices found.\n\nRun a full scan with Auctionator and try again. Prices must be no more than 7 days old.'):format(count))
      else
        f.message:SetText('Ten items. One flight of fancy.\n\nGuess the price of each item and see how close you can get.')
      end
    end
  end
  if state == 'revealed' then f.next:SetText(game.round == G.rounds and 'See results' or 'Next item') end
end

function UI.create()
  if frame then return end
  local f = CreateFrame('Frame', 'ThePriceIsFlightFrame', UIParent, 'BackdropTemplate')
  frame = f
  f:SetSize(354, 337)
  f:SetPoint('CENTER', UIParent, 'CENTER', 0, 40)
  f:SetFrameStrata('DIALOG')
  f:SetMovable(true); f:EnableMouse(true); f:RegisterForDrag('LeftButton')
  f:SetScript('OnDragStart', f.StartMoving)
  f:SetScript('OnDragStop', f.StopMovingOrSizing)
  f:SetClampedToScreen(true)
  f:SetBackdrop({bgFile = 'Interface/Tooltips/UI-Tooltip-Background', edgeFile = 'Interface/Tooltips/UI-Tooltip-Border', tile = true, tileSize = 16, edgeSize = 16, insets = {left = 4, right = 4, top = 4, bottom = 4}})
  f:SetBackdropColor(0.055, 0.045, 0.035, 0.97)
  f:SetBackdropBorderColor(0.65, 0.48, 0.25, 1)
  local top = f:CreateTexture(nil, 'ARTWORK')
  top:SetColorTexture(0.32, 0.21, 0.09, 0.5); top:SetPoint('TOPLEFT', 8, -8); top:SetPoint('TOPRIGHT', -8, -8); top:SetHeight(40)
  local title = text(f, 'GameFontNormalLarge', 18, -17, 290)
  title:SetText('THE PRICE IS FLIGHT')
  local close = CreateFrame('Button', nil, f, 'UIPanelCloseButton')
  close:SetPoint('TOPRIGHT', -3, -3)
  f.round = text(f, 'GameFontNormalSmall', 19, -58, 160)
  f.score = text(f, 'GameFontNormalSmall', 183, -58, 150, 'RIGHT')
  f.markers = {}
  for i = 1, G.rounds do
    local marker = f:CreateTexture(nil, 'ARTWORK')
    marker:SetSize(28, 3)
    marker:SetPoint('TOPLEFT', 23 + (i - 1) * 31, -76)
    f.markers[i] = marker
  end
  local itemPanel = f:CreateTexture(nil, 'BACKGROUND')
  f.itemPanel = itemPanel
  itemPanel:SetColorTexture(0.19, 0.14, 0.08, 0.45)
  itemPanel:SetPoint('TOPLEFT', 17, -84)
  itemPanel:SetPoint('TOPRIGHT', -17, -84)
  itemPanel:SetHeight(60)
  f.iconBorder = CreateFrame('Frame', nil, f, 'BackdropTemplate')
  f.iconBorder:SetSize(58, 58); f.iconBorder:SetPoint('TOPLEFT', 22, -85)
  f.iconBorder:SetBackdrop({edgeFile = 'Interface/Tooltips/UI-Tooltip-Border', edgeSize = 12})
  f.icon = f.iconBorder:CreateTexture(nil, 'ARTWORK')
  f.icon:SetPoint('TOPLEFT', 5, -5); f.icon:SetPoint('BOTTOMRIGHT', -5, 5)
  f.iconBorder:EnableMouse(true)
  f.iconBorder:SetScript('OnEnter', function(self)
    if game and game.state == 'revealed' then GameTooltip:SetOwner(self, 'ANCHOR_RIGHT'); GameTooltip:SetItemByID(game.item); GameTooltip:Show() end
  end)
  f.iconBorder:SetScript('OnLeave', function() GameTooltip:Hide() end)
  f.name = text(f, 'GameFontNormalLarge', 90, -94, 240)
  f.detail = text(f, 'GameFontHighlightSmall', 90, -119, 240)
  f.prompt = text(f, 'GameFontNormalSmall', 24, -152, 306, 'CENTER')
  local g, gl = field(f, 56, 'GOLD', 9)
  local s, sl = field(f, 145, 'SILVER', 2)
  local c, cl = field(f, 234, 'COPPER', 2)
  f.inputs = {g, s, c}; f.inputWidgets = {g, gl, s, sl, c, cl}
  g:SetScript('OnTabPressed', function() s:SetFocus() end)
  s:SetScript('OnTabPressed', function() c:SetFocus() end)
  c:SetScript('OnTabPressed', function() g:SetFocus() end)
  f.message = text(f, 'GameFontHighlight', 29, -106, 296, 'CENTER')
  f.message:SetSpacing(3)
  f.reveal = text(f, 'GameFontHighlightLarge', 24, -172, 306, 'CENTER')
  f.guessLabel = text(f, 'GameFontHighlightSmall', 24, -215, 306, 'CENTER')
  f.submit = button(f, 'Lock in price', 146, 104, -237)
  f.next = button(f, 'Next item', 146, 104, -237)
  f.start = button(f, 'Start game', 146, 104, -237)
  f.hint = button(f, 'Hint (0 points)', 120, 117, -269)
  f.hint:SetHeight(20)
  f.hint:SetScript('OnClick', function()
    if game and game.state == 'guessing' then game.hintShown = true; render() end
  end)
  f.start:SetScript('OnClick', function()
    if not P.available() then render(); return end
    local newGame = G.new(ns.itemPool, P.get)
    if #G.eligible(newGame) < G.rounds then render(); return end
    game = newGame; G.next(game); resetInputs(); render()
  end)
  f.submit:SetScript('OnClick', function()
    local gv, sv, cv = tonumber(g:GetText()) or 0, tonumber(s:GetText()) or 0, tonumber(c:GetText()) or 0
    if sv > 99 or cv > 99 then return end
    if G.submit(game, gv * 10000 + sv * 100 + cv) then render() end
  end)
  f.next:SetScript('OnClick', function()
    if G.next(game) and game.state == 'finished' then
      ThePriceIsFlightDB.highScore = math.max(ThePriceIsFlightDB.highScore or 0, game.score)
    end
    resetInputs(); render()
  end)
  local check = CreateFrame('CheckButton', nil, f, 'UICheckButtonTemplate')
  check:SetSize(24, 24); check:SetPoint('BOTTOMLEFT', 18, 14)
  check:SetChecked(ThePriceIsFlightDB.autoOpen ~= false)
  check:SetScript('OnClick', function(self) ThePriceIsFlightDB.autoOpen = not not self:GetChecked() end)
  local checkLabel = f:CreateFontString(nil, 'OVERLAY', 'GameFontHighlightSmall')
  checkLabel:SetPoint('LEFT', check, 'RIGHT', 2, 0); checkLabel:SetText('Open on flights')
  local best = f:CreateFontString(nil, 'OVERLAY', 'GameFontDisableSmall')
  best:SetPoint('BOTTOMRIGHT', -21, 21); best:SetText('A little game for the journey')
  f:SetScript('OnEvent', function(_, _, id) if game and id == game.item and f:IsShown() then render() end end)
  f:RegisterEvent('GET_ITEM_INFO_RECEIVED')
  f:Hide()
end

function UI.show() UI.create(); render(); frame:Show() end
function UI.hide() if frame then GameTooltip:Hide(); frame:Hide() end end
function UI.toggle() UI.create(); if frame:IsShown() then UI.hide() else UI.show() end end
