-- =========================================================================
-- GEAR JUDGE'S OWN TALENT WINDOW: the key, the switch, the trees, and spending points
-- =========================================================================
-- Off by default (db.ownWindow). When on, only the talent KEY is pointed at this window, with an override binding
-- made out of combat. One talent window at a time: ours closes the usual one as it opens, and closes when the usual
-- one opens (the menu bar's talent button, DaylightUI's Talents tab). Opening the game's frame from addon code would
-- taint it, so "Usual window" is a secure button that clicks the menu bar's. In a fight DaylightUI points the key at its own window (a priority override); ours returns after.
-- All drawing starts from the trait data (MSC.ForEachTraitTalent), so nothing here is class specific.
local _, T = ...
local L = MSC.L
local K = T.Kit

local W = { tiles = {} }
T.Window = W

local NAME = "SGJTalentWindow"
local STEP = 600                         -- distance between neighbouring talents in the game's data
local HEAD, FOOT, TREE_HEAD, EDGE = 58, 40, 34, 12 -- window header and footer, each tree's header, the margin around the trees
local COLS, GAP = 4, 8
local PITCH, GRID_MAX = 56, 560          -- distance between talents on screen; the tallest the grid may get
local WHITE = "Interface\\Buttons\\WHITE8X8"
local KEY_ACTION = "TOGGLETALENTS"

local frame

function W.Shown() return frame ~= nil and frame:IsShown() and true or false end
function W.Frame() return frame end
function W.Group() return W.group or K.ActiveGroup() end

-- ---------------------------------------------------------------------
-- Reading the trees
-- ---------------------------------------------------------------------
-- { [1..3] = { nodes }, rows = n }: each node has its column and row, counted from the tree's left edge and the top row.
function W.Read(group)
    local trees, configID = { {}, {}, {}, rows = 0 }, K.GetTraitConfig(group)
    local left, top = {}, nil
    local ok, found = pcall(MSC.ForEachTraitTalent, function(name, rank, tab, node, sid)
        if not trees[tab] or node.isVisible == false or type(node.posX) ~= "number" or type(node.posY) ~= "number" then return end
        table.insert(trees[tab], { id = node.ID, name = name, node = node, sid = sid,
            rank = math.max(rank or 0, tonumber(node.ranksPurchased) or 0),
            staged = (tonumber(node.ranksPurchased) or 0) > (tonumber(node.activeRank) or 0), max = tonumber(node.maxRanks) or 1 })
        left[tab] = math.min(left[tab] or node.posX, node.posX)
        top = math.min(top or node.posY, node.posY)
    end, group)
    if not (ok and found and top) then return nil end
    for tab, list in ipairs(trees) do
        for _, n in ipairs(list) do
            n.col = math.floor((n.node.posX - left[tab]) / STEP + 0.5)
            n.row = math.floor((n.node.posY - top) / STEP + 0.5)
            n.open = n.node.isAvailable ~= false and n.node.meetsEdgeRequirements ~= false
            trees.rows = math.max(trees.rows, n.row + 1)
        end
    end
    trees.configID = configID
    return trees
end

-- ---------------------------------------------------------------------
-- Spending points: the same calls the game's window makes. The game decides what is allowed; nothing is kept until Apply.
-- ---------------------------------------------------------------------
local function Try(fn, ...)
    if type(fn) ~= "function" then return nil end
    local ok, a, b, c = pcall(fn, ...)
    if ok then return a, b, c end
end

-- Why points can't be changed right now, or nil.
local function Blocked()
    if W.Group() ~= K.ActiveGroup() then return L["Switch to this spec to learn its talents."] end
    if InCombatLockdown() then return L["Talents can't be changed in combat."] end
    if W.sending then return "" end
end

function W.Staged()
    return W.configID ~= nil and Try(C_Traits.ConfigHasStagedChanges, W.configID) == true
end

local function Click(tile, button)
    local n = tile.talent
    if not (n and W.configID) then return end
    local why = Blocked()
    if why then if why ~= "" then K.Print(why) end return end
    local now = Try(C_Traits.GetNodeInfo, W.configID, n.id) or n.node
    if button == "RightButton" then
        if now.canRefundRank then Try(C_Traits.RefundRank, W.configID, n.id, IsShiftKeyDown() and true or false) end
    elseif now.canPurchaseRank then
        Try(C_Traits.PurchaseRank, W.configID, n.id)
    end
    K.Changed()
end

function W.Undo()
    if Blocked() or not W.Staged() then return end
    Try(C_Traits.RollbackConfig, W.configID)
    K.Changed()
end

-- The answer comes as an event; without one in 10 seconds the points are free to change again.
local function Answer(ok)
    if not W.sending then return end
    W.sending = nil
    if not ok then K.Print(L["The game didn't keep the talents. Try again."]) end
    K.Changed()
end
-- Is this event about the points we sent? It may name our config or the character's active one. Any other (a profession,
-- the other spec) doesn't count, unless the game has nothing of ours left to apply.
local function Ours(id)
    local sent = W.sending
    return sent and (id == nil or id == sent.id or id == Try(C_ClassTalents.GetActiveConfigID)) or false
end
local function Kept()
    return W.sending and Try(C_Traits.ConfigHasStagedChanges, W.sending.id) == false
end
function W.Apply()
    if Blocked() or not W.Staged() then return end
    local CT = C_ClassTalents
    if CT.CanChangeTalents then
        local can, add, err = Try(CT.CanChangeTalents)
        if not (can or add) then
            K.Print(type(err) == "string" and err ~= "" and err or L["The game didn't keep the talents. Try again."])
            return
        end
    end
    local token = { id = W.configID }
    W.sending = token  -- first: the answer can come while the call still runs
    if Try(CT.CommitConfig, nil) ~= true then
        if W.sending == token then Answer(false) end
        return
    end
    C_Timer.After(10, function() if W.sending == token then Answer(Kept()) end end)
    K.Changed()
end

-- ---------------------------------------------------------------------
-- One talent
-- ---------------------------------------------------------------------
local function Texture(sid)
    if not sid then return nil end
    if C_Spell and C_Spell.GetSpellTexture then return (C_Spell.GetSpellTexture(sid)) end
    return GetSpellTexture and GetSpellTexture(sid)
end

local function Describe(n, rank)
    local entry = n.node.activeEntry and n.node.activeEntry.entryID or n.node.entryIDs and n.node.entryIDs[1]
    if not (entry and C_Traits.GetTraitDescription) then return nil end
    local ok, text = pcall(C_Traits.GetTraitDescription, entry, rank)
    if ok and type(text) == "string" and text ~= "" then return text end
end

local asked = {}  -- once a spell: a description that stays empty would ask, and be answered, forever
local function Tip(tile)
    local n = tile.talent
    if not n then return end
    GameTooltip:SetOwner(tile, "ANCHOR_RIGHT")
    GameTooltip:SetText(n.name, 1, 1, 1)
    GameTooltip:AddLine(string.format(TOOLTIP_TALENT_RANK or "Rank %d/%d", n.rank, n.max), 1, 0.82, 0)
    -- what it still needs, in the game's words
    for _, id in ipairs(n.node.conditionIDs or {}) do
        local ok, c = pcall(C_Traits.GetConditionInfo, W.configID, id)
        if ok and type(c) == "table" and c.isMet == false and type(c.tooltipFormat) == "string" then
            local fine, text = pcall(string.format, c.tooltipFormat, c.spentAmountRequired or 0)
            if fine and text ~= "" then GameTooltip:AddLine(text, 1, 0.3, 0.3, true) end
        end
    end
    local now = Describe(n, math.max(n.rank, 1))
    if now then
        GameTooltip:AddLine(now, 1, 0.82, 0, true)
    elseif n.sid and not asked[n.sid] and C_Spell and C_Spell.RequestLoadSpellData then
        asked[n.sid] = true
        pcall(C_Spell.RequestLoadSpellData, n.sid)  -- SPELL_DATA_LOAD_RESULT draws the tooltip again
    end
    local after = n.rank > 0 and n.rank < n.max and Describe(n, n.rank + 1)
    if after then
        GameTooltip:AddLine(" ")
        GameTooltip:AddLine(TOOLTIP_TALENT_NEXT_RANK or "Next rank:", 1, 1, 1)
        GameTooltip:AddLine(after, 1, 0.82, 0, true)
    end
    -- the game's own "click to learn" lines
    if not Blocked() then
        if n.node.canPurchaseRank and TALENT_BUTTON_TOOLTIP_PURCHASE_INSTRUCTIONS then GameTooltip:AddLine(TALENT_BUTTON_TOOLTIP_PURCHASE_INSTRUCTIONS, 0.3, 1, 0.3) end
        if n.node.canRefundRank and TALENT_BUTTON_TOOLTIP_REFUND_INSTRUCTIONS then GameTooltip:AddLine(TALENT_BUTTON_TOOLTIP_REFUND_INSTRUCTIONS, 0.6, 0.6, 0.6) end
    end
    GameTooltip:Show()
end

local function NewTile(box)
    local t = CreateFrame("Button", nil, box.grid, "BackdropTemplate")
    t:SetBackdrop({ bgFile = WHITE, edgeFile = WHITE, edgeSize = 1 })
    t:SetBackdropColor(0, 0, 0, 1)
    t.icon = t:CreateTexture(nil, "ARTWORK")
    t.icon:SetPoint("TOPLEFT", 2, -2); t.icon:SetPoint("BOTTOMRIGHT", -2, 2)
    t.icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
    local hl = t:CreateTexture(nil, "HIGHLIGHT"); hl:SetAllPoints(); hl:SetColorTexture(1, 1, 1, 0.12)
    -- above the gold glow, which would hide the rank
    t.over = CreateFrame("Frame", nil, t); t.over:SetAllPoints(); t.over:SetFrameLevel((t:GetFrameLevel() or 1) + 12)
    local bg = t.over:CreateTexture(nil, "ARTWORK")
    bg:SetColorTexture(0, 0, 0, 0.8); bg:SetSize(24, 13); bg:SetPoint("BOTTOMRIGHT", 3, -4)
    t.rank = t.over:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall"); t.rank:SetPoint("CENTER", bg, "CENTER")
    -- Flex Points: what one point less here costs
    t.costBg = t.over:CreateTexture(nil, "ARTWORK"); t.costBg:SetColorTexture(0, 0, 0, 0.85); t.costBg:SetHeight(15)
    t.costBg:SetPoint("LEFT", 1, 2); t.costBg:SetPoint("RIGHT", -1, 2)
    t.cost = t.over:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall"); t.cost:SetTextColor(0.35, 0.95, 0.35); t.cost:SetPoint("CENTER", t.costBg, "CENTER")
    t:SetScript("OnEnter", Tip)
    t:SetScript("OnLeave", function() GameTooltip:Hide() end)
    t:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    t:SetScript("OnClick", Click)
    return t
end

-- Blue while picked but not applied, gold when full, green with points in it or open with a point in hand, grey otherwise; a locked talent has no colour.
local function PaintTile(t, n, hand)
    t.talent = n
    t.icon:SetTexture(Texture(n.sid))
    local locked = n.rank == 0 and not n.open
    t.icon:SetDesaturated(locked); t.icon:SetAlpha(locked and 0.45 or 1)
    local r, g, b = 0.35, 0.35, 0.38
    if n.staged then r, g, b = 0.35, 0.8, 1
    elseif n.rank >= n.max then r, g, b = 1, 0.82, 0
    elseif n.rank > 0 or (n.open and hand) then r, g, b = 0.3, 0.85, 0.3 end
    t:SetBackdropBorderColor(r, g, b, 1)
    t.rank:SetText(n.rank .. "/" .. n.max)
    if n.rank > 0 then t.rank:SetTextColor(r, g, b) else t.rank:SetTextColor(0.6, 0.6, 0.62) end
    t:SetAlpha(1); t.cost:Hide(); t.costBg:Hide()
end

-- Flex Points: marks the points the build would hardly miss. Only paint: ranks, clicks and tooltips stay as they are.
-- Returns what to say when there is nothing to mark.
local function PaintFlex(group)
    local plan = K.Flex(group)
    if not plan then return L["No numbers for this build or your points yet. They cover solo, dungeon, healer and tank leveling builds."] end
    local any = false
    for _, t in pairs(W.tiles) do
        local name, staged = K.FlexName(t.talent), t.talent.staged
        local c = name and plan.costs[name]
        if c and c <= K.FlexMax and not plan.needed[name] then  -- a talent another one needs full can't give a point
            any = true
            if not staged then t:SetBackdropBorderColor(0.35, 0.95, 0.35, 1) end
            t.cost:SetText(K.FlexLoss(c)); t.cost:Show(); t.costBg:Show()
        elseif not staged and t.talent.rank < t.talent.max then
            t:SetBackdropBorderColor(0.35, 0.35, 0.38, 1)  -- green means flexible now
        end
    end
    return any and "" or L["None of your points here is low-impact."]
end

-- ---------------------------------------------------------------------
-- The trees
-- ---------------------------------------------------------------------
local function NewTree(i)
    local box = CreateFrame("Frame", nil, frame, "BackdropTemplate")
    box:SetBackdrop({ bgFile = WHITE, edgeFile = WHITE, edgeSize = 1 })
    box:SetBackdropColor(1, 1, 1, 0.025); box:SetBackdropBorderColor(1, 1, 1, 0.08)
    box.icon = box:CreateTexture(nil, "ARTWORK")
    box.icon:SetSize(20, 20); box.icon:SetPoint("TOPLEFT", 8, -7); box.icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
    box.spent = box:CreateFontString(nil, "OVERLAY", "GameFontHighlight"); box.spent:SetPoint("TOPRIGHT", -10, -10)
    box.name = box:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    box.name:SetPoint("LEFT", box.icon, "RIGHT", 7, 0); box.name:SetPoint("RIGHT", box.spent, "LEFT", -6, 0)
    box.name:SetJustifyH("LEFT"); box.name:SetWordWrap(false)
    box.line = box:CreateTexture(nil, "ARTWORK"); box.line:SetHeight(2)
    box.line:SetPoint("TOPLEFT", 1, -TREE_HEAD); box.line:SetPoint("TOPRIGHT", -1, -TREE_HEAD)
    box.grid = CreateFrame("Frame", nil, box)
    box.tiles, box.links, box.index = {}, {}, i
    return box
end

-- A requirement between two talents: straight down or across, or across and then down.
local function Link(box, used, from, to, size, pitch, done)
    local function Centre(n) return n.col * pitch + size / 2, n.row * pitch + size / 2 end
    local function Bar(x, y, w, h)
        used = used + 1
        local t = box.links[used]
        if not t then t = box.grid:CreateTexture(nil, "BACKGROUND"); box.links[used] = t end
        if done then t:SetColorTexture(1, 0.82, 0, 0.85) else t:SetColorTexture(0.5, 0.5, 0.54, 0.6) end
        t:ClearAllPoints(); t:SetPoint("TOPLEFT", box.grid, "TOPLEFT", x, -y); t:SetSize(w, h); t:Show()
    end
    local x1, y1 = Centre(from); local x2, y2 = Centre(to)
    if x1 ~= x2 then Bar(math.min(x1, x2) - 1, y1 - 1, math.abs(x2 - x1) + 2, 2) end
    if y1 ~= y2 then Bar(x2 - 1, math.min(y1, y2), 2, math.abs(y2 - y1)) end
    return used
end

local function FillTree(box, list, size, pitch, hand)
    local i = box.index
    local info, c, spent, cols = K.Trees()[i], K.TreeColor(i), 0, 1
    box.icon:SetTexture(info and info.icon or nil)
    box.name:SetText(K.TreeName(i)); box.name:SetTextColor(c[1], c[2], c[3])
    box.line:SetColorTexture(c[1], c[2], c[3], 0.5)
    local byID = {}
    for k, n in ipairs(list) do
        local t = box.tiles[k]
        if not t then t = NewTile(box); box.tiles[k] = t end
        t:SetSize(size, size)
        t:ClearAllPoints(); t:SetPoint("TOPLEFT", box.grid, "TOPLEFT", n.col * pitch, -n.row * pitch)
        PaintTile(t, n, hand); t:Show()
        byID[n.id] = n
        W.tiles[n.id] = t
        spent, cols = spent + n.rank, math.max(cols, n.col + 1)
    end
    for k = #list + 1, #box.tiles do box.tiles[k]:Hide(); box.tiles[k].talent = nil end
    box.spent:SetText(spent)
    box.grid:ClearAllPoints()
    box.grid:SetPoint("TOP", box, "TOP", 0, -TREE_HEAD - 14)
    box.grid:SetSize((cols - 1) * pitch + size, 10)
    local used = 0
    for _, n in ipairs(list) do
        for _, e in ipairs(n.node.visibleEdges or {}) do
            local to = byID[e.targetNode]
            if to then used = Link(box, used, n, to, size, pitch, n.rank >= n.max) end
        end
    end
    for k = used + 1, #box.links do box.links[k]:Hide() end
    return spent
end

-- Reads everything again and redraws; called by every refresh of the panel while the window is open.
function W.Fill()
    if not frame then return end
    local group = W.Group()
    local dual = K.HasDualSpec()
    for i, b in ipairs(frame.specs) do
        b:SetShown(dual); b.Text:SetText(K.SpecName(i)); b:SetSelected(i == group)
    end
    local trees = W.Read(group)
    wipe(W.tiles)
    frame.empty:SetShown(not trees)
    if not trees then
        for _, box in ipairs(frame.trees) do box:Hide() end
        frame.points:SetText(""); frame.note:SetText("")
        frame.apply:SetEnabled(false); frame.undo:SetEnabled(false)
        return
    end
    W.configID = trees.configID
    local rows = math.max(trees.rows, 1)
    local pitch = math.min(PITCH, math.floor(GRID_MAX / rows))
    local size = pitch - 16
    local boxW, boxH = (COLS - 1) * pitch + size + 28, TREE_HEAD + 14 + (rows - 1) * pitch + size + 16
    local all = 0
    for tab = 1, 3 do for _, n in ipairs(trees[tab]) do all = all + n.rank end end
    local hand = math.max(0, K.InGroup(group, K.GetUnspent, all) or 0)
    for i = 1, 3 do
        local box = frame.trees[i]
        if not box then box = NewTree(i); frame.trees[i] = box end
        box:SetSize(boxW, boxH)
        box:ClearAllPoints(); box:SetPoint("TOPLEFT", frame, "TOPLEFT", EDGE + (i - 1) * (boxW + GAP), -HEAD)
        FillTree(box, trees[i], size, pitch, hand > 0)
        box:Show()
    end
    frame.points:SetText(hand == 0 and L["No unspent points"]
        or string.format(hand == 1 and L["|cff00ff00%d point to spend|r"] or L["|cff00ff00%d points to spend|r"], hand))
    frame:SetSize(3 * boxW + 2 * GAP + 2 * EDGE, HEAD + boxH + FOOT)
    local can = not Blocked() and W.Staged()
    for _, b in ipairs({ frame.apply, frame.undo }) do
        b:SetEnabled(can)
        if can then b.Text:SetTextColor(1, 1, 1) else b.Text:SetTextColor(0.45, 0.45, 0.48) end
    end
    if can then frame.apply:SetBackdropColor(0.15, 0.5, 0.15, 0.8) else frame.apply:SetBackdropColor(1, 1, 1, 0.04) end
    frame.flex:SetSelected(W.flex)
    local why, flex = Blocked(), W.flex and PaintFlex(group) or ""
    if why and why ~= "" then frame.note:SetTextColor(1, 0.45, 0.42) else why = flex; frame.note:SetTextColor(0.85, 0.85, 0.87) end
    frame.note:SetText(why)
    -- the window and the panel beside it must fit the screen together
    local need = frame:GetWidth() + K.PanelW + 20
    local room, tall = UIParent:GetWidth() or need, UIParent:GetHeight() or 768
    W.fitMax = math.min(room / need, tall / (frame:GetHeight() + 20))
    W.scale = math.min(W.userScale or 1, W.fitMax)
    local old, l, t = frame:GetScale(), frame:GetLeft(), frame:GetTop()
    frame:SetScale(W.scale)
    if frame:IsShown() and l and t and math.abs(W.scale - old) > 0.001 then  -- less room now: shrink about the top-left corner
        frame:ClearAllPoints(); frame:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", l * old / W.scale, t * old / W.scale)
    end
end

-- The end of every refresh: the panel and the marks are drawn by now.
function W.Refreshed()
    local panel = K.Panel()
    if panel and panel:IsShown() then
        -- the panel counts as part of the window at the screen's edges (it slid under the window there)
        frame:SetClampRectInsets(0, K.PanelW, 0, -math.max(0, (panel:GetHeight() or 0) - frame:GetHeight()))
    else
        frame:SetClampRectInsets(0, 0, 0, 0)
    end
    W.PlaceSwap()
    W.Hovered()  -- the talent under the mouse changed
end
-- Draws the open talent tooltip again (sid: only if it is this spell's).
function W.Hovered(sid)
    for _, t in pairs(W.tiles) do
        if t.talent and GameTooltip:IsOwned(t) and (not sid or t.talent.sid == sid) then Tip(t); K.Steps(t) end
    end
end

-- What the glow, the build steps and the flexible points need (Talents.lua ShowBadges).
W.Buttons = {}
function W.Buttons:GetTalentButtonByNodeID(id) return W.tiles[id] end

-- ---------------------------------------------------------------------
-- The window
-- ---------------------------------------------------------------------
local function Place()
    local s = K.DB().ownWindowSpot
    frame:ClearAllPoints()
    if type(s) == "table" and s[1] then
        -- offsets are in the scale the spot was saved at (older spots: the current one), so the window stays on its spot
        local k = (type(s[5]) == "number" and s[5] > 0) and s[5] / (frame:GetScale() or 1) or 1
        frame:SetPoint(s[1], UIParent, s[2], (s[3] or 0) * k, (s[4] or 0) * k)
    else
        local usual = K.Usual()  -- swapping: where the usual window stands
        local x, y = usual and usual:GetLeft(), usual and usual:GetTop()
        if x and y then
            local k = usual:GetEffectiveScale() / frame:GetEffectiveScale()
            frame:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", x * k, y * k)
        else
            frame:SetPoint("CENTER", UIParent, "CENTER", -K.PanelW / 2, 20)
        end
    end
end

-- "Usual window" opens the game's window through the menu bar's own talent button, so it must be a secure button. One
-- inside our window would lock the window in a fight: this one floats over frame.back, and is put away as a fight starts.
-- One layer above our window: on the same layer the game keeps a raised window (SetToplevel) in front of every other frame,
-- whatever its frame level. So that it never takes clicks meant for something else, it's there only while the mouse is on
-- our button (hover: the mouse just reached it).
local swap
function W.PlaceSwap(hover)
    if InCombatLockdown() then return end
    local target = _G.TalentMicroButton or _G.PlayerSpellsMicroButton
    if W.Shown() and not hover then hover = frame.back:IsMouseMotionFocus() or swap and swap:IsShown() and swap:IsMouseMotionFocus() end
    if not (hover and W.Shown() and target and not W.dragging and frame.back:GetLeft()) then if swap then swap:Hide() end return end
    if not swap then
        swap = CreateFrame("Button", NAME .. "Swap", UIParent, "SecureActionButtonTemplate")
        swap:SetFrameStrata("DIALOG")
        swap:RegisterForClicks("LeftButtonUp")
        swap:SetAttribute("useOnKeyDown", false)
        swap:SetAttribute("type", "click")
        swap:SetAttribute("clickbutton", target)
        local hl = swap:CreateTexture(nil, "HIGHLIGHT"); hl:SetAllPoints(); hl:SetColorTexture(1, 1, 1, 0.1)
        swap:SetScript("OnLeave", function(self) if not InCombatLockdown() then self:Hide() end end)
        swap:SetScript("PostClick", function() W.Use(false); W.Close() end)
    end
    local k = frame.back:GetEffectiveScale() / swap:GetEffectiveScale()
    swap:ClearAllPoints()
    swap:SetPoint("BOTTOMLEFT", UIParent, "BOTTOMLEFT", frame.back:GetLeft() * k, frame.back:GetBottom() * k)
    swap:SetSize(frame.back:GetWidth() * k, frame.back:GetHeight() * k)
    swap:Show()
end

local function SmallButton(text, w)
    local b = K.FlatButton(frame, w, 20)
    b:SetBackdropColor(1, 1, 1, 0.06); b:SetBackdropBorderColor(1, 1, 1, 0.16)
    b.Text = b:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall"); b.Text:SetPoint("CENTER"); b.Text:SetText(text)
    b:SetWidth(math.max(w, (b.Text:GetStringWidth() or 0) + 18))
    return b
end

local function Create()
    local th = K.Skin()
    frame = CreateFrame("Frame", NAME, UIParent, "BackdropTemplate")
    frame:Hide()
    frame:SetSize(700, 600)
    frame:SetFrameStrata("HIGH"); frame:SetToplevel(true)
    frame:SetClampedToScreen(true); frame:SetMovable(true); frame:EnableMouse(true)
    frame:RegisterForDrag("LeftButton")
    frame:SetScript("OnDragStart", function(self) W.dragging = true; W.PlaceSwap(); self:StartMoving() end)
    frame:SetScript("OnDragStop", function(self)
        self:StopMovingOrSizing(); W.dragging = nil; W.PlaceSwap()
        local p, _, rel, x, y = self:GetPoint()
        K.DB().ownWindowSpot = { p, rel, x, y, self:GetScale() }
    end)
    frame:SetBackdrop({ bgFile = WHITE, edgeFile = WHITE, edgeSize = 1 })
    frame:SetBackdropColor(th.Window[1], th.Window[2], th.Window[3], 0.97)
    frame:SetBackdropBorderColor(1, 1, 1, 0.14)
    local top = frame:CreateTexture(nil, "ARTWORK")
    top:SetColorTexture(th.Accent[1], th.Accent[2], th.Accent[3], 0.9); top:SetHeight(2)
    top:SetPoint("TOPLEFT", 1, -1); top:SetPoint("TOPRIGHT", -1, -1)

    local title = frame:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    title:SetPoint("TOPLEFT", EDGE + 2, -12); title:SetText(TALENTS or "Talents"); title:SetTextColor(unpack(th.Accent))
    frame.points = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    frame.points:SetPoint("TOPLEFT", title, "BOTTOMLEFT", 0, -4)

    local close = CreateFrame("Button", nil, frame)
    close:SetSize(22, 22); close:SetPoint("TOPRIGHT", -6, -6)
    close:SetNormalFontObject("GameFontDisable"); close:SetHighlightFontObject("GameFontHighlight")
    close:SetText("x"); close:SetScript("OnClick", W.Close)

    local back = SmallButton(L["Usual window"], 90)
    back:SetPoint("TOPRIGHT", -34, -10)
    back:SetScript("OnClick", function() W.Use(false); W.Close() end)
    back:HookScript("OnEnter", function() W.PlaceSwap(true) end)
    frame.back = back

    frame.flex = SmallButton(L["Flex Points"], 100)
    frame.flex.Name = frame.flex.Text
    frame.flex:SetPoint("RIGHT", back, "LEFT", -8, 0)
    frame.flex:SetScript("OnClick", function() W.flex = not W.flex; K.Changed() end)
    frame.flex:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_TOP")
        GameTooltip:SetText(L["Flex Points"])
        GameTooltip:AddLine(L["Highlights the points your build would hardly miss (2% or less each): the easiest to move if you want a utility talent instead."], 1, 1, 1, true)
        GameTooltip:Show()
    end)
    frame.flex:SetScript("OnLeave", function() GameTooltip:Hide() end)

    frame.specs = {}
    for i = 1, 2 do
        local b = K.FlatButton(frame, 92, 22, true)
        b.Text = b:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        b.Text:SetPoint("CENTER"); b.Text:SetWidth(84); b.Text:SetWordWrap(false)
        b:SetPoint("TOP", (i == 1 and -48 or 48), -22)
        b:SetScript("OnClick", function() W.group = i; K.Changed() end)
        b:Hide()
        frame.specs[i] = b
    end

    frame.apply = SmallButton(TALENT_FRAME_APPLY_BUTTON_TEXT or L["Apply Changes"], 130)
    frame.apply:SetHeight(24); frame.apply:SetPoint("BOTTOMRIGHT", -EDGE, 8); frame.apply:SetScript("OnClick", W.Apply)
    frame.undo = SmallButton(L["Undo"], 90)
    frame.undo:SetHeight(24); frame.undo:SetPoint("RIGHT", frame.apply, "LEFT", -8, 0); frame.undo:SetScript("OnClick", W.Undo)
    frame.note = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    frame.note:SetPoint("LEFT", frame, "BOTTOMLEFT", EDGE + 2, 20); frame.note:SetPoint("RIGHT", frame.undo, "LEFT", -10, 0)
    frame.note:SetJustifyH("LEFT")

    frame.empty = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    frame.empty:SetPoint("CENTER"); frame.empty:SetText(L["Talents could not be read yet."]); frame.empty:Hide()
    frame.trees = {}
    -- The mouse wheel scales the window (0.6-1.4, as far as the screen has room with the panel), like Gear Judge's
    -- window; the top-left corner stays put and the panel follows. Not saved: each session starts at 1 (Discord 12-22).
    frame:EnableMouseWheel(true)
    frame:SetScript("OnMouseWheel", function(self, delta)
        if W.dragging then return end
        local old, l, t = self:GetScale(), self:GetLeft(), self:GetTop()
        local cap = math.min(1.4, W.fitMax or 1)
        local s = math.max(math.min(0.6, cap), math.min(cap, old + (delta > 0 and 0.05 or -0.05)))
        if math.abs(s - old) < 0.001 then return end
        W.userScale, W.scale = s, s
        self:SetScale(s)
        if l and t then
            self:ClearAllPoints()
            self:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", l * old / s, t * old / s)
            K.DB().ownWindowSpot = { "TOPLEFT", "BOTTOMLEFT", l * old / s, t * old / s, s }  -- 5th: the scale those numbers are in
        end
        K.Changed()
    end)
    frame:SetScript("OnShow", K.Changed)
    frame:SetScript("OnHide", function() W.dragging = nil; W.PlaceSwap(); K.Changed() end)
    table.insert(UISpecialFrames, NAME)  -- Escape closes it
end

function W.Open()
    if not frame then Create() end
    if frame:IsShown() then return end
    W.group, W.flex = K.ActiveGroup(), nil
    K.Reopened()  -- the panel docks beside the window again
    W.Fill()      -- drawn before it shows; the panel follows with the next refresh
    Place()
    frame:Show(); frame:Raise()
    K.CloseUsual()
end
function W.Close() if frame then frame:Hide() end end
function W.Toggle() if W.Shown() then W.Close() else W.Open() end end

-- ---------------------------------------------------------------------
-- The talent key
-- ---------------------------------------------------------------------
local keyOwner = CreateFrame("Frame")
local toggle = CreateFrame("Button", NAME .. "Toggle", UIParent)
toggle:SetScript("OnClick", function() W.Toggle() end)

-- Points the talent keys at our window, or gives them back. Bindings can't change in a fight: then it waits.
local bound = ""
function W.Keys()
    local keys = K.DB().ownWindow and { GetBindingKey(KEY_ACTION) } or {}
    local want = table.concat(keys, " ")
    if want == bound then W.waiting = nil; return end
    if InCombatLockdown() then W.waiting = true; return end
    W.waiting, bound = nil, want  -- first: changing a binding sends UPDATE_BINDINGS
    ClearOverrideBindings(keyOwner)
    for _, key in ipairs(keys) do SetOverrideBindingClick(keyOwner, false, key, toggle:GetName() or (NAME .. "Toggle")) end
end

function W.Use(on)
    K.DB().ownWindow = on and true or false
    W.Keys()
    if on and not GetBindingKey(KEY_ACTION) then K.Print(L["No key is set for talents. Open Gear Judge's window with /sgjt window."])
    elseif on then K.Print(L["Your talent key opens Gear Judge's talent window now."])
    else K.Print(L["Your talent key opens the usual talent window again."]) end
    if T.RefreshPage then T.RefreshPage() end
    if T.QueueRefresh then T.QueueRefresh() end
end

keyOwner:RegisterEvent("PLAYER_LOGIN")
keyOwner:RegisterEvent("UPDATE_BINDINGS")
keyOwner:RegisterEvent("PLAYER_REGEN_ENABLED")
keyOwner:RegisterEvent("PLAYER_REGEN_DISABLED")
pcall(keyOwner.RegisterEvent, keyOwner, "TRAIT_CONFIG_UPDATED")
pcall(keyOwner.RegisterEvent, keyOwner, "CONFIG_COMMIT_FAILED")
pcall(keyOwner.RegisterEvent, keyOwner, "SPELL_DATA_LOAD_RESULT")
keyOwner:SetScript("OnEvent", function(_, event, id, ok)
    if event == "SPELL_DATA_LOAD_RESULT" then if ok and W.Shown() then W.Hovered(id) end return end
    if event == "PLAYER_REGEN_DISABLED" then if swap then swap:Hide() end return end  -- the last moment it can
    if event == "TRAIT_CONFIG_UPDATED" then if Ours(id) or Kept() then Answer(true) end return end
    if event == "CONFIG_COMMIT_FAILED" then if Ours(id) then Answer(false) end return end
    if event == "PLAYER_REGEN_ENABLED" then W.PlaceSwap() end
    if event == "PLAYER_LOGIN" then W.ready = K.IsSupported() end
    if not W.ready or (event == "PLAYER_REGEN_ENABLED" and not W.waiting) then return end
    W.Keys()
end)
