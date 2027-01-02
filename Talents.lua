-- ============================================================================
-- SGJ Talents Plugin: talent build guide for WoW Forever
-- Pick a build; the plugin names the next talent on level-up, highlights it in
-- the talent window, warns when points go off-build, and (optionally) tells
-- Gear Judge which leveling role and level-60 profile the build is for.
-- ============================================================================

local addonName, T = ...
_G.SGJ_Talents = T
local L = (_G.MSC and _G.MSC.L) or setmetatable({}, { __index = function(t, k) return k end })
-- The role label has its own key: the core translates "DPS" as the stat (damage per second), not the role (2026-11-22).
if rawget(L, "DPS role") == nil then L["DPS role"] = "DPS" end

local PREFIX = "|cffa335ee[SGJ Talents]|r "
-- A build's display name; class-specific wording first (see MSC.ClassL in the core).
local function BuildName(b)
    local MSC = _G.MSC
    if MSC and MSC.ClassL then return MSC.ClassL(b.class, b.name) end
    return L[b.name]
end

local FIRST_POINT_LEVEL = 10      -- point k of a build is spent at level 9 + k
local UPCOMING_LINES = 5

T.Builds = {}
T.BuildList = {}

-- Builds are registered by Builds.lua. order = { { "Talent Name", count }, ... }
-- in the order the points are spent; it is expanded into one entry per point.
-- An optional respec = { level, name, leveling, endgame, summary, order } is a
-- full re-spend from zero after a talent reset at that level: its first points
-- all land at the respec level, then one per level.
local function Expand(order)
    local points = {}
    for _, step in ipairs(order) do
        for _ = 1, step[2] do table.insert(points, step[1]) end
    end
    return points
end

function T.RegisterBuild(b)
    -- Builds page category: stage raid/leveling/farming/pvp, role tank/healer/dps, mode solo/dungeon/pvp (leveling only)
    b.stage = b.stage or "leveling"
    b.role = b.role or "dps"
    if b.stage == "leveling" then b.mode = b.mode or "solo" else b.mode = nil end
    b.points = Expand(b.order)
    b.levelOf = function(i, extra) return i + FIRST_POINT_LEVEL - 1 - (extra or 0) end  -- extra: T.Extra
    local r = b.respec
    if r then
        -- The first part ends the level before the respec: later points are never spent.
        while #b.points > r.level - FIRST_POINT_LEVEL do table.remove(b.points) end
        r.points = Expand(r.order)
        r.id, r.class, r.parent = b.id, b.class, b
        r.levelOf = function(i, extra) return math.max(r.level, i + FIRST_POINT_LEVEL - 1 - (extra or 0)) end
    end
    T.Builds[b.id] = b
    table.insert(T.BuildList, b)
end

local function Print(msg) print(PREFIX .. msg) end

local function GetMSC() return _G.MSC end

local function IsSupported()
    local MSC = GetMSC()
    return C_Traits and C_Traits.GetNodeInfo and MSC and MSC.ForEachTraitTalent and true or false
end

-- Full name (WoW Forever names have two parts; UnitName gives only the first).
local function CharKey()
    local MSC = _G.MSC
    if MSC and MSC.GetPlayerKey and MSC.GetCharacterName then return MSC:GetPlayerKey() end
    return (UnitName("player") or "?") .. "-" .. (GetRealmName() or "?")
end

-- The pre-fix key (first name only), so an existing build choice carries over once.
local function LegacyCharKey()
    local MSC = _G.MSC
    return (UnitName("player") or "?") .. "-" .. (MSC and MSC.GetRealm and MSC.GetRealm() or GetRealmName() or "?")
end

local function PlayerClass()
    local _, cls = UnitClass("player")
    return cls
end

-- =========================================================================
-- 1. SAVED SETTINGS
-- =========================================================================
local db, charDB

-- Dual Specialization: each spec group has its own build (charDB.builds[group]).
-- ctxGroup is the spec being shown or worked on (the talent window's tab, the
-- Builds page's spec switch); nil means the active spec.
local ctxGroup
local function ActiveGroup()
    local MSC = GetMSC()
    return (MSC and MSC.GetActiveSpecGroup and MSC.GetActiveSpecGroup()) or 1
end
local function HasDualSpec()
    local MSC = GetMSC()
    return (MSC and MSC.HasDualSpec and MSC.HasDualSpec()) and true or false
end
local function CtxGroup() return ctxGroup or ActiveGroup() end
local function SpecName(g)
    local MSC = GetMSC()
    return (MSC and MSC.SpecGroupName and MSC.SpecGroupName(g)) or tostring(g)
end
-- Runs fn(...) with ctxGroup = g (restored also on error).
local function InGroup(g, fn, ...)
    local old = ctxGroup
    ctxGroup = g
    local res = { pcall(fn, ...) }
    ctxGroup = old
    if not res[1] then error(res[2], 0) end
    return unpack(res, 2)
end
-- The builds chosen per spec group; the old single choice moves to the spec
-- the character is in.
local function Builds()
    if not charDB then return {} end
    if not charDB.builds then
        charDB.builds = {}
        if charDB.build then charDB.builds[ActiveGroup()] = charDB.build end
        charDB.build = nil
    end
    return charDB.builds
end

local function InitDB()
    SGJ_TalentsDB = SGJ_TalentsDB or {}
    db = SGJ_TalentsDB
    if db.linkGear == nil then db.linkGear = true end
    if db.remind == nil then db.remind = true end
    if db.showPanel == nil then db.showPanel = true end
    if db.ownWindow == nil then db.ownWindow = false end
    -- 1.2.9: the panel is on by default again for everyone, also where it was closed with its X before
    -- (once; closing it after this keeps it closed)
    if not db.panelOn129 then db.showPanel = true; db.panelOn129 = true end
    db.chars = db.chars or {}
    -- a choice saved while the game gave no realm name ("<name>-Local") moves to the real key (core 3.9.4)
    local MSC = _G.MSC
    if MSC and MSC.MigrateLocalRealmKey then MSC.MigrateLocalRealmKey(db.chars) end
    local key, legacy = CharKey(), LegacyCharKey()
    if not db.chars[key] and legacy ~= key and db.chars[legacy] then
        -- copy the choice saved under the old first-name key (several characters may share it)
        local copy = {}
        for k, v in pairs(db.chars[legacy]) do copy[k] = v end
        db.chars[key] = copy
    end
    db.chars[key] = db.chars[key] or {}
    charDB = db.chars[key]
end

-- The build chosen for a spec group (default: the one in context).
local function GetActiveBuild(group)
    local id = Builds()[group or CtxGroup()]
    local b = id and T.Builds[id]
    if b and b.class == PlayerClass() then return b end
    return nil
end

local function ClassBuilds()
    local list, cls = {}, PlayerClass()
    for _, b in ipairs(T.BuildList) do
        if b.class == cls then table.insert(list, b) end
    end
    return list
end

-- Build categories, in the order the Builds page and /sgjt list show them:
-- Max Level (Raid) by role, Leveling by role and then Solo / Dungeon, Farming by role, or PvP by
-- role (a PvP build runs from 10 to 60). w is the stage button's width on the Builds page.
local STAGES = { { key = "raid", label = "Max Level (Raid)", short = "Max Level", w = 66 }, { key = "leveling", label = "Leveling", w = 56 },
    { key = "farming", label = "Farming", w = 52 }, { key = "pvp", label = "PvP", w = 26 } }
local ROLES = { { key = "tank", label = "Tank" }, { key = "healer", label = "Healer" }, { key = "dps", label = "DPS role" } }
local MODES = { { key = "solo", label = "Solo" }, { key = "dungeon", label = "Dungeon" }, { key = "pvp", label = "PvP" } }
local MODE_ORDER = { solo = 0, dungeon = 1, pvp = 2 }
local MODE_COLOR = { solo = "|cff7fb2ff", dungeon = "|cffc29bff", pvp = "|cffff7f7f" }

-- A PvP build (level-60 PvP stage, or a Leveling - PvP build for open-world PvP while leveling)
-- also turns on the PvP weight model.
local function IsPvPBuild(b)
    return b.stage == "pvp" or b.mode == "pvp"
end
local LABEL = {}
for _, t in ipairs({ STAGES, ROLES, MODES }) do for _, c in ipairs(t) do LABEL[c.key] = c.label end end

-- mode is ignored for raid builds; a nil role or mode matches any.
local function InCategory(b, stage, role, mode)
    return b.stage == stage and (role == nil or b.role == role)
        and (stage ~= "leveling" or mode == nil or b.mode == mode)
end

local function CategoryBuilds(stage, role, mode)
    local list = {}
    for _, b in ipairs(ClassBuilds()) do
        if InCategory(b, stage, role, mode) then table.insert(list, b) end
    end
    return list
end

-- "Leveling - DPS - Solo" / "Max Level (Raid) - Tank"
local function CategoryName(stage, role, mode)
    local s = L[LABEL[stage]] .. " - " .. L[LABEL[role]]
    if stage == "leveling" and mode then s = s .. " - " .. L[LABEL[mode]] end
    return s
end

-- =========================================================================
-- 2. READING THE TALENT TREE
-- =========================================================================
-- Builds name talents in English; the game reports them in the player's language.
-- Nodes are matched by spellID first (T.TalentIDs in Builds.lua, from the client's
-- trait tables): two talents that share a translated name (ptBR Arcane Concentration /
-- Arcane Focus) stay apart. Only a node whose spellID is missing or unknown falls back
-- to its translated name, mapped back to English from the player's own class builds.
local englishName, idName  -- translated name -> English (false = ambiguous); spellID -> English

local function BuildNameMaps()
    englishName, idName = {}, {}
    local ids = T.TalentIDs and T.TalentIDs[PlayerClass()] or {}
    for name, sid in pairs(ids) do idName[sid] = name end
    for _, b in ipairs(ClassBuilds()) do
        for _, list in ipairs({ b.points or {}, (b.respec and b.respec.points) or {} }) do
            for _, n in ipairs(list) do
                local loc = L[n]
                if englishName[loc] == nil or englishName[loc] == n then englishName[loc] = n
                else englishName[loc] = false end  -- two of the class's talents share this name
            end
        end
    end
end

local function GetTraitConfig(group)
    group = group or CtxGroup()
    local configID
    local spec = C_SpecializationInfo
    if spec and spec.GetCombatConfigIDForSpecGroup then
        local ok2, id = pcall(spec.GetCombatConfigIDForSpecGroup, group)
        if ok2 then configID = id end
    end
    if not configID and group == ActiveGroup() and C_ClassTalents and C_ClassTalents.GetActiveConfigID then
        local ok, id = pcall(C_ClassTalents.GetActiveConfigID)
        if ok then configID = id end
    end
    if not configID then return nil end
    local ok, info = pcall(C_Traits.GetConfigInfo, configID)
    return configID, ok and info and info.treeIDs and info.treeIDs[1] or nil
end

-- The spellID of a node's chosen entry (entry -> definition -> spellID), cached per entry.
local entrySpell = {}
local function NodeSpellID(configID, node)
    if not (configID and node and C_Traits and C_Traits.GetEntryInfo and C_Traits.GetDefinitionInfo) then return nil end
    local entryID = (node.activeEntry and node.activeEntry.entryID) or (node.entryIDs and node.entryIDs[1])
    if not entryID then return nil end
    if entrySpell[entryID] ~= nil then return entrySpell[entryID] or nil end
    local sid = false
    local ok, entry = pcall(C_Traits.GetEntryInfo, configID, entryID)
    if ok and type(entry) == "table" and entry.definitionID then
        local okDef, def = pcall(C_Traits.GetDefinitionInfo, entry.definitionID)
        if okDef and type(def) == "table" and tonumber(def.spellID) then sid = tonumber(def.spellID) end
    end
    entrySpell[entryID] = sid
    return sid or nil
end

-- name -> { rank, max, nodeID, tab }, read through Gear Judge's trait walker.
-- Names are the builds' English names; a talent no build of the class takes keeps
-- the game's name. The result is cached until talents change (MarkTreeDirty);
-- callers must not modify it.
-- One cached tree per spec group (default: the one in context).
local cachedTree = {}

local function MarkTreeDirty() wipe(cachedTree) end

-- DaylightUI's own spellbook and talents window (core addon, module "Book"). The game's
-- window keeps running behind it, shown but invisible under DaylightUI's veil, so the
-- talents page below stands in for it while it's up. In a fight DaylightUI hands the
-- game's window back. If DaylightUI renames these, all of this silently does nothing.
local function DaylightBook()
    local D = _G.DaylightUI
    local mod = D and type(D.GetModule) == "function" and D:GetModule("Book")
    local book = mod and mod.ns
    if book and book.Talents and book.Spend and book.Window and book.Window.frame then return book end
end

local function DaylightPage()
    local book = DaylightBook()
    local page = book and book.Talents.page
    if page and page:IsVisible() then return page, book end
end

-- The game's talent window on screen for real, not parked under the veil.
local function GameWindowLive(tf)
    if not (tf and tf:IsVisible()) then return false end
    return not tf.GetEffectiveAlpha or tf:GetEffectiveAlpha() > 0
end

-- DaylightUI's window shows points picked but not yet applied as spent, so the glow,
-- the badges and the panel count them too while it's open.
local function OwnWindow() return T.Window and T.Window.Shown() and T.Window or nil end  -- our own talent window (Window.lua), when open
local function WithStaged(rank, node)
    if OwnWindow() or DaylightPage() then
        local bought = node and tonumber(node.ranksPurchased)
        if bought and bought > (rank or 0) then return bought end
    end
    return rank
end

local function ReadTree(group)
    group = group or CtxGroup()
    if cachedTree[group] then return cachedTree[group] end
    local MSC = GetMSC()
    if not (MSC and MSC.ForEachTraitTalent) then return nil end
    if not idName then BuildNameMaps() end
    local configID = GetTraitConfig(group)
    local tree, byName = {}, {}
    local function Info(rank, tab, node, sid)
        return { rank = rank or 0, max = node and tonumber(node.maxRanks) or nil, nodeID = node and node.ID or nil, tab = tab, sid = sid }
    end
    local ok, found = pcall(MSC.ForEachTraitTalent, function(name, rank, tab, node)
        rank = WithStaged(rank, node)
        local sid = NodeSpellID(configID, node)
        local eng = sid and idName[sid]
        if eng then
            tree[eng] = Info(rank, tab, node, sid)
        else
            table.insert(byName, { name = name, rank = rank, tab = tab, node = node, sid = sid })
        end
    end, group)
    if not ok or not found then return nil end
    -- Nodes the ids didn't place: by translated name, unless that talent was already
    -- found by id or the name is ambiguous; otherwise under the game's own name.
    for _, n in ipairs(byName) do
        local eng = englishName[n.name]
        local key = (eng and not tree[eng]) and eng or n.name
        local old = tree[key]
        if old then old.rank = old.rank + (n.rank or 0)  -- same name twice: keep the points counted
        else tree[key] = Info(n.rank, n.tab, n.node, n.sid) end
    end
    cachedTree[group] = tree
    return tree
end

-- Unspent talent points: the tree's currency when the client reports it,
-- otherwise one point per level from 10 minus what is spent.
local function GetUnspent(spent)
    local configID, treeID = GetTraitConfig()
    if configID and treeID and C_Traits.GetTreeCurrencyInfo then
        local ok, currencies = pcall(C_Traits.GetTreeCurrencyInfo, configID, treeID, false)
        if ok and type(currencies) == "table" and #currencies > 0 then
            local q = 0
            for _, c in ipairs(currencies) do q = q + (tonumber(c.quantity) or 0) end
            return q
        end
    end
    return math.max(0, (UnitLevel("player") or 0) - (FIRST_POINT_LEVEL - 1) - (spent or 0))
end

-- Points ahead of one per level from 10 (1.6.1): the Legacy perk Talented gives the first ones at 5-9. Counted from the
-- points the character has, so any rank of it works; 0 when the client doesn't report them.
function T.Extra(tree)
    local total = 0
    for _, info in pairs(tree or {}) do total = total + (info.rank or 0) end
    total = total + (tree and GetUnspent(total) or 0)
    if total <= 0 then return 0 end
    return math.max(0, math.min(5, total - ((UnitLevel("player") or 0) - (FIRST_POINT_LEVEL - 1))))
end
-- The level a character without Talented has this many points at: our models' numbers go by it.
local function PointLevel(tree) return math.min(60, (UnitLevel("player") or 0) + T.Extra(tree)) end

-- =========================================================================
-- 3. COMPARING THE TREE WITH A BUILD
-- =========================================================================
-- Returns a status table:
--   nextIndex/nextName/nextRank: the first point of the build not yet spent
--   nextOf[name]: the build step (1 = first point) of that talent's next unspent rank
--   onTrack: how many of the build's points (in order) are already in place
--   spent, unspent: points spent and still to spend
--   off: talents ranked higher than the whole build ever takes them
function T.Evaluate(build, tree)
    local st = { spent = 0, off = {}, upcoming = {}, nextOf = {} }
    if not (build and tree) then return st end

    local planned = {}
    for i, name in ipairs(build.points) do
        planned[name] = (planned[name] or 0) + 1
        local have = tree[name] and tree[name].rank or 0
        if have < planned[name] then
            if not st.nextOf[name] then st.nextOf[name] = i end
            if not st.nextIndex then
                st.nextIndex, st.nextName, st.nextRank = i, name, planned[name]
            end
            if #st.upcoming < UPCOMING_LINES then
                table.insert(st.upcoming, { index = i, name = name, rank = planned[name],
                    max = (tree[name] and tree[name].max) })
            end
        end
    end
    st.onTrack = st.nextIndex and (st.nextIndex - 1) or #build.points

    for name, info in pairs(tree) do
        st.spent = st.spent + info.rank
        local extra = info.rank - (planned[name] or 0)
        if extra > 0 then table.insert(st.off, { name = name, extra = extra }) end
    end
    table.sort(st.off, function(a, b) return a.name < b.name end)
    st.unspent = GetUnspent(st.spent)
    st.complete = st.nextIndex == nil
    return st
end

-- The part of a build the player is on now: the build itself, or its respec
-- once the player is at the respec level and has reset (nothing spent outside
-- the respec's talents). Returns view, respecDue; respecDue means the player
-- is at the respec level but still on the old talents.
-- Points spent in talents a build doesn't take (at those ranks).
function T.OffPoints(st)
    local n = 0
    for _, o in ipairs(st.off) do n = n + o.extra end
    return n
end

-- A player past the respec level is on whichever phase their talents fit
-- better, so a respec that differs from ours by a few points still counts.
function T.ActiveView(b, tree)
    local r = b and b.respec
    if not (r and tree) or (UnitLevel("player") or 0) < r.level then return b, false end
    local off2 = T.OffPoints(T.Evaluate(r, tree))
    if off2 == 0 or off2 < T.OffPoints(T.Evaluate(b, tree)) then return r, false end
    return b, true
end

-- Learn Next (2026-11-18): stage the build's next points, as many as there are unspent points,
-- in the build's order, with the same call the game's talent window uses on a click
-- (C_Traits.PurchaseRank, as DaylightUI's Book/Spend.lua does). Nothing is applied here: the
-- window shows them staged and the player clicks Apply Changes (or Undo). The game checks every
-- rank (tier gates, prerequisites, cost); the first refusal stops the run.
-- Returns staged, why: staged = ranks staged; why = a reason key when nothing could be.
local function LiveRanks(configID, node)
    local ok, info = pcall(C_Traits.GetNodeInfo, configID, node)
    if not (ok and type(info) == "table") then return nil end
    return tonumber(info.ranksPurchased) or tonumber(info.currentRank) or 0, info
end

function T.LearnPlan(group)   -- group: the spec group shown (the panel passes ViewGroup())
    group = group or ActiveGroup()
    if group ~= ActiveGroup() then return nil, "inactive" end
    if InCombatLockdown and InCombatLockdown() then return nil, "combat" end
    if not (C_Traits and C_Traits.PurchaseRank and C_Traits.GetNodeInfo) then return nil, "api" end
    local b = GetActiveBuild(group); if not b then return nil, "nobuild" end
    local tree = ReadTree(group); if not tree then return nil, "notree" end
    local view, respecDue = T.ActiveView(b, tree)
    if respecDue then return nil, "respec" end
    local configID = GetTraitConfig(group); if not configID then return nil, "api" end
    local budget = InGroup(group, GetUnspent, nil)
    local plan, planned, live = {}, {}, {}
    for _, name in ipairs(view.points) do
        if #plan >= budget then break end
        planned[name] = (planned[name] or 0) + 1
        local t = tree[name]
        if not (t and t.nodeID) then break end            -- a talent the client doesn't show: stop there
        if live[name] == nil then live[name] = LiveRanks(configID, t.nodeID) or t.rank or 0 end
        if live[name] < planned[name] then
            table.insert(plan, { name = name, nodeID = t.nodeID, rank = planned[name] })
            live[name] = live[name] + 1
        end
    end
    if #plan == 0 then return plan, (budget <= 0) and "nopoints" or "complete" end
    return plan, nil, configID
end

function T.LearnNext(group)
    local plan, why, configID = T.LearnPlan(group)
    if not plan or #plan == 0 then return 0, why end
    local staged = 0
    for _, p in ipairs(plan) do
        local ok, res = pcall(C_Traits.PurchaseRank, configID, p.nodeID)
        if not (ok and res) then why = "refused"; plan.stoppedAt = p; break end
        staged = staged + 1
    end
    MarkTreeDirty()
    local book = DaylightBook()
    if book and book.Talents and type(book.Talents.Soon) == "function" then pcall(book.Talents.Soon) end
    return staged, why, plan
end


-- CLOSEST BUILD (1.6.0): for a character that already has talents and wants no respec.
-- T.Fit: how the player's points fit a build, or nil (no points, or the build needs a respec from here).
--   spent, fits: points spent, and how many of them the whole build also takes
--   missed: { { name, n } ... } the build's points that are out of reach without a respec: filling the rest in the
--   build's order runs out of points there
--   score: points outside the build count 1, points it only takes later count half; lower is closer
local MAX_POINTS = 51
function T.Fit(b, tree)
    local view, respecDue = T.ActiveView(b, tree)
    if not tree or respecDue or (b.respec and view == b) then return nil end
    local spent = 0
    for _, info in pairs(tree) do spent = spent + info.rank end
    if spent == 0 then return nil end
    local f = { build = b, spent = spent, fits = 0, missed = {} }
    local left, now, planned, missedAt = math.max(0, MAX_POINTS - spent), 0, {}, {}
    for i, name in ipairs(view.points) do
        planned[name] = (planned[name] or 0) + 1
        if (tree[name] and tree[name].rank or 0) >= planned[name] then
            f.fits = f.fits + 1
            if i <= spent then now = now + 1 end
        elseif left > 0 then
            left = left - 1
        else
            local m = missedAt[name]
            if not m then m = { name = name, n = 0 }; missedAt[name] = m; table.insert(f.missed, m) end
            m.n = m.n + 1
        end
    end
    f.score = (spent - f.fits) + (f.fits - now) / 2
    return f
end

-- How many of a build's points are in place, in any order.
function T.Placed(view, tree)
    local planned, n = {}, 0
    for _, name in ipairs(view.points) do
        planned[name] = (planned[name] or 0) + 1
        if (tree[name] and tree[name].rank or 0) >= planned[name] then n = n + 1 end
    end
    return n
end

-- The closest build of each kind: solo, dungeon and PvP leveling builds below 60; raid, farming and PvP builds at 60.
-- Only builds that keep at least half the points. Equal fits: a tree's main build before its variants, then the faster one.
function T.ClosestBuilds(tree)
    local at60 = (UnitLevel("player") or 0) >= 60
    local best = {}
    local function Before(a, b)
        if a.score ~= b.score then return a.score < b.score end
        local x, y = a.build, b.build
        if (x.variant or false) ~= (y.variant or false) then return not x.variant end
        if (x.fastest or false) ~= (y.fastest or false) then return x.fastest end
        return (x.slower or 0) < (y.slower or 0)
    end
    for _, b in ipairs(ClassBuilds()) do
        if not b.theorycraft and (b.stage == "leveling") ~= at60 then
            local key, f = b.mode or b.stage, tree and T.Fit(b, tree)
            if f and f.fits * 2 >= f.spent and (not best[key] or Before(f, best[key])) then best[key] = f end
        end
    end
    local list = {}
    for _, key in ipairs(at60 and { "raid", "farming", "pvp" } or { "solo", "dungeon", "pvp" }) do
        if best[key] then table.insert(list, best[key]) end
    end
    return list
end

local function MissedText(f)
    local names = {}
    for _, m in ipairs(f.missed) do table.insert(names, L[m.name] .. " " .. m.n) end
    return table.concat(names, ", ")
end

-- Build lists: each build's fit and the mark on the closest ones.
local function ClosestIds()
    local tree, ids = ReadTree(), {}
    for _, f in ipairs(tree and T.ClosestBuilds(tree) or {}) do ids[f.build.id] = true end
    return ids, tree
end
local function RowMark(isActive, isClosest)
    return isActive and ("|cff55ff55" .. L["Active"] .. "|r") or isClosest and ("|cff00ccff" .. L["Closest"] .. "|r") or ""
end

local function TalentLabel(entry, tree)
    local max = entry.max or (tree and tree[entry.name] and tree[entry.name].max)
    if max then return string.format("%s (%d/%d)", L[entry.name], entry.rank, max) end
    return string.format(L["%s (rank %d)"], L[entry.name], entry.rank)
end

-- =========================================================================
-- 3b. FLEXIBLE POINTS (FlexData.lua: what one point of each talent is worth, from our leveling models)
-- =========================================================================
local FLEX_SHOWN = 3
local FLEX_MAX = 2      -- the panel calls a point flexible up to this % lost
local flexByID = {}  -- class -> spellID -> English name
local FlexNeeded  -- below

-- The build's points at the player's level: { ranks, costs, total, class } or nil when there are no numbers
-- (PvP and level-60 builds, the part after a respec, a level our model doesn't cover).
-- costs[name] = % lost without one point; false = not measured (at this level or at all).
-- from[name] = the level its numbers start at, when that is still to come.
-- needed[name] = the talents that need this one full: its points can't move, whatever one of them is worth.
-- worth[name] = { level, % } for the build's talents: what a point is worth when the build takes it (or now, if that is
-- past), at the first level our model has a number for it. For talents not learned yet.
local function FlexWorth(view, data, lvl, extra)
    local out = {}
    for i, name in ipairs(view.points) do
        local c = data[name]
        if c and not out[name] then
            local at = math.max(view.levelOf(i), lvl)
            for j = 2, #c do
                local start = c[1] + 5 * (j - 2)
                if c[j] and (start + 4 >= at or start == 60) then
                    out[name] = { math.max(start, at) - extra, c[j] }
                    break
                end
            end
        end
    end
    return out
end
local function FlexFrom(c, lvl, extra)
    for i = 2, #c do
        if c[i] then local start = c[1] + 5 * (i - 2); return start > lvl and start - extra or nil end
    end
end
function T.FlexPlan(view, tree)
    local data = view and not view.parent and T.Flex and T.Flex[view.id]
    local info = data and T.FlexTalents and T.FlexTalents[view.class]
    local lvl = PointLevel(tree)
    local n = math.min(view and #view.points or 0, lvl - FIRST_POINT_LEVEL + 1)
    if not info or n < 1 then return nil end
    local plan = { ranks = {}, costs = {}, total = {}, from = {}, class = view.class }
    for i, name in ipairs(view.points) do
        plan.total[name] = (plan.total[name] or 0) + 1
        if i <= n then plan.ranks[name] = plan.total[name] end
    end
    local any = false
    for name in pairs(plan.ranks) do
        local c = data[name]
        if c then
            plan.from[name] = FlexFrom(c, lvl, T.Extra(tree))
            local i = 2 + math.floor(lvl / 5) - c[1] / 5
            if i >= 2 then c = c[i] else c = nil end  -- below the first band: c[1] is its level, not a cost
            any = any or (c and true or false)
        end
        plan.costs[name] = c
    end
    plan.needed = FlexNeeded(plan)
    plan.worth = FlexWorth(view, data, lvl, T.Extra(tree))
    return any and plan or nil
end

-- The same for the points the character really has (our own window): on a character that left the build, swaps must
-- be legal from there. A point the whole build never takes is free to move.
local FREE = -100
local FlexName  -- below
function T.FlexReal(view, tree)
    local base = T.FlexPlan(view, tree)
    if not (base and tree) then return nil end
    local data, lvl, any = T.Flex[view.id], PointLevel(tree), false
    local plan = { ranks = {}, costs = {}, total = base.total, from = {}, worth = base.worth, class = base.class }
    for key, info in pairs(tree) do
        local name = (info.rank or 0) > 0 and FlexName(key, info, plan.class)
        if name then
            any = true
            plan.ranks[name] = info.rank
            local c = data[name]
            if info.rank > (plan.total[name] or 0) then c = FREE
            elseif c then
                plan.from[name] = FlexFrom(c, lvl, T.Extra(tree))
                local i = 2 + math.floor(lvl / 5) - c[1] / 5
                c = i >= 2 and c[i] or false
            end
            plan.costs[name] = c or false
        end
    end
    plan.needed = FlexNeeded(plan)
    return any and plan or nil
end

-- The talents in this set whose prerequisites can't be learned first, at full rank: { [name] = rank }, empty when all can.
local function FlexStuck(ranks, class)
    local info, needs = T.FlexTalents[class], T.FlexNeeds and T.FlexNeeds[class] or {}
    local got, left, more = {}, {}, true
    for name, r in pairs(ranks) do if r > 0 then left[name] = r end end
    local function Full(n) return (got[n] or 0) >= info[n][3] end
    while more do
        more = false
        for name, r in pairs(ranks) do
            if left[name] then
                local need, ok = needs[name], true
                if need then
                    for _, p in ipairs(need.all) do if not Full(p) then ok = false end end
                    if ok and #need.any > 0 then
                        ok = false
                        for _, p in ipairs(need.any) do if Full(p) then ok = true end end
                    end
                end
                if ok then got[name] = r; left[name] = nil; more = true end
            end
        end
    end
    return left
end

-- Which points hold up a talent the player has or the build takes later: { [name] = { talents that need it full } }.
function FlexNeeded(plan)
    local needs, out, all = T.FlexNeeds and T.FlexNeeds[plan.class] or {}, {}, {}
    for name, r in pairs(plan.total) do all[name] = r end
    for name, r in pairs(plan.ranks) do all[name] = math.max(r, all[name] or 0) end
    local before = FlexStuck(all, plan.class)
    for dep, need in pairs(needs) do
        if all[dep] and not before[dep] then
            for _, list in ipairs({ need.all, need.any }) do
                for _, name in ipairs(list) do
                    if all[name] then
                        all[name] = all[name] - 1
                        if FlexStuck(all, plan.class)[dep] then
                            out[name] = out[name] or {}
                            table.insert(out[name], dep)
                        end
                        all[name] = all[name] + 1
                    end
                end
            end
        end
    end
    for _, list in pairs(out) do table.sort(list) end
    return out
end

-- Can this set of points be learned? Each tier needs 5 points per tier above it in its tree, and a talent's
-- prerequisites must be learnable first, at full rank.
local function FlexLegal(ranks, class)
    local info = T.FlexTalents[class]
    local spent = {}
    for name, r in pairs(ranks) do
        local t = info[name]
        if not t or r > t[3] then return false end
        local key = t[1] * 100 + t[2]
        spent[key] = (spent[key] or 0) + r
    end
    for name, r in pairs(ranks) do
        local t = info[name]
        if r > 0 then
            local above = 0
            for tier = 1, t[2] - 1 do above = above + (spent[t[1] * 100 + tier] or 0) end
            if above < 5 * (t[2] - 1) then return false end
        end
    end
    return next(FlexStuck(ranks, class)) == nil
end
-- The points that can come out of the plan, cheapest first: { { name, cost } ... }, and the names of those not measured.
-- target: the talent the point goes into (nil: anywhere; the rest of the build must stand without it).
function T.FlexDonors(plan, target)
    local list, unknown = {}, {}
    local info = T.FlexTalents[plan.class]
    if target and not (info[target] and (plan.ranks[target] or 0) < info[target][3]) then return list, unknown end
    for name, r in pairs(plan.ranks) do
        if name ~= target and not plan.needed[name] then
            local try = {}
            for k, v in pairs(plan.ranks) do try[k] = v end
            try[name] = r - 1
            if target then try[target] = (try[target] or 0) + 1 end
            if plan.costs[name] ~= nil and FlexLegal(try, plan.class) then
                if plan.costs[name] then table.insert(list, { name = name, cost = plan.costs[name] })
                else table.insert(unknown, name) end
            end
        end
    end
    table.sort(list, function(a, b) if a.cost ~= b.cost then return a.cost < b.cost end return a.name < b.name end)
    table.sort(unknown)
    return list, unknown
end

local function FlexCost(c) return c <= FREE and "0%" or c < 0.1 and "<0.1%" or string.format("%.1f%%", c) end
-- The same as a loss, for lists and tiles: "-1.3%".
local function FlexLoss(c) return (c <= FREE or c < 0.1) and FlexCost(c) or "-" .. FlexCost(c) end
local function FlexUnknown(unknown)
    local names = {}
    for i = 1, math.min(#unknown, FLEX_SHOWN) do names[i] = L[unknown[i]] end
    return string.format(L["Not measured: %s"], table.concat(names, ", "))
end

-- A talent's English name from the tree: its key, or (no build of the class takes it) by its spellID.
function FlexName(key, info, class)
    local all = T.FlexTalents and T.FlexTalents[class]
    if not all then return nil end
    if all[key] then return key end
    if not flexByID[class] then
        flexByID[class] = {}
        for name, t in pairs(all) do flexByID[class][t[4]] = name end
    end
    return info.sid and flexByID[class][info.sid]
end

-- Tooltip lines for a talent: what a point in it is worth, or which point to give up for one more here.
-- { { left, right } ... } or nil.
function T.FlexLines(plan, name)
    local rows = {}
    local have = plan.ranks[name] or 0
    local needed = plan.needed[name]
    if needed then
        local names = {}
        for i, n in ipairs(needed) do names[i] = L[n] end
        needed = table.concat(names, ", ")
    end
    local worth = have == 0 and plan.worth[name]
    if worth then table.insert(rows, { string.format(L["From level %d, a point here is worth about %s to your build."], worth[1], FlexCost(worth[2])) }) end
    if needed then
        table.insert(rows, { string.format(have > 0 and L["Keep every point here: needed for %s."] or L["Needed for %s."], needed) })
    elseif have > 0 and (plan.costs[name] ~= nil or plan.from[name]) then
        local c = plan.costs[name]
        table.insert(rows, { c and c <= FREE and L["Not part of your build: free to move."] or c and string.format(L["One point less here costs your build about %s."], FlexCost(c))
            or plan.from[name] and string.format(L["Measured from level %d+."], plan.from[name])
            or L["Our model has no number for this talent at your level: it may be utility, or pay off at another level."] })
    end
    if (plan.total[name] or 0) <= have then  -- the build puts no more points here later
        local list, unknown = T.FlexDonors(plan, name)
        if #list + #unknown > 0 then
            table.insert(rows, { L["To fit one more point here, take one from:"] })
            for i = 1, math.min(#list, FLEX_SHOWN) do table.insert(rows, { "  " .. L[list[i].name], FlexLoss(list[i].cost) }) end
            if #unknown > 0 then table.insert(rows, { "  |cff999999" .. FlexUnknown(unknown) .. "|r" }) end
        end
    end
    return #rows > 0 and rows or nil
end

-- =========================================================================
-- 4. GEAR JUDGE LINK
-- =========================================================================
-- The weights role a spec group's build asks for: leveling, endgame, pvp.
local function BuildRole(group)
    local b = GetActiveBuild(group)
    if not (db and db.linkGear and b) then return nil end
    local tree = b.respec and ReadTree(group)
    local view = tree and T.ActiveView(b, tree) or b
    return view.leveling, view.endgame, IsPvPBuild(b)
end

-- The role each spec group's build last asked for ("" = none), as one string. Empty until the first ApplyGearLink.
local lastRoles = {}
-- Stores both groups' roles; true when one differs from its own last role (never on the first call).
local function RolesChanged()
    local changed = false
    for group = 1, 2 do
        local lev, endg, pvp = BuildRole(group)
        local role = (lev or endg) and table.concat({ tostring(lev), tostring(endg), pvp and "pvp" or "" }, "|") or ""
        if lastRoles[group] and lastRoles[group] ~= role then changed = true end
        lastRoles[group] = role
    end
    return changed
end

local function ApplyGearLink()
    local MSC = GetMSC()
    if not (MSC and MSC.SetTalentBuildRole) then return end
    -- Gear Judge asks for the other spec's build when it scores that spec.
    MSC.GetTalentBuildRoleForGroup = function(group)
        local lev, endg, pvp = BuildRole(group)
        if not (lev or endg) then return nil end
        local b = GetActiveBuild(group)
        return { leveling = lev, endgame = endg, pvp = pvp or nil, name = b and BuildName(b) or nil }
    end
    local ag = ActiveGroup()
    local b = GetActiveBuild(ag)
    if db.linkGear and b then
        local tree = b.respec and ReadTree(ag)
        local view = tree and T.ActiveView(b, tree) or b
        -- PvP builds also turn on the PvP weight model (at every level).
        MSC.SetTalentBuildRole(view.leveling, view.endgame, IsPvPBuild(b), BuildName(b))
    else
        MSC.SetTalentBuildRole(nil, nil)
    end
    -- After the new role is set, so nothing is scored again with the old one. Only on a real change:
    -- this function also runs after every talent point, and the refresh drops all cached scores.
    if RolesChanged() and MSC.OnScoringSettingsChanged then MSC.OnScoringSettingsChanged() end
end

-- =========================================================================
-- 5. TALENT WINDOW: HIGHLIGHT + PANEL
-- =========================================================================
local glow, panel
local hookedFrame = false

local function GetTalentsFrame()
    local psf = _G.PlayerSpellsFrame
    return psf and psf.TalentsFrame or nil
end

local function CreateGlow()
    glow = CreateFrame("Frame")
    glow:Hide()
    -- Gold, not green: learnable nodes already have green borders. Two stacked
    -- ADD layers so it stays bright against the tree art.
    glow.texs = {}
    for i = 1, 2 do
        local tex = glow:CreateTexture(nil, "OVERLAY")
        tex:SetTexture("Interface\\Buttons\\UI-ActionButton-Border")
        tex:SetBlendMode("ADD")
        tex:SetVertexColor(1, 0.82, 0)
        tex:SetPoint("CENTER")
        glow.texs[i] = tex
    end
    local ag = glow:CreateAnimationGroup()
    ag:SetLooping("BOUNCE")
    local a = ag:CreateAnimation("Alpha")
    a:SetFromAlpha(1)
    a:SetToAlpha(0.6)
    a:SetDuration(0.6)
    glow.anim = ag
end

local function HideGlow()
    if glow then
        glow:Hide()
        glow.anim:Stop()
    end
end

local function ShowGlowOn(button)
    if not glow then CreateGlow() end
    glow:SetParent(button)
    glow:ClearAllPoints()
    glow:SetAllPoints(button)
    glow:SetFrameLevel((button:GetFrameLevel() or 1) + 10)
    local w = button:GetWidth() or 40
    for _, tex in ipairs(glow.texs) do tex:SetSize(w * 2, w * 2) end
    glow:Show()
    glow.anim:Play()
end

-- Order badges: on every node the build still puts points in, the build step
-- (1 to 51) of its next point, top-left of the button (the rank count sits
-- bottom-right). As ranks are learned each badge moves on to the next step.
local badges = {}
-- Buttons carrying a badge get btn.sgjSteps: every step of that talent in the
-- build (learned ones greyed), added to the button's tooltip. The tree pools
-- its buttons, so the tags are cleared on each refresh.
local tagged, hookedButtons = {}, {}

local function HideBadges()
    for _, bd in ipairs(badges) do bd:Hide() end
    for btn in pairs(tagged) do btn.sgjSteps, btn.sgjFlex, btn.sgjFlexPlan = nil, nil, nil end
    wipe(tagged)
end

local function AddStepsToTooltip(btn)
    if not ((btn.sgjSteps or btn.sgjFlex) and GameTooltip:IsOwned(btn)) then return end
    local flex = btn.sgjFlex and T.FlexLines(btn.sgjFlexPlan, btn.sgjFlex)
    if not (btn.sgjSteps or flex) then return end
    GameTooltip:AddLine(" ")
    if btn.sgjSteps then
        GameTooltip:AddLine(L["SGJ build steps:"], 1, 0.82, 0)
        GameTooltip:AddLine(btn.sgjSteps, 1, 1, 1, true)
    end
    if flex then
        GameTooltip:AddLine(L["SGJ flexible points:"], 1, 0.82, 0)
        for _, r in ipairs(flex) do
            if r[2] then GameTooltip:AddDoubleLine(r[1], r[2], 1, 1, 1, 1, 1, 1) else GameTooltip:AddLine(r[1], 1, 1, 1, true) end
        end
    end
    GameTooltip:Show()
end

-- "1 (L10), 2 (L11)" for every point the build puts in this talent; ranks
-- already learned are grey.
local function StepsText(view, name, have, extra)
    local parts, rank = {}, 0
    for i, n in ipairs(view.points) do
        if n == name then
            rank = rank + 1
            local s = string.format("%d (%s)", i, string.format(L["L%d"], view.levelOf(i, extra)))
            if rank <= have then s = "|cff808080" .. s .. "|r" end
            table.insert(parts, s)
        end
    end
    return table.concat(parts, ", ")
end

local function Badge(i)
    local bd = badges[i]
    if not bd then
        bd = CreateFrame("Frame")
        bd:SetSize(18, 16)
        local bg = bd:CreateTexture(nil, "BACKGROUND")
        bg:SetAllPoints()
        bg:SetColorTexture(0, 0, 0, 0.8)
        bd.text = bd:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
        bd.text:SetPoint("CENTER", 0, 0)
        bd.text:SetTextColor(1, 0.82, 0)
        badges[i] = bd
    end
    return bd
end

local function ShowBadges(tf, st, tree, view)
    HideBadges()
    if not (st and tf.GetTalentButtonByNodeID) then return end
    local function HookTip(btn)
        tagged[btn] = true
        if not hookedButtons[btn] and not tf.tipHooked then
            hookedButtons[btn] = true
            btn:HookScript("OnEnter", AddStepsToTooltip)
        end
    end
    -- flexible points: every talent in the window, also the ones the build never takes
    local plan = OwnWindow() and T.FlexReal(view, tree) or T.FlexPlan(view, tree)
    if plan then
        for key, info in pairs(tree) do
            local name = info.nodeID and FlexName(key, info, plan.class)
            local ok, btn = false, nil
            if name then ok, btn = pcall(tf.GetTalentButtonByNodeID, tf, info.nodeID) end
            if ok and btn and btn:IsVisible() then btn.sgjFlex, btn.sgjFlexPlan = name, plan; HookTip(btn) end
        end
    end
    local n = 0
    for name, step in pairs(st.nextOf) do
        local info = tree[name]
        local ok, btn = false, nil
        if info and info.nodeID then ok, btn = pcall(tf.GetTalentButtonByNodeID, tf, info.nodeID) end
        if ok and btn and btn:IsVisible() then
            n = n + 1
            local bd = Badge(n)
            bd:SetParent(btn)
            bd:ClearAllPoints()
            bd:SetPoint("TOPLEFT", btn, "TOPLEFT", -4, 4)
            bd:SetFrameLevel((btn:GetFrameLevel() or 1) + 12)
            bd.text:SetText(step)
            bd:SetWidth(math.max(18, (bd.text:GetStringWidth() or 8) + 8))
            bd:Show()
            btn.sgjSteps = StepsText(view, name, info.rank or 0, T.Extra(tree))
            HookTip(btn)
        end
    end
end

local function FormatOff(off)
    local parts = {}
    for _, o in ipairs(off) do table.insert(parts, L[o.name] .. " +" .. o.extra) end
    return table.concat(parts, ", ")
end

local RefreshPanel -- forward
local PanelUI = { W = 340 } -- the panel's look and its sections (set in 7b)
local PanelPicker  -- forward: the panel's build picker (stage tabs and build rows, as the Builds page), set in 7b

local function CreatePanel()
    panel = CreateFrame("Frame", "SGJTalentsPanel", UIParent, "BackdropTemplate")
    panel:SetSize(PanelUI.W, 230)
    panel:SetFrameStrata("HIGH")
    panel:SetClampedToScreen(true)
    panel:SetMovable(true)
    panel:EnableMouse(true)
    panel:RegisterForDrag("LeftButton")
    panel:SetScript("OnDragStart", panel.StartMoving)
    -- Once dragged, the panel stays where the player put it until the talent window is reopened.
    panel:SetScript("OnDragStop", function(self) self:StopMovingOrSizing(); self.userMoved = true end)
    PanelUI.Frame(panel)

    local change = PanelUI.Button(panel, "LEFT")
    change:SetText(L["Change Build"])
    -- Opening the picker starts on the active build's stage (pickStage nil).
    change:SetScript("OnClick", function() panel.picking = not panel.picking; panel.pickStage = nil; RefreshPanel() end)
    panel.change = change

    -- Learn Next (2026-11-18): stages the build's next points; the player applies them in the talent window.
    local learn = PanelUI.Button(panel, "RIGHT")
    learn:SetText(L["Learn Next"])
    learn:SetScript("OnClick", function()
        local n, why, plan = T.LearnNext(T.ViewGroup())
        if n > 0 then
            Print(string.format(n == 1 and L["|cff00ff001 talent point staged.|r Click Apply Changes in the talent window to keep it, or Undo."]
                or L["|cff00ff00%d talent points staged.|r Click Apply Changes in the talent window to keep them, or Undo."], n))
        end
        if why == "refused" and plan and plan.stoppedAt then
            Print(string.format(L["The game would not take %s yet, so Learn Next stopped there."], TalentLabel(plan.stoppedAt, nil)))
        elseif n == 0 and why == "combat" then Print(L["Talents can't be changed in combat."])
        elseif n == 0 and why == "inactive" then Print(L["Switch to this spec to learn its talents."])
        elseif n == 0 and why == "nopoints" then Print(L["No unspent points"])
        end
        T.QueueRefresh()
    end)
    learn:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_TOP")
        GameTooltip:SetText(L["Learn Next"])
        GameTooltip:AddLine(L["Picks the build's next talents in order, one for each unspent point. Nothing is kept until you click Apply Changes in the talent window; Undo takes them back."], 1, 1, 1, true)
        GameTooltip:Show()
    end)
    learn:SetScript("OnLeave", function() GameTooltip:Hide() end)
    panel.learn = learn

    -- Switches the talent key to our own window (Window.lua); hidden once that is on.
    local try = CreateFrame("Button", nil, panel)
    try:SetNormalFontObject("GameFontHighlightSmall"); try:SetHighlightFontObject("GameFontNormalSmall")
    try:SetText(L["Try our window"])
    try:SetSize((try:GetFontString() and try:GetFontString():GetStringWidth() or 90) + 8, 18); try:SetPoint("TOPRIGHT", -30, -8)
    try:SetScript("OnClick", function() T.Window.Use(true); T.Window.Open() end)
    try:Hide()
    panel.tryOwn = try
end

-- The window the panel docks beside (nil: it stands on its own).
local function PanelHost()
    local own = OwnWindow()
    if own then return own.Frame() end
    local dayPage, book = DaylightPage()
    if dayPage then return book.Window.frame end
    local psf = _G.PlayerSpellsFrame
    if psf and psf:IsShown() and GameWindowLive(psf) then return psf end
end
-- The host's scale against the screen's: the panel takes it, text and all, so it grows and shrinks with a
-- talent window scaled by BlizzMove or the like (Discord 12-22), as the Wish List does at the Auction House.
local function HostScale(host)
    local hs, us = host and host.GetEffectiveScale and host:GetEffectiveScale(), UIParent:GetEffectiveScale()
    if not (type(hs) == "number" and type(us) == "number" and hs > 0 and us > 0) then return 1 end
    return hs / us
end

local function AnchorPanel()
    if panel.userMoved then return end
    local psf = _G.PlayerSpellsFrame
    local dayPage, book = DaylightPage()
    local own = OwnWindow()
    panel.hostScale = HostScale(PanelHost())
    panel:SetScale(panel.hostScale)
    -- No event says a window was scaled: while the panel is up, look twice a second.
    if not panel.scaleWatch and C_Timer and C_Timer.NewTicker then
        panel.scaleWatch = C_Timer.NewTicker(0.5, function()
            if not panel:IsShown() then panel.scaleWatch:Cancel(); panel.scaleWatch = nil; return end
            if not panel.userMoved and math.abs(HostScale(PanelHost()) - (panel.hostScale or 1)) > 0.001 then AnchorPanel() end
        end)
    end
    panel:ClearAllPoints()
    if own then
        panel:SetPoint("TOPLEFT", own.Frame(), "TOPRIGHT", -1, 0)
    elseif dayPage then
        panel:SetPoint("TOPLEFT", book.Window.frame, "TOPRIGHT", 4, -30)
    elseif psf and psf:IsShown() and GameWindowLive(psf) then
        panel:SetPoint("TOPLEFT", psf, "TOPRIGHT", 4, -30)
    else
        panel:SetPoint("CENTER", UIParent, "CENTER", 300, 80)
    end
end

-- The spec group shown in the talent window (its Primary / Secondary tab).
local function ViewGroup()
    local own = OwnWindow()
    if own then return own.Group() end
    local dayPage, book = DaylightPage()
    if dayPage then return book.Spend.Group() end
    local tf = GetTalentsFrame()
    if GameWindowLive(tf) and tf.GetTab and tf.secondarySpecTabID then
        local ok, tab = pcall(tf.GetTab, tf)
        if ok and tab == tf.secondarySpecTabID then return 2 end
        if ok and tab == tf.primarySpecTabID then return 1 end
    end
    return ActiveGroup()
end
T.ViewGroup = ViewGroup

local function RefreshPanelIn()
    if not panel then return end
    if panel.title then
        panel.title:SetText(HasDualSpec() and string.format(L["SGJ Talent Build (%s)"], SpecName(CtxGroup())) or L["SGJ Talent Build"])
    end
    local b = GetActiveBuild()
    local tree = ReadTree()
    if panel.learn then panel.learn:Hide() end
    local own = OwnWindow()
    if panel.tryOwn then panel.tryOwn:SetShown(T.Window and not own and not db.ownWindow or false) end

    PanelUI.Begin()
    if panel.picking then
        PanelUI.Header(L["Choose a build:"])
        local h = PanelPicker(true)
        panel.change:SetText(L["Go Back"])
        panel:SetHeight(h + 102)
        return
    end
    PanelPicker(false)
    panel.change:SetText(L["Change Build"])

    if not b then
        PanelUI.Header(L["|cff999999No build selected|r"])
        local closest = tree and T.ClosestBuilds(tree) or {}
        if #closest > 0 then
            PanelUI.Heading(L["Closest to your talents"], "Blue", L["no respec"])
            for _, f in ipairs(closest) do PanelUI.Card(f) end
        end
        PanelUI.Text(L["Click Change Build to pick one."])
        PanelUI.Finish()
        return
    end
    if not tree then
        PanelUI.Header("|cffffd100" .. BuildName(b) .. "|r", b)
        PanelUI.Text(L["Talents could not be read yet."])
        PanelUI.Finish()
        return
    end

    local view, respecDue = T.ActiveView(b, tree)
    PanelUI.Header("|cffffd100" .. BuildName(view) .. "|r", b)
    local st = T.Evaluate(view, tree)
    if panel.learn then
        -- Learn Next: the points it would stage (the plan checks the same rules as a click: active spec, combat)
        local plan = (not respecDue and not st.complete and st.unspent > 0) and T.LearnPlan(CtxGroup()) or nil
        local n = plan and #plan or 0
        panel.learn:SetText(n > 0 and string.format(L["Learn Next (%d)"], n) or L["Learn Next"])
        panel.learn:SetEnabled(n > 0)
        panel.learn:Show()
    end
    if respecDue then
        PanelUI.Text(string.format(L["|cff00ff00Time to respec:|r reset your talents at a trainer, then follow |cffffd100%s|r."], BuildName(b.respec)))
    else
        PanelUI.Bar(T.Placed(view, tree), #view.points, (st.unspent > 0)
            and string.format(st.unspent == 1 and L["|cff00ff00%d point to spend|r"] or L["|cff00ff00%d points to spend|r"], st.unspent) or L["No unspent points"])
        if st.complete and b.respec and view == b then
            PanelUI.Text(string.format(L["|cff00ff00Done until %d.|r Then respec to |cffffd100%s|r."], b.respec.level, BuildName(b.respec)))
        elseif st.complete then
            PanelUI.Text(L["|cff00ff00Build complete.|r"])
        else
            if b.respec and view == b then PanelUI.Text(string.format(L["|cff999999Respec at %d to %s.|r"], b.respec.level, BuildName(b.respec))) end
            local lvl, shown, unspent = UnitLevel("player") or 0, false, math.max(0, st.unspent)
            local last = (b.respec and view == b) and b.respec.level - 1 or 60
            local first = T.Extra(tree) > 0 and lvl or math.max(lvl, FIRST_POINT_LEVEL - 1)
            for i, u in ipairs(st.upcoming) do
                -- the level this point really comes at: now for the points in hand, then one per level
                local at = i <= unspent and lvl or first + i - unspent
                if at > last then break end
                if not shown then PanelUI.Heading(L["|cffffd100Next talents|r"], "Green"); shown = true end
                PanelUI.Row(u.name, (i == 1 and "|cff55ff55" or "|cffffffff") .. TalentLabel(u, tree) .. "|r", string.format(L["L%d"], at))
            end
        end
        if #st.off > 0 then
            PanelUI.Heading(L["Outside this build"], "Red")
            for _, o in ipairs(st.off) do PanelUI.Row(o.name, L[o.name], "|cffff6060+" .. o.extra .. "|r") end
            -- another build of the same kind that fits clearly better (2 or more points)
            local mine = T.Fit(b, tree)
            for _, f in ipairs(mine and T.ClosestBuilds(tree) or {}) do
                if f.build ~= b and f.build.stage == b.stage and f.build.mode == b.mode and f.score + 2 <= mine.score then
                    PanelUI.Heading(L["Closer to your talents"], "Blue", L["no respec"])
                    PanelUI.Card(f)
                end
            end
        end
        -- points the player has that the build would hardly miss
        local plan, shown = OwnWindow() and T.FlexReal(view, tree) or T.FlexPlan(view, tree), 0
        for _, d in ipairs(plan and T.FlexDonors(plan) or {}) do
            if shown < FLEX_SHOWN and d.cost <= FLEX_MAX and (tree[d.name] and tree[d.name].rank or 0) > 0 then
                if shown == 0 then PanelUI.Heading(L["Most flexible points"], "Teal", L["cost per point"]) end
                shown = shown + 1
                PanelUI.Row(d.name, L[d.name], "|cff999999" .. FlexLoss(d.cost) .. "|r")
            end
        end
    end
    if view.summary then
        PanelUI.Heading(L["How to play"], "Purple")
        PanelUI.Notes(L[view.summary], view)
    end
    PanelUI.Finish()
end

function RefreshPanel() InGroup(ViewGroup(), RefreshPanelIn) end

-- Show/hide the highlight and panel to match the talent window.
-- What ShowBadges and the glow need from DaylightUI's tiles. Its tooltip is redrawn on
-- its own, so the steps line hooks that (HookDaylight), not each tile.
local daylightTree = { tipHooked = true }
function daylightTree:GetTalentButtonByNodeID(nodeID)
    local dayPage = DaylightPage()
    for _, box in ipairs(dayPage and dayPage.trees or {}) do
        local b = box.byNode and box.byNode[nodeID]
        if b then return b end
    end
end

local function RefreshTalentWindow()
    if T.RefreshPage then T.RefreshPage() end
    local own = OwnWindow()
    if own then own.Fill() end
    local dayPage = DaylightPage()
    local tf = own and own.Buttons or dayPage and daylightTree or GetTalentsFrame()
    local shown = own or dayPage or GameWindowLive(tf)
    if (own or dayPage) and not panel then CreatePanel(); panel:Hide() end

    if panel then
        if not shown then panel.dismissed = nil end  -- closed with its X: back the next time the window opens
        if shown and db.showPanel and not panel.dismissed then
            AnchorPanel()
            RefreshPanel()
            panel:Show()
        elseif panel.standalone then
            RefreshPanel()
        else
            panel:Hide()
        end
    end

    if not shown then HideGlow(); HideBadges(); return end
    -- The glow follows the tab shown (its talents and its build).
    local vg = ViewGroup()
    local b = GetActiveBuild(vg)
    local tree = b and ReadTree(vg)
    local view, respecDue
    if tree then view, respecDue = T.ActiveView(b, tree) end
    local st = view and not respecDue and InGroup(vg, T.Evaluate, view, tree)
    local nextInfo = st and st.nextName and tree[st.nextName]
    local button
    if nextInfo and nextInfo.nodeID and tf.GetTalentButtonByNodeID then
        local ok, btn = pcall(tf.GetTalentButtonByNodeID, tf, nextInfo.nodeID)
        if ok then button = btn end
    end
    if button and button:IsVisible() then ShowGlowOn(button) else HideGlow() end
    if st then InGroup(vg, ShowBadges, tf, st, tree, view) else HideBadges() end
    if own then own.Refreshed() end
end

local refreshPending = false

local function QueueRefresh()
    if C_Timer and C_Timer.After then
        if refreshPending then return end
        refreshPending = true
        C_Timer.After(0.1, function() refreshPending = false; RefreshTalentWindow() end)
    else
        RefreshTalentWindow()
    end
end
T.QueueRefresh = QueueRefresh

-- The talent window reloaded its tree: re-read our copy too.
local function OnTreeLoaded()
    MarkTreeDirty()
    QueueRefresh()
end

-- One talent window at a time: the usual one opening closes ours.
local function OneWindow()
    if OwnWindow() and (DaylightPage() or GameWindowLive(GetTalentsFrame())) then T.Window.Close() end
end

local daylightHooked = false

local function HookDaylight()
    if daylightHooked then return end
    local book = DaylightBook()
    local page = book and book.Talents.page
    if not page then return end
    daylightHooked = true
    -- Points picked there and not applied count only while it's open: re-read as it opens and closes.
    local function Changed() MarkTreeDirty(); QueueRefresh() end
    book.Window.frame:HookScript("OnShow", function()
        if panel and not panel.standalone then panel.userMoved = nil end  -- dock beside the window again
        Changed()
    end)
    book.Window.frame:HookScript("OnHide", Changed)
    page:HookScript("OnShow", function() OneWindow(); Changed() end)
    page:HookScript("OnHide", Changed)
    -- Every repaint of the tiles (a set switch, a resize, a point) goes through FillTree.
    hooksecurefunc(book.Talents, "FillTree", QueueRefresh)
    hooksecurefunc(book.Talents, "Tip", AddStepsToTooltip)
end

local function HookTalentWindow()
    if hookedFrame then return end
    local psf = _G.PlayerSpellsFrame
    local tf = GetTalentsFrame()
    if not (psf and tf) then return end
    hookedFrame = true
    if not panel then CreatePanel(); panel:Hide() end
    HookDaylight()
    psf:HookScript("OnShow", function()
        HookDaylight()
        if panel and not panel.standalone then panel.userMoved = nil end  -- dock beside the window again
        OneWindow(); QueueRefresh()
    end)
    psf:HookScript("OnHide", QueueRefresh)
    tf:HookScript("OnShow", function() OneWindow(); QueueRefresh() end)
    tf:HookScript("OnHide", QueueRefresh)
    if type(tf.LoadTalentTreeInternal) == "function" then
        pcall(hooksecurefunc, tf, "LoadTalentTreeInternal", OnTreeLoaded)
    end
    -- Dual Specialization: switching between the Primary and Secondary tabs.
    if type(tf.SetTab) == "function" then pcall(hooksecurefunc, tf, "SetTab", QueueRefresh) end
    QueueRefresh()
end

-- =========================================================================
-- 6. REMINDERS
-- =========================================================================
local lastOffKey
-- 1.4.7: a level-up could print "Next talent" twice a few seconds apart (Forever fires a second event around it);
-- automatic reminders (level, login, spec) skip a line they already printed in the last 15 s.
local lastAutoMsg, lastAutoTime = nil, 0

local function Remind(reason)
    if not db.remind then return end
    local b = GetActiveBuild()
    if not b then return end
    local tree = ReadTree()
    if not tree then return end
    local view, respecDue = T.ActiveView(b, tree)
    if respecDue then
        Print(string.format(L["Level %d: time to respec. Reset your talents at a trainer, then follow |cffffd100%s|r."], b.respec.level, BuildName(b.respec)))
        if reason == "level" and UIErrorsFrame then
            UIErrorsFrame:AddMessage(string.format(L["SGJ: time to respec to %s"], BuildName(b.respec)), 0.3, 1, 0.3)
        end
        return
    end
    local st = T.Evaluate(view, tree)
    if st.complete or st.unspent <= 0 or not st.nextName then return end
    local nextEntry = st.upcoming[1] or { name = st.nextName, rank = st.nextRank }
    local msg = string.format(L["Next talent: |cff00ff00%s|r  (%s)"], TalentLabel(nextEntry, tree), BuildName(view))
    if reason == "level" or reason == "login" or reason == "spec" then
        local now = GetTime and GetTime() or 0
        if msg == lastAutoMsg and now - lastAutoTime < 15 then return end
        lastAutoMsg, lastAutoTime = msg, now
    end
    if reason == "level" and UIErrorsFrame then
        UIErrorsFrame:AddMessage(string.format(L["SGJ: next talent %s"], TalentLabel(nextEntry, tree)), 0.3, 1, 0.3)
    end
    Print(msg)
end

local function CheckOffBuild()
    local b = GetActiveBuild()
    if not b then lastOffKey = nil; return end
    local tree = ReadTree()
    if not tree then return end
    local view, respecDue = T.ActiveView(b, tree)
    if respecDue then lastOffKey = ""; return end
    local st = T.Evaluate(view, tree)
    local key = FormatOff(st.off)
    if key ~= "" and key ~= lastOffKey and lastOffKey ~= nil then
        Print(string.format(L["|cffff6060Off-build:|r %s is not part of %s."], key, BuildName(view)))
    end
    lastOffKey = key
end

-- =========================================================================
-- 7. PUBLIC ACTIONS
-- =========================================================================
-- group: the spec group to set it for (default: the one in context).
function T.SetBuild(id, group)
    if id and not (T.Builds[id] and T.Builds[id].class == PlayerClass()) then
        Print(string.format(L["Unknown build for your class: %s"], tostring(id)))
        return
    end
    group = group or CtxGroup()
    Builds()[group] = id
    ApplyGearLink()
    if HasDualSpec() then
        if id then Print(string.format(L["Build for your %s spec set to |cffffd100%s|r."], SpecName(group), BuildName(T.Builds[id])))
        else Print(string.format(L["Build cleared for your %s spec."], SpecName(group))) end
        if group ~= ActiveGroup() then QueueRefresh(); return end
        lastOffKey = nil
        if id then CheckOffBuild(); Remind("set") end
        QueueRefresh()
        return
    end
    lastOffKey = nil
    if id then
        Print(string.format(L["Build set to |cffffd100%s|r."], BuildName(T.Builds[id])))
        CheckOffBuild()
        if lastOffKey and lastOffKey ~= "" then
            Print(string.format(L["|cffff6060Already off-build:|r %s."], lastOffKey))
        end
        Remind("set")
    else
        Print(L["Build cleared."])
    end
    QueueRefresh()
end

local function FindBuild(arg)
    arg = (arg or ""):lower()
    if arg == "" then return nil end
    for _, b in ipairs(ClassBuilds()) do
        if b.id:lower() == arg or (b.short and b.short:lower() == arg) then return b end
    end
    return nil
end

local function ListBuilds()
    local list = ClassBuilds()
    if #list == 0 then Print(L["No builds for your class yet."]); return end
    local active = GetActiveBuild()
    Print(L["Builds for your class:"])
    for _, st in ipairs(STAGES) do
        for _, ro in ipairs(ROLES) do
            for _, mo in ipairs(st.key == "leveling" and MODES or { {} }) do
                local group = CategoryBuilds(st.key, ro.key, mo.key)
                if #group > 0 then
                    print("  " .. string.format(L["%s:"], CategoryName(st.key, ro.key, mo.key)))
                    for _, b in ipairs(group) do
                        local mark = (active and active.id == b.id) and (" " .. L["|cff00ff00(active)|r"]) or ""
                        print(string.format("     |cffffd100%s|r  %s%s", b.short or b.id, BuildName(b), mark))
                    end
                end
            end
        end
    end
    print("   " .. string.format(L["Use |cffffffff/sgjt set <name>|r, e.g. /sgjt set %s"], list[1].short or list[1].id))
end

local function ShowStandalone()
    if not panel then CreatePanel() end
    panel.standalone = true
    AnchorPanel()
    RefreshPanel()
    panel:Show()
end

SLASH_SGJTALENTS1 = "/sgjt"
SLASH_SGJTALENTS2 = "/sgjtalents"
SlashCmdList["SGJTALENTS"] = function(msg)
    if not IsSupported() then
        Print(L["This plugin needs WoW Forever's talent system and Sharpie's Gear Judge."])
        return
    end
    local cmd, rest = (msg or ""):match("^%s*(%S*)%s*(.-)%s*$")
    cmd = (cmd or ""):lower()
    if cmd == "" or cmd == "show" then
        ShowStandalone()
    elseif cmd == "hide" then
        if panel then panel.standalone = false; panel:Hide() end
    elseif cmd == "window" then
        T.Window.Toggle()
    elseif cmd == "list" then
        ListBuilds()
    elseif cmd == "set" then
        local b = FindBuild(rest)
        if b then T.SetBuild(b.id) else Print(string.format(L["No build named '%s'. Try /sgjt list."], rest)) end
    elseif cmd == "closest" then
        MarkTreeDirty()
        local tree = ReadTree()
        if not tree then Print(L["Talents could not be read yet."]) return end
        local list = T.ClosestBuilds(tree)
        if #list == 0 then Print(L["No build is close to your talents."]) return end
        Print(L["Closest to your talents, no respec:"])
        for _, f in ipairs(list) do
            print(string.format("     |cffffd100%s|r  %s  %d/%d", f.build.short or f.build.id, BuildName(f.build), f.fits, f.spent))
            if #f.missed > 0 then print("        " .. string.format(L["Without a respec you'd miss: %s"], MissedText(f))) end
        end
    elseif cmd == "clear" or cmd == "none" then
        T.SetBuild(nil)
    elseif cmd == "next" then
        if not GetActiveBuild() then Print(L["No build selected. Try /sgjt list."]) return end
        MarkTreeDirty()
        local tree = ReadTree()
        if not tree then Print(L["Talents could not be read yet."]) return end
        local view, respecDue = T.ActiveView(GetActiveBuild(), tree)
        if respecDue then Remind("next") return end
        local st = T.Evaluate(view, tree)
        if st.complete and view.respec and view == GetActiveBuild() then
            Print(string.format(L["Done until %d. Then respec to |cffffd100%s|r."], view.respec.level, BuildName(view.respec))) return
        end
        if st.complete then Print(L["Build complete."]) return end
        Print(string.format(L["Next talent: |cff00ff00%s|r (on track %d/%d, %d unspent)"],
            TalentLabel(st.upcoming[1], tree), st.onTrack, #view.points, st.unspent))
    elseif cmd == "link" then
        db.linkGear = (rest:lower() ~= "off")
        ApplyGearLink()
        Print(string.format(L["Gear Judge follows the build: %s"], db.linkGear and L["|cff00ff00on|r"] or L["|cffff6060off|r"]))
    elseif cmd == "remind" then
        db.remind = (rest:lower() ~= "off")
        Print(string.format(L["Level-up reminders: %s"], db.remind and L["|cff00ff00on|r"] or L["|cffff6060off|r"]))
    else
        Print(L["Commands:"])
        print("   /sgjt - " .. L["show the build panel"])
        print("   /sgjt window - " .. L["open or close Gear Judge's talent window"])
        print("   /sgjt list - " .. L["builds for your class"])
        print("   /sgjt set " .. L["<name> - choose a build"])
        print("   /sgjt closest - " .. L["the builds closest to your talents"])
        print("   /sgjt next - " .. L["the next talent to take"])
        print("   /sgjt clear - " .. L["no build"])
        print("   /sgjt link on|off - " .. L["Gear Judge weights follow the build"])
        print("   /sgjt remind on|off - " .. L["level-up reminders"])
    end
end

-- =========================================================================
-- 7b. PAGE IN THE GEAR JUDGE WINDOW (MSC.RegisterPluginTab)
-- =========================================================================
local page, selectedId
local cat                  -- { stage } shown on the page

-- Start on the active build's stage; otherwise Max Level at 60 (Leveling if the
-- class has no raid builds yet), else Leveling.
local function DefaultCategory()
    local b = GetActiveBuild()
    if b then return { stage = b.stage } end
    local stage = ((UnitLevel("player") or 0) >= 60) and "raid" or "leveling"
    if #CategoryBuilds(stage) == 0 then stage = (stage == "raid") and "leveling" or "raid" end
    return { stage = stage }
end

-- A readable name for a Gear Judge weight profile key.
local function ProfileLabel(key)
    local MSC = GetMSC()
    local pn = MSC and MSC.CurrentClass and MSC.CurrentClass.PrettyNames
    if not key then return L["automatic"] end
    if pn then
        if pn[key] then return pn[key] end
        -- A leveling role names its level bands ("Holy: Solo Leveling (21-40)"); use the highest band's
        -- name without the levels, so the label is the same every time (pairs() order isn't).
        local best, bestLo
        for k, v in pairs(pn) do
            local lo = k:match("^" .. key .. "_(%d+)_%d+$")
            lo = tonumber(lo)
            if lo and (not bestLo or lo > bestLo) then best, bestLo = v, lo end
        end
        if best then return (best:gsub("%s*%(%d+%-%d+%)$", "")) end
    end
    return key
end

-- ---------------------------------------------------------------------------
-- Talent trees (Builds.lua T.Trees / T.TalentInfo, from the client's tables)
-- ---------------------------------------------------------------------------
-- Tree colours by the tree's English name; a tree not listed takes its slot's colour.
local TREE_COLOR = {
    ["Arms"] = { 0.78, 0.55, 0.32 }, ["Fury"] = { 0.90, 0.30, 0.25 }, ["Protection"] = { 0.35, 0.60, 0.95 },
    ["Holy"] = { 0.95, 0.80, 0.35 }, ["Retribution"] = { 0.90, 0.35, 0.40 },
    ["Beast Mastery"] = { 0.45, 0.80, 0.35 }, ["Marksmanship"] = { 0.35, 0.60, 0.95 }, ["Survival"] = { 0.80, 0.55, 0.30 },
    ["Assassination"] = { 0.45, 0.80, 0.35 }, ["Combat"] = { 0.90, 0.75, 0.30 }, ["Subtlety"] = { 0.55, 0.55, 0.85 },
    ["Discipline"] = { 0.85, 0.85, 0.85 }, ["Shadow"] = { 0.65, 0.45, 0.90 },
    ["Elemental"] = { 0.95, 0.55, 0.25 }, ["Enhancement"] = { 0.35, 0.60, 0.95 }, ["Restoration"] = { 0.40, 0.80, 0.45 },
    ["Arcane"] = { 0.70, 0.50, 0.95 }, ["Fire"] = { 0.95, 0.50, 0.20 }, ["Frost"] = { 0.45, 0.75, 1.00 },
    ["Affliction"] = { 0.45, 0.80, 0.35 }, ["Demonology"] = { 0.70, 0.45, 0.90 }, ["Destruction"] = { 0.90, 0.35, 0.25 },
    ["Balance"] = { 0.55, 0.55, 0.95 }, ["Feral Combat"] = { 0.95, 0.65, 0.25 },
}
local SLOT_COLOR = { { 0.95, 0.80, 0.35 }, { 0.35, 0.60, 0.95 }, { 0.90, 0.35, 0.40 } }
local LOCALE = GetLocale and GetLocale() or "enUS"

local function Trees() return T.Trees and T.Trees[PlayerClass()] or {} end
local function TreeColor(i)
    local t = Trees()[i]
    return (t and TREE_COLOR[t.name]) or SLOT_COLOR[i] or { 0.7, 0.7, 0.7 }
end
local function TreeName(i)
    local t = Trees()[i]
    if not t then return "?" end
    return (t.loc and t.loc[LOCALE]) or t.name
end
-- { tree index, tier, max rank } of a build talent, or nil.
local function TalentInfo(name)
    local c = T.TalentInfo and T.TalentInfo[PlayerClass()]
    return c and c[name]
end
local function TalentIcon(name)
    local ids = T.TalentIDs and T.TalentIDs[PlayerClass()]
    local sid = ids and ids[name]
    if not sid then return nil end
    if C_Spell and C_Spell.GetSpellTexture then return C_Spell.GetSpellTexture(sid) end
    return GetSpellTexture and GetSpellTexture(sid)
end
-- Points per tree for a build's talents (the respec's, once past the respec level), and its main tree.
local function TreeSplit(b)
    local view = b
    if b.respec and (UnitLevel("player") or 0) >= b.respec.level then view = b.respec end
    local counts, main = { 0, 0, 0 }, 1
    for _, name in ipairs(view.points) do
        local info = TalentInfo(name)
        if info then counts[info[1]] = (counts[info[1]] or 0) + 1 end
    end
    for i = 1, 3 do if counts[i] > counts[main] then main = i end end
    return counts, main
end

-- One row per run of points in the same talent: "L10-14  Redoubt 1-5/5". A run the player
-- is part way through is split, so the points taken show green and the rest gold.
-- Rows: { lvl, text, color, tree, icon, key, isNext } or { header = text }.
local function OrderRows(view, tree, header, stopLevel, rows)
    rows = rows or {}
    table.insert(rows, { header = header })
    local counts, nextMarked = {}, false
    local i, n, extra = 1, #view.points, T.Extra(tree)
    if stopLevel then
        while n > 0 and view.levelOf(n) >= stopLevel do n = n - 1 end
    end
    local function Add(name, i1, i2, first, last, color, isNext)
        local info = TalentInfo(name)
        local max = (tree and tree[name] and tree[name].max) or (info and info[3])
        local l1, l2 = view.levelOf(i1, extra), view.levelOf(i2, extra)
        local lvl = (l1 == l2) and string.format(L["L%d"], l1) or string.format(L["L%d-%d"], l1, l2)
        local ranks = (first == last) and tostring(last) or (first .. "-" .. last)
        table.insert(rows, { lvl = lvl, text = string.format("%s %s%s", L[name], ranks, max and ("/" .. max) or ""),
            color = color, tree = info and info[1], icon = TalentIcon(name), key = (max == 1), isNext = isNext })
    end
    while i <= n do
        local name = view.points[i]
        local j = i
        while j < n and view.points[j + 1] == name do j = j + 1 end
        local first = (counts[name] or 0) + 1
        local last = first + (j - i)
        counts[name] = last
        local have = tree and tree[name] and tree[name].rank or 0
        if have >= last then
            Add(name, i, j, first, last, "|cff55ff55", false)
        elseif have >= first and not nextMarked then
            local split = i + (have - first)  -- last point taken
            Add(name, i, split, first, have, "|cff55ff55", false)
            Add(name, split + 1, j, have + 1, last, "|cffffd100", true); nextMarked = true
        elseif not nextMarked then
            Add(name, i, j, first, last, "|cffffd100", true); nextMarked = true
        else
            Add(name, i, j, first, last, "|cffaaaaaa", false)
        end
        i = j + 1
    end
    return rows
end

local UpdatePage -- set below (it wraps UpdatePageIn with the shown spec)
local pageGroup -- the spec the Builds page shows (nil = the active one)

-- The build's own model number at the player's level (Builds.lua metric, 2026-11-08): kills per hour (solo), DPS
-- (dungeon), multiple of a pull's healing need (healers), pulls per hour (tanks), duel score (PvP leveling). Below the
-- first level the model has (group builds start at 15) nothing is shown; past the last one, its last value.
local METRIC_FMT = { kph = "%d kills/h", dps = "%d DPS", heal = "%.1fx heal need", tank = "%d pulls/h", duel = "duel %.2f" }
local function MetricText(b)
    local m = b.metric
    if not (m and m.v and METRIC_FMT[m.kind]) then return nil end
    local lvl = math.max(10, math.min(60, UnitLevel("player") or 60))
    local i = lvl - m.from + 1
    if i < 1 then return nil end
    if i > #m.v then i = #m.v end
    local v = m.v[i]
    if not v then return nil end
    if m.kind ~= "heal" and m.kind ~= "duel" then v = math.floor(v + 0.5) end
    return string.format(L[METRIC_FMT[m.kind]], v), lvl
end

-- Small coloured tags under a build's name: Solo / Dungeon / PvP, Fastest, Experimental, Theorycraft, % slower, model number.
local function BuildTags(b)
    local tags = {}
    if b.stage == "leveling" and b.mode then
        table.insert(tags, (MODE_COLOR[b.mode] or "|cffc29bff") .. L[LABEL[b.mode]] .. "|r")
    end
    -- 2026-12-10 (Discord): Fastest / % slower are the whole 10-60 climb, the number is at your level only; say so
    if b.fastest then table.insert(tags, "|cff55ff55" .. L["Fastest to 60"] .. "|r") end
    if b.experimental then table.insert(tags, "|cffff8000" .. L["Experimental"] .. "|r") end
    if b.theorycraft then table.insert(tags, "|cffc29bff" .. L["Theorycraft"] .. "|r") end
    if b.slower then table.insert(tags, "|cff999999" .. string.format(L["%d%% slower to 60"], b.slower) .. "|r") end
    local m = MetricText(b)
    if m then table.insert(tags, "|cffd8d8d8" .. string.format(L["%s now"], m) .. "|r") end
    return table.concat(tags, "  ")
end

-- Hover on a build row: what the tags measure.
local function BuildRowTip(row)
    local b = row.build
    if not b then return end
    local m, lvl = MetricText(b)
    local f = row.fit
    if not (b.fastest or b.slower or m or f) then return end
    GameTooltip:SetOwner(row, "ANCHOR_RIGHT")
    GameTooltip:SetText(BuildName(b))
    if b.fastest then GameTooltip:AddLine(L["Fastest to 60: the least total time from 10 to 60 of this class's solo builds."], 1, 1, 1, true) end
    if b.slower then GameTooltip:AddLine(string.format(L["%d%% slower to 60: more total time from 10 to 60 than the fastest solo build."], b.slower), 1, 1, 1, true) end
    if m then GameTooltip:AddLine(string.format(L["%s now: this build at your level (%d) only. Builds trade places as you level, so the fastest build is not always ahead at every level."], m, lvl), 1, 1, 1, true) end
    if f then
        GameTooltip:AddLine(string.format(L["%d of your %d points fit this build."], f.fits, f.spent), 0, 0.8, 1, true)
        if #f.missed > 0 then GameTooltip:AddLine(string.format(L["Without a respec you'd miss: %s"], MissedText(f)), 1, 1, 1, true) end
    end
    GameTooltip:Show()
end
local function HookBuildRowTip(row)
    row:HookScript("OnEnter", BuildRowTip)
    row:HookScript("OnLeave", function() GameTooltip:Hide() end)
end

-- A stage's builds for a list: role headers (Tank, Healer, DPS), then per role Solo, Dungeon, PvP, the fastest
-- first. Shared by the Builds page and the talent window panel's picker.
local function StageEntries(stage)
    local entries = {}
    for _, r in ipairs(ROLES) do
        local list = CategoryBuilds(stage, r.key)
        if #list > 0 then
            table.insert(entries, { role = r.key, label = L[r.label] })
            table.sort(list, function(a, b)
                local ma, mb = MODE_ORDER[a.mode] or 0, MODE_ORDER[b.mode] or 0
                if ma ~= mb then return ma < mb end
                if (a.fastest and 1 or 0) ~= (b.fastest and 1 or 0) then return a.fastest and true or false end
                return (a.slower or 0) < (b.slower or 0)
            end)
            for _, b in ipairs(list) do table.insert(entries, { build = b }) end
        end
    end
    return entries
end

local ROLE_ICON = "Interface\\LFGFrame\\UI-LFG-ICON-PORTRAITROLES"
local ROLE_COORDS = { tank = { 0, 19/64, 22/64, 41/64 }, healer = { 20/64, 39/64, 1/64, 20/64 }, dps = { 20/64, 39/64, 22/64, 41/64 } }
local ROLE_SECTION = { tank = "Blue", healer = "Green", dps = "Red" }
local WHITE = "Interface\\Buttons\\WHITE8X8"

-- Core theme (nil in an older core, which keeps the old colours).
local function Theme() local MSC = GetMSC(); return MSC and MSC.StyleHeading and MSC.Theme end
local function Heading(fs, color, width) local th = Theme(); if th then GetMSC().StyleHeading(fs, color, width) end end
-- A thin flat bar segment: white texture shaded from dim to full colour.
local function ShadeBar(tex, r, g, b)
    tex:SetTexture(WHITE); tex:SetVertexColor(1, 1, 1, 1)
    tex:SetGradient("HORIZONTAL", CreateColor(r * 0.45, g * 0.45, b * 0.45, 1), CreateColor(r, g, b, 1))
end

local function UpdatePageIn()
    if not page then return end
    local active = GetActiveBuild()
    cat = cat or DefaultCategory()

    -- Stage tabs: the chosen one lit, empty ones greyed.
    for _, btn in ipairs(page.stageButtons) do
        local n = #CategoryBuilds(btn.key)
        btn.Text:SetText((n > 0 and "" or "|cff777777") .. L[btn.label])
        btn:SetSelected(cat.stage == btn.key)
    end

    -- Build list: every build of the stage, grouped by role.
    local entries = StageEntries(cat.stage)
    local sel = selectedId and T.Builds[selectedId]
    if not (sel and sel.class == PlayerClass() and sel.stage == cat.stage) then
        selectedId = (active and active.stage == cat.stage and active.id) or nil
        if not selectedId then
            for _, e in ipairs(entries) do if e.build then selectedId = e.build.id; break end end
        end
    end
    page.SetList(entries, active)

    local b = selectedId and T.Builds[selectedId]
    local th = Theme()
    local nameCol = th and "" or "|cffffd100"
    if not b then
        page.icon:SetTexture(nil)
        page.name:SetText(nameCol .. L[LABEL[cat.stage]] .. "|r")
        page.sub:SetText("")
        page.split:Hide()
        page.info:SetText(L["No builds here for your class yet."])
        page.progress:Hide()
        page.FitInfo()
        page.SetOrder({})
        page.use:Hide(); page.activeTag:Hide(); page.clear:SetEnabled(active ~= nil)
        return
    end

    local tree = ReadTree()
    local isActive = active and active.id == b.id
    local counts, main = TreeSplit(b)
    local t = Trees()[main]
    page.icon:SetTexture(t and t.icon or nil)
    page.name:SetText(nameCol .. BuildName(b) .. "|r")
    local sub = CategoryName(b.stage, b.role, b.mode):gsub(" %- ", " · ")
    if b.fastest then sub = sub .. " · |cff55ff55" .. L["Fastest"] .. "|r" end
    if b.experimental then sub = sub .. " · |cffff8000" .. L["Experimental"] .. "|r" end
    if b.theorycraft then sub = sub .. " · |cffc29bff" .. L["Theorycraft"] .. "|r" end
    page.sub:SetText((th and "" or "|cff999999") .. sub .. "|r")

    -- Tree split bar: one segment per tree, as wide as its share of the points.
    local total = counts[1] + counts[2] + counts[3]
    local barW = page.split:GetWidth()
    if not barW or barW < 10 then barW = 300 end
    local x, labels = 0, {}
    for i = 1, 3 do
        local seg = page.split.segs[i]
        local w = total > 0 and math.floor(barW * counts[i] / total + 0.5) or 0
        if i == 3 then w = math.max(0, barW - x) end
        local c = TreeColor(i)
        if th then ShadeBar(seg, c[1], c[2], c[3]) else seg:SetColorTexture(c[1], c[2], c[3], 1) end
        seg:ClearAllPoints(); seg:SetPoint("TOPLEFT", page.split, "TOPLEFT", x, th and -2 or 0)
        seg:SetSize(math.max(w, 0.01), th and 4 or 8); seg:SetShown(counts[i] > 0)
        x = x + w
        labels[i] = string.format("|cff%02x%02x%02x%s %d|r", math.floor(c[1] * 255), math.floor(c[2] * 255), math.floor(c[3] * 255), TreeName(i), counts[i])
    end
    page.split.label:SetText(table.concat(labels, "    "))
    page.split:Show()

    local info = {}
    if b.summary then table.insert(info, L[b.summary]) end
    -- experimental (2026-10-17): a model result nobody has tried in game yet
    if b.experimental then table.insert(info, L["|cffff8000Experimental:|r from our model only, not yet tried in game."]) end
    -- theorycraft (2026-10-27): only the simulator's perfect play makes it strong; shown, never recommended
    if b.theorycraft then table.insert(info, L["|cffc29bffTheorycraft:|r strong only with perfect play in the simulator; not a recommendation."]) end
    if b.slower then
        local fastest
        for _, x2 in ipairs(T.BuildList) do if x2.class == b.class and x2.fastest then fastest = x2; break end end
        if fastest then table.insert(info, string.format(L["About %d%% slower to level than %s, the fastest solo build, in our model."], b.slower, BuildName(fastest))) end
    end
    local fit = not isActive and tree and T.Fit(b, tree)
    if fit then
        table.insert(info, " ")
        table.insert(info, "|cff00ccff" .. string.format(L["%d of your %d points fit this build."], fit.fits, fit.spent) .. "|r")
        if #fit.missed > 0 then table.insert(info, string.format(L["Without a respec you'd miss: %s"], MissedText(fit))) end
    end
    table.insert(info, " ")
    table.insert(info, string.format(L["|cffffd100Gear Judge weights:|r %s while leveling, %s at 60."], b.stage == "leveling" and BuildName(b) or ProfileLabel(b.leveling), ProfileLabel(b.endgame)))
    if IsPvPBuild(b) then table.insert(info, L["PvP weights at every level: Stamina, armor and burst count for more, and hit stops at the player-vs-player caps."]) end
    if b.respec then
        table.insert(info, string.format(L["|cffffd100Respec at %d:|r %s (weights: %s, then %s at 60)."],
            b.respec.level, BuildName(b.respec), ProfileLabel(b.respec.leveling), ProfileLabel(b.respec.endgame)))
    end
    page.info:SetText(table.concat(info, "\n"))

    -- Progress box (the active build only): a bar, the next talent and its level, off-build points.
    local P = page.progress
    if isActive and tree then
        local view, respecDue = T.ActiveView(b, tree)
        local st = T.Evaluate(view, tree)
        local n = #view.points
        local placed = T.Placed(view, tree)
        P.count:SetText(string.format(L["%d / %d"], placed, n))
        P.fill:SetWidth(math.max(0.01, (P.bar:GetWidth() or 200) * (n > 0 and placed / n or 0)))
        local lines = {}
        if respecDue then
            table.insert(lines, string.format(L["|cff00ff00Time to respec:|r reset your talents at a trainer, then follow %s."], BuildName(b.respec)))
        elseif st.complete and b.respec and view == b then
            table.insert(lines, string.format(L["|cff00ff00Done until %d.|r Then respec to %s."], b.respec.level, BuildName(b.respec)))
        elseif st.complete then
            table.insert(lines, L["|cff00ff00Build complete.|r"])
        else
            local nxt = st.upcoming[1]
            table.insert(lines, string.format(L["Next: %s at level %d"], "|cff00ff00" .. TalentLabel(nxt, tree) .. "|r", view.levelOf(nxt.index, T.Extra(tree))))
            if st.unspent > 0 then
                table.insert(lines, string.format(st.unspent == 1 and L["%d point to spend"] or L["%d points to spend"], st.unspent))
            end
        end
        if #st.off > 0 and not respecDue then
            table.insert(lines, string.format(L["|cffff6060Off-build: %s|r"], FormatOff(st.off)))
        end
        P.text:SetText(table.concat(lines, "\n"))
        P:SetHeight(44 + P.text:GetStringHeight())
        P:Show()
    else
        P:Hide()
    end
    page.FitInfo()

    -- Use this build, or the Active mark when it already is.
    page.use:SetShown(not isActive); page.activeTag:SetShown(isActive and true or false)
    page.clear:SetEnabled(active ~= nil)

    local rows = OrderRows(b, tree, b.respec and string.format(L["|cffffd100Talent order to %d|r"], b.respec.level - 1) or L["|cffffd100Talent order|r"], b.respec and b.respec.level)
    if b.respec then
        local after = OrderRows(b.respec, tree, string.format(L["|cffffd100After the respec at %d|r"], b.respec.level))
        if (UnitLevel("player") or 0) >= b.respec.level then
            -- Past the respec: the new order matters now, the old one is history.
            rows, after = after, rows
        end
        table.insert(rows, { header = " " })
        for _, r in ipairs(after) do table.insert(rows, r) end
    end
    page.SetOrder(rows)
end
UpdatePage = function()
    if not page then return end
    if page.specButtons then
        local dual = HasDualSpec()
        if not dual then pageGroup = nil end
        local g = pageGroup or ActiveGroup()
        for i, btn in ipairs(page.specButtons) do
            btn:SetShown(dual)
            local mark = (i == ActiveGroup()) and " |cff00ff00*|r" or ""
            btn:SetText(SpecName(i) .. mark)
            if i == g then btn:LockHighlight() else btn:UnlockHighlight() end
        end
    end
    if page.ownBox then page.ownBox:SetChecked(db.ownWindow) end
    InGroup(pageGroup or ActiveGroup(), UpdatePageIn)
end
T.RefreshPage = function() if page and page:IsShown() then UpdatePage() end end

-- Layout: stage tabs and the build list (left) | build details, progress, settings (centre) | talent order (right)
local PAGE_LEFT_W, PAGE_RIGHT_W = 236, 300

-- A flat button: dark fill and a thin border; SetSelected lights it gold.
-- With the theme: a faint fill and a 2px accent bar (left, or along the bottom for a tab).
local function FlatButton(parent, w, h, tab)
    local btn = CreateFrame("Button", nil, parent, "BackdropTemplate")
    btn:SetSize(w, h)
    btn:SetBackdrop({ bgFile = WHITE, edgeFile = WHITE, edgeSize = 1 })
    local hl = btn:CreateTexture(nil, "HIGHLIGHT"); hl:SetAllPoints(); hl:SetColorTexture(1, 1, 1, 0.06)
    local th = Theme()
    if th then
        btn.Bar = btn:CreateTexture(nil, "ARTWORK"); btn.Bar:SetColorTexture(unpack(th.Accent)); btn.Bar:Hide()
        if tab then btn.Bar:SetHeight(2); btn.Bar:SetPoint("BOTTOMLEFT", 1, 1); btn.Bar:SetPoint("BOTTOMRIGHT", -1, 1)
        else btn.Bar:SetWidth(2); btn.Bar:SetPoint("TOPLEFT"); btn.Bar:SetPoint("BOTTOMLEFT") end
    end
    function btn:SetSelected(on)
        self.selected = on
        if th then
            local edge = th.Edge
            if on then self:SetBackdropColor(1, 1, 1, 0.06) elseif tab then self:SetBackdropColor(unpack(th.Panel)) else self:SetBackdropColor(1, 1, 1, 0.02) end
            self:SetBackdropBorderColor(edge[1], edge[2], edge[3], (tab or on) and edge[4] or 0)
            self.Bar:SetShown(on and true or false)
            local fs = self.Name or self.Text
            if fs then local c = on and th.Accent or th.Text; local k = on and 1 or 0.8; fs:SetTextColor(c[1] * k, c[2] * k, c[3] * k) end
        elseif on then
            self:SetBackdropColor(0.30, 0.22, 0.05, 0.85); self:SetBackdropBorderColor(1, 0.82, 0, 0.9)
        else
            self:SetBackdropColor(0.08, 0.08, 0.08, 0.85); self:SetBackdropBorderColor(1, 1, 1, 0.12)
        end
    end
    btn:SetSelected(false)
    return btn
end

-- =========================================================================
-- 7c. THE PANEL'S LOOK (1.6.0): a flat dark frame, then sections from the top down: heading, talent rows with
-- icons, build cards, text. Each refresh starts over with PanelUI.Begin and reuses the same pieces.
-- =========================================================================
local PAD = 14
local PLAIN = { Accent = { 0.93, 0.45, 0.68 }, Text = { 0.92, 0.92, 0.92 }, Muted = { 0.55, 0.55, 0.58 }, Window = { 0.06, 0.06, 0.08, 0.97 },
    Section = { Gold = { 1, 0.8, 0.3 }, Red = { 1, 0.45, 0.42 }, Green = { 0.45, 0.88, 0.45 }, Purple = { 0.72, 0.56, 1 }, Blue = { 0.42, 0.68, 1 }, Teal = { 0.35, 0.88, 0.82 } } }
local function Skin() return Theme() or PLAIN end

function PanelUI.Frame(p)
    local th = Skin()
    p:SetBackdrop({ bgFile = WHITE, edgeFile = WHITE, edgeSize = 1 })
    p:SetBackdropColor(th.Window[1], th.Window[2], th.Window[3], 0.97)
    p:SetBackdropBorderColor(1, 1, 1, 0.14)
    local top = p:CreateTexture(nil, "ARTWORK")
    top:SetColorTexture(th.Accent[1], th.Accent[2], th.Accent[3], 0.9); top:SetHeight(2)
    top:SetPoint("TOPLEFT", 1, -1); top:SetPoint("TOPRIGHT", -1, -1)
    p.title = p:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    p.title:SetPoint("TOPLEFT", PAD, -11); p.title:SetTextColor(unpack(th.Muted))
    p.title:SetText(L["SGJ Talent Build"])

    local close = CreateFrame("Button", nil, p)
    close:SetSize(22, 22); close:SetPoint("TOPRIGHT", -6, -6)
    close:SetNormalFontObject("GameFontDisable"); close:SetHighlightFontObject("GameFontHighlight")
    close:SetText("x")
    -- The X hides the panel until the talent window opens again (a standalone panel: until /sgjt); only the
    -- "Panel beside the talent window" box turns it off for good (1.4.5: the X also cleared that setting, and
    -- something pressed it during loading screens, so the box kept unticking itself)
    close:SetScript("OnClick", function()
        if p.standalone then p.standalone = false else p.dismissed = true end
        p:Hide()
    end)

    p.icon = p:CreateTexture(nil, "ARTWORK")
    p.icon:SetSize(34, 34); p.icon:SetPoint("TOPLEFT", PAD, -30); p.icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
    p.buildName = p:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    p.buildName:SetJustifyH("LEFT"); p.buildName:SetWordWrap(false)
    p.sub = p:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    p.sub:SetPoint("TOPLEFT", p.buildName, "BOTTOMLEFT", 0, -4); p.sub:SetWidth(PanelUI.W - 2 * PAD - 44)
    p.sub:SetJustifyH("LEFT"); p.sub:SetWordWrap(false)

    local bar = CreateFrame("Frame", nil, p)
    bar:SetSize(PanelUI.W - 2 * PAD, 4)
    local bg = bar:CreateTexture(nil, "BACKGROUND"); bg:SetAllPoints(); bg:SetColorTexture(1, 1, 1, 0.08)
    bar.fill = bar:CreateTexture(nil, "ARTWORK"); bar.fill:SetColorTexture(unpack(th.Accent)); bar.fill:SetHeight(4); bar.fill:SetPoint("LEFT")
    bar.Left = bar:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall"); bar.Left:SetPoint("BOTTOMLEFT", bar, "TOPLEFT", 0, 5)
    bar.Right = bar:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall"); bar.Right:SetPoint("BOTTOMRIGHT", bar, "TOPRIGHT", 0, 5)
    p.bar = bar
    p.heads, p.lines, p.cards, p.texts = {}, {}, {}, {}
end

-- The two buttons along the bottom.
function PanelUI.Button(p, side)
    local btn = FlatButton(p, (PanelUI.W - 2 * PAD - 8) / 2, 24)
    btn:SetPoint("BOTTOM" .. side, side == "LEFT" and PAD or -PAD, 12)
    btn:SetNormalFontObject("GameFontHighlightSmall"); btn:SetDisabledFontObject("GameFontDisableSmall")
    btn:SetBackdropColor(1, 1, 1, 0.06); btn:SetBackdropBorderColor(1, 1, 1, 0.16)
    return btn
end

local used = {}
function PanelUI.Begin()
    for _, k in ipairs({ "heads", "lines", "cards", "texts" }) do
        used[k] = 0
        for _, f in ipairs(panel[k]) do f:Hide() end
    end
    panel.bar:Hide()
    if panel.notes then panel.notes:Hide(); panel.notes.thumb:Hide() end
end
local function Piece(kind, make)
    used[kind] = used[kind] + 1
    local f = panel[kind][used[kind]]
    if not f then f = make(); panel[kind][used[kind]] = f end
    f:ClearAllPoints(); f:SetPoint("TOPLEFT", panel, "TOPLEFT", PAD, -panel.y)
    f:Show()
    return f
end

-- The build's name; with a build also its tree icon and what it is for.
function PanelUI.Header(text, b)
    local icon
    if b then local _, main = TreeSplit(b); local t = Trees()[main]; icon = t and t.icon end
    panel.icon:SetTexture(icon); panel.icon:SetShown(icon and true or false)
    panel.buildName:ClearAllPoints()
    panel.buildName:SetPoint("TOPLEFT", icon and PAD + 44 or PAD, b and -33 or -31)
    panel.buildName:SetWidth(PanelUI.W - 2 * PAD - (icon and 44 or 0))
    panel.buildName:SetText(text)
    local now = b and MetricText(b)
    panel.sub:SetText(b and PanelUI.Kind(b) .. (now and "  |cffd8d8d8" .. string.format(L["%s now"], now) .. "|r" or "") or ""); panel.sub:SetShown(b and true or false)
    panel.y = b and 74 or 54
end
function PanelUI.Kind(b)
    local tags = { (MODE_COLOR[b.mode] or "|cff999999") .. L[LABEL[b.mode or b.stage]] .. "|r" }
    if b.fastest then table.insert(tags, "|cff55ff55" .. L["Fastest to 60"] .. "|r") end
    if b.slower then table.insert(tags, "|cff999999" .. string.format(L["%d%% slower to 60"], b.slower) .. "|r") end
    if b.experimental then table.insert(tags, "|cffff8000" .. L["Experimental"] .. "|r") end
    return table.concat(tags, "  ")
end

function PanelUI.Bar(have, total, right)
    local bar = panel.bar
    panel.y = panel.y + 18
    bar:ClearAllPoints(); bar:SetPoint("TOPLEFT", panel, "TOPLEFT", PAD, -panel.y)
    bar.Left:SetText(string.format(L["%d / %d"], have, total)); bar.Right:SetText(right)
    bar.fill:SetWidth(math.max(0.01, (PanelUI.W - 2 * PAD) * (total > 0 and have / total or 0)))
    bar:Show()
    panel.y = panel.y + 10
end

function PanelUI.Heading(text, color, note)
    panel.y = panel.y + 12
    local h = Piece("heads", function()
        local f = CreateFrame("Frame", nil, panel); f:SetSize(PanelUI.W - 2 * PAD, 18)
        f.Text = f:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall"); f.Text:SetPoint("TOPLEFT")
        f.Note = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall"); f.Note:SetPoint("TOPRIGHT"); f.Note:SetTextColor(unpack(Skin().Muted))
        local line = f:CreateTexture(nil, "ARTWORK"); line:SetColorTexture(1, 1, 1, 0.10); line:SetHeight(1)
        line:SetPoint("BOTTOMLEFT"); line:SetPoint("BOTTOMRIGHT")
        return f
    end)
    local c = Skin().Section[color]
    h.Text:SetText((text:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""))); h.Text:SetTextColor(c[1], c[2], c[3])
    h.Note:SetText(note or "")
    panel.y = panel.y + 22
end

-- A talent: icon, name, a short value on the right.
function PanelUI.Row(talent, left, right)
    local r = Piece("lines", function()
        local f = CreateFrame("Frame", nil, panel); f:SetSize(PanelUI.W - 2 * PAD, 18)
        f.Icon = f:CreateTexture(nil, "ARTWORK"); f.Icon:SetSize(16, 16); f.Icon:SetPoint("LEFT"); f.Icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
        f.Right = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall"); f.Right:SetPoint("RIGHT"); f.Right:SetTextColor(unpack(Skin().Muted))
        f.Left = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall"); f.Left:SetPoint("LEFT", 22, 0); f.Left:SetPoint("RIGHT", f.Right, "LEFT", -6, 0)
        f.Left:SetJustifyH("LEFT"); f.Left:SetWordWrap(false)
        return f
    end)
    local icon = TalentIcon(talent)
    r.Icon:SetTexture(icon); r.Icon:SetShown(icon and true or false)
    r.Left:SetText(left); r.Right:SetText(right)
    panel.y = panel.y + 19
end

-- A suggested build: a click uses it, its tooltip is the build list's.
function PanelUI.Card(fit)
    local c = Piece("cards", function()
        local f = FlatButton(panel, PanelUI.W - 2 * PAD, 38)
        f:SetBackdropColor(1, 1, 1, 0.05)
        f.Fit = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall"); f.Fit:SetPoint("TOPRIGHT", -8, -6); f.Fit:SetTextColor(unpack(Skin().Accent))
        f.Title = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall"); f.Title:SetPoint("TOPLEFT", 8, -6); f.Title:SetPoint("TOPRIGHT", f.Fit, "TOPLEFT", -6, 0)
        f.Title:SetJustifyH("LEFT"); f.Title:SetWordWrap(false)
        f.Use = f:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall"); f.Use:SetPoint("BOTTOMRIGHT", -8, 6); f.Use:SetText(L["Use This Build"])
        f.Tags = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall"); f.Tags:SetPoint("BOTTOMLEFT", 8, 6); f.Tags:SetPoint("BOTTOMRIGHT", f.Use, "BOTTOMLEFT", -6, 0)
        f.Tags:SetJustifyH("LEFT"); f.Tags:SetWordWrap(false)
        f:SetScript("OnClick", function(self) GameTooltip:Hide(); T.SetBuild(self.id, ViewGroup()); RefreshPanel() end)
        HookBuildRowTip(f)
        return f
    end)
    c.id, c.build, c.fit = fit.build.id, fit.build, fit
    c.Title:SetText(BuildName(fit.build)); c.Fit:SetText(fit.fits .. "/" .. fit.spent); c.Tags:SetText(PanelUI.Kind(fit.build))
    panel.y = panel.y + 42
end

local function NewText(parent)
    local fs = parent:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    fs:SetWidth(PanelUI.W - 2 * PAD); fs:SetJustifyH("LEFT"); fs:SetJustifyV("TOP"); fs:SetSpacing(2)
    return fs
end
function PanelUI.Text(text)
    panel.y = panel.y + 4
    local t = Piece("texts", function()
        local f = CreateFrame("Frame", nil, panel); f:SetSize(PanelUI.W - 2 * PAD, 14)
        f.Text = NewText(f); f.Text:SetPoint("TOPLEFT"); f.Text:SetTextColor(unpack(Skin().Text))
        return f
    end)
    t.Text:SetText(text)
    local h = t.Text:GetStringHeight() or 14
    t:SetHeight(math.max(1, h))
    panel.y = panel.y + h + 4
end

-- A build's notes split into sentences. A full stop only ends one after a longer word, a number or a bracket and
-- before a new capital, so "z. B." and "ca. 25" stay whole.
function PanelUI.Sentences(text)
    local list, from, at = {}, 1, 1
    text = text:gsub("\227\128\130", "%0\1")  -- the Chinese full stop has no space after it
    while true do
        local dot = text:find("[%.!%?] ", at)
        local cjk = text:find("\1", at, true)
        if cjk and (not dot or cjk < dot) then
            table.insert(list, (text:sub(from, cjk - 1))); from, at = cjk + 1, cjk + 1
        elseif dot then
            local before, after = text:sub(from, dot - 1), text:sub(dot + 2, dot + 2)
            local ends = before:find("%d$") or before:find("%)$") or before:find("[^ \n%.%(][^ \n%.%(][^ \n%.%(]$")
            local korean = before:find("\235\139\164$")  -- a Korean sentence's last syllable: a number may follow
            if ends and (korean or not after:find("[a-z0-9]")) then table.insert(list, (text:sub(from, dot))); from = dot + 2 end
            at = dot + 2
        else
            break
        end
    end
    if from <= #text then table.insert(list, (text:sub(from))) end
    return list
end

-- How to play: the whole text, a sentence at a time, the build's talents in white. It scrolls (mouse wheel, with a
-- thin bar at the side) when the panel would be taller than the screen.
function PanelUI.Notes(text, view)
    local N = panel.notes
    if not N then
        N = CreateFrame("ScrollFrame", nil, panel)
        N.child = CreateFrame("Frame", nil, N); N.child:SetSize(PanelUI.W - 2 * PAD, 10); N:SetScrollChild(N.child)
        N.thumb = panel:CreateTexture(nil, "ARTWORK"); N.thumb:SetWidth(3)
        local c = Skin().Accent; N.thumb:SetColorTexture(c[1], c[2], c[3], 0.7)
        N.texts, N.full, N.room, N.at = {}, 0, 0, 0
        function N.Move(to)
            N.at = math.max(0, math.min(N.full - N.room, to))
            N:SetVerticalScroll(N.at)
            local more = N.full > N.room + 1
            N.thumb:SetShown(more)
            if more then
                N.thumb:SetHeight(math.max(16, N.room * N.room / N.full))
                N.thumb:ClearAllPoints()
                N.thumb:SetPoint("TOPLEFT", N, "TOPRIGHT", 5, -(N.room - math.max(16, N.room * N.room / N.full)) * N.at / (N.full - N.room))
            end
        end
        N:SetScript("OnMouseWheel", function(_, d) N.Move(N.at - d * 40) end)
        panel.notes = N
    end
    local names, seen = {}, {}
    for _, n in ipairs(view.points) do if not seen[n] then seen[n] = true; table.insert(names, L[n]) end end
    table.sort(names, function(a, b) return #a > #b end)  -- "Improved Frost Nova" before a shorter name inside it
    local y = 0
    local list = PanelUI.Sentences(text)
    -- (only Lua's own pattern characters are escaped: %p also matches bytes inside UTF-8 letters on some systems)
    for i = 1, math.max(#list, #N.texts) do
        local fs, line = N.texts[i], list[i]
        if line then
            if not fs then fs = NewText(N.child); fs:SetTextColor(0.68, 0.68, 0.72); N.texts[i] = fs end
            for k, n in ipairs(names) do line = line:gsub(n:gsub("[%^%$%(%)%%%.%[%]%*%+%-%?]", "%%%0"), "\2" .. string.char(128 + k) .. "\3") end
            line = line:gsub("\2(.)\3", function(c) return "|cffffffff" .. names[c:byte() - 128] .. "|r" end)
            fs:SetText(line); fs:ClearAllPoints(); fs:SetPoint("TOPLEFT", 0, -y); fs:Show()
            y = y + (fs:GetStringHeight() or 14) + 5
        elseif fs then
            fs:Hide()
        end
    end
    panel.y = panel.y + 2
    N.full = y
    N.room = math.min(y, math.max(120, (UIParent:GetHeight() or 768) - panel.y - 80))
    N.child:SetHeight(math.max(1, y))
    N:ClearAllPoints(); N:SetPoint("TOPLEFT", panel, "TOPLEFT", PAD, -panel.y); N:SetSize(PanelUI.W - 2 * PAD, math.max(1, N.room))
    N:EnableMouseWheel(N.full > N.room + 1); N:Show()
    if N.build ~= view then N.build = view; N.at = 0 end
    N.Move(N.at)
    panel.y = panel.y + N.room
end
function PanelUI.Finish()
    panel:SetHeight(panel.y + 50)
end

-- The talent window panel's build picker: the Builds page's stage tabs, role headers and rows (name, Solo /
-- Dungeon / PvP, Fastest or % slower, Experimental, Active). A click on a row sets that build. Returns the
-- picker's height; PanelPicker(false) hides it.
local PICK_W, PICK_ROW, PICK_HDR, PICK_LIST_MAX = PanelUI.W, 38, 20, 460
PanelPicker = function(show)
    local P = panel.picker
    if not show then
        if P then P:Hide(); panel.noneBtn:Hide() end
        return 0
    end
    local innerW = PICK_W - 28
    if not P then
        P = CreateFrame("Frame", nil, panel)
        P:SetPoint("TOPLEFT", panel.buildName, "BOTTOMLEFT", 0, -8)
        P:SetWidth(innerW)
        panel.picker = P
        P.tabs = {}
        local totalW = 0
        for _, s in ipairs(STAGES) do totalW = totalW + (s.w or 50) end
        local gap, x = 3, 0
        local scale = (innerW - gap * (#STAGES - 1)) / totalW
        for _, s in ipairs(STAGES) do
            local w = math.floor((s.w or 50) * scale)
            local btn = FlatButton(P, w, 22, true)
            btn:SetPoint("TOPLEFT", x, 0)
            x = x + w + gap
            btn.Text = btn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
            btn.Text:SetPoint("CENTER"); btn.Text:SetWidth(w - 4); btn.Text:SetWordWrap(false)
            btn.key, btn.label = s.key, s.short or s.label
            btn:SetScript("OnClick", function(self) panel.pickStage = self.key; RefreshPanel() end)
            table.insert(P.tabs, btn)
        end
        local sf = CreateFrame("ScrollFrame", nil, P, "UIPanelScrollFrameTemplate")
        sf:SetPoint("TOPLEFT", 0, -30)
        sf:SetPoint("BOTTOMRIGHT", -22, 0)
        local child = CreateFrame("Frame", nil, sf)
        child:SetSize(innerW - 22, 10)
        sf:SetScrollChild(child)
        P.sf, P.child, P.hdrs, P.rows = sf, child, {}, {}
        P.empty = child:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        P.empty:SetPoint("TOPLEFT", 0, -4); P.empty:SetWidth(innerW - 22); P.empty:SetJustifyH("LEFT")
        P.empty:SetText(L["No builds here for your class yet."])
        local none = PanelUI.Button(panel, "RIGHT")
        none:SetText(L["No build"])
        none:SetScript("OnClick", function() T.SetBuild(nil, ViewGroup()); panel.picking = false; RefreshPanel() end)
        panel.noneBtn = none
    end
    P:Show(); panel.noneBtn:Show()

    local active = GetActiveBuild()
    if not panel.pickStage then panel.pickStage = DefaultCategory().stage end
    local stage = panel.pickStage
    for _, btn in ipairs(P.tabs) do
        local n = #CategoryBuilds(btn.key)
        btn.Text:SetText((n > 0 and "" or "|cff777777") .. L[btn.label])
        btn:SetSelected(stage == btn.key)
    end

    local child, w = P.child, innerW - 22
    local closest, tree = ClosestIds()
    local y, nh, nr = 0, 0, 0
    for _, e in ipairs(StageEntries(stage)) do
        if e.role then
            nh = nh + 1
            local h = P.hdrs[nh]
            if not h then
                h = CreateFrame("Frame", nil, child); h:SetHeight(PICK_HDR)
                h.Icon = h:CreateTexture(nil, "ARTWORK"); h.Icon:SetSize(14, 14); h.Icon:SetPoint("LEFT", 0, 0)
                h.Icon:SetTexture(ROLE_ICON)
                h.Text = h:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall"); h.Text:SetPoint("LEFT", h.Icon, "RIGHT", 4, 0)
                P.hdrs[nh] = h
            end
            h:ClearAllPoints(); h:SetPoint("TOPLEFT", 0, -y); h:SetWidth(w)
            h.Icon:SetTexCoord(unpack(ROLE_COORDS[e.role]))
            h.Text:SetText(e.label); Heading(h.Text, ROLE_SECTION[e.role]); h:Show()
            y = y + PICK_HDR
        else
            nr = nr + 1
            local row = P.rows[nr]
            if not row then
                row = FlatButton(child, w, PICK_ROW - 4)
                row.Name = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
                row.Active = row:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
                row.Active:SetPoint("TOPRIGHT", -8, -5)
                row.Name:SetPoint("TOPLEFT", 8, -5); row.Name:SetPoint("TOPRIGHT", row.Active, "TOPLEFT", -6, 0)
                row.Name:SetJustifyH("LEFT"); row.Name:SetWordWrap(false)
                row.Tags = row:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
                row.Tags:SetPoint("BOTTOMLEFT", 8, 5); row.Tags:SetJustifyH("LEFT"); row.Tags:SetWordWrap(false)
                row.Tags:SetPoint("BOTTOMRIGHT", -8, 5)
                row:SetScript("OnClick", function(self) T.SetBuild(self.id, ViewGroup()); panel.picking = false; RefreshPanel() end)
                HookBuildRowTip(row)
                P.rows[nr] = row
            end
            local b = e.build
            row.id = b.id; row.build = b; row.fit = tree and T.Fit(b, tree)
            row:ClearAllPoints(); row:SetPoint("TOPLEFT", 0, -y); row:SetWidth(w)
            row.Name:SetText(BuildName(b))
            row.Tags:SetText(BuildTags(b))
            local isActive = active and active.id == b.id
            row.Active:SetText(RowMark(isActive, closest[b.id]))
            row:SetSelected(isActive and true or false)
            row:Show()
            y = y + PICK_ROW
        end
    end
    for k = nh + 1, #P.hdrs do P.hdrs[k]:Hide() end
    for k = nr + 1, #P.rows do P.rows[k]:Hide() end
    P.empty:SetShown(nr == 0)
    if nr == 0 then y = 24 end
    child:SetHeight(math.max(1, y))
    local listH = math.min(y, PICK_LIST_MAX)
    P:SetHeight(30 + listH)
    local bar = P.sf.ScrollBar
    if bar then
        local need = y > listH + 1
        bar:SetShown(need)
        if not need then P.sf:SetVerticalScroll(0) end
    end
    return 30 + listH
end

local function BuildPage(parent)
    page = CreateFrame("Frame", nil, parent)
    page:SetAllPoints()
    page:Hide()

    -- Columns
    local LCol = CreateFrame("Frame", nil, page)
    LCol:SetPoint("TOPLEFT"); LCol:SetPoint("BOTTOMLEFT"); LCol:SetWidth(PAGE_LEFT_W)
    local R = CreateFrame("Frame", nil, page)
    R:SetPoint("TOPRIGHT"); R:SetPoint("BOTTOMRIGHT"); R:SetWidth(PAGE_RIGHT_W)
    local C = CreateFrame("Frame", nil, page)
    C:SetPoint("TOPLEFT", LCol, "TOPRIGHT"); C:SetPoint("BOTTOMRIGHT", R, "BOTTOMLEFT")
    for _, col in ipairs({ LCol, R }) do
        local shade = col:CreateTexture(nil, "BACKGROUND"); shade:SetAllPoints(); shade:SetColorTexture(0, 0, 0, 0.25)
    end
    local function Divider(col, side)
        local t = col:CreateTexture(nil, "BORDER"); t:SetColorTexture(1, 1, 1, 0.08); t:SetWidth(1)
        t:SetPoint("TOP" .. side, 0, 0); t:SetPoint("BOTTOM" .. side, 0, 0)
    end
    Divider(LCol, "RIGHT"); Divider(R, "LEFT")

    -- ==========================================
    -- LEFT: TITLE, STAGE TABS, BUILD LIST
    -- ==========================================
    local innerW = PAGE_LEFT_W - 24
    local th = Theme()
    local title = LCol:CreateFontString(nil, "OVERLAY", th and "GameFontNormal" or "GameFontNormalLarge")
    title:SetPoint("TOPLEFT", 12, -12)
    title:SetText(L["Talent Builds"])
    title:SetTextColor(1, 0.82, 0)
    Heading(title, "Gold", innerW)

    -- Dual Specialization: which spec's build the page shows and sets (* = active).
    page.specButtons = {}
    for i = 1, 2 do
        local btn = CreateFrame("Button", nil, LCol, "UIPanelButtonTemplate")
        btn:SetSize(58, 18)
        btn:SetPoint("TOPRIGHT", -8 - (2 - i) * 60, th and -7 or -10)
        local fs = btn:GetFontString(); if fs then fs:SetFontObject("GameFontHighlightSmall") end
        btn:SetScript("OnClick", function() pageGroup = i; selectedId = nil; cat = nil; UpdatePage() end)
        btn:Hide()
        page.specButtons[i] = btn
    end

    local sub = LCol:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    sub:SetPoint("TOPLEFT", title, "BOTTOMLEFT", 0, th and -10 or -4)
    sub:SetText(L["Pick a build for next-talent reminders, a glow in the talent window, and weights that follow it."])
    sub:SetWidth(innerW); sub:SetJustifyH("LEFT"); sub:SetTextColor(0.7, 0.7, 0.7)
    if th then sub:SetTextColor(unpack(th.Muted)) end

    -- Stage tabs, one row; widths follow STAGES[].w.
    page.stageButtons = {}
    local totalW = 0
    for _, s in ipairs(STAGES) do totalW = totalW + (s.w or 50) end
    local gap, x = 3, 12
    local scale = (innerW - gap * (#STAGES - 1)) / totalW
    for _, s in ipairs(STAGES) do
        local w = math.floor((s.w or 50) * scale)
        local btn = FlatButton(LCol, w, 22, true)
        btn:SetPoint("TOPLEFT", x, -86)
        x = x + w + gap
        btn.Text = btn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        btn.Text:SetPoint("CENTER"); btn.Text:SetWidth(w - 4); btn.Text:SetWordWrap(false)
        btn.key, btn.label = s.key, s.short or s.label
        btn:SetScript("OnClick", function(self)
            cat = { stage = self.key }
            selectedId = nil
            UpdatePage()
        end)
        table.insert(page.stageButtons, btn)
    end

    -- The build list (scrolls if a stage has many builds).
    local listScroll = CreateFrame("ScrollFrame", nil, LCol, "UIPanelScrollFrameTemplate")
    listScroll:SetPoint("TOPLEFT", 12, -118)
    listScroll:SetPoint("BOTTOMRIGHT", -26, 12)
    local listChild = CreateFrame("Frame", nil, listScroll)
    listChild:SetSize(innerW - 14, 400)
    listScroll:SetScrollChild(listChild)
    -- Hide the scroll bar when everything fits.
    local function FitScrollBar(sf)
        local bar = sf.ScrollBar
        if not bar then return end
        local need = (sf:GetScrollChild():GetHeight() or 0) > (sf:GetHeight() or 0) + 1
        bar:SetShown(need)
        if not need then sf:SetVerticalScroll(0) end
    end
    page.listHeaders, page.listRows = {}, {}
    local ROW_H, HDR_H = 38, 20
    function page.SetList(entries, active)
        local y, nh, nr = 0, 0, 0
        local w = listChild:GetWidth()
        local closest, tree = ClosestIds()
        for _, e in ipairs(entries) do
            if e.role then
                nh = nh + 1
                local h = page.listHeaders[nh]
                if not h then
                    h = CreateFrame("Frame", nil, listChild); h:SetHeight(HDR_H)
                    h.Icon = h:CreateTexture(nil, "ARTWORK"); h.Icon:SetSize(14, 14); h.Icon:SetPoint("LEFT", 0, 0)
                    h.Icon:SetTexture(ROLE_ICON)
                    h.Text = h:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall"); h.Text:SetPoint("LEFT", h.Icon, "RIGHT", 4, 0)
                    page.listHeaders[nh] = h
                end
                h:ClearAllPoints(); h:SetPoint("TOPLEFT", 0, -y); h:SetWidth(w)
                h.Icon:SetTexCoord(unpack(ROLE_COORDS[e.role]))
                h.Text:SetText(e.label); Heading(h.Text, ROLE_SECTION[e.role]); h:Show()
                y = y + HDR_H
            else
                nr = nr + 1
                local row = page.listRows[nr]
                if not row then
                    row = FlatButton(listChild, w, ROW_H - 4)
                    row.Name = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
                    row.Active = row:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
                    row.Active:SetPoint("TOPRIGHT", -8, -5)
                    row.Name:SetPoint("TOPLEFT", 8, -5); row.Name:SetPoint("TOPRIGHT", row.Active, "TOPLEFT", -6, 0)
                    row.Name:SetJustifyH("LEFT"); row.Name:SetWordWrap(false)
                    row.Tags = row:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
                    row.Tags:SetPoint("BOTTOMLEFT", 8, 5); row.Tags:SetJustifyH("LEFT"); row.Tags:SetWordWrap(false)
                    row.Tags:SetPoint("BOTTOMRIGHT", -8, 5)
                    row:SetScript("OnClick", function(self) selectedId = self.id; UpdatePage() end)
                    HookBuildRowTip(row)
                    page.listRows[nr] = row
                end
                local b = e.build
                row.id = b.id; row.build = b; row.fit = tree and T.Fit(b, tree)
                row:ClearAllPoints(); row:SetPoint("TOPLEFT", 0, -y); row:SetWidth(w)
                row.Name:SetText(BuildName(b))
                row.Tags:SetText(BuildTags(b))
                row.Active:SetText(RowMark(active and active.id == b.id, closest[b.id]))
                row:SetSelected(b.id == selectedId)
                row:Show()
                y = y + ROW_H
            end
        end
        for k = nh + 1, #page.listHeaders do page.listHeaders[k]:Hide() end
        for k = nr + 1, #page.listRows do page.listRows[k]:Hide() end
        listChild:SetHeight(math.max(1, y))
        FitScrollBar(listScroll)
    end
    listScroll:SetScript("OnSizeChanged", function(self, w)
        if w and w > 60 then listChild:SetWidth(w) end
        FitScrollBar(self)
    end)

    -- ==========================================
    -- CENTRE: HEADER, TREE SPLIT, DETAILS, PROGRESS, USE / CLEAR, SETTINGS
    -- ==========================================
    page.icon = C:CreateTexture(nil, "ARTWORK")
    page.icon:SetSize(36, 36); page.icon:SetPoint("TOPLEFT", 16, -14)
    page.icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)

    page.name = C:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    page.name:SetPoint("TOPLEFT", page.icon, "TOPRIGHT", 10, -1)
    page.name:SetPoint("RIGHT", C, "RIGHT", -16, 0)
    page.name:SetJustifyH("LEFT"); page.name:SetWordWrap(false)
    page.sub = C:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    page.sub:SetPoint("TOPLEFT", page.name, "BOTTOMLEFT", 0, -4)
    page.sub:SetPoint("RIGHT", C, "RIGHT", -16, 0)
    page.sub:SetJustifyH("LEFT"); page.sub:SetWordWrap(false)
    if th then page.name:SetTextColor(unpack(th.Text)); page.sub:SetTextColor(unpack(th.Muted)) end

    -- Tree split: 8px tall slot; the theme draws a 4px bar in its middle on a faint track.
    page.split = CreateFrame("Frame", nil, C)
    page.split:SetPoint("TOPLEFT", page.icon, "BOTTOMLEFT", 0, -12)
    page.split:SetPoint("RIGHT", C, "RIGHT", -16, 0)
    page.split:SetHeight(8)
    local splitBg = page.split:CreateTexture(nil, "BACKGROUND"); splitBg:SetAllPoints(); splitBg:SetColorTexture(1, 1, 1, 0.08)
    if th then splitBg:ClearAllPoints(); splitBg:SetPoint("LEFT"); splitBg:SetPoint("RIGHT"); splitBg:SetHeight(4); splitBg:SetColorTexture(1, 1, 1, 0.06) end
    page.split.segs = {}
    for i = 1, 3 do page.split.segs[i] = page.split:CreateTexture(nil, "ARTWORK") end
    page.split.label = page.split:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    page.split.label:SetPoint("TOPLEFT", page.split, "BOTTOMLEFT", 0, -4)
    page.split:SetScript("OnSizeChanged", function() if page:IsShown() then UpdatePage() end end)

    -- The details scroll when they are longer than the room above the settings.
    local INFO_W = 830 - PAGE_LEFT_W - PAGE_RIGHT_W - 32
    local infoScroll = CreateFrame("ScrollFrame", nil, C, "UIPanelScrollFrameTemplate")
    infoScroll:SetPoint("TOPLEFT", page.split, "BOTTOMLEFT", 0, -26)
    local infoChild = CreateFrame("Frame", nil, infoScroll)
    infoChild:SetSize(INFO_W, 10); infoScroll:SetScrollChild(infoChild)
    page.info = infoChild:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    page.info:SetPoint("TOPLEFT")
    function page.FitInfo()
        -- 96 above the details, the buttons (38) and settings (172) below; the progress box when it shows
        local room = (C:GetHeight() or 0) - 96 - 38 - 172
        if room < 100 then room = 360 end -- not laid out yet
        if page.progress:IsShown() then room = room - page.progress:GetHeight() - 12 end
        page.info:SetWidth(INFO_W)
        local long = page.info:GetStringHeight() > room
        local w = long and INFO_W - 22 or INFO_W
        page.info:SetWidth(w); infoChild:SetWidth(w)
        local h = math.max(1, page.info:GetStringHeight())
        infoChild:SetHeight(h)
        infoScroll:SetSize(w, math.min(h, room))
        if infoScroll.ScrollBar then infoScroll.ScrollBar:SetShown(long) end
        if not long or page.infoFor ~= selectedId then infoScroll:SetVerticalScroll(0) end
        page.infoFor = selectedId
    end
    page.info:SetJustifyH("LEFT"); page.info:SetSpacing(3)
    if th then page.info:SetTextColor(unpack(th.Text)) end

    -- Progress box
    local P = CreateFrame("Frame", nil, C, "BackdropTemplate")
    P:SetPoint("TOPLEFT", infoScroll, "BOTTOMLEFT", 0, -12)
    P:SetPoint("RIGHT", C, "RIGHT", -16, 0)
    P:SetHeight(60)
    P:SetBackdrop({ bgFile = WHITE, edgeFile = WHITE, edgeSize = 1 })
    P:SetBackdropColor(0, 0, 0, 0.35); P:SetBackdropBorderColor(1, 1, 1, 0.1)
    if th and GetMSC().ApplyPanelSkin then GetMSC().ApplyPanelSkin(P) end
    local pLbl = P:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    pLbl:SetPoint("TOPLEFT", 8, -7); pLbl:SetText(L["Progress"]); Heading(pLbl, "Green")
    P.count = P:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    P.count:SetPoint("TOPRIGHT", -8, -7)
    if th then P.count:SetTextColor(unpack(th.Value)) end
    -- Theme: a 3px bar shaded green on a faint track.
    local barH = th and 3 or 6
    P.bar = P:CreateTexture(nil, "ARTWORK")
    P.bar:SetPoint("TOPLEFT", 8, th and -24 or -22); P.bar:SetPoint("RIGHT", P, "RIGHT", -8, 0); P.bar:SetHeight(barH)
    P.bar:SetColorTexture(1, 1, 1, th and 0.06 or 0.1)
    P.fill = P:CreateTexture(nil, "OVERLAY")
    P.fill:SetPoint("TOPLEFT", P.bar, "TOPLEFT"); P.fill:SetHeight(barH)
    if th then local g = th.Section.Green; ShadeBar(P.fill, g[1], g[2], g[3]) else P.fill:SetColorTexture(0.33, 0.85, 0.33, 1) end
    P.text = P:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    P.text:SetPoint("TOPLEFT", P.bar, "BOTTOMLEFT", 0, -7); P.text:SetPoint("RIGHT", P, "RIGHT", -8, 0)
    P.text:SetJustifyH("LEFT"); P.text:SetSpacing(2)
    P:Hide()
    page.progress = P

    -- Buttons sit under the progress box when it shows, else under the details.
    local btnRow = CreateFrame("Frame", nil, C)
    btnRow:SetSize(260, 24)
    local function PlaceButtons()
        btnRow:ClearAllPoints()
        btnRow:SetPoint("TOPLEFT", P:IsShown() and P or infoScroll, "BOTTOMLEFT", 0, -14)
    end
    P:SetScript("OnShow", PlaceButtons); P:SetScript("OnHide", PlaceButtons); PlaceButtons()

    page.use = CreateFrame("Button", nil, btnRow, "UIPanelButtonTemplate")
    page.use:SetSize(140, 24)
    page.use:SetPoint("TOPLEFT")
    page.use:SetText(L["Use This Build"])
    page.use:SetScript("OnClick", function() if selectedId then T.SetBuild(selectedId, pageGroup or ActiveGroup()) end; UpdatePage() end)

    page.activeTag = CreateFrame("Frame", nil, btnRow)
    page.activeTag:SetSize(140, 24); page.activeTag:SetPoint("TOPLEFT")
    local check = page.activeTag:CreateTexture(nil, "ARTWORK")
    check:SetSize(16, 16); check:SetPoint("LEFT", 4, 0)
    check:SetTexture("Interface\\RAIDFRAME\\ReadyCheck-Ready")
    local activeTxt = page.activeTag:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    activeTxt:SetPoint("LEFT", check, "RIGHT", 4, 0)
    activeTxt:SetText("|cff55ff55" .. L["Active build"] .. "|r")
    page.activeTag:Hide()

    page.clear = CreateFrame("Button", nil, btnRow, "UIPanelButtonTemplate")
    page.clear:SetSize(100, 24)
    page.clear:SetPoint("TOPLEFT", 146, 0)
    page.clear:SetText(L["Clear Build"])
    page.clear:SetScript("OnClick", function() T.SetBuild(nil, pageGroup or ActiveGroup()); UpdatePage() end)

    -- Settings, pinned to the bottom of the centre column
    local setHdr = C:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    setHdr:SetPoint("BOTTOMLEFT", 16, th and 143 or 138)
    setHdr:SetText(L["Settings"]); Heading(setHdr, "Purple", 830 - PAGE_LEFT_W - PAGE_RIGHT_W - 32)
    local function Toggle(label, key, anchor, onChange)
        local box = CreateFrame("CheckButton", nil, C, "ChatConfigCheckButtonTemplate")
        box:SetPoint("TOPLEFT", anchor, "BOTTOMLEFT", 0, (th and anchor == setHdr) and -11 or -6)
        box.Text:SetText(label); box.Text:SetTextColor(0.9, 0.9, 0.9)
        if th then box.Text:SetTextColor(unpack(th.Text)) end
        box:SetScript("OnShow", function(self) self:SetChecked(db[key]) end)
        box:SetChecked(db[key])
        box:SetScript("OnClick", function(self) db[key] = self:GetChecked() and true or false; if onChange then onChange() end end)
        return box
    end
    local link = Toggle(L["Weights follow the build"], "linkGear", setHdr, ApplyGearLink)
    local rem = Toggle(L["Level-up reminders"], "remind", link)
    local side = Toggle(L["Panel beside the talent window"], "showPanel", rem, QueueRefresh)
    page.ownBox = Toggle(L["Use Gear Judge's talent window"], "ownWindow", side, function() T.Window.Use(db.ownWindow) end)

    -- ==========================================
    -- RIGHT: TALENT ORDER (scrolls the full height)
    -- ==========================================
    local orderHdr = R:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    orderHdr:SetPoint("TOPLEFT", 12, th and -12 or -14)
    orderHdr:SetText(L["Talent Order"]); Heading(orderHdr, "Teal", PAGE_RIGHT_W - 24)
    local orderSub = R:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    orderSub:SetPoint("TOPLEFT", orderHdr, "BOTTOMLEFT", 0, th and -9 or -3)
    orderSub:SetText(L["|cff55ff55Taken|r"] .. "  " .. L["|cffffd100Next|r"] .. "  " .. L["|cffaaaaaaLater|r"])

    local scroll = CreateFrame("ScrollFrame", nil, R, "UIPanelScrollFrameTemplate")
    scroll:SetPoint("TOPLEFT", orderSub, "BOTTOMLEFT", 0, -10)
    scroll:SetPoint("BOTTOMRIGHT", -30, 12)
    page.orderChild = CreateFrame("Frame", nil, scroll)
    page.orderChild:SetSize(PAGE_RIGHT_W - 42, 400)
    scroll:SetScrollChild(page.orderChild)
    -- One row per talent line: a tree stripe, the talent's icon, its levels and the talent.
    -- A long name is cut short on its own row, so it can't push later rows off their levels.
    page.orderRows = {}
    local OROW_H = 17
    function page.SetOrder(rows)
        local nextRow
        for i = 1, math.max(#rows, #page.orderRows) do
            local row = page.orderRows[i]
            local r = rows[i]
            if r then
                if not row then
                    row = CreateFrame("Frame", nil, page.orderChild); row:SetHeight(OROW_H)
                    row:SetPoint("TOPLEFT", 0, -(i - 1) * OROW_H); row:SetPoint("RIGHT", page.orderChild, "RIGHT", 0, 0)
                    row.Stripe = row:CreateTexture(nil, "ARTWORK"); row.Stripe:SetSize(3, OROW_H - 3); row.Stripe:SetPoint("LEFT", 0, 0)
                    row.Icon = row:CreateTexture(nil, "ARTWORK"); row.Icon:SetSize(14, 14); row.Icon:SetPoint("LEFT", 6, 0)
                    row.Icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
                    row.Lvl = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
                    row.Lvl:SetPoint("LEFT", 24, 0); row.Lvl:SetWidth(46); row.Lvl:SetJustifyH("LEFT"); row.Lvl:SetWordWrap(false)
                    row.Text = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
                    row.Text:SetPoint("LEFT", 72, 0); row.Text:SetPoint("RIGHT", 0, 0); row.Text:SetJustifyH("LEFT"); row.Text:SetWordWrap(false)
                    row.Head = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
                    row.Head:SetPoint("LEFT", 0, 0); row.Head:SetPoint("RIGHT", 0, 0); row.Head:SetJustifyH("LEFT"); row.Head:SetWordWrap(false)
                    -- Theme: a faint 1px line under each talent row.
                    if th then row.Sep = row:CreateTexture(nil, "BACKGROUND"); row.Sep:SetColorTexture(1, 1, 1, 0.04); row.Sep:SetHeight(1); row.Sep:SetPoint("BOTTOMLEFT", 6, 0); row.Sep:SetPoint("BOTTOMRIGHT") end
                    page.orderRows[i] = row
                end
                if r.header then
                    row.Head:SetText(r.header); row.Head:Show()
                    row.Stripe:Hide(); row.Icon:Hide(); row.Lvl:Hide(); row.Text:Hide()
                    if row.Sep then row.Sep:Hide() end
                else
                    row.Head:Hide()
                    if row.Sep then row.Sep:Show() end
                    local c = r.tree and TreeColor(r.tree)
                    if c then row.Stripe:SetColorTexture(c[1], c[2], c[3], 1); row.Stripe:Show() else row.Stripe:Hide() end
                    row.Icon:SetTexture(r.icon); row.Icon:SetShown(r.icon ~= nil)
                    row.Icon:SetDesaturated(r.color == "|cffaaaaaa")
                    row.Lvl:SetText(r.color .. r.lvl .. "|r"); row.Lvl:Show()
                    -- Key talents (single-rank abilities) stand out with an outline.
                    row.Text:SetFontObject(r.key and "GameFontHighlightSmallOutline" or "GameFontHighlightSmall")
                    row.Text:SetText(r.color .. r.text .. "|r"); row.Text:Show()
                    if r.isNext and not nextRow then nextRow = i end
                end
                row:Show()
            elseif row then
                row:Hide()
            end
        end
        page.orderChild:SetHeight(math.max(1, #rows * OROW_H + 10))
        -- Bring the next talent into view, a few rows from the top.
        if nextRow then
            local range = scroll:GetVerticalScrollRange() or 0
            scroll:SetVerticalScroll(math.min(range, math.max(0, (nextRow - 4) * OROW_H)))
        else
            scroll:SetVerticalScroll(0)
        end
    end
    -- The scroll area's width comes from the window; the rows stretch with it.
    scroll:SetScript("OnSizeChanged", function(_, w)
        if w and w > 120 then page.orderChild:SetWidth(w) end
    end)

    page:SetScript("OnShow", UpdatePage)
    GetMSC().ViewTalents = page
    GetMSC().UpdateTalentsView = UpdatePage
end

-- 1.5.0: the Gear Judge minimap button's tooltip (core 3.12.0): points to spend and, with a build picked,
-- the next talent. Says nothing when every point is spent.
local function LauncherLines(tooltip)
    local group = ActiveGroup()
    InGroup(group, function()
        local tree = ReadTree(group)
        if not tree then return end
        local spent = 0
        for _, info in pairs(tree) do spent = spent + info.rank end
        local unspent = GetUnspent(spent)
        if unspent <= 0 then return end
        tooltip:AddDoubleLine(L["Talent Builds"], string.format(unspent == 1 and L["%d point to spend"] or L["%d points to spend"], unspent),
            1, 1, 1, 0.3, 1, 0.3)
        local b = GetActiveBuild(group)
        if not b then return end
        local view, respecDue = T.ActiveView(b, tree)
        if respecDue then return end
        local st = T.Evaluate(view, tree)
        local nxt = st.upcoming[1]
        if nxt then
            tooltip:AddLine(string.format(L["Next: %s at level %d"], "|cff00ff00" .. TalentLabel(nxt, tree) .. "|r", view.levelOf(nxt.index, T.Extra(tree))), 0.8, 0.8, 0.8)
        end
    end)
end

-- 1.5.0: the Gear Judge Home page's card (core 3.12.0): your build, how far along you are and the next talent,
-- or a nudge to pick a build.
local function HomeCard(card)
    local group = ActiveGroup()
    local function Open() local MSC = GetMSC(); if MSC and MSC.OpenMainWindow then MSC.OpenMainWindow("ViewTalents") end end
    return InGroup(group, function()
        local tree = ReadTree(group)
        if not tree or (UnitLevel("player") or 0) < FIRST_POINT_LEVEL and T.Extra(tree) == 0 then return false end
        local b = GetActiveBuild(group)
        if not b then
            card:Text(L["Pick a talent build with |cffffffff/sgjt|r to get next-talent reminders and highlights."])
            local closest = T.ClosestBuilds(tree)[1]
            if closest then card:Text(string.format(L["Closest to your talents: %s"], "|cffffd100" .. BuildName(closest.build) .. "|r")) end
            card:Button(L["Talent Builds"], Open)
            return true
        end
        local view, respecDue = T.ActiveView(b, tree)
        local st = T.Evaluate(view, tree)
        local placed = T.Placed(view, tree)
        -- 1.5.0 with core 3.12.0: the build's main tree icon by the title and progress as a bar
        if card.Icon then
            local _, main = TreeSplit(b)
            local t = Trees()[main]
            if t and t.icon then card:Icon(t.icon) end
        end
        if card.Bar then
            card:Bar(BuildName(b), placed, #view.points, string.format(L["%d / %d"], placed, #view.points))
        else
            card:Line(BuildName(b), string.format(L["%d / %d"], placed, #view.points))
        end
        if respecDue then
            card:Text(string.format(L["|cff00ff00Time to respec:|r reset your talents at a trainer, then follow %s."], BuildName(b.respec)))
        elseif st.complete and b.respec and view == b then
            card:Text(string.format(L["|cff00ff00Done until %d.|r Then respec to %s."], b.respec.level, BuildName(b.respec)))
        elseif st.complete then
            card:Text(L["|cff00ff00Build complete.|r"])
        else
            local nxt = st.upcoming[1]
            if nxt then
                card:Text(string.format(L["Next: %s at level %d"], "|cff00ff00" .. TalentLabel(nxt, tree) .. "|r", view.levelOf(nxt.index, T.Extra(tree))))
            end
            if st.unspent > 0 then
                card:Text(string.format(st.unspent == 1 and L["%d point to spend"] or L["%d points to spend"], st.unspent), { 0.3, 1, 0.3 })
            end
        end
        if #st.off > 0 and not respecDue then card:Text(string.format(L["|cffff6060Off-build: %s|r"], FormatOff(st.off))) end
        card:Button(L["Talent Builds"], Open)
        return true
    end)
end

-- What our own talent window (Window.lua, loaded next) uses from this file.
T.Kit = { ActiveGroup = ActiveGroup, InGroup = InGroup, HasDualSpec = HasDualSpec, SpecName = SpecName, GetTraitConfig = GetTraitConfig, GetUnspent = GetUnspent,
    Trees = Trees, TreeName = TreeName, TreeColor = TreeColor, Skin = Skin, FlatButton = FlatButton, Print = Print, IsSupported = IsSupported,
    PanelW = PanelUI.W, DB = function() return db end,
    -- the flexible points of the build picked for a spec group, from the points it really has
    Flex = function(group)
        return InGroup(group, function()
            local b, tree = GetActiveBuild(), ReadTree()
            if not (b and tree) then return nil end
            local view, respecDue = T.ActiveView(b, tree)
            return not respecDue and T.FlexReal(view, tree) or nil
        end)
    end,
    FlexName = function(n) return FlexName(n.name, n, PlayerClass()) end, FlexLoss = FlexLoss, FlexMax = FLEX_MAX,
    Changed = function() MarkTreeDirty(); QueueRefresh() end, Steps = AddStepsToTooltip, Panel = function() return panel end,
    -- the talents on screen in the game's or DaylightUI's window, and closing that window. A plain Hide for the game's:
    -- HideUIPanel from addon code taints the game's window manager. In a fight it stays.
    Usual = function()
        local _, book = DaylightPage()
        return book and book.Window.frame or GameWindowLive(GetTalentsFrame()) and _G.PlayerSpellsFrame or nil
    end,
    CloseUsual = function()
        if InCombatLockdown() then return end
        local _, book = DaylightPage()
        if book then if type(book.Window.Close) == "function" then pcall(book.Window.Close) end
        elseif GameWindowLive(GetTalentsFrame()) then _G.PlayerSpellsFrame:Hide() end
    end,
    Reopened = function() if panel and not panel.standalone then panel.userMoved, panel.dismissed = nil, nil end end }

local function RegisterPage()
    local MSC = GetMSC()
    if MSC and MSC.RegisterPluginTab then
        MSC.RegisterPluginTab(L["Talent Builds"], "Interface\\Icons\\Ability_Marksmanship", BuildPage, "ViewTalents", "UpdateTalentsView")
    end
    if MSC and MSC.AddLauncherTooltipLines then MSC.AddLauncherTooltipLines(LauncherLines) end
    if MSC and MSC.AddHomeBlock then
        MSC.AddHomeBlock({ key = "talents", title = L["Talent Builds"], color = "Purple", order = 30, update = HomeCard })
    end
end

-- =========================================================================
-- 8. EVENTS
-- =========================================================================
local ev = CreateFrame("Frame")
ev:RegisterEvent("ADDON_LOADED")
ev:RegisterEvent("PLAYER_LOGIN")
ev:RegisterEvent("PLAYER_LEVEL_UP")
for _, e in ipairs({ "TRAIT_CONFIG_UPDATED", "PLAYER_TALENT_UPDATE", "CHARACTER_POINTS_CHANGED", "ACTIVE_TALENT_GROUP_CHANGED" }) do
    pcall(ev.RegisterEvent, ev, e)
end
-- A talent picked in the window but not yet applied: refresh the glow and panel only.
-- (RegisterEvent errors on an event the client lacks, hence the pcall.)
local STAGED_EVENTS = { TRAIT_NODE_CHANGED = true, TRAIT_TREE_CURRENCY_INFO_UPDATED = true,
    PLAYER_REGEN_DISABLED = true, PLAYER_REGEN_ENABLED = true }   -- combat: Learn Next turns off and back on
for e in pairs(STAGED_EVENTS) do pcall(ev.RegisterEvent, ev, e) end

local function IsAddOnLoadedSafe(name)
    if C_AddOns and C_AddOns.IsAddOnLoaded then return C_AddOns.IsAddOnLoaded(name) end
    if IsAddOnLoaded then return IsAddOnLoaded(name) end
    return false
end

local talentUpdatePending = false

ev:SetScript("OnEvent", function(_, event, arg1)
    if event == "ADDON_LOADED" then
        if arg1 == addonName then
            InitDB()
        elseif arg1 == "Blizzard_PlayerSpells" and IsSupported() then
            HookTalentWindow()
        end
    elseif event == "PLAYER_LOGIN" then
        if not IsSupported() then return end
        ApplyGearLink()
        RegisterPage()
        if IsAddOnLoadedSafe("Blizzard_PlayerSpells") then HookTalentWindow() end
        if C_Timer and C_Timer.After then
            C_Timer.After(5, function()
                MarkTreeDirty()
                CheckOffBuild()
                Remind("login")
                if not GetActiveBuild() and ((UnitLevel("player") or 0) >= FIRST_POINT_LEVEL or T.Extra(ReadTree()) > 0) and #ClassBuilds() > 0 and not charDB.hinted then
                    charDB.hinted = true
                    Print(L["Pick a talent build with |cffffffff/sgjt|r to get next-talent reminders and highlights."])
                end
            end)
        end
    elseif event == "PLAYER_LEVEL_UP" then
        if C_Timer and C_Timer.After then
            C_Timer.After(1.5, function() MarkTreeDirty(); ApplyGearLink(); Remind("level"); QueueRefresh() end)
        end
    elseif event == "ACTIVE_TALENT_GROUP_CHANGED" then
        -- The other spec is active now: its build drives the weights and reminders.
        if not IsSupported() then return end
        MarkTreeDirty(); lastOffKey = nil
        ApplyGearLink(); QueueRefresh()
        if C_Timer and C_Timer.After then C_Timer.After(1, function() MarkTreeDirty(); CheckOffBuild(); Remind("spec") end) end
    elseif STAGED_EVENTS[event] then
        if not IsSupported() then return end
        MarkTreeDirty()
        QueueRefresh()
    else
        -- Talent changes: one point spent fires all three events, so refresh once.
        if not IsSupported() then return end
        MarkTreeDirty()
        if C_Timer and C_Timer.After and not talentUpdatePending then
            talentUpdatePending = true
            C_Timer.After(0.2, function()
                talentUpdatePending = false
                MarkTreeDirty()
                ApplyGearLink(); CheckOffBuild(); QueueRefresh()
            end)
        end
    end
end)
