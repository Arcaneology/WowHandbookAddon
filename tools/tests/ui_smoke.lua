-- 界面冒烟测试：用“万能”框架桩加载主插件（以及存在时的本地扩展插件），实际执行界面创建与交互路径
-- （打开主窗口、切换页面、采集数据页的分类/搜索/筛选/选择/跳转、复制链接对话框），
-- 捕获空值等运行错误。看不到画面，布局与观感仍需游戏内确认。
-- 桩的边界：未知的框架方法仍返回空函数（结束时列出调用过的未知方法供核对），不能证明方法在客户端存在；
-- 定时器排队、由测试推进（runTimers）；战斗状态可切换；可见性考虑父框架，显示 / 隐藏会向子框架传递 OnShow / OnHide；
-- XML 只核对模板名是否与代码引用一致，不加载模板。
-- 用法（仓库根目录）：lua tools/tests/ui_smoke.lua

unpack = unpack or table.unpack
tinsert = table.insert
tremove = table.remove
floor = math.floor
wipe = function(t) for k in pairs(t) do t[k] = nil end return t end
strtrim = function(s) return (s:gsub("^%s+", ""):gsub("%s+$", "")) end
strsplit = function(sep, s)
    local parts = {}
    for piece in (s .. sep):gmatch("([^" .. sep .. "]*)" .. sep) do tinsert(parts, piece) end
    return unpack(parts)
end
time, date = os.time, os.date
SlashCmdList, UISpecialFrames = {}, {}
DEFAULT_CHAT_FRAME = { AddMessage = function() end }
GetLocale = function() return "zhCN" end
GetBuildInfo = function() return "1.60.1", "70009", "Sep 23 2026", 16001 end
local now = 0
GetTime = function() return now end
local inCombat = false
InCombatLockdown = function() return inCombat end
local cursorItem
GetCursorInfo = function() return cursorItem end
IsControlKeyDown = function() return false end
local altDown = false
IsAltKeyDown = function() return altDown end
GetCursorPosition = function() return 0, 50 end
GetInstanceInfo = function() return "Ragefire Chasm", "party", 1, "", 5, 0, false, 389 end
GetRealZoneText = function() return "Orgrimmar" end
UnitGUID = function() return nil end
-- 模拟客户端的秘密值：不能转成文字、不能拼接、不能比较大小
local SECRET = setmetatable({}, {
    __tostring = function() error("attempt to perform string conversion on a secret string value") end,
    __concat = function() error("attempt to concatenate a secret string value") end,
    __lt = function() error("attempt to compare a secret string value") end,
    __index = function() error("attempt to index a secret string value") end,
})
issecretvalue = function(value) return rawequal(value, SECRET) end
UnitName = function() return nil end
C_AddOns = { GetAddOnMetadata = function() return "0.1.0-test" end }
-- 定时器排队，runTimers() 推进时间并按到期先后执行（执行中新排的定时器也会在本次推进内执行）
local timers = {}
C_Timer = { After = function(delay, fn) tinsert(timers, { at = now + (delay or 0), fn = fn }) end,
    NewTicker = function() return { Cancel = function() end } end }
local function runTimers(seconds)
    local target = now + (seconds or 60)
    while true do
        table.sort(timers, function(a, b) return a.at < b.at end)
        local timer = timers[1]
        if not timer or timer.at > target then break end
        table.remove(timers, 1)
        now = math.max(now, timer.at)
        timer.fn()
    end
    now = target
end
C_Item = {
    GetItemInfo = function() return nil end,
    RequestLoadItemDataByID = function() end,
    GetItemQualityColor = function() return 1, 1, 1, "ffa335ee" end,
    GetItemNameByID = function() return nil end,
}
local loadedItemRequests = {}
C_Item.RequestLoadItemDataByID = function(id) loadedItemRequests[id] = (loadedItemRequests[id] or 0) + 1 end
-- 物品鼠标提示回调可以有多个（物品来源、拍卖价格），测试按注册顺序全部调用
local tooltipItemCallbacks = {}
local function tooltipItemCallback(...)
    for _, callback in ipairs(tooltipItemCallbacks) do callback(...) end
end
TooltipDataProcessor = { AddTooltipPostCall = function(_, callback) tinsert(tooltipItemCallbacks, callback) end }
C_TooltipInfo = { GetItemByID = function() return nil end }
C_Map = {
    GetBestMapForUnit = function() return 1411 end,
    GetPlayerMapPosition = function() return nil end,
    GetMapInfo = function() return { name = "Orgrimmar" } end,
}
C_QuestLog = {
    GetTitleForQuestID = function() return nil end,
    GetNumQuestLogEntries = function() return 0 end,
}
GetMoneyString = function(c) return tostring(c) end
GetMoney = function() return 5000 end
SendMail = function() end
BreakUpLargeNumbers = function(n) return tostring(n) end
C_CVar = { GetCVar = function() return "0" end, SetCVar = function() end }

-- 主插件功能模块用到的接口
UnitFactionGroup = function() return "Horde" end
local playerClass = { "Mage", "MAGE" }
UnitClass = function() return playerClass[1], playerClass[2] end
UnitCreatureFamily = function() return "Imp" end
UnitExists = function(unit) return unit == "pet" or unit == "player" end
UnitRace = function() return "Orc", "Orc" end
local playerLevel = 20
UnitLevel = function(unit) return unit == "player" and playerLevel or 10 end
UnitXP = function() return 1500 end
UnitXPMax = function() return 6000 end
GetXPExhaustion = function() return 900 end
GetMaxPlayerLevel = function() return 60 end
RAID_CLASS_COLORS = { MAGE = { colorStr = "ff3fc7eb" }, WARLOCK = { colorStr = "ff8788ee" } }
Enum = { SpellBookSpellBank = { Player = 0 }, ItemQuality = { Poor = 0 }, TooltipDataType = { Item = 0, Spell = 1 } }
local completedQuests, activeQuests = { [5722] = true }, {}
C_QuestLog.IsQuestFlaggedCompleted = function(id) return completedQuests[id] == true end
C_QuestLog.GetLogIndexForQuestID = function(id) return activeQuests[id] and 1 or nil end
C_QuestLog.RequestLoadQuestByID = function() end
local questObjectives = {}
C_QuestLog.GetQuestObjectives = function(id) return questObjectives[id] end
local completeQuests = {}
C_QuestLog.IsComplete = function(id) return completeQuests[id] == true end
C_Map.CanSetUserWaypointOnMap = function() return true end
-- 客户端副本入口：哀嚎洞穴按名字对应（坐标与插件数据不同），沉没之城按名字、领主大厅按副本 ID 对应
local function vec(x, y) return { GetXY = function() return x, y end } end
local clientEntranceCalls = 0
C_EncounterJournal = { GetDungeonEntrancesForMap = function(mapID)
    clientEntranceCalls = clientEntranceCalls + 1
    if mapID == 1413 then
        return { { name = "Wailing Caverns", journalInstanceID = 240, position = vec(0.461, 0.359) } }
    elseif mapID == 1434 then
        return { { name = "The Drowned City", journalInstanceID = 9001, position = vec(0.21, 0.73) } }
    elseif mapID == 1453 then
        return { { name = "Dalaran Ruins", journalInstanceID = 9002, position = vec(0.62, 0.11) } }
    end
    return {}
end }
EJ_GetInstanceInfo = function(journalID)
    if journalID == 9002 then return "Dalaran", "", 0, 0, 0, 0, 0, "", false, 2959 end
    return nil
end
local waypoint
C_Map.SetUserWaypoint = function(point) waypoint = point end
UiMapPoint = { CreateFromCoordinates = function(map, x, y) return { map = map, x = x, y = y } end }
C_SuperTrack = { SetSuperTrackedUserWaypoint = function() end }
C_Map.GetMapInfoAtPosition = function() return { mapID = 1411 } end
C_Item.GetItemIconByID = function() return 134400 end
C_Item.GetItemQualityByID = function() return 3 end
-- 技能书：奥术智慧 1 级与 2 级都已学会；动作条 1 号位放的是 1 级
C_SpellBook = {
    GetNumSpellBookSkillLines = function() return 1 end,
    GetSpellBookSkillLineInfo = function() return { itemIndexOffset = 0, numSpellBookItems = 2, shouldHide = false } end,
    HasPetSpells = function() return 1, "DEMON" end,
    GetSpellBookItemInfo = function(slot, bank)
        if bank == 1 then return { spellID = 7799, name = "Firebolt", subName = "Rank 2" } end
        if slot == 1 then return { spellID = 1459, name = "Arcane Intellect", subName = "Rank 1", isPassive = false } end
        return { spellID = 1460, name = "Arcane Intellect", subName = "Rank 2", isPassive = false }
    end,
}
local spellNames = { [1459] = "Arcane Intellect", [1460] = "Arcane Intellect", [2136] = "Fire Blast" }
local spellRanks = { [1459] = "Rank 1", [1460] = "Rank 2", [2136] = "Rank 1" }
C_Spell = {
    GetSpellName = function(id) return spellNames[id] end,
    GetSpellSubtext = function(id) return spellRanks[id] end,
    PickupSpell = function(id) cursorSpell = id end,
    IsSpellPassive = function() return false end,
}
local actions = { [1] = 1459 }
GetActionInfo = function(slot) if actions[slot] then return "spell", actions[slot] end end
HasAction = function(slot) return actions[slot] ~= nil end
local placeFails = false
PlaceAction = function(slot) if not placeFails then actions[slot] = cursorSpell end end
PickupAction = function(slot) cursorSpell = actions[slot]; actions[slot] = nil end
ClearCursor = function() cursorSpell = nil end
C_ActionBar = { FindSpellActionButtons = function(id) local r = {} for s, v in pairs(actions) do if v == id then r[#r + 1] = s end end return r end }
-- 商人
local soldJunk = false
C_Container = C_Container or {}
C_Container.GetContainerNumSlots = function(bag) return bag == 0 and 1 or 0 end
C_Container.GetContainerItemInfo = function() return { itemID = 3300, quality = 0, stackCount = 2, hasNoValue = false } end
C_Container.GetContainerItemID = function() return 3300 end
C_MerchantFrame = { SellAllJunkItems = function() soldJunk = true end, IsSellAllJunkEnabled = function() return true end }
-- 大地图：假的地图框架与数据提供者、图钉 mixin
local openedMap
OpenWorldMap = function(id) openedMap = id end
C_TaxiMap = { ShouldMapShowTaxiNodes = function() return false end, GetTaxiNodesForMap = function() return {
    { nodeID = 25, name = "Crossroads", faction = 1, isUndiscovered = false, atlasName = "TaxiNode_Horde", position = { GetXY = function() return 0.5, 0.3 end } },
    { nodeID = 26, name = "Stormwind", faction = 2, isUndiscovered = true, position = { GetXY = function() return 0.4, 0.6 end } },
    { nodeID = 27, name = "Ratchet", faction = 0, isUndiscovered = true, position = { GetXY = function() return 0.6, 0.4 end } },
} end }
CreateFromMixins = function(...) local t = {} for i = 1, select("#", ...) do for k, v in pairs(select(i, ...)) do t[k] = v end end return t end
Mixin = function(object, ...) for i = 1, select("#", ...) do for k, v in pairs(select(i, ...)) do object[k] = v end end return object end
MapCanvasDataProviderMixin = {}
MapCanvasPinMixin = { OnLoad = function() end, UseFrameLevelType = function() end, SetScalingLimits = function() end, SetPosition = function() end }
local pins = {}

-- 万能框架桩：任何方法都存在；少数取值方法返回合理的数
local frameMethods = {}
local unknownMethods = {}
local function newObject(kind, name)
    local o = { kind = kind, name = name, shown = true, scripts = {}, text = "", checked = false, enabled = true,
        width = 100, height = 100, events = {}, children = {}, parent = false }
    return setmetatable(o, { __index = function(_, key)
        if frameMethods[key] then return frameMethods[key] end
        -- 小写开头的是插件自己的字段，没赋值时与客户端一样是 nil；大写开头的按框架方法处理
        if type(key) ~= "string" or not key:match("^%u") then return nil end
        unknownMethods[key] = true
        return function() return nil end
    end })
end
-- 显示状态变化时，向仍处于显示状态的子框架传递 OnShow / OnHide（与客户端一致）
local function fireTree(frame, script)
    if not frame.shown then return end
    if frame.scripts[script] then frame.scripts[script](frame) end
    for _, child in ipairs(frame.children) do fireTree(child, script) end
end
frameMethods.CreateTexture = function(self)
    local texture = newObject("Texture")
    texture.parent = self
    return texture
end
frameMethods.SetTexture = function(self, path) self.texture = path end
frameMethods.CreateFontString = function() return newObject("FontString") end
frameMethods.CreateMaskTexture = function(self)
    local mask = newObject("MaskTexture")
    mask.parent = self
    return mask
end
frameMethods.AddMaskTexture = function(self, mask)
    self.masks = rawget(self, "masks") or {}
    tinsert(self.masks, mask)
end
frameMethods.SetScript = function(self, name, fn) self.scripts[name] = fn end
frameMethods.HookScript = function(self, name, fn)
    local previous = self.scripts[name]
    self.scripts[name] = previous and function(...) previous(...) fn(...) end or fn
end
frameMethods.GetScript = function(self, name) return self.scripts[name] end
frameMethods.IsVisible = function(self)
    return self.shown and (not self.parent or self.parent:IsVisible())
end
frameMethods.Show = function(self)
    local was = self:IsVisible()
    self.shown = true
    if not was and self:IsVisible() then fireTree(self, "OnShow") end
end
frameMethods.Hide = function(self)
    local was = self:IsVisible()
    if was then fireTree(self, "OnHide") end
    self.shown = false
end
frameMethods.SetShown = function(self, v) if v then self:Show() else self:Hide() end end
frameMethods.IsShown = function(self) return self.shown end
frameMethods.GetParent = function(self) return self.parent end
frameMethods.SetParent = function(self, parent)
    if self.parent then
        for i, child in ipairs(self.parent.children) do
            if child == self then table.remove(self.parent.children, i) break end
        end
    end
    self.parent = parent or false
    if parent then tinsert(parent.children, self) end
end
frameMethods.SetPoint = function(self, point, a, b, c, d)
    -- 记录锚点偏移：SetPoint(point, x, y) 或 SetPoint(point, relative, relativePoint, x, y)
    if type(a) == "number" then self.pointX, self.pointY = a, b else self.pointX, self.pointY = c, d end
    if type(a) == "table" then self.relativeTo = a end
    self.point = point
end
frameMethods.SetAllPoints = function(self, relative)
    if type(relative) == "table" then self.relativeTo = relative end
end
frameMethods.SetAlpha = function(self, alpha) self.alpha = alpha end
frameMethods.SetColorTexture = function(self, r, g, b, alpha) self.color = { r, g, b, alpha } end
frameMethods.SetBackdropColor = function(self, r, g, b, alpha) self.backdropColor = { r, g, b, alpha } end
frameMethods.SetBackdropBorderColor = function(self, r, g, b, alpha) self.borderColor = { r, g, b, alpha } end
frameMethods.SetTextColor = function(self, r, g, b, alpha) self.textColor = { r, g, b, alpha } end
frameMethods.SetDesaturated = function(self, desaturated) self.desaturated = desaturated and true or false end
frameMethods.SetVertexColor = function(self, r, g, b) self.vertexColor = { r, g, b } end
frameMethods.SetTexCoord = function(self, left, right, top, bottom) self.texCoord = { left, right, top, bottom } end
frameMethods.SetRotation = function(self, radians) self.rotation = radians end
frameMethods.SetScrollChild = function(self, child) self.scrollChild = child end
frameMethods.SetText = function(self, t) self.text = t or "" end
frameMethods.GetText = function(self) return self.text end
frameMethods.SetWidth = function(self, w) self.width = w end
frameMethods.SetHeight = function(self, h) self.height = h end
frameMethods.SetSize = function(self, w, h) self.width, self.height = w, h end
frameMethods.GetWidth = function(self) return self.width end
frameMethods.GetHeight = function(self) return self.height end
frameMethods.GetStringHeight = function() return 12 end
frameMethods.GetStringWidth = function() return 40 end
frameMethods.GetTop = function() return 100 end
frameMethods.GetEffectiveScale = function() return 1 end
frameMethods.GetCenter = function() return 500, 500 end
frameMethods.GetFrameLevel = function(self) return rawget(self, "frameLevel") or 1 end
frameMethods.SetFrameLevel = function(self, level) self.frameLevel = level end
frameMethods.GetScale = function() return 1 end
frameMethods.GetVerticalScroll = function() return 0 end
frameMethods.GetName = function(self) return self.name end
frameMethods.IsEnabled = function(self) return self.enabled end
frameMethods.IsMouseOver = function() return false end
-- Forever 客户端没有旧版专业窗口的这些事件：注册会报错（2026-09-29 专业模块因此没能启用）
local UNKNOWN_EVENTS = { TRADE_SKILL_UPDATE = true, CRAFT_SHOW = true, CRAFT_UPDATE = true }
C_EventUtils = { IsEventValid = function(e) return not UNKNOWN_EVENTS[e] end }
frameMethods.RegisterEvent = function(self, e)
    if UNKNOWN_EVENTS[e] then
        error(('Frame:RegisterEvent(): Attempt to register unknown event "%s"'):format(e))
    end
    self.events[e] = true
end
frameMethods.UnregisterEvent = function(self, e) self.events[e] = nil end
-- 暴雪标签模板（TabSystemButtonTemplate 系）的方法：记下标签 ID、文字、图标、选中状态与鼠标提示
frameMethods.Init = function(self, tabID, text, icon) self.tabID, self.tabText, self.tabIcon = tabID, text, icon end
frameMethods.SetTabSelected = function(self, selected) self.isSelected = selected and true or false end
frameMethods.SetTooltipText = function(self, text) self.tooltipText = text end
-- 滑条：取值范围与当前值；SetValue 与客户端一致会触发 OnValueChanged
frameMethods.SetMinMaxValues = function(self, low, high) self.minValue, self.maxValue = low, high end
frameMethods.GetMinMaxValues = function(self) return rawget(self, "minValue") or 0, rawget(self, "maxValue") or 0 end
frameMethods.SetValue = function(self, value)
    self.sliderValue = value
    if self.scripts.OnValueChanged then self.scripts.OnValueChanged(self, value) end
end
frameMethods.GetValue = function(self) return rawget(self, "sliderValue") or 0 end
frameMethods.Click = function(self) if self.scripts.OnClick then self.scripts.OnClick(self, "LeftButton") end end

-- 动画组：只记下是否在播放，不推进时间
frameMethods.CreateAnimationGroup = function(self)
    local group = newObject("AnimationGroup")
    group.parent = self
    group.Play = function(g) g.playing = true end
    group.Stop = function(g) g.playing = false end
    group.CreateAnimation = function() return newObject("Animation") end
    return group
end
-- 客户端的拾取与掷骰格式串（英文客户端的写法；记录编号前缀见测试里的例子）
LOOT_ITEM_SELF, LOOT_ITEM_SELF_MULTIPLE = "You receive loot: %s.", "You receive loot: %sx%d."
LOOT_ITEM, LOOT_ITEM_MULTIPLE = "%s receives loot: %s.", "%s receives loot: %sx%d."
LOOT_ROLL_NEED, LOOT_ROLL_PASSED = "%s has selected Need for: %s", "%s passed on: %s"
LOOT_ROLL_GREED_SELF = "|HlootHistory:%d|h[Loot]|h: You have selected Greed for: %s"
LOOT_ROLL_ROLLED_NEED, LOOT_ROLL_WON = "Need Roll - %d for %s by %s", "%s won: %s"
GOLD_AMOUNT, SILVER_AMOUNT, COPPER_AMOUNT = "%d Gold", "%d Silver", "%d Copper"
C_LootHistory = { GetAllEncounterInfos = function() return {} end } -- 掷骰记录；战利品测试里换成有内容的

local allFrames = {}
-- 暴雪模板的子框架与方法（按 forever 分支界面源码的结构）：游戏里由模板自动创建，桩里按模板名补上
local TEMPLATE_PARTS
CreateFrame = function(kind, name, parent, template)
    local f = newObject(kind, name)
    f.template = template
    f:SetParent(parent)
    f.shown = true
    tinsert(allFrames, f)
    if name then _G[name] = f end
    for part in tostring(template):gmatch("[%w_]+") do
        if TEMPLATE_PARTS[part] then TEMPLATE_PARTS[part](f) end
    end
    return f
end
local function Child(parent, key, kind)
    parent[key] = kind == "Texture" and parent:CreateTexture() or kind == "FontString" and parent:CreateFontString()
        or CreateFrame(kind or "Frame", nil, parent)
    return parent[key]
end
TEMPLATE_PARTS = {
    -- 分页列表（UI/NativeTemplates.xml 继承的 PagedCondensedVerticalGridContentFrameTemplate）：记下模板数据与数据
    WowHandbookSpellListTemplate = function(f)
        Child(f, "View1") Child(f, "View2") Child(f, "PagingControls")
        f.SetElementTemplateData = function(self, data) self.templateData = data end
        f.SetDataProvider = function(self, provider) self.provider = provider end
        f.SetViewsPerPage = function(self, n) self.viewsPerPage = n end
    end,
    SpellBookItemTemplate = function(f)
        for _, key in ipairs({ "Name", "SubName", "RequiredLevel" }) do Child(f, key, "FontString") end
        Child(f, "Backplate", "Texture")
        local button = Child(f, "Button", "Button")
        for _, key in ipairs({ "Icon", "IconMask", "IconHighlight", "TrainableShadow", "TrainableBackplate" }) do
            Child(button, key, "Texture")
        end
        f.ApplyBorderArt = function(self, atlas) self.borderAtlas = atlas end
        f.UpdateTextContainer = function() end
    end,
    ClassTalentTreeHeaderTemplate = function(f)
        Child(f, "Icon", "Texture") Child(f, "Name", "FontString") Child(f, "Text", "FontString")
    end,
    -- 下拉框：记下菜单生成函数；滑条：记下取值变化的回调
    WowStyle1DropdownTemplate = function(f)
        f.SetupMenu = function(self, generator) self.generator = generator end
    end,
    -- 角色窗口的竖排模式标签（SidePanelTabButtonMixin）：图标、选中状态与松开鼠标时的回调
    LargeSideTabButtonTemplate = function(f)
        Child(f, "Icon", "Texture") Child(f, "SelectedTexture", "Texture")
        f.SetChecked = function(self, checked) self.checked = checked and true or false end
        f.SetFillToInterior = function(self, fill) self.fillToInterior = fill end
        f.SetCustomOnMouseUpHandler = function(self, handler) self.customMouseUpHandler = handler end
    end,
    -- 模型场景（ModelSceneMixin）：记下场景 ID；玩家模型角色记下加载、脱衣与试穿
    ModelSceneMixinTemplate = function(f)
        f.TransitionToModelSceneID = function(self, id) self.sceneID = id end
        local actor = { tried = {} }
        actor.SetOnModelLoadedCallback = function(self, fn) self.onLoaded = fn end
        actor.SetModelByUnit = function(self, unit, _, autoDress) self.unit, self.autoDress = unit, autoDress; self.loaded = true; self.onLoaded(self) end
        actor.IsLoaded = function(self) return self.loaded end
        actor.Undress = function(self) self.tried = {} end
        actor.TryOn = function(self, link) tinsert(self.tried, link) end
        f.GetPlayerActor = function() return actor end
        f.actor = actor
    end,
    DefaultPanelFlatTemplate = function(f)
        Child(Child(f, "TitleContainer"), "TitleText", "FontString")
    end,
    CharacterStatFrameCategoryTemplate = function(f)
        Child(f, "Title", "FontString")
    end,
    MinimalSliderWithSteppersTemplate = function(f)
        f.RegisterCallback = function(self, _, fn, owner) self.onValue = function(v) fn(owner, v) end end
        f.Init = function(self, value, low, high) self.value, self.low, self.high = value, low, high end
    end,
}
local createdLines = {}
frameMethods.CreateLine = function(self)
    local line = newObject("Line")
    line.parent = self
    tinsert(createdLines, line)
    return line
end
frameMethods.SetStartPoint = function(self, _, _, x, y) self.startX, self.startY = x, y end
frameMethods.SetEndPoint = function(self, _, _, x, y) self.endX, self.endY = x, y end
frameMethods.SetThickness = function(self, value) self.thickness = value end
local function color(r, g, b)
    return { r = r, g = g, b = b, GetRGB = function() return r, g, b end,
        WrapTextInColorCode = function(_, text) return text end }
end
NORMAL_FONT_COLOR, GREEN_FONT_COLOR, RED_FONT_COLOR = color(1, 0.82, 0), color(0.1, 1, 0.1), color(1, 0.1, 0.1)
SPELLBOOK_UNLEARNED_TINT_COLOR = color(0.6, 0.6, 0.6)
SPELLBOOK_AVAILABLE_AT, SPELLBOOK_TRAINABLE = "Available at level %d", "Trainable"
CreateDataProvider = function(data) return data end
SpellBookItemMixin = { ArtSet = { Square = { activeBorder = "spellbook-item-iconframe",
    inactiveBorder = "spellbook-item-iconframe-inactive", iconMask = "mask", iconHighlight = "highlight",
    trainableBackplate = "trainable" } } }
MinimalSliderWithSteppersMixin = { Label = { Right = 2 }, Event = { OnValueChanged = "OnValueChanged" } }
CreateFont = function(name)
    local f = newObject("Font", name)
    _G[name] = f
    return f
end
for _, name in ipairs({ "GameFontNormalLarge", "GameFontNormal", "GameFontHighlight", "GameFontHighlightSmall",
    "GameFontNormalSmall" }) do
    _G[name] = newObject("Font", name)
end
UIParent = newObject("Frame", "UIParent")
Minimap = newObject("Frame", "Minimap")
WorldMapFrame = newObject("Frame", "WorldMapFrame")
WorldMapFrame.ScrollContainer = newObject("Frame")
WorldMapFrame.GetMapID = function() return 1413 end
WorldMapFrame.GetNormalizedCursorPosition = function() return 0.5, 0.5 end
hooksecurefunc = function(target, method, hook)
    if type(target) == "string" then -- 挂全局函数：hooksecurefunc("名字", hook)
        target, method, hook = _G, target, method
    end
    local original = target[method]
    target[method] = function(...)
        local a, b, c, d = original(...)
        hook(...)
        return a, b, c, d
    end
end
local areaLabel = { labelInfoByType = {} }
function areaLabel:SetLabel(kind, name, description)
    self.labelInfoByType[kind] = self.labelInfoByType[kind] or {}
    self.labelInfoByType[kind].name, self.labelInfoByType[kind].description = name, description
end
local fakeMap = {
    GetMapID = function() return 1413 end,
    GetNormalizedCursorPosition = function() return 0.5, 0.5 end,
    GetCanvas = function() return WorldMapFrame.ScrollContainer end,
    DenormalizeHorizontalSize = function() return 1002 end,
    DenormalizeVerticalSize = function() return 668 end,
    RemoveAllPinsByTemplate = function(_, template) for i = #pins, 1, -1 do if pins[i].template == template then table.remove(pins, i) end end end,
    AcquirePin = function(_, template, node)
        local pin = newObject("Frame")
        pin.template, pin.poiInfo, pin.Texture = template, node, newObject("Texture")
        pin.SetPosition = function(self, x, y) self.x, self.y = x, y end
        pin.UseFrameLevelType = function(self, levelType) self.frameLevelType = levelType end
        -- 与客户端一致：创建时就把当时的 OnMouseEnter / OnMouseLeave 绑成脚本
        pin:SetScript("OnEnter", rawget(pin, "OnMouseEnter"))
        pin:SetScript("OnLeave", rawget(pin, "OnMouseLeave"))
        pins[#pins + 1] = pin
        return pin
    end,
    EnumeratePinsByTemplate = function(_, template)
        local i = 0
        return function()
            repeat i = i + 1 until not pins[i] or pins[i].template == template
            return pins[i]
        end
    end,
}
areaLabel.dataProvider = { GetMap = function() return fakeMap end }
MAP_AREA_LABEL_TYPE = { AREA_NAME = 3 }
WHITE_FONT_COLOR = {}
UNDISCOVERED_NEUTRAL_FLIGHTPOINT = "Undiscovered flight point"
WorldMapFrame.dataProviders = { [{ Label = areaLabel }] = true }
WorldMapFrame.AddDataProvider = function(self, provider)
    provider.GetMap = function() return fakeMap end
    -- 测试框架的通用对象对缺失字段返回函数，所以用 rawget
    self.providers = rawget(self, "providers") or {}
    table.insert(self.providers, provider)
    self.provider = rawget(self, "provider") or provider -- 第一个是飞行点图层
end
GameTooltip = newObject("GameTooltip", "GameTooltip")
GameTooltip.AddLine = function(self, line)
    self.lines = rawget(self, "lines") or {}
    tinsert(self.lines, line)
end
GameTooltip.SetSpellByID = function(self, id) self.spellID = id end
GameTooltip_Hide = function() end

local function fireAll(event, ...)
    for _, f in ipairs(allFrames) do
        if f.events[event] and f.scripts.OnEvent then f.scripts.OnEvent(f, event, ...) end
    end
end

local function loadAddon(folder)
    local ns = {}
    local toc = assert(io.open(folder .. "/" .. folder .. ".toc")):read("a")
    for line in toc:gmatch("[^\r\n]+") do
        if not line:match("^##") and line:match("%.lua$") then
            assert(loadfile(folder .. "/" .. line:gsub("\\", "/")))(folder, ns)
        end
    end
    return ns
end

-- 按需加载的数据包：C_AddOns.LoadAddOn 读它的 TOC 并执行；disabledPack 模拟玩家停用
local packLoads, disabledPack = 0, false
C_AddOns.LoadAddOn = function(folder)
    if disabledPack then return false, "DISABLED" end
    packLoads = packLoads + 1
    loadAddon(folder)
    return true
end

local failures = 0
local function check(name, fn)
    local ok, err = pcall(fn)
    print((ok and "PASS " or "FAIL ") .. name .. (ok and "" or ("\n    " .. tostring(err))))
    if not ok then failures = failures + 1 end
end

-- 本地扩展插件不在公开仓库中：没有时跳过相关检查
local hasCollector = io.open("WowHandbook_Collector/WowHandbook_Collector.toc") ~= nil
local function collectorCheck(name, fn)
    if hasCollector then
        check(name, fn)
    else
        print("SKIP " .. name .. "（没有 WowHandbook_Collector）")
    end
end

local main, collector

-- 点右键菜单（全插件共用的 WowHandbookContextMenu）里文字为 text 的一项；菜单没开或没有这一项时报错
local function contextClick(text)
    local menu = WowHandbookContextMenu
    assert(menu and menu.shown, "context menu is not open")
    for _, row in ipairs(menu.rows) do
        if row.shown and row.entry and row.entry.text == text then
            row.scripts.OnClick(row)
            return row
        end
    end
    error("context menu has no entry: " .. tostring(text))
end
check("load main addon", function() main = loadAddon("WowHandbook") end)
collectorCheck("load collector addon", function() collector = loadAddon("WowHandbook_Collector") end)
check("addon loaded events", function()
    fireAll("ADDON_LOADED", "WowHandbook")
    fireAll("ADDON_LOADED", "WowHandbook_Collector")
    fireAll("PLAYER_LOGIN")
    -- 采集插件的“鼠标提示显示 ID”会往物品提示里多加一行，这里关掉，主插件的提示断言只数自己的行
    if WowHandbookCollectorDB and WowHandbookCollectorDB.settings then
        WowHandbookCollectorDB.settings.tooltipIds = false
    end
end)
check("item source index and tooltip callback", function()
    local sourceModule = main.modules.ItemSource
    local target, expected
    for _, dungeon in ipairs(main.Data.dungeons) do
        for _, boss in ipairs(dungeon.bosses or {}) do
            local entry = boss.items and boss.items[1]
            if entry then
                target = type(entry) == "table" and entry.id or entry
                expected = main.Name(dungeon.name)
                break
            end
        end
        if target then break end
    end
    assert(target and sourceModule.Lookup(target):find(expected, 1, true), "source index missing")
    assert(#tooltipItemCallbacks > 0, "tooltip callback not registered")
    tooltipItemCallback(GameTooltip, { id = target, dataInstanceID = 1 })
    assert(GameTooltip.lines and GameTooltip.lines[#GameTooltip.lines]:find(expected, 1, true), "source tooltip missing")
    local before = #GameTooltip.lines
    tooltipItemCallback(GameTooltip, { id = target, dataInstanceID = 1 })
    assert(#GameTooltip.lines == before, "duplicate tooltip source")
end)
check("minimap button opens window and can be hidden", function()
    local module = main.modules.MinimapButton
    assert(module.enabled, "button module not enabled")
    local button
    for _, f in ipairs(allFrames) do
        if f.parent == Minimap and f.scripts.OnDragStart then button = f; break end
    end
    assert(button and button.shown, "minimap button missing")
    assert(button.icon and tostring(button.icon.texture):find("Media\\MinimapIcon$"), "minimap icon is not the site emblem")
    local previous = WowHandbookMainFrame and WowHandbookMainFrame.shown
    button:Click()
    assert(WowHandbookMainFrame.shown ~= previous, "button did not toggle window")
    button:Click()
    assert(not WowHandbookMainFrame.shown, "button did not close window")
    button.scripts.OnDragStart(button)
    assert(button.scripts.OnUpdate, "drag not active")
    button.scripts.OnDragStop(button)
    assert(not button.scripts.OnUpdate, "drag not stopped")
    main.db.modules.MinimapButton.hidden = true
    module:Refresh()
    assert(not button.shown, "hidden setting ignored")
    main.db.modules.MinimapButton.hidden = false
    module:Refresh()
    local count = #allFrames
    main:DisableModule(module)
    assert(not button.shown, "disabled button still visible")
    main:EnableModule(module)
    assert(#allFrames == count and button.shown, "reenable should reuse button")
end)
check("minimap button right-click opens a quick settings menu that changes settings in place", function()
    local module = main.modules.MinimapButton
    -- 改大地图选项会刷新整张地图；这里只验证设置值，刷新换成记次数（后面的大地图测试依赖图层还没画过）
    local worldMap = main.modules.WorldMap
    local savedRefresh, refreshed = worldMap.Refresh, 0
    worldMap.Refresh = function() refreshed = refreshed + 1 end
    local button
    for _, f in ipairs(allFrames) do
        if f.parent == Minimap and f.scripts.OnDragStart then button = f; break end
    end
    button.scripts.OnClick(button, "RightButton")
    local menu = module.menu
    assert(menu and menu.shown, "right-click did not open the menu")
    assert(not (WowHandbookMainFrame and WowHandbookMainFrame.shown), "right-click opened the main window")
    local function find(kind, text)
        for _, row in ipairs(menu.rows) do
            local entryText = row.shown and row.entry and row.entry.text
            if entryText and row.entry.kind == kind and entryText:sub(-#text) == text then return row end
        end
    end
    local L = main.L
    assert(find("title", L["WoW Handbook"]), "menu has no title")
    -- 紧凑：行首是图标，名称是短名，完整说明在悬停提示里
    local sell = find("check", L["Sell gray items"])
    assert(sell and sell.entry.checked, "sell junk option missing or not checked")
    assert(sell.entry.text:find("^|T") and sell.entry.tip == L["Sell gray items automatically when I open a vendor"],
        "menu row has no icon or no full description in its tip")
    assert(menu.width < 260, ("menu is too wide: %d"):format(menu.width))
    -- 勾选项：点一下关掉，菜单保持打开，勾选状态跟着变
    sell.scripts.OnClick(sell)
    assert(main.db.modules.Vendor.sellJunk == false and menu.shown, "check did not change the setting in place")
    assert(not find("check", L["Sell gray items"]).entry.checked, "menu not refreshed")
    find("check", L["Sell gray items"]).scripts.OnClick(find("check", L["Sell gray items"]))
    assert(main.db.modules.Vendor.sellJunk == true, "check did not turn it back on")
    -- 多选一：矿点改为始终显示（绿勾图标），悬停看含义
    local ore = find("choice", L["Mining nodes"])
    assert(ore and ore.entry.value == "auto", "mining nodes choice missing")
    for _, option in ipairs(ore.options) do
        if option.shown and option.id == "always" then
            assert(option.text:GetText():find("ReadyCheck%-Ready") and option.tip == L["Always"], "always is not a check mark")
            option.scripts.OnClick(option)
        end
    end
    assert(main.db.modules.WorldMap.orePins == "always" and find("choice", L["Mining nodes"]).entry.value == "always",
        "choice did not change the setting")
    assert(refreshed == 1, "changing a world map option did not refresh the map")
    main.db.modules.WorldMap.orePins = nil
    worldMap.Refresh = savedRefresh
    -- 设置页显示时同步快捷菜单里改过的值
    main.db.modules.Vendor.sellJunk = false
    main.MainFrame:Open("settings")
    main.MainFrame:SelectTab("home")
    main.MainFrame:SelectTab("settings")
    main.db.modules.Vendor.sellJunk = true
    main.MainFrame:Hide()
    -- 点菜单外面关闭；Esc 可关闭
    fireAll("GLOBAL_MOUSE_DOWN", "LeftButton")
    assert(not menu.shown, "clicking elsewhere did not close the menu")
    local escape = false
    for _, name in ipairs(UISpecialFrames) do escape = escape or name == "WowHandbookQuickMenu" end
    assert(escape, "menu does not close with Esc")
    -- 左键仍然开关主窗口
    button.scripts.OnClick(button, "LeftButton")
    assert(WowHandbookMainFrame.shown, "left-click no longer opens the window")
    main.MainFrame:Hide()
end)
check("minimap button sits on the minimap edge for its actual size", function()
    local module = main.modules.MinimapButton
    local button
    for _, f in ipairs(allFrames) do
        if f.parent == Minimap and f.scripts.OnDragStart then button = f; break end
    end
    local angle = math.rad(main.db.modules.MinimapButton.angle or 225)
    for _, width in ipairs({ 198, 140 }) do
        Minimap.width = width
        assert(Minimap.scripts.OnSizeChanged, "minimap size changes not followed")
        Minimap.scripts.OnSizeChanged(Minimap)
        assert(module.Radius() == width / 2 + 5, "radius ignores the minimap size")
        assert(math.abs(button.pointY - math.sin(angle) * (width / 2 + 5)) < 1e-6,
            ("button not on the edge of a %d minimap"):format(width))
    end
end)
check("unlocked item placeholder and drop rate row", function()
    assert(main.ItemLink(999999) == main.L["Item information not yet unlocked"])
    assert(loadedItemRequests[999999], "item load not requested")
    local host = newObject("Frame")
    local stack = main.UI:Stack(host)
    stack:Items({ { id = 999999, rate = 12.5 } }, 0, 30)
    local row = stack.pools.text[1].text
    assert(row:find(main.L["Item information not yet unlocked"], 1, true), "placeholder missing")
    assert(row:find("12.5", 1, true), "drop rate missing")
    assert(not row:find("nverified", 1, true) and not row:find("未验证", 1, true), "item rows must not show an unverified marker")
end)

-- 放一些采集数据，让详情与列表走完整路径
collectorCheck("seed collected data", function()
    local data = collector.localeData
    data.quests[5722] = { title = "Lost Satchel", detail = { text = "Find it.", objectives = "Bring it." },
        rewards = { xp = 850, money = 1250, items = { { id = 901, count = 1 } } }, progress = "?", completion = "Thanks",
        starters = { ["npc:3346"] = { kind = "npc", id = 3346, mapID = 1411, x = 45.6, y = 12.3 } },
        log = { text = "Log", objectiveList = { { text = "0/1" } } }, build = "1.60.1.70009" }
    data.items[901] = { name = "Cape", quality = 3, itemLevel = 20, lines = { { "Cape" }, { "+5 Stamina", color = "ff00ff00" } } }
    data.failedItems[902] = { reason = "server" }
    collector.db.npcs[3346] = { names = { zhCN = "卡加尔" }, positions = {} }
    collector.db.loot["npc:11520"] = { kind = "npc", id = 11520, opened = 2, items = { [901] = 1 }, instances = { [389] = "怒焰裂谷" } }
end)

check("/wh opens main window with nav", function()
    SlashCmdList.WOWHANDBOOK("")
    assert(WowHandbookMainFrame and WowHandbookMainFrame.shown, "main frame not shown")
end)
collectorCheck("open collected page via /whc show", function()
    local f = WowHandbookMainFrame
    local w, h = f:GetWidth(), f:GetHeight()
    SlashCmdList.WOWHANDBOOKCOLLECTOR("show")
    assert(f:GetWidth() > w and f:GetHeight() > h, "collector did not expand")
    main.MainFrame:SelectTab("home")
    assert(f:GetWidth() == w and f:GetHeight() == h, "collector size leaked into another tab")
    SlashCmdList.WOWHANDBOOKCOLLECTOR("show")
    local p = f.pages.collected
    collector:StopUpdate()
    collector.Browser:Refresh()
    assert(not rawget(p, "fullButton") and not rawget(p, "targetsButton"), "redundant update actions")
    local saved, build = collector.targets.items, collector.targets.itemBuild
    collector.targets.itemBuild = nil
    collector.targets.items = { [901] = 1, [902] = 1 }
    SlashCmdList.WOWHANDBOOKCOLLECTOR("update full")
    assert(not collector.Items:IsRunning(), "already handled items queued again")
    collector.targets.items[903] = 1
    p.updateButton.scripts.OnClick()
    assert(collector.Items:IsRunning(), "missing target did not start")
    collector.targets.items, collector.targets.itemBuild = saved, build
    p.updateButton.scripts.OnClick()
    assert(not collector:IsUpdating(), "stop button did not stop target refresh")
end)
collectorCheck("switch categories and filters", function()
    local B = collector.Browser
    for _, category in ipairs({ "loot", "items", "quests" }) do
        B:Select(category, category == "loot" and "npc:11520" or (category == "items" and 901 or 5722))
    end
    B:Refresh()
    B:OnDataChanged()
end)
collectorCheck("hyperlink jump from detail", function()
    collector.Browser:Select("items", 902)
    collector.Browser:Select("quests", 5723)
end)
collectorCheck("pending tasks page: categories, map link marks the spot", function()
    SlashCmdList.WOWHANDBOOKCOLLECTOR("todo")
    local T = collector.Tasks
    -- 真实清单会去掉已采到与查不到的条目，某一类可能已经清空：缺的各补一条样例
    local verify = collector.targets.verify
    local samples = {
        npcs = { 3348, { name = "Quiet Warden", site = "[46, 12]", reference = "Reference: map 1411 80,80",
            map = 1411, x = 46, y = 12, refMap = 1411, refX = 80, refY = 80 } },
        quests = { 5722, { site = "850", reference = "900" } },
        bosses = { 11520, { name = "Taragaman the Hungerer", level = "16" } },
        loot = { 901, { boss = "Taragaman the Hungerer", dungeon = "ragefire-chasm", npc = 11520, sources = "Reference" } },
        entrances = { "ragefire-chasm", { name = "Ragefire Chasm", kind = "dungeon", map = 1454 } },
    }
    for category, sample in pairs(samples) do
        verify[category] = verify[category] or {}
        if next(verify[category]) == nil then
            verify[category][sample[1]] = sample[2]
        end
    end
    local npcID, v = next(verify.npcs)
    assert(npcID, "no NPC in verify table")
    local detail = T.Detail("npcs", npcID)
    assert(detail:find("待确认坐标"), "detail not in Chinese")
    local link = detail:match("|H(whmap:[^|]+)|h")
    assert(link and T.OnMapLink(link), "no clickable coordinate")
    for _, category in ipairs({ "quests", "bosses", "loot", "npcs", "entrances" }) do
        assert(#T.BuildEntries(category, false) > 0, "empty category " .. category)
    end
    local slug = next(collector.targets.verify.entrances)
    assert(T.Detail("entrances", slug):find("副本入口", 1, true) or T.Detail("entrances", slug) ~= "", "no entrance detail")
    local page
    for _, f in ipairs(allFrames) do
        if rawget(f, "recordButton") then page = f end
    end
    assert(page and page.recordButton, "no record button on the tasks page")
    T:Refresh()
    T:OnDataChanged()
    assert(v.map, "NPC has no website map")
end)
collectorCheck("no runtime errors recorded by the collector", function()
    assert(#collector.db.errors == 0, collector.db.errors[1] and collector.db.errors[1].message)
end)
collectorCheck("collector window shows, collapses, hides and refreshes", function()
    assert(WowHandbookCollectorHud and WowHandbookCollectorHud.shown, "hud not shown after login")
    collector.Hud:OnDataChanged()
    collector:Log("quests", "%d %s", 1, "test")
    SlashCmdList.WOWHANDBOOKCOLLECTOR("hud")
    assert(not WowHandbookCollectorHud.shown, "hud not hidden")
    SlashCmdList.WOWHANDBOOKCOLLECTOR("hud")
    assert(WowHandbookCollectorHud.shown, "hud not shown again")
end)
collectorCheck("icon probe window opens and toggles", function()
    local savedTexture = C_Texture
    C_Texture = { GetAtlasInfo = function(name) return name == "TaxiNode_Continent_Alliance" and { width = 32 } or nil end }
    SlashCmdList.WOWHANDBOOKCOLLECTOR("icons")
    C_Texture = savedTexture
    assert(WowHandbookCollectorIconProbe and WowHandbookCollectorIconProbe.shown, "icon probe not shown")
    SlashCmdList.WOWHANDBOOKCOLLECTOR("icons")
    assert(not WowHandbookCollectorIconProbe.shown, "icon probe not hidden")
end)
check("dungeon guide page opens and renders every dungeon", function()
    main.MainFrame:SelectTab("dungeons")
    for index = 1, #main.Data.dungeons do
        assert(main.modules.Dungeons:Select(index), "select failed " .. index)
    end
    assert(main.modules.Dungeons:Select("ragefire-chasm"), "select by slug failed")
end)
check("every dungeon renders on every tab", function()
    for _, tab in ipairs({ "quests", "loot" }) do
        for index = 1, #main.Data.dungeons do
            assert(main.modules.Dungeons:Select(index, tab), "select failed " .. index .. " " .. tab)
        end
    end
    main.modules.Dungeons:ShowHome()
end)
check("sections use their own range; unassigned quests stay visible outside recommendations", function()
    local dungeons = main.Data.dungeons
    local section = { slug = "test-parent-east", parentSlug = "test-parent", siteSlug = "test-parent",
        name = { enUS = "East Wing", zhCN = "东区" }, kind = "dungeon", levels = { 20, 25 },
        bosses = { { name = { enUS = "Test Boss", zhCN = "测试首领" }, items = { { id = 999999, rate = 12.5 } } } },
        quests = { 999998 } }
    local fallback = { slug = "test-parent", name = { enUS = "Test Parent", zhCN = "测试副本" },
        aggregateOnly = true, kind = "dungeon", levels = { 20, 25 }, quests = {}, bosses = {} }
    tinsert(dungeons, section)
    tinsert(dungeons, fallback)
    main.Data.quests[999998] = { name = { enUS = "Test Quest", zhCN = "测试任务" },
        instances = { "test-parent" }, sectionSlugs = { "east" } }
    activeQuests[999998] = true
    local ok, err = pcall(function()
        assert(main.LevelRange(section.levels) == "20-25", "range lost")
        assert(main.modules.Dungeons:Select(section.slug, "loot"), "section not selectable")
        assert(main.modules.Dungeons:Select(fallback.slug, "quests"), "fallback quests not selectable")
        for _, recommendation in ipairs(main.modules.Dungeons.Summary(100).recommended) do
            assert(recommendation.name ~= "测试副本的其他任务", "fallback entered recommendations")
        end
        local found
        for _, active in ipairs(main.modules.Dungeons.Summary(3).active) do
            if active.quest == 999998 then found = active.dungeon end
        end
        assert(found == #dungeons - 1, "quest did not map to section")
    end)
    activeQuests[999998] = nil
    main.Data.quests[999998] = nil
    table.remove(dungeons)
    table.remove(dungeons)
    assert(ok, err)
end)
check("every prerequisite is in the quest data", function()
    for id, quest in pairs(main.Data.quests) do
        for _, before in ipairs(quest.before or {}) do
            assert(main.Data.quests[before], ("quest %d needs unknown quest %d"):format(id, before))
        end
        for _, group in ipairs(quest.beforeAny or {}) do
            for _, before in ipairs(group) do
                assert(main.Data.quests[before], ("quest %d needs unknown quest %d"):format(id, before))
            end
        end
    end
end)
check("supplement quests are listed in their dungeons", function()
    local expected = { [93604] = "razorfen-downs", [95056] = "kroldok-stronghold", [96776] = "maraudon" }
    for id, slug in pairs(expected) do
        local found = false
        for _, dungeon in ipairs(main.Data.dungeons) do
            if dungeon.slug == slug then
                for _, questID in ipairs(dungeon.quests) do found = found or questID == id end
            end
        end
        assert(found and main.Data.quests[id], "missing quest " .. id)
    end
    -- 腐朽与懊悔（玛拉顿）→ 推卸责任 → 阿迦玛甘之血
    local before = {}
    for _, id in ipairs(main.Data.quests[93604].before) do before[id] = true end
    assert(before[93601] and main.Data.quests[93601].before[1] == 93404, "the Blood of Agamaggan chain lost a step")
end)
check("quest table classifies chain states", function()
    local Classify = main.modules.Dungeons.Classify
    -- 找一个在副本里、前面至少有 2 步任务链、没有阵营限制和等级门槛高于 20 的任务
    local target, chain
    for _, dungeon in ipairs(main.Data.dungeons) do
        for _, id in ipairs(dungeon.quests or {}) do
            local _, c = Classify(id)
            local quest = main.Data.quests[id]
            if #c >= 3 and not quest.faction then
                target, chain = id, c
                break
            end
        end
        if target then break end
    end
    assert(target, "no quest with a 3-step chain found")
    completedQuests, activeQuests = {}, {}
    local kind, _, nextStep, doneSteps = Classify(target)
    assert(kind == "chain" and nextStep == chain[1] and doneSteps == 0, "not started: " .. kind)
    completedQuests[chain[1]] = true
    kind, _, nextStep, doneSteps = Classify(target)
    assert(kind == "chain" and nextStep == chain[2] and doneSteps == 1, "paused: " .. kind)
    activeQuests[chain[2]] = true
    kind, _, nextStep = Classify(target)
    assert(kind == "chain" and nextStep == chain[2], "on chain: " .. kind)
    for i = 1, #chain - 1 do completedQuests[chain[i]] = true end
    activeQuests = {}
    kind = Classify(target)
    local quest = main.Data.quests[target]
    assert(kind == ((quest.min and quest.min > 20) and "low" or "ready"), "ready/low: " .. kind)
    activeQuests[target] = true
    assert(Classify(target) == "active", "active")
    activeQuests = {}
    completedQuests[target] = true
    assert(Classify(target) == "done", "done")
    completedQuests = { [5722] = true }
end)
check("either-or prerequisites follow faction and progress", function()
    local Classify = main.modules.Dungeons.Classify
    local quests = main.Data.quests
    local saved = { quests[999990], quests[999991], quests[999992], main.PlayerFaction }
    quests[999990] = { faction = "A", min = 1 }
    quests[999991] = { faction = "H", min = 1 }
    quests[999992] = { min = 1, beforeAny = { { 999990, 999991 } } }
    local ok, err = pcall(function()
        completedQuests, activeQuests = {}, {}
        main.PlayerFaction = function() return "H" end
        local kind, chain, nextStep = Classify(999992)
        assert(kind == "chain" and #chain == 2 and nextStep == 999991, "horde should need the horde version")
        main.PlayerFaction = function() return "A" end
        kind, chain, nextStep = Classify(999992)
        assert(kind == "chain" and nextStep == 999990, "alliance should need the alliance version")
        completedQuests[999991] = true
        assert(Classify(999992) == "ready", "a done version counts whatever the faction")
    end)
    quests[999990], quests[999991], quests[999992], main.PlayerFaction = unpack(saved, 1, 4)
    completedQuests, activeQuests = { [5722] = true }, {}
    assert(ok, err)
end)
check("waypoint for a quest giver", function()
    main.Waypoints:Set(1411, 45.5, 12.3, "Kargal")
    assert(waypoint and waypoint.map == 1411 and math.abs(waypoint.x - 0.455) < 1e-6, "waypoint not set")
end)
check("game spellbook and talent frames load (mock)", function()
    -- 模拟按需加载的暴雪技能书与天赋窗口（无限版为 PlayerSpellsFrame.SpellBookFrame / TalentsFrame）
    PlayerSpellsFrame = CreateFrame("Frame", "PlayerSpellsFrame", UIParent)
    PlayerSpellsFrame.SpellBookFrame = CreateFrame("Frame", nil, PlayerSpellsFrame)
    PlayerSpellsFrame.TalentsFrame = CreateFrame("Frame", nil, PlayerSpellsFrame)
    PlayerSpellsFrame.TalentsFrame.shown = false
    -- 暴雪标签栏：两个标签，记下选中的标签；ClickNative 模拟玩家点暴雪自己的标签
    for owner, key in pairs({ [PlayerSpellsFrame.SpellBookFrame] = "CategoryTabSystem", [PlayerSpellsFrame.TalentsFrame] = "TabSystem" }) do
        local system = CreateFrame("Frame", nil, owner)
        system.selectedTabID = 1
        system.minTabWidth, system.maxTabWidth = 40, 120
        system.buttons = {}
        for id = 1, 2 do
            local button = CreateFrame("Button", nil, system)
            button.tabIcon = "Interface\\Icons\\Native" .. id
            button.tooltipText = "Native " .. id
            button.Text = button:CreateFontString()
            button.Text:SetText("Native " .. id)
            system.buttons[id] = button
        end
        function system:GetTabButton(id) return self.buttons[id] end
        function system:SetTabVisuallySelected(id) self.selectedTabID = id end
        function system:ClickNative(id) self:SetTabVisuallySelected(id) end
        owner[key] = system
    end
    PlayerSpellsFrame.SpellBookFrame.PagedSpellsFrame = CreateFrame("Frame", nil, PlayerSpellsFrame.SpellBookFrame)
    PlayerSpellsFrame.SpellBookFrame.DisplayFullSearchResults = function() end
    PlayerSpellsFrame.SpellBookFrame.SetMinimized = function(self, minimized) self.isMinimized = minimized end
    PlayerSpellsFrame.SpellBookFrame.SearchBox = CreateFrame("EditBox", nil, PlayerSpellsFrame.SpellBookFrame)
    PlayerSpellsFrame.SpellBookFrame.ResizeSearchBox = function(self) self.SearchBox:SetWidth(300) end
    PlayerSpellsFrame.SpellBookFrame.shown = false
    fireAll("ADDON_LOADED", "Blizzard_PlayerSpells")
end)
check("spellbook page renders", function()
    main.MainFrame:SelectTab("spellbook")
end)
check("spellbook is one full table; hovering a row shows the spell tooltip", function()
    main.MainFrame:SelectTab("home")
    main.MainFrame:SelectTab("spellbook")
    local page = main.modules.Spellbook.page
    assert(rawget(page, "filter") == nil, "the recent-levels filter should be gone")
    local header, spells, hovered = page.tableRows[1], 0, nil
    assert(header.cells.spell:GetText():find(main.L["Spell"], 1, true) and not header.entry, "no table header")
    for _, row in ipairs(page.tableRows) do
        if row:IsShown() and row.entry then
            spells = spells + 1
            if row.entry.id and not hovered then
                hovered = row
            end
        end
    end
    local all = #main.modules.Spellbook.Rows(false, true)
    assert(spells == all, ("table shows %d of %d spells"):format(spells, all))
    assert(hovered, "no row with a spell ID")
    hovered.scripts.OnEnter(hovered)
    assert(GameTooltip.spellID == hovered.entry.id, "row hover did not show the spell tooltip")
    hovered.scripts.OnLeave(hovered)
end)
check("race spells: the side panel lists only your race, the big spellbook lists all with race tags", function()
    local Spellbook = main.modules.Spellbook
    local savedClass, savedRace, savedInfo = playerClass, UnitRace, C_CreatureInfo
    playerClass = { "Priest", "PRIEST" }
    UnitRace = function() return "Troll", "Troll" end
    -- 客户端给得出的种族名用客户端的；给不出的用本地化表
    C_CreatureInfo = { GetRaceInfo = function(id) return id == 8 and { raceName = "CLIENT-TROLL" } or nil end }
    -- 每个牧师种族两个专属技能
    local perRace = {}
    for _, spell in ipairs(main.Data.spells.priest) do
        if spell.races then
            assert(#spell.races == 1, "priest race spell shared by several races: " .. spell.name.enUS)
            perRace[spell.races[1]] = (perRace[spell.races[1]] or 0) + 1
        end
    end
    for _, race in ipairs({ "Human", "Dwarf", "Night Elf", "Gnome", "Undead", "Troll" }) do
        assert(perRace[race] == 2, ("%s priests should have 2 race spells, data has %s"):format(race, tostring(perRace[race])))
    end
    -- 默认行（未学技能面板、首页、训练师提示用）：只有本种族的
    local own = 0
    for _, row in ipairs(Spellbook.Rows()) do
        assert(row.status ~= "other" and (not row.races or row.mine), "another race's spell in the default rows")
        if row.races then
            assert(row.races[1] == "Troll", "wrong race spell for a troll: " .. row.spell.name.enUS)
            own = own + 1
        end
    end
    assert(own > 0, "troll race spells missing from the default rows")
    -- 两个技能在当前语言下重名时（网站中文数据曾把 Smite 与矮人的 Chastise 都写成“惩击”）：
    -- 学了一个不能把另一个也算成已学，重名的按技能 ID 判断。这里临时把两者改成同名来测
    local smite, chastise
    for _, spell in ipairs(main.Data.spells.priest) do
        if spell.name.enUS == "Smite" then smite = spell elseif spell.name.enUS == "Chastise" then chastise = spell end
    end
    local savedChastiseName = chastise.name
    chastise.name = smite.name
    UnitRace = function() return "Dwarf", "Dwarf" end
    local savedKnownSpells, savedIsPlayerSpell, savedLevel = main.KnownSpells, IsPlayerSpell, playerLevel
    playerLevel = 20
    main.KnownSpells = function() return { [main.Name(smite.name):lower()] = { best = 3, ids = {} } } end
    IsPlayerSpell = function(id) return id == smite.ranks[2].id end
    for _, row in ipairs(Spellbook.Rows()) do
        if row.spell == chastise then
            assert(row.status ~= "known", "Chastise counted as learned because Smite shares its name")
        elseif row.spell == smite and row.rankNumber <= 2 then
            assert(row.status == "known", "Smite rank " .. row.rankNumber .. " not recognized by its spell ID")
        end
    end
    main.KnownSpells, IsPlayerSpell, playerLevel = savedKnownSpells, savedIsPlayerSpell, savedLevel
    chastise.name = savedChastiseName
    UnitRace = function() return "Troll", "Troll" end
    -- 技能书里名字临时变了（猎人召出宠物后“召唤宠物”显示为“召唤 + 宠物名”）：按技能 ID 仍算已学
    local callPet
    for _, spell in ipairs(main.Data.spells.hunter) do
        if spell.name.enUS == "Call Pet" then callPet = spell end
    end
    assert(callPet and callPet.ranks[1].id, "no Call Pet in the hunter data")
    local classBeforePet = playerClass
    playerClass = { "Hunter", "HUNTER" }
    main.KnownSpells = function() return { ["call wolf"] = { best = 0, ids = {} } } end
    IsPlayerSpell = function(id) return id == callPet.ranks[1].id end
    for _, row in ipairs(Spellbook.Rows()) do
        if row.spell == callPet then
            assert(row.status == "known", "Call Pet renamed by the active pet should still count as learned: " .. row.status)
        end
    end
    main.KnownSpells, IsPlayerSpell, playerClass = savedKnownSpells, savedIsPlayerSpell, classBeforePet
    -- 技能书页：全部列出；本种族的带绿色标签、照常显示状态，其他种族的灰色标签、状态写“其他种族”
    main.MainFrame:SelectTab("home")
    main.MainFrame:SelectTab("spellbook")
    local page = Spellbook.page
    local mine, others, tagged = 0, 0, {}
    for _, row in ipairs(page.tableRows) do
        if row.shown and row.entry and row.entry.races then
            local text = row.cells.spell:GetText()
            local race = row.entry.races[1]
            tagged[race] = true
            if row.entry.mine then
                mine = mine + 1
                assert(text:find("|c" .. main.Theme.hex.green .. "[CLIENT-TROLL]|r", 1, true), "own race tag wrong: " .. text)
                assert(row.group ~= "other" and row.cells.status:GetText():find(main.L["Other race"], 1, true) == nil,
                    "own race spell marked as another race's")
            else
                others = others + 1
                assert(text:find("|c" .. main.Theme.hex.muted .. "[" .. main.L[race] .. "]|r", 1, true),
                    "other race tag wrong: " .. text)
                assert(row.group == "other" and row.alpha < 0.55, "other race row not dimmed")
                assert(row.cells.status:GetText():find(main.L["Other race"], 1, true), "other race row has no status")
            end
            row.scripts.OnEnter(row)
            row.scripts.OnLeave(row)
        end
    end
    assert(mine == own and others > mine, ("race rows: %d mine, %d others"):format(mine, others))
    for _, race in ipairs({ "Human", "Dwarf", "Night Elf", "Gnome", "Undead", "Troll" }) do
        assert(tagged[race], "no tagged spell for " .. race)
    end
    -- 整个阵营都能学的技能（法师传送）标阵营，不列五个种族
    assert(Spellbook.RaceLabel({ "Dwarf", "Gnome", "Human", "Night Elf", "Skyborne" }) == main.L["Alliance"], "no faction label")
    assert(Spellbook.RaceLabel({ "Orc", "Skyborne", "Tauren", "Troll", "Undead" }) == main.L["Horde"], "no faction label")
    assert(Spellbook.RaceLabel({ "Dwarf", "Human" }) == main.L["Dwarf"] .. " / " .. main.L["Human"], "race list label wrong")
    playerClass, UnitRace, C_CreatureInfo = savedClass, savedRace, savedInfo
    main.MainFrame:SelectTab("home")
    main.MainFrame:SelectTab("spellbook")
end)
check("mage teleports follow the faction (Skyborne can be either); unlearnable spells are not listed", function()
    local Spellbook = main.modules.Spellbook
    local savedClass, savedRace, savedFaction = playerClass, UnitRace, UnitFactionGroup
    local function teleports(allRaces)
        local found = {}
        for _, row in ipairs(Spellbook.Rows(false, allRaces)) do
            local name = row.spell.name.enUS
            if name:find("^Teleport: ") or name:find("^Portal: ") then
                found[name] = row.status
            end
        end
        return found
    end
    playerClass = { "Mage", "MAGE" }
    UnitRace = function() return "Skyborne", "Skyborne" end
    for _, case in ipairs({ { "Alliance", "Teleport: Stormwind", "Teleport: Orgrimmar" },
        { "Horde", "Teleport: Orgrimmar", "Teleport: Stormwind" } }) do
        UnitFactionGroup = function() return case[1] end
        for _, allRaces in ipairs({ false, true }) do
            local found = teleports(allRaces)
            assert(found[case[2]] and found[case[2]] ~= "other", case[1] .. " Skyborne mage misses " .. case[2])
            assert(not found[case[3]], case[1] .. " Skyborne mage lists " .. case[3])
            assert(not found["Teleport: Dalaran"], "Teleport: Dalaran is not learnable yet")
        end
    end
    -- 种族本身就决定阵营的照样只看到自己阵营的
    UnitRace, UnitFactionGroup = function() return "Human", "Human" end, function() return "Alliance" end
    assert(not teleports(true)["Portal: Undercity"], "a human mage lists Portal: Undercity")
    for _, spell in ipairs(main.Data.spells.paladin) do
        assert(spell.name.enUS ~= "Hammer of the Righteous", "Hammer of the Righteous is not learnable")
    end
    playerClass, UnitRace, UnitFactionGroup = savedClass, savedRace, savedFaction
end)
check("spellbook page has no website link", function()
    main.MainFrame:Open("spellbook")
    local page = main.modules.Spellbook.page
    for _, f in ipairs(allFrames) do
        if f.parent == page and rawget(f, "label") then
            local text = tostring(f.label.text)
            assert(not text:find("网站", 1, true) and not text:lower():find("website", 1, true), "spellbook page has a website button: " .. text)
        end
    end
end)
check("spellbook rows: learned, trainable and locked look different", function()
    -- 测试客户端是中文，桩里的已学技能是英文名：临时把第一个法师技能的 1 级标为已学
    local first = main.Data.spells.mage[1]
    local savedKnown = main.KnownSpells
    main.KnownSpells = function()
        return { [main.Name(first.name):lower()] = { best = 1, ids = { [1] = 1 } } }
    end
    main.MainFrame:Open("spellbook")
    local page = main.modules.Spellbook.page
    local seen = {}
    for _, row in ipairs(page.tableRows) do
        if row.shown and row.entry then
            local group = row.group
            seen[group] = true
            if group == "ready" then
                assert(row.tint.shown and row.bar.shown and (row.alpha or 1) == 1, "trainable row not highlighted")
            elseif group == "learned" then
                assert(not row.tint.shown and not row.bar.shown and (row.alpha or 1) == 1, "learned row not plain")
            else
                assert(not row.tint.shown and not row.bar.shown, "locked row is tinted")
                assert(row.alpha and row.alpha < 1, "locked row not dimmed")
                assert(row.cells.spell:GetText():find(":110:110:110|t", 1, true), "locked spell icon not dimmed")
            end
        end
    end
    main.KnownSpells = savedKnown
    assert(seen.learned and seen.ready and seen.locked, ("groups seen: learned %s ready %s locked %s"):format(tostring(seen.learned), tostring(seen.ready), tostring(seen.locked)))
end)
check("warlock spellbook shows demon abilities with grimoires and innate ranks", function()
    playerClass = { "Warlock", "WARLOCK" }
    local innate, books = 0, 0
    for _, spell in ipairs(main.Data.spells.warlock) do
        for _, rank in ipairs(spell.pet and spell.ranks or {}) do
            if rank.innate then innate = innate + 1 end
            if rank.book then books = books + 1 end
        end
    end
    assert(innate == 4 and books == 59, ("innate %d books %d"):format(innate, books))
    -- 召唤出的小鬼会火焰箭 2 级（技能 ID 7799）：按 ID 记进角色存档；没召唤过的恶魔不能报“购买魔典”
    main.charDB.petSpells = nil
    local rows = main.modules.Spellbook.Rows(true)
    local imp = main.charDB.petSpells and main.charDB.petSpells.Imp
    assert(imp and imp.firebolt == 2, "imp spells not recorded by spell ID")
    local unchecked = 0
    for _, row in ipairs(rows) do
        if row.spell.pet.enUS ~= "Imp" then
            assert(row.status ~= "book" and row.status ~= "known", "unsummoned demon judged: " .. row.spell.name.enUS)
            if row.status == "unchecked" then unchecked = unchecked + 1 end
        elseif row.spell.name.enUS == "Firebolt" and row.rankNumber == 2 then
            assert(row.status == "known", "imp Firebolt rank 2 should be known, got " .. row.status)
        end
    end
    assert(unchecked > 0, "no demon marked as unchecked")
    -- 技能书里的“按等级学习”页：每只恶魔一组，没召唤过的恶魔也列出来，提示请玩家召唤一次
    local demonGroups, hinted = 0, false
    for _, group in ipairs(main.NativeSpellList.SpellGroups()) do
        if group.header.text:find(main.L["Demon abilities: %s"]:format(""), 1, true) then
            demonGroups = demonGroups + 1
            for _, element in ipairs(group.elements) do
                for _, line in ipairs(element.lines) do
                    if line[1] == main.L["Summon this demon once to check"] then hinted = true end
                end
            end
        end
    end
    assert(demonGroups >= 3, "the spellbook page should list each demon's abilities, got " .. demonGroups .. " groups")
    assert(hinted, "unsummoned demons' abilities should ask to summon the demon once")
    -- 事件：召唤或更换恶魔后 1 秒内合并读取
    main.modules.Spellbook.OnPetChanged("UNIT_PET", "player")
    main.modules.Spellbook.OnPetChanged("PET_BAR_UPDATE")
    main.MainFrame:SelectTab("home")
    main.MainFrame:SelectTab("spellbook")
    fireAll("PLAYER_LEVEL_UP", 8)
    -- 首页“现在可学”卡片：可买魔典的恶魔技能和普通技能一样逐行列出，带技能 ID（悬停显示技能提示）
    local summary = main.modules.Spellbook.Summary(4)
    assert(#summary.grimoires > 0, "no grimoire to buy in this test")
    main.Home.Refresh()
    local card = main.Home.page.cards.spells
    assert(card.count:GetText() == tostring(#summary.ready + #summary.grimoires), "grimoires not counted on the home card")
    local total = #summary.ready + #summary.grimoires
    if total <= #card.lines then
        local line = card.lines[#summary.ready + 1]
        assert(line:IsShown() and line.spellID == summary.grimoires[1].id and line.tooltip[2], "grimoire line missing")
    end
    playerClass = { "Mage", "MAGE" }
end)
check("unknown events are skipped and the workbench module still loads", function()
    assert(main.modules.Workbench.enabled, "workbench module failed to enable")
    assert(not main.modules.Professions, "the old professions page module should be gone")
    assert(main:RegisterEvent("TRADE_SKILL_UPDATE", function() end) == false, "unknown event was not skipped")
    assert(main:RegisterEvent("TRADE_SKILL_SHOW", function() end) == true, "known event was not registered")
    C_EventUtils = nil -- 没有查询接口时靠 pcall 兜底
    assert(main:RegisterEvent("CRAFT_UPDATE", function() end) == false, "failed registration was not caught")
    C_EventUtils = { IsEventValid = function(e) return not UNKNOWN_EVENTS[e] end }
end)
check("trainer ranks: the next rank to learn and the trainers to look for", function()
    assert(main.NextTrainerRank({ rank = 120, max = 150 }) == "expert", "next rank after journeyman should be expert")
    -- 训练师头衔是最高可教的一档：还没学的专业要学初级，但只有中级以上的训练师时找中级（中级也从零教起）
    local sample = { { rank = "expert" }, { rank = "journeyman" }, { rank = "artisan" }, { rank = "specialization" }, {} }
    assert(main.TargetTrainerRank(sample, nil) == "journeyman", "a beginner is not sent to journeyman trainers")
    assert(main.TargetTrainerRank(sample, { rank = 70, max = 75 }) == "journeyman", "75 cap should find journeyman")
    assert(main.TargetTrainerRank(sample, { rank = 140, max = 150 }) == "expert", "150 cap should find expert")
    assert(main.TargetTrainerRank(sample, { rank = 300, max = 300 }) == nil, "maxed skill still has a target")
    assert(main.TargetTrainerRank({ { rank = "apprentice" }, { rank = "journeyman" } }, nil) == "apprentice",
        "an apprentice trainer is not preferred for a beginner")
    -- 采矿训练师头衔不写等级：没有目标，不能报错（bug.txt 2026-10-01）
    local mining
    for _, profession in ipairs(main.Data.professions) do
        if profession.slug == "mining" then mining = profession end
    end
    assert(pcall(main.TargetTrainerRank, mining.trainers, nil), "mining trainers break the rank lookup")
    -- 等级名按英文头衔的等级词走本地化表（中文里 Journeyman 对应训练师头衔“初级炼金师”的“初级”）
    assert(main.TrainerRankName("journeyman") == main.L["Journeyman"], "rank name does not use the locale table")
    assert(main.MainFrame:HasTab("professions"), "main window has no professions entry")
end)
check("profession workbench: two columns, three lenses, recipe detail and route overview", function()
    local R = main.modules.Workbench
    local P = main.Prices
    local L = main.L
    assert(WowHandbookAPI.Prices == P, "price library is not on the public API")
    local bySlug = {}
    for _, profession in ipairs(main.Data.recipes) do bySlug[profession.slug] = profession end
    local tailoring, enchanting = bySlug.tailoring, bySlug.enchanting
    assert(tailoring and enchanting, "no tailoring or enchanting recipe data")
    -- 主窗口不再重复放配方页
    local hasTab = pcall(function() main.MainFrame:Open("recipes") end) and R.page ~= nil
    assert(not hasTab, "recipes page should no longer be registered in the main window")
    main.MainFrame:Hide()

    -- 阶梯价：逐条挂单按价位累计；只有一档时退回最低价 × 在售数量
    P.RecordAuction({ [2589] = { 100, 30, { [100] = 10, [120] = 20 } }, [2320] = { 50, 7 } })
    local depth = P.Depth(2589)
    assert(#depth == 2 and depth[1][1] == 100 and depth[1][2] == 10 and depth[2][1] == 120 and depth[2][2] == 20,
        "price ladder not stored low to high")
    local single = P.Depth(2320)
    assert(#single == 1 and single[1][1] == 50 and single[1][2] == 7, "single level does not fall back to lowest price")
    assert(P.Depth(999999) == nil and P.Available(2589) == 30, "depth or available quantity wrong")
    local market = main.db.auctionPrices
    local function priceAll(profession, price)
        for _, recipe in ipairs(profession.recipes) do
            for index = 1, #(recipe.reagents or {}), 2 do
                P.RecordVendor(recipe.reagents[index], price)
            end
        end
    end
    priceAll(tailoring, 100)
    priceAll(enchanting, 100)

    -- 模拟按需加载的暴雪专业窗口（Forever 为 ProfessionsFrame），里面打开的是裁缝，技能 1/75
    ProfessionsFrame = CreateFrame("Frame", "ProfessionsFrame", UIParent)
    local window = ProfessionsFrame
    window.shown = false
    fireAll("ADDON_LOADED", "Blizzard_Professions")
    assert(window.scripts.OnShow and window.scripts.OnHide, "game profession window not hooked")
    local line = 197
    C_TradeSkillUI = { GetBaseProfessionInfo = function() return { professionID = line, professionName = "?" } end }
    GetProfessions = function() return 1 end
    local rank = 1
    GetProfessionInfo = function() return "?", nil, rank, 75, 0, 0, line end
    window.shown = true
    window.scripts.OnShow(window)
    local bench = R.bench
    assert(bench and bench.shown, "workbench not shown with the profession window")
    assert(bench.picker.value == tailoring.slug, "workbench does not pick the open profession")
    assert(bench.left:IsShown() and bench.right:IsShown(), "two columns not shown")

    local function entries() return bench.list.data end
    local function find(predicate)
        for _, entry in ipairs(entries()) do
            if predicate(entry) then return entry end
        end
    end
    local function byPrefix(prefix)
        local list = {}
        for _, entry in ipairs(entries()) do
            if type(entry.id) == "string" and entry.id:sub(1, #prefix) == prefix then tinsert(list, entry) end
        end
        return list
    end
    local function lens(id) bench.views.buttons[id].scripts.OnClick(bench.views.buttons[id]) end
    local function shownRows()
        local list = {}
        for _, row in ipairs(bench.rows) do
            if row:IsShown() then tinsert(list, row) end
        end
        return list
    end
    local function bodyText()
        local parts = {}
        for _, row in ipairs(shownRows()) do
            for _, key in ipairs({ "a", "b", "c", "d", "e" }) do
                local cell = row.cells[key]
                if cell:IsShown() then tinsert(parts, cell:GetText() or "") end
            end
        end
        return table.concat(parts, "|")
    end
    local function has(text) return bodyText():find(text, 1, true) ~= nil end
    local function sectionRow(text)
        for _, row in ipairs(shownRows()) do
            if row.onClick and row.check == nil and (row.cells.a:GetText() or ""):find(text, 1, true) then return row end
        end
    end

    -- 练级视角（默认）：第一行是路线总览并默认选中，右栏是总览：四个数字与选项
    local plan, from, to = R.BuildRoute(tailoring, { rank = 1, max = 75 })
    assert(from == 1 and to == 75, "route does not run to the next rank cap by default")
    assert(#plan.steps > 0 and not plan.blocked and plan.materials > 0, "priced route has gaps or no cost")
    assert(plan.steps[1].from == 1 and plan.steps[#plan.steps].to == 75, "route does not cover the skill range")
    assert(entries()[1].id == "overview" and bench.list.selectedID == "overview", "route overview not first and selected")
    assert(bench.routeOptions:IsShown() and not bench.profitOptions:IsShown(), "route options not shown in the leveling lens")
    assert(bench.strip:IsShown() and bench.name:GetText() == L["Route overview"], "overview not shown on the right")
    assert(bench.tiles.materials.value:GetText() == tostring(math.floor(plan.materials / 100 + 0.5) * 100),
        "route totals missing the material cost")
    assert(bench.tiles.net.title:GetText() == L[plan.net >= 0 and "Net cost" or "Net profit"],
        "route totals missing the net cost")
    assert(#byPrefix("s:") + #byPrefix("none") >= 1 and #byPrefix("s:") <= #plan.steps, "route steps not listed")
    local stepCount = 0
    for _, step in ipairs(plan.steps) do
        if not step.gap then stepCount = stepCount + 1 end
    end
    assert(#byPrefix("s:") == stepCount, ("listed %d steps, route has %d"):format(#byPrefix("s:"), stepCount))
    assert(not sectionRow(L["Customer enchants: %d of %d ticked"]:sub(1, 10)), "commission picker shown for tailoring")

    -- 技能 30：已走过的 1-30 收成一行，点开后列出按现在价格算的这一段，再点收起
    rank = 30
    R.Invalidate()
    R.Refresh()
    local toggle = find(function(entry) return entry.id == "earlier" end)
    assert(toggle and toggle.text:find("+ ", 1, true), "earlier steps not shown collapsed")
    R.Select("earlier")
    assert(#byPrefix("e:") > 0 and bench.list.selectedID == "overview", "earlier steps do not expand (or took the selection)")
    local earlier = R.BuildRoute(tailoring, { rank = 30, max = 75 }, 1, 30)
    assert(earlier.steps[1].from == 1 and earlier.steps[#earlier.steps].to == 30, "earlier route range wrong")
    R.Select("earlier")
    assert(#byPrefix("e:") == 0, "earlier steps do not collapse again")
    rank = 1
    R.Invalidate()
    R.Refresh()
    assert(not find(function(entry) return entry.id == "earlier" end), "earlier steps shown at skill 1")

    -- 训练师单独一个视角：练级列表里不再混着训练师；总览顶上一行“下一档去找中级训练师”，点了切到训练师视角
    assert(#byPrefix("t:") == 0, "trainers still mixed into the leveling list")
    local allTrainers = R.Trainers(tailoring)
    local target = main.TargetTrainerRank(allTrainers, { rank = 1, max = 75 })
    assert(target == "journeyman", "next trainer rank at 1/75 should be journeyman, got " .. tostring(target))
    local link = sectionRow((L["Next rank: find a %s trainer (Trainers tab)"]):format(main.TrainerRankName(target)))
    assert(link, "route overview has no link to the trainers")
    link.scripts.OnClick(link)
    assert(main.db.modules.Workbench.panel.view == "trainers" and bench.views.buttons.trainers.selected,
        "link does not switch to the trainers lens")
    assert(not bench.routeOptions:IsShown() and not bench.profitOptions:IsShown(), "lens options shown for trainers")
    -- 按等级分组，下一档（中级）一组在最前、标金色；只列本阵营（部落）的
    assert(entries()[1].id == "rank:" .. target and entries()[1].divider, "next-rank group not first")
    local trainerEntries = byPrefix("t:")
    assert(#trainerEntries == #allTrainers, "trainers lens does not list every trainer")
    assert(trainerEntries[1].trainer.rank == target and trainerEntries[1].target, "first trainer not of the next rank")
    for _, entry in ipairs(trainerEntries) do
        assert(entry.trainer.faction ~= "A", "alliance trainer listed for a horde character")
    end
    assert(bench.summary:GetText() == (L["%d trainers for your faction"]):format(#allTrainers), "trainers summary wrong")
    -- 点一位训练师：右栏是他的位置与可教内容，底部按钮在地图上标出他
    local trainerEntry = trainerEntries[1]
    local trainer = trainerEntry.trainer
    R.Select(trainerEntry.id)
    assert(bench.detailEntry.id == trainerEntry.id and not bench.strip:IsShown() and not bench.difficulty:IsShown(),
        "trainer detail does not replace the overview")
    assert(bench.name:GetText():find(main.Name(trainer.name), 1, true) and bench.big:GetText() == main.MapName(trainer.map),
        "trainer head missing the name or zone")
    assert(has(L["Location"]) and has(L["What they teach"]) and has((L["Can teach your next rank: %s"]):format(
        main.TrainerRankName("journeyman"))) and has((L["Needs skill %d and level %d"]):format(50, 10)),
        "trainer detail missing location or what they teach")
    assert(has((L["Recipes to learn here now (%d)"]):format(0):sub(1, 12)), "trainer detail missing its recipes")
    assert(bench.mapButton:IsShown() == (trainer.x ~= nil) and not bench.searchButton:IsShown()
        and not bench.openButton:IsShown(), "trainer actions wrong")
    if trainer.x then
        assert(bench.mapButton.label:GetText() == L["Mark the trainer on the map"], "map button not labelled for the trainer")
        local savedShow, marked = main.Waypoints.ShowOnMap, nil
        main.Waypoints.ShowOnMap = function(_, map) marked = map return true end
        bench.mapButton.scripts.OnClick(bench.mapButton)
        main.Waypoints.ShowOnMap = savedShow
        assert(marked == trainer.map, "map button does not mark the trainer")
    end
    GameTooltip.lines = nil
    R.ListEnter(bench.list, trainerEntry.id)
    assert(GameTooltip:IsShown(), "no tooltip on a trainer row")
    -- 搜索地图名：找出那个地图上的训练师，包括折起来的
    bench.search:SetText(main.MapName(trainer.map))
    bench.search.scripts.OnTextChanged(bench.search)
    R.Refresh()
    assert(#byPrefix("t:") >= 1 and byPrefix("t:")[1].trainer.map == trainer.map, "trainer search by zone fails")
    bench.search:SetText("zzzz-no-such-trainer")
    bench.search.scripts.OnTextChanged(bench.search)
    R.Refresh()
    assert(#byPrefix("t:") == 0 and find(function(entry) return entry.id == "noTrainers" end), "empty trainer search")
    bench.search:SetText("")
    bench.search.scripts.OnTextChanged(bench.search)
    R.Refresh()
    lens("route")
    R.Select("overview")
    assert(bench.strip:IsShown(), "overview not back after the trainer")

    -- 路线下拉框：三种取向与手册路线在一起，默认均衡；切换后记住
    local routeSettings = main.db.modules.Workbench.route
    assert(bench.mode.value == "balanced", "route mode dropdown not on balanced by default")
    bench.mode.onChange("speed")
    assert(routeSettings.priority == "speed" and routeSettings.mode == "live", "route priority not saved")
    bench.mode.onChange("balanced")

    -- 选中一步：右栏是这个配方，有成本构成与“在练级路线里”，鼠标提示是配方提示
    local first = byPrefix("s:")[1]
    R.Select(first.id)
    assert(bench.list.selectedID == first.id and bench.detailEntry == first, "step not selected")
    assert(not bench.strip:IsShown() and bench.difficulty:IsShown(), "recipe detail does not replace the overview")
    -- 难度色条：当前技能的标记落在它所在的那一段里；范围外的技能把色条扩到它，不贴在两端
    do
        local bar, recipe = bench.difficulty, first.recipe
        local points = recipe.skill
        bar.width = 400
        local function band(value)
            R.ShowDifficulty(recipe, { rank = value })
            local x = bar.marker.pointX
            for index, segment in ipairs(bar.segments) do
                if segment:IsShown() and x > segment.pointX and x < segment.pointX + segment.width then return index, x end
            end
            return nil, x
        end
        local mid = math.floor((points[2] + points[3]) / 2)
        if mid > points[2] then
            assert(band(mid) == 4, "skill between green and gray not marked in the green part")
        end
        local index, x = band(points[3] + 60)
        assert(index == 5 and x < 400 and bar.now:GetText():find(tostring(points[3] + 60), 1, true),
            "skill far past gray not marked inside the gray part")
        index, x = band(math.max(1, (recipe.learn or points[1]) - 40))
        assert(index == 1 and x > 0, "skill below the learn level not marked before the orange part")
        bar.width = nil
    end
    assert(has(L["On the leveling route"]) and has((L["Step %d · skill %d-%d · about %s crafts"]):format(1,
        first.step.from, first.step.to, R.Count(first.step.crafts))), "step detail missing its place on the route")
    assert(has(L["Making it"]) and has(L["Where to learn it"]), "recipe detail missing cost or source")
    for _, entry in ipairs(first.step.bought) do
        assert(has(R.ItemLink(entry[1])), "step detail does not list what it buys")
    end
    GameTooltip.spellID = nil
    R.ListEnter(bench.list, first.id)
    assert(GameTooltip.spellID == first.recipe.id, "hover does not show the recipe tooltip")
    -- 成本表不画比例条（逐项金额已在表里）
    for _, row in ipairs(shownRows()) do
        assert(not (row.bars[1] and row.bars[1]:IsShown()), "cost table still draws a share bar")
    end

    -- 总览：分段可收起
    R.Select("overview")
    local shopping = sectionRow((L["Shopping list (%d)"]):format(#plan.shopping))
    assert(shopping, "overview has no shopping list section")
    local before = #shownRows()
    shopping.scripts.OnClick(shopping)
    assert(bench.collapsed.shopping and #shownRows() < before, "folding the shopping list did not hide its rows")
    sectionRow((L["Shopping list (%d)"]):format(#plan.shopping)).scripts.OnClick(
        sectionRow((L["Shopping list (%d)"]):format(#plan.shopping)))
    assert(not bench.collapsed.shopping and #shownRows() == before, "unfolding the shopping list did not restore it")
    -- 购物清单的一行可展开看价位
    local shopRow
    for _, row in ipairs(shownRows()) do
        if row.key and row.key:sub(1, 5) == "shop:" then shopRow = row break end
    end
    assert(shopRow, "shopping list has no rows")
    -- 按在哪买分组：组标题是商人 / 本阵营拍卖行 / 中立拍卖行
    local markets = {}
    for _, entry in ipairs(plan.shopping) do markets[(R.ShoppingMarket(entry))] = true end
    for market in pairs(markets) do
        assert(market == "vendor" or market == "auction" or market == "neutral", "unknown shopping market " .. market)
    end
    before = #shownRows()
    shopRow.scripts.OnClick(shopRow)
    -- 点开后三处的价格各一行（商人、本阵营拍卖行、中立拍卖行），选中的那处高亮
    assert(#shownRows() >= before + 3 and has(L["Neutral auction house"]) and has(L["Vendor"]),
        "shopping row does not list the vendor, faction and neutral prices")
    local lit = 0
    for _, row in ipairs(shownRows()) do
        if row.item == shopRow.item and row.key == nil and row.stripe:IsShown() then lit = lit + 1 end
    end
    assert(lit == 1, "the chosen market is not highlighted once")
    shopRow.scripts.OnClick(shopRow)
    -- 三处取单价最低的：中立拍卖行更便宜时归到中立拍卖行
    do
        local entry = plan.shopping[1]
        local realNeutral = P.Neutral
        P.Neutral = function(item) if item == entry.item then return 0.01 end end
        local market, unit = R.ShoppingMarket(entry)
        assert(market == "neutral" and unit == 0.01, "cheaper neutral price not used")
        P.Neutral = realNeutral
    end
    -- 背包里已有的扣掉：够了的放进“背包里已有”，不够的只买差额并写“需要 N，背包 M”；背包一变就重画
    do
        local entry = plan.shopping[1]
        local savedCount = C_Item.GetItemCount
        local bags = 0
        C_Item.GetItemCount = function(id) return id == entry.item and bags or 0 end
        bags = math.ceil(entry.count)
        R.Refresh()
        assert(has(L["Already in your bags"]), "an item already in the bags is still on the shopping list")
        bags = math.max(1, math.ceil(entry.count) - 1)
        fireAll("BAG_UPDATE_DELAYED")
        runTimers(1)
        if math.ceil(entry.count) > 1 then
            assert(not has(L["Already in your bags"])
                and has((L["need %s, %d in bags"]):format(R.Count(entry.count), bags)), "bag change not reflected")
        end
        C_Item.GetItemCount = savedCount
        R.Refresh()
    end

    -- 锁定路线：存进角色存档，之后价格怎么变都照锁定的配方与次数；解锁后回到按价格算
    do
        assert(bench.lockButton:IsShown(), "no lock button on a calculated route")
        local function Sequence(route)
            local ids = {}
            for _, step in ipairs(route.steps) do
                if not step.gap and not step.stock then tinsert(ids, step.recipe.id .. ":" .. step.from .. "-" .. step.to) end
            end
            return table.concat(ids, ",")
        end
        local before = R.BuildRoute(tailoring, { rank = 1, max = 75 })
        bench.lockButton.scripts.OnClick(bench.lockButton)
        local lock = main.charDB.lockedRoutes[tailoring.slug]
        assert(lock and #lock.steps > 0 and lock.to == 75, "route not saved to the character")
        assert(has(L["Locked route: same recipes and crafts as when you locked it, at today's prices"])
            and bench.lockButton.label:GetText() == L["Unlock route"], "overview does not show the locked route")
        -- 第一步的材料涨到天价：锁定的路线不换配方
        local material
        for _, step in ipairs(before.steps) do
            if not material and not step.gap and step.recipe.reagents then material = step.recipe.reagents[1] end
        end
        local realAuction, realDepth, realVendor = P.Auction, P.Depth, P.Vendor
        P.Auction = function(item) if item == material then return 99999999, 0, "own" end return realAuction(item) end
        P.Depth = function(item) if item == material then return nil end return realDepth(item) end
        P.Vendor = function(item) if item == material then return nil end return realVendor(item) end
        local after = R.BuildRoute(tailoring, { rank = 1, max = 75 })
        assert(Sequence(after) == Sequence(before), "locked route changed with prices")
        P.Auction, P.Depth, P.Vendor = realAuction, realDepth, realVendor
        R.Select("overview")
        bench.lockButton.scripts.OnClick(bench.lockButton)
        assert(main.charDB.lockedRoutes[tailoring.slug] == nil and bench.lockButton.label:GetText() == L["Lock route"],
            "unlocking does not clear the saved route")
    end

    -- 件数上限：按记下的在售数量估；只有价格没有数量时按 10 件
    P.RecordAuction({ [990001] = { 500, 60 }, [990002] = { 500 } })
    assert(R.Market().cap(990001) == 6 and R.Market().cap(990002) == 10, "sale cap does not follow the listed quantity")

    -- 成批做的中间材料：列表上标“给后面几步用”；锁定后标记与次数都留着，不满一点的零头按备料存
    do
        local bolt, shirtRecipe = tailoring.recipes[1], tailoring.recipes[2]
        R.LockRoute(tailoring, { steps = {
            { recipe = bolt, from = 1, to = 20, crafts = 19, ahead = true },
            { recipe = bolt, from = 20, to = 20, crafts = 2, ahead = true },
            { recipe = shirtRecipe, from = 20, to = 30, crafts = 10 },
        } }, 1, 30)
        local saved = main.charDB.lockedRoutes[tailoring.slug].steps
        assert(#saved == 3 and saved[1].ahead and not saved[1].stock and saved[2].stock and saved[2].crafts == 2
            and saved[2].keepBelow == 30, "a batch made ahead is not locked whole")
        R.Invalidate()
        R.Refresh()
        local row = byPrefix("s:")[1]
        assert(row.step.ahead and row.tags:find(L["For the steps after"], 1, true), "batch step not marked in the list")
        R.Select(row.id)
        assert(has(L["Make the whole batch now while it gives skill: the steps after it use it"]), "batch step not explained")
        R.UnlockRoute(tailoring)
        R.Invalidate()
        R.Refresh()
        R.Select("overview")
    end

    -- 专精：没学时认不出专精（路线就不带专精配方），学了侏儒或地精工程学就认出来
    do
        local engineering = bySlug.engineering
        local savedSpell = IsPlayerSpell
        IsPlayerSpell = function() return false end
        assert(R.Specialization(engineering) == nil and R.Specialization(tailoring) == nil, "specialization out of nowhere")
        IsPlayerSpell = function(id) return id == 20219 end
        assert(R.Specialization(engineering) == "gnomish", "gnomish engineering not recognised")
        IsPlayerSpell = function(id) return id == 20222 end
        assert(R.Specialization(engineering) == "goblin", "goblin engineering not recognised")
        IsPlayerSpell = savedSpell
    end

    -- 手册路线：有攻略的专业可以换成固定顺序；总览里不再有“买图纸”
    assert(tailoring.route and #tailoring.route > 0, "no handbook route for tailoring")
    bench.mode.onChange("handbook")
    assert(routeSettings.mode == "handbook" and not bench.buyRecipes:IsShown(), "handbook mode not selected")
    local handbook = R.BuildRoute(tailoring, { rank = 1, max = 75 })
    assert(handbook.steps[1].recipe.id == tailoring.route[1].recipe and handbook.steps[1].from == 1
        and handbook.steps[#handbook.steps].to == 75 and handbook.materials > 0,
        "handbook route does not follow the guide's order")
    assert(handbook.net >= plan.net - 1e-6, "the cheapest route costs more than the handbook route")
    assert(bench.mode.value == "handbook" and #bench.mode.items == 4, "route dropdown wrong in handbook mode")
    assert(bench.sub:GetText():find(L["Handbook route"], 1, true), "overview does not name the handbook route")
    bench.mode.onChange("saving")
    assert(routeSettings.mode == "live" and routeSettings.priority == "saving" and bench.buyRecipes:IsShown(),
        "live mode not restored from the dropdown")
    bench.mode.onChange("balanced")
    bench.target.onChange(150)
    assert(routeSettings.target == 150, "target skill not saved")
    routeSettings.target = nil
    bench.recovery.scripts.OnClick(bench.recovery)
    assert(routeSettings.recovery == false, "resale option not saved")
    bench.recovery.scripts.OnClick(bench.recovery)

    -- 流通档：别的配方的材料算卖得动，武器护甲卖不动，绑定的不回收
    local savedInstant, savedInfo = C_Item.GetItemInfoInstant, C_Item.GetItemInfo
    C_Item.GetItemInfoInstant = function(id) return id, nil, nil, nil, nil, id == 5001 and 4 or 1 end
    assert(R.Tier(2996) == "high", "bolt of cloth (a reagent) is not high liquidity")
    assert(R.Tier(5001) == "low" and R.Tier(5002) == "high", "armor or bag tier wrong (bags sell well)")
    C_Item.GetItemInfo = function() return nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, 0, nil, nil, 1 end
    assert(R.Tier(5001) == "none", "bound item still counted for resale")
    C_Item.GetItemInfoInstant, C_Item.GetItemInfo = savedInstant, savedInfo

    -- 图纸视角：专业的全部配方分组列出；商人卖的带价格与位置，选中后能在地图上标出
    lens("sources")
    assert(main.db.modules.Workbench.panel.view == "sources" and not bench.routeOptions:IsShown(),
        "sources lens not selected")
    local total = 0
    for _, recipe in ipairs(tailoring.recipes) do
        if recipe.skill and not recipe.nip then total = total + 1 end
    end
    assert(#byPrefix("r:") == total, ("sources lens shows %d of %d recipes"):format(#byPrefix("r:"), total))
    assert(entries()[1].divider, "sources lens does not start with a group title")
    local sold -- 测试角色是部落：取本阵营有商人位置的图纸
    for _, recipe in ipairs(tailoring.recipes) do
        if recipe.spot and recipe.spot.H and recipe.buy and recipe.buy.H then sold = recipe break end
    end
    assert(sold, "no tailoring pattern with a vendor position in the data")
    local _, price, spot = R.Source(sold, "H")
    assert(price:find(tostring(sold.buy.H), 1, true) and spot == sold.spot.H, "vendor price or position missing")
    assert(select(2, R.Source({ id = 1, skill = { 1, 2, 3 } }, "H")) == "", "trainer recipe should have no price")
    R.Select("r:" .. sold.id)
    local vendorLine
    for _, row in ipairs(shownRows()) do
        if row.spot then vendorLine = row end
    end
    assert(vendorLine and vendorLine.spot[1] == sold.spot.H[1], "pattern detail has no vendor line to click")
    assert(bench.mapButton:IsShown() and bench.mapButton.spot[1] == sold.spot.H[1], "no map button for the vendor")
    local savedShow, marked = main.Waypoints.ShowOnMap, nil
    main.Waypoints.ShowOnMap = function(_, map) marked = map return true end
    bench.mapButton.scripts.OnClick(bench.mapButton)
    assert(marked == sold.spot.H[1], "map button does not mark the vendor")
    marked = nil
    vendorLine.scripts.OnClick(vendorLine)
    assert(marked == sold.spot.H[1], "vendor line does not mark the vendor")
    main.Waypoints.ShowOnMap = savedShow
    -- 选中的配方在三个视角间保留：图纸里选的，在赚钱视角里照样显示（不在列表里也能看）
    -- 商人青睐：来源写“商人青睐”，价格写数量与所需声望
    local favorSource, favorPrice = R.Source({ id = 1, skill = { 1, 2, 3 }, learnedFrom = 5,
        favor = { cost = 45, standing = "honored" } }, "A")
    assert(favorSource:find(L["Merchant's Favor"], 1, true) and favorPrice:find("45", 1, true)
        and favorPrice:find(L["Merchant's Favor"], 1, true), "favor recipe source or price missing")
    -- 搜索框：按名字筛选（搜不到时一个配方也没有），清空后恢复；三个视角共用
    bench.search:SetText("zzzz-no-such-recipe")
    bench.search.scripts.OnTextChanged(bench.search)
    R.Refresh()
    assert(#byPrefix("r:") == 0 and find(function(entry) return entry.id == "none" end), "search still lists recipes")
    bench.search:SetText("")
    bench.search.scripts.OnTextChanged(bench.search)
    R.Refresh()
    assert(#byPrefix("r:") == total, "clearing the search did not bring the recipes back")

    -- 赚钱视角：材料与成品都有价格的配方按利润排
    local shirt
    for _, recipe in ipairs(tailoring.recipes) do
        if recipe.makes and recipe.skill and not recipe.nip and not shirt then shirt = recipe end
    end
    P.RecordAuction({ [shirt.makes] = 100000 })
    local entry = R.Profit(shirt)
    assert(entry and entry.value == 95000 * (shirt.count or 1) and entry.profit == entry.value - entry.cost,
        "profit is not sale value after the cut minus material cost")
    assert(math.abs(entry.margin - entry.profit / entry.cost) < 1e-9, "margin is not profit over cost")
    -- 物品提示：能做出的物品追加成本与利润，不能做的不加
    local function itemTipLines(itemID)
        local lines = {}
        local tip = { AddLine = function(_, text) tinsert(lines, text) end,
            AddDoubleLine = function(_, left) tinsert(lines, left) end }
        for _, callback in ipairs(tooltipItemCallbacks) do callback(tip, { id = itemID }) end
        return lines
    end
    local tipText = table.concat(itemTipLines(shirt.makes), "|")
    assert(tipText:find(L["Cost"], 1, true) and tipText:find(L["Profit"], 1, true), "item tooltip has no cost and profit")
    assert(#itemTipLines(6948) == 0, "item tooltip adds prices to an item no recipe makes")
    local tier, reason = R.Tier(2996)
    assert(tier == "high" and reason == "reagent", "liquidity reason missing")
    lens("profit")
    assert(bench.profitOptions:IsShown() and not bench.routeOptions:IsShown(), "profit options not shown")
    assert(#byPrefix("r:") == 0, "profit lens lists recipes you have not learned")
    bench.unlearned.scripts.OnClick(bench.unlearned)
    assert(main.db.modules.Workbench.profit.unlearned and byPrefix("r:")[1].recipe == shirt,
        "most profitable recipe is not first")
    -- 排序下拉框：换成利润率从大到小；名字从小到大
    local profitSettings = main.db.modules.Workbench.profit
    bench.sort.onChange("margin")
    assert(profitSettings.sort == "margin" and profitSettings.descending == true, "sort by margin not saved")
    bench.sort.onChange("name")
    assert(profitSettings.sort == "name" and profitSettings.descending == false, "sort by name not ascending")
    bench.sort.onChange("profit")
    -- 选中后右栏：右上角三栏是成本、卖价、利润（带利润率）；制作一段每种材料的来源并列成可勾选的行，
    -- 每种材料勾一行，末尾是材料合计；卖出一段是去向表
    R.Select("r:" .. shirt.id)
    local headStats = bench.stats
    assert(headStats[1].label:GetText() == L["Cost"] and headStats[2].label:GetText() == L["Sale price"]
        and headStats[3].label:GetText():find(L["Profit"], 1, true) and headStats[3].value:GetText():find("+", 1, true)
        and headStats[1].value:IsShown() and headStats[2].value:IsShown(),
        "header does not show cost, sale price and profit")
    local checked = 0
    for _, row in ipairs(shownRows()) do
        if row.check and row.item ~= shirt.makes then checked = checked + 1 end
    end
    assert(checked == #shirt.reagents / 2, ("cost table has %d chosen sources, recipe has %d materials"):format(
        checked, #shirt.reagents / 2))
    assert(has(L["Material cost"]) and has(L["Making it"]) and has(L["Selling it"]),
        "cost breakdown missing its totals")

    -- Shift 点击搜拍卖行：拍卖行没开时不搜（交给聊天链接）；没装 Auctionator 用游戏搜索栏；
    -- 装了 Auctionator 时物品填进购物页搜索栏、配方一次搜成品与材料
    do
        local savedAH, savedAuctionator, savedShopping = AuctionHouseFrame, Auctionator, AuctionatorShoppingFrame
        local savedItem, savedFocus = C_Item.GetItemInfo, GetCurrentKeyBoardFocus
        C_Item.GetItemInfo = function(id) return "Item " .. id, "item:" .. id end
        GetCurrentKeyBoardFocus = function() return nil end
        assert(not R.ShiftSearch({ item = 2589 }), "searched with the auction house closed")
        R.Refresh()
        assert(not bench.searchButton:IsShown() and bench.hint:GetText():find(
            L["Open the auction house to search for the materials"], 1, true), "search button shown with the auction house closed")
        local native = {}
        local bar = { visible = true, IsVisible = function(self) return self.visible end,
            SetSearchText = function(_, text) native.text = text end,
            StartSearch = function() native.started = (native.started or 0) + 1 end }
        AuctionHouseFrame = { IsShown = function() return true end, SearchBar = bar,
            BuyTab = { Click = function() native.tab = true; bar.visible = true end } }
        Auctionator = nil
        assert(R.ShiftSearch({ item = 2589 }) and native.text == "Item 2589" and native.started == 1,
            "item not searched in the native auction house")
        bar.visible = false
        assert(R.ShiftSearch({ recipe = shirt }) and native.tab and native.text == "Item " .. shirt.makes,
            "recipe product not searched after switching to the buy tab")
        -- 右栏的“拍卖行搜索”按钮：拍卖行开着时出现，搜选中的配方
        R.Refresh()
        assert(bench.searchButton:IsShown(), "search button missing with the auction house open")
        native.text = nil
        bench.searchButton.scripts.OnClick(bench.searchButton)
        assert(native.text == "Item " .. shirt.makes, "search button does not search the selected recipe")
        -- 在聊天框打字时插入链接，不搜索
        GetCurrentKeyBoardFocus = function() return {} end
        assert(not R.ShiftSearch({ item = 2589 }), "searched while typing in chat")
        GetCurrentKeyBoardFocus = function() return nil end
        -- Auctionator：购物页开着时填进它的搜索栏
        local calls = {}
        Auctionator = { API = { v1 = {
            MultiSearchExact = function(caller, terms) tinsert(calls, { "exact", caller, terms }) end,
            MultiSearchAdvanced = function(caller, terms) tinsert(calls, { "advanced", caller, terms }) end,
        } } }
        local shopping = { visible = true, IsVisible = function(self) return self.visible end,
            DoSearch = function(_, terms) calls.did = terms[1] end,
            SearchOptions = { SetSearchTerm = function(_, term) calls.box = term end } }
        AuctionatorShoppingFrame = shopping
        assert(R.ShiftSearch({ item = 2589 }) and calls.box == "\"Item 2589\"" and calls.did == "\"Item 2589\"",
            "item not put into Auctionator's shopping search box")
        shopping.visible, bar.visible = false, false
        R.ShiftSearch({ item = 2589 })
        assert(calls[1] and calls[1][1] == "exact" and calls[1][3][1] == "Item 2589", "Auctionator exact search not used")
        R.ShiftSearch({ recipe = shirt })
        local advanced = calls[2]
        assert(advanced and advanced[1] == "advanced" and advanced[2] == L["Profession workbench"],
            "recipe not searched through Auctionator")
        assert(advanced[3][1].searchString == "Item " .. shirt.makes and advanced[3][1].isExact,
            "recipe product is not the first search term")
        assert(#advanced[3] == 1 + #shirt.reagents / 2 and advanced[3][2].quantity == shirt.reagents[2],
            "recipe materials missing from the Auctionator search")
        Auctionator.API.v1.MultiSearchAdvanced = function() error("Auction house is not open") end
        native.text = nil
        R.ShiftSearch({ recipe = shirt })
        assert(native.text == "Item " .. shirt.makes, "no native fallback when Auctionator fails")
        main.db.modules.Workbench.auctionSearch = false
        assert(not R.ShiftSearch({ item = 2589 }), "searched with the option off")
        main.db.modules.Workbench.auctionSearch = true
        AuctionHouseFrame, Auctionator, AuctionatorShoppingFrame = savedAH, savedAuctionator, savedShopping
        C_Item.GetItemInfo, GetCurrentKeyBoardFocus = savedItem, savedFocus
    end
    -- 往下看一层：丝绸卷（4305）可以买，也可以用丝绸（4306）x4 自己做，取便宜的
    local boltOf
    for _, recipe in ipairs(tailoring.recipes) do
        if recipe.makes and recipe.makes ~= 4305 and not recipe.nip and not boltOf then
            for index = 1, #(recipe.reagents or {}), 2 do
                if recipe.reagents[index] == 4305 then boltOf = recipe end
            end
        end
    end
    assert(boltOf, "no tailoring recipe uses Bolt of Silk Cloth")
    local realBuyCost = P.BuyCost
    local boltPrices = { [4305] = 50000, [4306] = 1000 }
    P.BuyCost = function(item)
        if boltPrices[item] then return boltPrices[item], "auction" end
        return realBuyCost(item)
    end
    local realAuction = P.Auction
    P.Auction = function(item)
        if boltPrices[item] then return boltPrices[item], 0, "own" end
        return realAuction(item)
    end
    local realVendor = P.Vendor
    P.Vendor = function(item)
        if boltPrices[item] then return nil end
        return realVendor(item)
    end
    P.RecordAuction({ [boltOf.makes] = 900000 })
    local unit, source, via, buy = R.ReagentCost(tailoring, 4305, true)
    assert(unit == 4000 and source == "craft" and via and via.makes == 4305 and buy == 50000,
        "Bolt of Silk Cloth not costed as four Silk Cloth made yourself")
    local deep = R.Profit(boltOf)
    local expected = 0
    for index = 1, #boltOf.reagents, 2 do
        expected = expected + R.ReagentCost(tailoring, boltOf.reagents[index], true) * boltOf.reagents[index + 1]
    end
    assert(deep and deep.crafted >= 1 and math.abs(deep.cost - expected) < 1e-6, "profit does not use the cheaper made-yourself cost")
    assert(select(2, R.ReagentCost(tailoring, 4305, false)) ~= "craft", "an unlearned recipe was used to make a material")
    boltPrices[4305] = 3000
    assert(select(2, R.ReagentCost(tailoring, 4305, true)) == "auction", "buying is cheaper but the material is still made")
    boltPrices[4305] = 50000
    R.Refresh()
    assert(find(function(candidate) return candidate.recipe == boltOf end), "recipe using Bolt of Silk Cloth not listed")
    R.Select("r:" .. boltOf.id)
    -- 丝绸卷的来源并列：直接买丝绸卷一行、买丝绸自己做一行，默认勾便宜的（自己做）；没有“多花”之类的比较文字
    local function sourceRow(item)
        for _, row in ipairs(shownRows()) do
            if row.check ~= nil and row.item == item then return row end
        end
    end
    local buyRow, craftRow = sourceRow(4305), sourceRow(4306)
    assert(buyRow and craftRow and craftRow.check and not buyRow.check, "bolt sources not listed side by side")
    assert(not bodyText():find("多花", 1, true) and not bodyText():find(" more", 1, true), "cost table still compares prices")
    -- 点直接买那行：改用拍卖行价，成本跟着变，记住选择；再点一次回到最省的
    local before = R.Profit(boltOf).cost
    buyRow.onClick()
    assert(R.PickedSource(4305) == "auction" and select(2, R.ReagentCost(tailoring, 4305, true)) == "auction",
        "picking the auction house does not change the material source")
    assert(R.Profit(boltOf).cost > before and sourceRow(4305).check and not sourceRow(4306).check,
        "picked source not reflected in the cost")
    sourceRow(4305).onClick()
    assert(R.PickedSource(4305) == nil and math.abs(R.Profit(boltOf).cost - before) < 1e-6, "second click does not clear the pick")
    -- 选中的行背景高亮；合计行字大一号
    assert(sourceRow(4306).stripe:IsShown() and not sourceRow(4305).stripe:IsShown(), "chosen source not highlighted")
    -- 有中立拍卖行记录时再列中立的两行；全部来源按单价从低到高
    local realNeutral = P.Neutral
    local product = boltOf.makes
    P.Neutral = function(item)
        if item == 4305 then return 45000 elseif item == 4306 then return 900 elseif item == product then return 2000000 end
    end
    local kinds = {}
    for _, way in ipairs(R.Ways(tailoring, 4305)) do kinds[#kinds + 1] = way.kind .. (way.market and (":" .. way.market) or "") end
    assert(table.concat(kinds, ",") == "craft:neutral,craft:faction,neutral,auction",
        "bolt sources not sorted from low to high: " .. table.concat(kinds, ","))
    R.PickSource(4305, "craft:" .. R.MakersOf(tailoring, 4305)[1].id .. ":neutral")
    assert(math.abs(R.ReagentCost(tailoring, 4305, true) - 3600) < 1e-6, "neutral craft source not costed from neutral prices")
    R.PickSource(4305, "craft:" .. R.MakersOf(tailoring, 4305)[1].id .. ":neutral")
    -- 卖出与成本一样可点选：默认本阵营拍卖行与商人取高，中立的按单价排进来，选了以后卖价与利润按它算
    local chosen, outlets = R.SaleOutlet(product)
    assert(chosen and chosen.key ~= "neutral" and outlets[#outlets].key == "neutral", "sale outlets not sorted or default wrong")
    R.Refresh()
    assert(has(L["Neutral auction house"]) and has(L["Sale price"]) and has(L["Profit"]) and has(L["Margin"]),
        "sale table missing the neutral row or its totals")
    local rules = 0
    for _, row in ipairs(shownRows()) do
        if row.rule and row.rule:IsShown() then rules = rules + 1 end
    end
    assert(rules >= 3, "cost and sale tables have no divider lines")
    local saleRow
    for _, row in ipairs(shownRows()) do
        if row.check ~= nil and row.item == product and (row.cells.a:GetText() or ""):find(L["Neutral auction house"], 1, true) then
            saleRow = row
        end
    end
    assert(saleRow and not saleRow.check, "neutral sale row not listed as an option")
    saleRow.onClick()
    assert(R.PickedSale(product) == "neutral"
        and math.abs(R.Profit(boltOf).value - 2000000 * 0.85 * (boltOf.count or 1)) < 1e-6, "picked sale outlet not used for profit")
    R.PickSale(product, "neutral")
    assert(R.PickedSale(product) == nil, "second pick does not clear the sale outlet")
    P.Neutral = realNeutral
    P.BuyCost, P.Auction, P.Vendor = realBuyCost, realAuction, realVendor
    bench.unlearned.scripts.OnClick(bench.unlearned)

    -- 在专业窗口里选中配方：右栏跟着切过去；“在专业窗口打开”按钮调用游戏接口
    do
        local form = { Init = function() end }
        ProfessionsFrame.CraftingPage = { SchematicForm = form }
        R.AttachForm()
        lens("route")
        local target = byPrefix("s:")[1].recipe
        form:Init({ recipeID = target.id })
        assert(bench.detailEntry.recipe == target and bench.list.selectedID:sub(1, 2) == "s:",
            "selecting a recipe in the profession window does not select its route step")
        lens("sources")
        form:Init({ recipeID = shirt.id })
        assert(bench.detailEntry.recipe == shirt and bench.list.selectedID == "r:" .. shirt.id,
            "selecting a recipe in the profession window does not follow in the sources lens")
        local savedSpell, opened = IsPlayerSpell, nil
        IsPlayerSpell = function(id) return id == shirt.id end
        C_TradeSkillUI.OpenRecipe = function(id) opened = id end
        R.Refresh()
        assert(bench.openButton:IsShown(), "open button missing for a learned recipe")
        bench.openButton.scripts.OnClick(bench.openButton)
        assert(opened == shirt.id, "open button does not open the recipe in the profession window")
        IsPlayerSpell, C_TradeSkillUI.OpenRecipe = savedSpell, nil
        ProfessionsFrame.CraftingPage = nil
    end

    -- 附魔：总览里有代工附魔的勾选表（默认收起），逐个勾选；勾选的附魔按客人出材料算
    line = 333
    lens("route")
    R.Select("overview")
    assert(bench.picker.value == enchanting.slug, "enchanting not recognized")
    assert(#R.ChosenCommissions(enchanting) == 0, "enchants ticked before the player chose any")
    local paid = R.BuildRoute(enchanting, { rank = 1, max = 75 })
    local picker = sectionRow((L["Customer enchants: %d of %d ticked"]):match("^[^:：]+"))
    assert(picker and picker.cells.a:GetText():find("+ ", 1, true), "commission picker missing or not collapsed")
    picker.scripts.OnClick(picker)
    local function pickRows()
        local list = {}
        for _, row in ipairs(shownRows()) do
            if row.check ~= nil then tinsert(list, row) end
        end
        return list
    end
    local choices = pickRows()
    assert(#choices > 0 and not choices[1].check and not choices[1].recipe.makes, "enchant list is empty or pre-ticked")
    local picked = choices[1].recipe
    choices[1].scripts.OnClick(choices[1])
    assert(main.db.modules.Workbench.route.commissionPicks[picked.id] and pickRows()[1].check
        and pickRows()[1].box.mark:IsShown(), "clicking an enchant does not tick it")
    local chosen = R.ChosenCommissions(enchanting)
    assert(#chosen == 1 and chosen[1] == picked.id, "ticked enchant not passed to the route")
    pickRows()[1].scripts.OnClick(pickRows()[1])
    assert(#R.ChosenCommissions(enchanting) == 0, "clicking a ticked enchant does not clear it")
    local actions = {}
    for _, row in ipairs(shownRows()) do
        local text = row.cells.a:GetText() or ""
        if row.onClick and row.check == nil and not text:find("- ", 1, true)
            and not text:find(L["Next rank: find a %s trainer (Trainers tab)"]:sub(1, 6), 1, true) then
            tinsert(actions, row)
        end
    end
    assert(#actions >= 2, "enchant list has no tick-all and clear-all rows")
    actions[1].scripts.OnClick(actions[1])
    assert(#R.ChosenCommissions(enchanting) == #choices, "tick all did not tick every listed enchant")
    local free = R.BuildRoute(enchanting, { rank = 1, max = 75 })
    assert(free.materials < paid.materials, "taking commissions does not lower the material cost")
    local commissioned = false
    for _, step in ipairs(free.steps) do
        commissioned = commissioned or step.commission
    end
    assert(commissioned, "no commission step in the enchanting route")
    assert(find(function(candidate) return candidate.step and candidate.step.commission end),
        "commission steps not marked in the list")
    main.db.modules.Workbench.route.commissionPicks = {}
    bench.collapsed.picker = nil
    R.Invalidate()

    -- 每个专业三个视角都能画出来，选中每个视角的第一项；战斗中不计算路线
    for _, profession in ipairs(main.Data.recipes) do
        line = profession.skillLines[1]
        for _, view in ipairs({ "route", "sources", "profit", "trainers" }) do
            main.db.modules.Workbench.panel.view = view
            R.Invalidate()
            R.Refresh()
            assert(bench.picker.value == profession.slug, "profession not recognized: " .. profession.slug)
        end
    end
    main.db.modules.Workbench.panel.view = "route"
    inCombat = true
    R.Invalidate()
    R.Refresh()
    assert(bench.summary:GetText():find(L["The route is worked out after you leave combat"], 1, true) and R.deferred,
        "route computed in combat")
    inCombat = false
    R.deferred = false

    -- 旧版窗口按名字认专业
    C_TradeSkillUI = nil
    GetTradeSkillLine = function() return "Alchemy", 60, 75 end
    assert(R.CurrentProfession(window) == bySlug.alchemy, "profession not recognized by name")
    GetTradeSkillLine = nil
    -- 收起留小按钮；可拖动并记住相对专业窗口的偏移；窗口关了一起隐藏
    bench.close.scripts.OnClick(bench.close)
    assert(not bench.shown and R.tab.shown, "collapse should leave the small button")
    window.GetRight = function() return 800 end
    window.GetTop = function() return 600 end
    R.tab.GetLeft = function() return 820 end
    R.tab.GetTop = function() return 500 end
    R.tab.scripts.OnDragStart(R.tab)
    R.tab.scripts.OnDragStop(R.tab)
    local panelSettings = main.db.modules.Workbench.panel
    assert(panelSettings.dockX == 20 and panelSettings.dockY == -100, "button position should become the workbench offset")
    local tx, ty = bench:DockOffset()
    assert(tx == 20 and ty == -100, "workbench should open where the button was")
    R.tab.scripts.OnClick(R.tab, "LeftButton")
    assert(not bench.shown, "releasing a drag should not open the workbench")
    R.tab.draggedAt = nil
    R.tab.scripts.OnClick(R.tab, "RightButton")
    assert(panelSettings.dockX == nil and not bench.shown, "right-click should put the button back")
    R.tab.scripts.OnClick(R.tab, "LeftButton")
    assert(bench.shown, "button should expand the workbench")
    window.GetRight = function() return 800 end
    window.GetTop = function() return 600 end
    bench.GetLeft = function() return 850 end
    bench.GetTop = function() return 600 end
    bench.scripts.OnDragStart(bench)
    bench.scripts.OnDragStop(bench)
    assert(main.db.modules.Workbench.panel.dockX == 50 and main.db.modules.Workbench.panel.dockY == 0,
        "workbench offset not remembered")
    main.db.modules.Workbench.panel.dockX = nil
    window.shown = false
    window.scripts.OnHide(window)
    assert(not bench.shown and not R.tab.shown, "workbench should hide with the profession window")

    -- 收起后关掉专业窗口，再打开：工作台展开，不沿用收起状态
    C_TradeSkillUI = { GetBaseProfessionInfo = function() return { professionID = line, professionName = "?" } end }
    line = tailoring.skillLines[1]
    window.shown = true
    window.scripts.OnShow(window)
    bench.close.scripts.OnClick(bench.close)
    assert(not bench.shown and R.tab.shown, "close does not collapse while docked")
    window.shown = false
    window.scripts.OnHide(window)
    window.shown = true
    window.scripts.OnShow(window)
    assert(bench.shown and not R.tab.shown and not main.db.modules.Workbench.panel.collapsed,
        "workbench not expanded when the profession window opens again")

    -- 下拉框可以换成任意专业（含没学的与采集类）；采集类只有训练师
    assert(#bench.picker.items == #main.Data.professions, "picker does not list every profession")
    assert(bench.picker.items[1].id == tailoring.slug, "learned profession not first in the picker")
    -- 图标条：点图标换专业；选中的金边，没学的变灰；鼠标提示写专业名
    local herbButton
    for _, button in ipairs(bench.picker.buttons) do
        if button.item and button.item.id == "herbalism" then herbButton = button end
    end
    assert(herbButton and herbButton.border == "line" and herbButton.icon.desaturated, "unlearned profession icon not grayed")
    herbButton.scripts.OnEnter(herbButton)
    assert(GameTooltip:IsShown(), "no tooltip on a profession icon")
    herbButton.scripts.OnClick(herbButton)
    assert(herbButton.border == "gold" and not herbButton.icon.desaturated and (bench.professionName:GetText() or "") ~= "",
        "clicked icon not marked as selected")
    assert(bench.picker.value == "herbalism" and not bench.views:IsShown(), "gathering profession shows the lenses")
    assert(find(function(entry) return entry.id == "gathering" end) and #byPrefix("t:") > 0,
        "gathering profession lists no trainers")
    assert(bench.detailEntry and bench.detailEntry.trainer, "gathering profession does not show a trainer")
    assert(bench.skillText:GetText():find(L["not learned"], 1, true), "unlearned profession not marked")
    -- 每个专业都能选，训练师都能看
    for _, profession in ipairs(main.Data.professions) do
        bench.picker.onChange(profession.slug)
        assert(bench.picker.value == profession.slug, "cannot switch to " .. profession.slug)
        for _, entry in ipairs(byPrefix("t:")) do
            R.ListEnter(bench.list, entry.id)
        end
        local trainerRow = byPrefix("t:")[1]
        if trainerRow then
            R.Select(trainerRow.id)
            assert(bench.detailEntry.trainer and has(L["What they teach"]), "trainer detail missing for " .. profession.slug)
        end
    end
    -- 专业窗口换了专业：放弃玩家的选择，跟着窗口走
    bench.picker.onChange("alchemy")
    line = enchanting.skillLines[1]
    R.Refresh()
    assert(bench.picker.value == enchanting.slug, "workbench does not follow the profession window")
    line = tailoring.skillLines[1]
    window.shown = false
    window.scripts.OnHide(window)
    assert(not bench.shown, "workbench should hide with the profession window")

    -- 主窗口导航“专业”：收起主窗口，单独打开工作台（屏幕中间，不贴专业窗口），看上次看的专业
    main.MainFrame:Open("home")
    main.MainFrame:Open("professions")
    assert(bench.shown and bench.standalone and not R.tab.shown, "professions entry does not open the workbench")
    assert(not WowHandbookMainFrame.shown, "main window should step aside for the workbench")
    assert(bench.picker.value == enchanting.slug, "standalone workbench does not show the last profession")
    bench.picker.onChange("mining")
    assert(bench.picker.value == "mining" and bench.views:IsShown(), "standalone picker does not switch")
    bench.close.scripts.OnClick(bench.close)
    assert(not bench.shown and not R.tab.shown, "close does not close the standalone workbench")
    main.MainFrame:SelectTab("professions")
    assert(bench.shown and _G.WowHandbookWorkbenchEscape.shown, "standalone workbench not registered for Esc")
    _G.WowHandbookWorkbenchEscape:Hide()
    assert(not bench.shown, "Esc does not close the standalone workbench")
    -- 单独开着时打开专业窗口：贴过去，跟着窗口的专业；关窗口时一起关
    main.MainFrame:Open("professions")
    window.shown = true
    window.scripts.OnShow(window)
    assert(bench.shown and not bench.standalone and bench.picker.value == tailoring.slug,
        "opening the profession window does not dock the workbench")
    window.shown = false
    window.scripts.OnHide(window)
    assert(not bench.shown and not R.tab.shown, "docked workbench should hide with the profession window")
    C_TradeSkillUI = nil

    -- 已学配方：打开专业窗口时读到的（旧版按名字、新版按配方 ID）
    local first, second = bySlug.alchemy.recipes[1], bySlug.alchemy.recipes[2]
    spellNames[first.id] = "Elixir of Minor Force"
    GetNumTradeSkills = function() return 2 end
    GetTradeSkillInfo = function(index)
        if index == 1 then return "Elixirs", "header" end
        return "Elixir of Minor Force", "trivial"
    end
    C_TradeSkillUI = {
        GetAllRecipeIDs = function() return { first.id, second.id } end,
        GetRecipeInfo = function(id) return { learned = id == second.id } end,
    }
    R.RecordKnownRecipes()
    C_TradeSkillUI, GetNumTradeSkills, GetTradeSkillInfo = nil, nil, nil
    assert(R.KnownRecipe(first) and R.KnownRecipe(second), "recipes seen in the profession window are not known")
    assert(R.Difficulty(first, { rank = 120, max = 150 }) == "skillGray", "low recipe is not gray")
    local savedIcon, savedTexture = C_Item.GetItemIconByID, C_Spell.GetSpellTexture
    C_Item.GetItemIconByID = function(id) return id == first.makes and 999001 or 134400 end
    C_Spell.GetSpellTexture = function() return 999002 end
    assert(R.RecipeIcon(first):find("999001", 1, true), "recipe with a product does not use the item icon")
    assert(R.RecipeIcon({ id = 1 }):find("999002", 1, true), "enchant does not use the spell icon")
    C_Item.GetItemIconByID, C_Spell.GetSpellTexture = savedIcon, savedTexture

    -- 清掉测试写进去的价格
    for _, profession in ipairs({ tailoring, enchanting }) do
        for _, recipe in ipairs(profession.recipes) do
            for index = 1, #(recipe.reagents or {}), 2 do
                main.db.vendorPrices[recipe.reagents[index]] = nil
            end
        end
    end
    for _, prices in pairs(market) do
        if type(prices) == "table" then prices[tostring(shirt.makes)] = nil end
    end
    GetProfessions, GetProfessionInfo = nil, nil
end)
check("quest item glow: the switch shows the client's real state and asks to reload after a change", function()
    local W = main.modules.AutoQuest
    local saved, savedReload = C_CVar, ReloadUI
    local cvars, reloaded = { outlineModeShowLootEffectWhenDisabled = "0" }, false
    C_CVar = { GetCVar = function(name) return cvars[name] end, SetCVar = function(name, value) cvars[name] = value end }
    ReloadUI = function() reloaded = true end
    local option
    for _, section in ipairs(main.SettingsSections or {}) do
        for _, candidate in ipairs(section.options) do
            if candidate.key == "questItemGlow" then option = candidate end
        end
    end
    assert(option and option.get and option.set, "quest item glow switch missing from the quest settings")
    assert(main.db.modules.AutoQuest.questItemGlow == nil, "the glow switch must not be stored in the settings")
    assert(main.SettingValue(main.db.modules.AutoQuest, option) == false, "switch should show the client's value (off)")
    cvars.outlineModeShowLootEffectWhenDisabled = "1"
    assert(main.SettingValue(main.db.modules.AutoQuest, option) == true, "switch should show the client's value (on)")
    -- 关掉：改客户端变量并弹出确认框，确认就重新载入
    main.SetSetting(W, option, false)
    assert(cvars.outlineModeShowLootEffectWhenDisabled == "0", "turning the switch off should set 0")
    local dialog = WowHandbookConfirmDialog
    assert(dialog and dialog.shown and dialog.text:GetText() == main.L["Quest item glow is off. Reload the interface now to apply it?"],
        "a reload prompt should appear")
    dialog.accept.scripts.OnClick(dialog.accept)
    assert(reloaded and not dialog.shown, "confirming should reload the interface")
    -- 值没变不弹框；战斗中等脱战
    reloaded = false
    main.SetSetting(W, option, false)
    assert(not dialog.shown, "no prompt when nothing changed")
    inCombat = true
    main.SetSetting(W, option, true)
    assert(cvars.outlineModeShowLootEffectWhenDisabled == "0" and not dialog.shown, "console variable changed in combat")
    inCombat = false
    fireAll("PLAYER_REGEN_ENABLED")
    assert(cvars.outlineModeShowLootEffectWhenDisabled == "1" and dialog.shown, "change after combat, then prompt")
    dialog.cancel.scripts.OnClick(dialog.cancel)
    assert(not dialog.shown and not reloaded, "later should just close the prompt")
    C_CVar, ReloadUI = saved, savedReload
end)
check("auto quest: accepts and turns in on its own, rewards by the chosen rule, Shift skips, never retries", function()
    local W = main.modules.AutoQuest
    local settings = main.db.modules.AutoQuest
    -- 原生对话窗口一直不显示（DialogueUI 等插件替换了对话界面）也要照常工作
    local savedGossipFrame, savedQuestFrame = GossipFrame, QuestFrame
    GossipFrame = { IsShown = function() return false end }
    QuestFrame = { IsShown = function() return false end }
    assert(settings.autoAccept == true and settings.autoTurnIn == true and settings.rewardMode == "manual",
        "defaults should be auto-accept, auto turn-in, manual reward")
    local log = {}
    local shift = false
    IsShiftKeyDown = function() return shift end
    local active, available = {}, {}
    local windowQuest = 0
    GetQuestID = function() return windowQuest end
    C_GossipInfo = C_GossipInfo or {}
    local savedGossip = { C_GossipInfo.GetActiveQuests, C_GossipInfo.GetAvailableQuests,
        C_GossipInfo.SelectActiveQuest, C_GossipInfo.SelectAvailableQuest }
    C_GossipInfo.GetActiveQuests = function() return active end
    C_GossipInfo.GetAvailableQuests = function() return available end
    C_GossipInfo.SelectActiveQuest = function(id) tinsert(log, "turnin:" .. id) end
    C_GossipInfo.SelectAvailableQuest = function(id) tinsert(log, "pick:" .. id) end
    -- 对话菜单：先交已完成的，再接可接的；灰色任务不接；推迟到下一帧
    active = { { questID = 11, isComplete = false }, { questID = 12, isComplete = true, isTrivial = true } }
    available = { { questID = 21, isTrivial = true }, { questID = 22, isTrivial = false } }
    fireAll("GOSSIP_SHOW")
    assert(#log == 0, "acted in the same frame; other addons need to read the window first")
    runTimers()
    assert(log[#log] == "turnin:12", "completed quest was not turned in first")
    active = {}
    fireAll("GOSSIP_SHOW"); runTimers()
    assert(log[#log] == "pick:22", "the non-gray quest was not picked")
    -- 失败不重试：接不下（对话菜单又弹出同一个任务）时不再点它
    local count = #log
    fireAll("GOSSIP_SHOW"); runTimers()
    assert(#log == count, "retried a quest that was already tried")
    -- 对话结束（两个窗口都关了）后再点这个 NPC：重新自动处理一次；窗口还开着时的关闭事件不算结束
    fireAll("QUEST_FINISHED"); runTimers(2)
    fireAll("GOSSIP_SHOW"); runTimers()
    assert(#log == count, "retried while the conversation was still open")
    fireAll("GOSSIP_CLOSED"); runTimers(2)
    fireAll("GOSSIP_SHOW"); runTimers()
    assert(#log == count + 1 and log[#log] == "pick:22", "did not try again after the conversation ended")
    count = #log
    fireAll("GOSSIP_SHOW"); runTimers()
    assert(#log == count, "retried twice in the same conversation")
    -- 玩家在下一帧之前自己点了（窗口关掉）：不再自动操作
    available = { { questID = 24, isTrivial = false } }
    fireAll("GOSSIP_SHOW"); fireAll("GOSSIP_CLOSED"); runTimers()
    assert(#log == count, "acted after the window was closed before the next frame")
    runTimers(2)
    available = {}
    -- 按住 Shift、关掉开关：不动
    available = { { questID = 23, isTrivial = false } }
    shift = true
    fireAll("GOSSIP_SHOW"); runTimers()
    shift = false
    settings.autoAccept = false
    fireAll("GOSSIP_SHOW"); runTimers()
    assert(#log == count, "acted while Shift was held or auto-accept was off")
    settings.autoAccept = true
    -- 任务说明：接受一次；同一任务再弹出不再接；游戏确认接下后可以再自动处理
    AcceptQuest = function() tinsert(log, "accept") end
    QuestGetAutoAccept = function() return false end
    local savedTrivial = C_QuestLog.IsQuestTrivial
    C_QuestLog.IsQuestTrivial = function(id) return id == 25 end
    windowQuest = 25
    fireAll("QUEST_DETAIL"); runTimers()
    assert(#log == count, "accepted a gray quest from the detail window")
    C_QuestLog.IsQuestTrivial = savedTrivial
    windowQuest = 22
    fireAll("QUEST_DETAIL"); runTimers()
    assert(log[#log] == "accept", "quest detail was not accepted")
    count = #log
    fireAll("QUEST_DETAIL"); runTimers()
    assert(#log == count, "accepted the same quest twice after a failure")
    fireAll("QUEST_ACCEPTED", 22)
    fireAll("QUEST_DETAIL"); runTimers()
    assert(#log == count + 1, "after a successful accept the quest can be handled again")
    -- 进行中：能交就继续
    IsQuestCompletable = function() return true end
    CompleteQuest = function() tinsert(log, "complete") end
    windowQuest = 12
    fireAll("QUEST_PROGRESS"); runTimers()
    assert(log[#log] == "complete", "quest progress was not continued")
    -- 奖励：只有一个就交；多个且手动就不动；自动时按规则挑
    local choices = {}
    GetNumQuestChoices = function() return #choices end
    GetQuestItemInfo = function(_, index) return "x", nil, 1, 1, choices[index].usable end
    GetQuestItemLink = function(_, index) return "item:" .. index end
    GetQuestMoneyToGet = function() return 0 end
    GetQuestReward = function(index) tinsert(log, "reward:" .. tostring(index)) end
    local savedInfo = C_Item.GetItemInfo
    C_Item.GetItemInfo = function(link)
        local index = tonumber(link:match("item:(%d+)"))
        return "x", link, 1, 1, 1, "", "", 1, "", 1, choices[index] and choices[index].price
    end
    local function complete(questID)
        windowQuest = questID
        fireAll("QUEST_COMPLETE"); runTimers()
    end
    choices = { { usable = true, price = 10 } }
    complete(101)
    assert(log[#log] == "reward:1", "single reward was not taken")
    count = #log
    complete(101)
    assert(#log == count, "took the reward of the same quest twice")
    choices = { { usable = true, price = 10 }, { usable = false, price = 500 }, { usable = true, price = 90 } }
    complete(102)
    assert(#log == count, "manual mode picked a reward")
    settings.rewardMode = "usable"
    complete(103)
    assert(log[#log] == "reward:3", "should take the most valuable of the usable rewards")
    choices = { { usable = false, price = 500 }, { usable = true, price = 5 }, { usable = false, price = 900 } }
    complete(104)
    assert(log[#log] == "reward:2", "the only usable reward should win even if cheaper")
    choices = { { usable = false, price = 10 }, { usable = false, price = 500 } }
    complete(105)
    assert(log[#log] == "reward:2", "with nothing usable it should take the most valuable")
    -- 需要交钱的任务不自动交
    GetQuestMoneyToGet = function() return 100 end
    count = #log
    complete(106)
    assert(#log == count, "a quest that costs money was turned in")
    settings.rewardMode = "manual"
    for _, steps in pairs(W.tried) do for key in pairs(steps) do steps[key] = nil end end
    C_Item.GetItemInfo = savedInfo
    GossipFrame, QuestFrame = savedGossipFrame, savedQuestFrame
    C_GossipInfo.GetActiveQuests, C_GossipInfo.GetAvailableQuests, C_GossipInfo.SelectActiveQuest,
        C_GossipInfo.SelectAvailableQuest = unpack(savedGossip, 1, 4)
    IsShiftKeyDown, GetQuestID = nil, nil
end)
check("instance tracker test mode: /wh test opens the same compact sample every time", function()
    local T = main.modules.InstanceTracker
    local function open()
        SlashCmdList.WOWHANDBOOK("test")
        local f = WowHandbookInstanceFrame
        assert(f and f.shown, "/wh test did not open the tracker")
        return f
    end
    local function snapshot(f)
        local parts = { f.title:GetText(), f.progress:GetText() }
        for _, row in ipairs(f.rows) do
            if row.shown then tinsert(parts, (row.name:GetText() or "") .. "|" .. (row.tag:GetText() or "")) end
        end
        return table.concat(parts, "\n")
    end
    main.db.modules.InstanceTracker.collapsed = false
    local f = open()
    assert(f.width == 240, "tracker is not the compact width")
    assert(f.title:GetText() == main.L["Test Crypt"], "sample dungeon name missing")
    assert(f.progress:GetText():gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "") == "2/5", "sample progress should be 2/5")
    -- 已击杀的合并成一行，悬停列出是哪几个；还没打的逐行列出，第一个是“下一个”
    local killedRow, bossRows, questRows = nil, 0, 0
    for _, row in ipairs(f.rows) do
        if row.shown then
            if rawget(row, "killedList") then killedRow = row
            elseif rawget(row, "boss") then bossRows = bossRows + 1
            elseif rawget(row, "questID") then questRows = questRows + 1 end
        end
    end
    assert(killedRow and #killedRow.killedList == 2, "killed bosses are not merged into one row")
    GameTooltip.lines = {}
    killedRow.scripts.OnEnter(killedRow)
    local listed = 0
    for _, line in ipairs(GameTooltip.lines) do
        if line == main.L["Gravekeeper Thane"] or line == main.L["The Rotting Hound"] then listed = listed + 1 end
    end
    killedRow.scripts.OnLeave(killedRow)
    assert(listed == 2, "merged killed row does not list the killed bosses")
    assert(bossRows == 3 and questRows == 3, ("sample shows %d bosses and %d quests"):format(bossRows, questRows))
    local found = false
    for _, row in ipairs(f.rows) do
        if row.shown and rawget(row, "questID") == -2 then
            found = row.tag:GetText():find("3/8", 1, true) and row.tag:GetText():find("0/1", 1, true)
        end
    end
    assert(found, "sample quest in progress does not show its counts")
    -- 任务区用符号：可交是黄 ?，副本内可接是黄 !，不写文字；标题行悬停说明符号
    for _, row in ipairs(f.rows) do
        if row.shown and rawget(row, "questID") == -1 then
            assert(row.tag:GetText() == T.QUEST_ICON.turnIn, "ready quest is not the turn-in icon")
        elseif row.shown and rawget(row, "questID") == -3 then
            assert(row.tag:GetText() == T.QUEST_ICON.inside, "inside quest is not the pick-up icon")
        end
    end
    GameTooltip.lines = {}
    f.questHover.scripts.OnEnter(f.questHover)
    local legend = 0
    for _, line in ipairs(GameTooltip.lines) do
        for _, icon in pairs(T.QUEST_ICON) do
            if line:find(icon, 1, true) then legend = legend + 1 break end
        end
    end
    f.questHover.scripts.OnLeave(f.questHover)
    assert(legend == 5, ("quest legend explains %d of 5 icons"):format(legend))
    -- 测试模式下点击不跳到手册
    main.MainFrame:Hide()
    killedRow.scripts.OnClick(killedRow)
    assert(not (WowHandbookMainFrame and WowHandbookMainFrame.shown), "clicking in test mode opened the handbook")
    -- 每次打开都一样
    local first = snapshot(f)
    SlashCmdList.WOWHANDBOOK("test")
    -- 测试环境此时在怒焰裂谷里：退出测试回到真实副本的小窗
    assert(f.title:GetText() ~= main.L["Test Crypt"], "/wh test again did not leave the sample")
    f = open()
    assert(snapshot(f) == first, "test mode is not the same every time")
    -- 关闭按钮同样退出测试模式
    f.close.scripts.OnClick(f.close)
    assert(f.title:GetText() ~= main.L["Test Crypt"], "close did not leave the sample")
end)
check("settings page renders", function()
    main.MainFrame:SelectTab("settings")
end)
local function learn(...)
    for i = 1, select("#", ...) do
        fireAll("LEARNED_SPELL_IN_SKILL_LINE", (select(i, ...)), 1, false)
    end
end
check("action bar upgrades lower rank after learning", function()
    learn(1460)
    assert(actions[1] == 1459, "changed before the batch delay")
    runTimers(2)
    assert(actions[1] == 1460, "slot 1 not upgraded, got " .. tostring(actions[1]))
end)
check("new spell goes to an empty main bar slot", function()
    spellNames[2136] = "Fire Blast"
    learn(2136)
    runTimers(2)
    assert(actions[2] == 2136, "new spell not placed")
end)
check("action bars: same-batch ranks give the highest rank in either order (R01)", function()
    for _, order in ipairs({ { 1459, 1460 }, { 1460, 1459 } }) do
        actions = { [2] = 2136 }
        learn(order[1], order[2])
        runTimers(2)
        local slots = C_ActionBar.FindSpellActionButtons(1460)
        assert(#slots == 1 and #C_ActionBar.FindSpellActionButtons(1459) == 0,
            ("order %d,%d left the wrong rank"):format(order[1], order[2]))
    end
    -- 关掉等级提升：只放这一批学会的等级，不悄悄升级
    local settings = main.db.modules.ActionBars
    settings.upgradeRanks = false
    actions = { [2] = 2136 }
    learn(1459)
    runTimers(2)
    assert(#C_ActionBar.FindSpellActionButtons(1459) == 1 and #C_ActionBar.FindSpellActionButtons(1460) == 0,
        "placed a rank that was not learned in this batch")
    settings.upgradeRanks = true
end)
check("action bars: no scan on entering the world; only the learned family changes (R01)", function()
    actions = { [1] = 1459, [2] = 2136 }
    fireAll("PLAYER_ENTERING_WORLD", false, true)
    runTimers(5)
    assert(actions[1] == 1459, "entering the world replaced a rank the player kept")
    learn(2136)
    runTimers(2)
    assert(actions[1] == 1459, "learning another spell touched an unrelated family")
end)
check("action bars: wait while the cursor holds something or in combat (R01)", function()
    actions = { [1] = 1459 }
    cursorItem = "item"
    learn(1460)
    runTimers(3)
    assert(actions[1] == 1459 and cursorItem == "item", "changed bars or cursor while the player was dragging")
    cursorItem = nil
    runTimers(2)
    assert(actions[1] == 1460, "not applied after the cursor was freed")
    actions = { [1] = 1459 }
    inCombat = true
    learn(1460)
    runTimers(2)
    assert(actions[1] == 1459, "changed bars in combat")
    inCombat = false
    fireAll("PLAYER_REGEN_ENABLED")
    assert(actions[1] == 1460, "not applied after combat")
end)
check("action bars: a failed placement is not reported or recorded (R01)", function()
    local module = main.modules.ActionBars
    actions = { [1] = 1459 }
    wipe(module.lastChanges)
    placeFails = true
    learn(1460)
    runTimers(2)
    placeFails = false
    assert(actions[1] == 1459 and #module.lastChanges == 0, "failed placement recorded as a change")
end)
check("action bars: upgrade all from settings, then undo (R01)", function()
    local module = main.modules.ActionBars
    actions = { [1] = 1459, [5] = 1459, [2] = 2136 }
    assert(module:UpgradeAll())
    assert(actions[1] == 1460 and actions[5] == 1460 and actions[2] == 2136, "upgrade all failed")
    actions[5] = 2136 -- 玩家之后自己改过的按钮不还原
    assert(module:Undo())
    assert(actions[1] == 1459 and actions[5] == 2136, "undo restored the wrong buttons")
    inCombat = true
    assert(not module:UpgradeAll(), "upgrade all ran in combat")
    inCombat = false
    actions = { [1] = 1460, [2] = 2136 }
end)
check("action bars: an out-of-range button turns red, and back to the game's colors in range", function()
    local module = main.modules.ActionBars
    local colors = main.Theme.colors
    local inRange, usable, noMana = {}, true, false
    IsActionInRange = function(slot) return inRange[slot] end
    IsUsableAction = function() return usable, noMana end
    -- 游戏按钮：可用性变化时自己把图标设回原色
    local button = newObject("Frame", "ActionButton1")
    _G.ActionButton1 = button
    button.action, button.icon = 5, newObject("Texture")
    button.UpdateUsable = function(self) self.icon:SetVertexColor(1, 1, 1) end
    local other = newObject("Frame", "ActionButton2")
    _G.ActionButton2 = other
    other.action, other.icon = 6, newObject("Texture")
    module.StartRangeTint()
    local function color(b) return b.icon.vertexColor and table.concat(b.icon.vertexColor, ",") end
    local red = table.concat({ colors.actionOutOfRange[1], colors.actionOutOfRange[2], colors.actionOutOfRange[3] }, ",")
    -- 超出距离：整个图标染红，别的格子不动
    inRange[5] = false
    fireAll("ACTION_RANGE_CHECK_UPDATE", 5, false, true)
    assert(color(button) == red, "out-of-range button is not red")
    assert(other.icon.vertexColor == nil, "a button in another slot was tinted")
    -- 游戏重设可用性颜色后仍保持红色
    button:UpdateUsable()
    assert(color(button) == red, "red tint lost after the game updated usability")
    -- 回到距离内：按可用性恢复（缺法力偏蓝）
    inRange[5], usable, noMana = true, false, true
    fireAll("ACTION_RANGE_CHECK_UPDATE", 5, true, true)
    local blue = table.concat({ colors.actionNoMana[1], colors.actionNoMana[2], colors.actionNoMana[3] }, ",")
    assert(color(button) == blue, "in-range button did not get the game's no-mana color back")
    -- 没有目标（取不到距离）不染红；关掉设置时恢复
    inRange[5], usable, noMana = nil, true, false
    fireAll("PLAYER_TARGET_CHANGED")
    assert(color(button) ~= red, "tinted without a target")
    inRange[5] = false
    fireAll("PLAYER_TARGET_CHANGED")
    assert(color(button) == red, "not tinted after target change")
    main.db.modules.ActionBars.rangeTint = false
    module:Refresh()
    local c = button.icon.vertexColor
    assert(c[1] == 1 and c[2] == 1 and c[3] == 1, "turning the option off did not restore the color")
    main.db.modules.ActionBars.rangeTint = true
    _G.ActionButton1, _G.ActionButton2, IsActionInRange, IsUsableAction = nil, nil, nil, nil
end)
check("vendor sells junk", function()
    fireAll("MERCHANT_SHOW")
    assert(soldJunk, "junk not sold")
end)
check("quest list leads with the level a quest can be accepted at", function()
    for _, dungeon in ipairs(main.Data.dungeons) do
        if dungeon.slug == "ruins-of-lordaeron" then
            local found = false
            -- 无尽的折磨（97288–97292）连到后面的副本任务，整条链合成一行：找任务链里含 97288 的那一行，
            -- 这一行显示它自己的最低可接等级
            local entries, info = main.modules.Dungeons.QuestEntries(dungeon)
            for _, entry in ipairs(entries) do
                local chain = type(entry.id) == "number" and info[entry.id] and info[entry.id].chain or {}
                for _, stepID in ipairs(chain) do
                    if stepID == 97288 then
                        found = true
                        local min = main.Data.quests[entry.id].min
                        assert(min and entry.text:find("[" .. min .. "]", 1, true),
                            "row should show accept level " .. tostring(min) .. ": " .. entry.text)
                    end
                end
            end
            assert(found, "Unending Torment not listed")
        end
    end
end)
check("world map: dungeon entrances on zone maps, click opens the dungeon", function()
    local provider = WorldMapFrame.providers[3]
    assert(provider, "dungeon provider not added")
    provider:RefreshAllData()
    local found = 0
    for _, pin in ipairs(pins) do
        if pin.template == "WowHandbookDungeonPinTemplate" then
            found = found + 1
            assert(pin.x >= 0 and pin.x <= 1 and pin.y >= 0 and pin.y <= 1, "pin outside the map")
            assert(pin.whLines[1] and pin.whLines[1] ~= "?", "pin has no name")
            assert(pin.frameLevelType == "PIN_FRAME_LEVEL_DUNGEON_ENTRANCE", "dungeon pin has no frame level type")
        end
    end
    local expected = 0
    for _, dungeon in ipairs(main.Data.dungeons) do
        local faction = dungeon.faction
        if dungeon.entrance and dungeon.entrance.map == 1413 and dungeon.entrance.x
            and (not faction or faction == "both" or faction == "horde") then
            expected = expected + 1
        end
    end
    assert(expected > 0 and found == expected, ("%d dungeon pins, expected %d"):format(found, expected))
    for _, pin in ipairs(pins) do
        if pin.template == "WowHandbookDungeonPinTemplate" then
            GameTooltip.text = ""
            assert(pin.scripts.OnEnter, "hover script not bound")
            pin.scripts.OnEnter(pin)
            assert(GameTooltip.text == pin.whLines[1], "hovering the pin shows no tooltip")
            pin:OnMouseClickAction("LeftButton")
            break
        end
    end
    assert(WowHandbookMainFrame.shown, "clicking a dungeon pin should open the handbook")
    main.db.modules.WorldMap.dungeonPins = false
    provider:RefreshAllData()
    for _, pin in ipairs(pins) do
        assert(pin.template ~= "WowHandbookDungeonPinTemplate", "dungeon pins shown while turned off")
    end
    main.db.modules.WorldMap.dungeonPins = true
    provider:RemoveAllData()
end)
check("dungeon entrances come from the client first, plugin data as fallback", function()
    local D = main.Data.dungeons
    local function indexOf(slug) for i, d in ipairs(D) do if d.slug == slug then return i end end end
    -- 数据有坐标的副本：客户端给了就用客户端的
    local map, x, y = main.DungeonEntrance(indexOf("wailing-caverns"))
    assert(map == 1413 and math.abs(x - 46.1) < 1e-6 and math.abs(y - 35.9) < 1e-6, "client entrance not preferred")
    -- 数据只有地图的新副本：按名字（忽略 The 与标点）对应
    map, x, y = main.DungeonEntrance(indexOf("drowned-city"))
    assert(map == 1434 and math.abs(x - 21) < 1e-6, "new dungeon entrance not taken from the client")
    -- 数据连地图都没有：扫描区域地图，按副本 ID 对应（客户端名字不同也能对上）
    map, x, y = main.DungeonEntrance(indexOf("city-of-dalaran"))
    assert(map == 1453 and math.abs(y - 11) < 1e-6, "entrance without a map not found by instance ID")
    -- 游戏里记录、导入网站的入口：客户端没给时用数据
    map, x, y = main.DungeonEntrance(indexOf("hall-of-thanes"))
    assert(map == 1455 and x == 27.8 and y == 47.9, "recorded hall of thanes entrance not used")
    -- 客户端没有、数据有：用数据
    map = main.DungeonEntrance(indexOf("ragefire-chasm"))
    assert(map == 1454, "data fallback lost")
    -- 按地图缓存：再查不再调用客户端
    local calls = clientEntranceCalls
    main.DungeonEntrance(indexOf("city-of-dalaran"))
    main.DungeonEntrance(indexOf("drowned-city"))
    assert(clientEntranceCalls == calls, "client entrances not cached")
    -- 大地图：哀嚎洞穴只画一次，位置是客户端的
    local provider = WorldMapFrame.providers[3]
    provider:RefreshAllData()
    local wc = 0
    for _, pin in ipairs(pins) do
        if pin.template == "WowHandbookDungeonPinTemplate" and pin.whLines[1] == main.Name(D[indexOf("wailing-caverns")].name) then
            wc = wc + 1
            assert(math.abs(pin.x - 0.461) < 1e-6, "map pin not at the client position")
        end
    end
    provider:RemoveAllData()
    assert(wc == 1, "wailing caverns drawn " .. wc .. " times")
end)
check("world map: spirit healers when dead, always or never", function()
    local provider = WorldMapFrame.providers[4]
    assert(provider, "graveyard provider not added")
    local function count()
        provider:RefreshAllData()
        local n, first = 0, nil
        for _, pin in ipairs(pins) do
            if pin.template == "WowHandbookGraveyardPinTemplate" then
                n = n + 1
                first = first or pin
            end
        end
        return n, first
    end
    local expected = 0
    for _, point in ipairs(main.Data.graveyards[1413] or {}) do
        if point[3] == nil or point[3] == "H" then expected = expected + 1 end -- 测试角色是部落
    end
    assert(expected > 0, "no spirit healers for the test map")
    local dead = false
    UnitIsDeadOrGhost = function() return dead end
    local settings = main.db.modules.WorldMap
    assert((settings.spiritHealers or "dead") == "dead", "default should be: when dead")
    assert(count() == 0, "shown while alive")
    dead = true
    local n, pin = count()
    assert(n == expected, ("%d spirit healers, expected %d"):format(n, expected))
    assert(tostring(pin.whTexture.texture):find("spell_holy_guardianspirit$"), "spirit healer icon is not the guardian spirit")
    -- 图钉层级必须高于“已探索区域”的地图贴图，否则探索过的地方看不到图标（悬停仍有提示）
    assert(pin.frameLevelType == "PIN_FRAME_LEVEL_SELECTABLE_GRAVEYARD", "spirit healer pin has no frame level type")
    -- 圆形徽章不用遮罩（这个客户端里用遮罩裁圆的图钉整个不显示），用小地图按钮的圆底与圆环
    assert(tostring(pin.whRing.texture):find("MiniMap%-TrackingBorder$") and tostring(pin.whBackground.texture):find("UI%-Minimap%-Background$"),
        "spirit healer badge is not built like the minimap button")
    for _, texture in ipairs({ pin.whRing, pin.whBackground, pin.whTexture, pin.whHighlight }) do
        assert(not rawget(texture, "masks"), "a pin texture uses a mask")
        local relative = rawget(texture, "relativeTo")
        assert(not (relative and relative.kind == "MaskTexture"), "a pin texture is anchored to a mask texture")
    end
    waypoint = nil
    pin:OnMouseClickAction("LeftButton")
    assert(waypoint, "clicking a spirit healer should set a waypoint")
    fireAll("PLAYER_ALIVE")
    dead = false
    settings.spiritHealers = "always"
    assert(count() == expected, "always: not shown while alive")
    settings.spiritHealers = "off"
    dead = true
    assert(count() == 0, "never: still shown")
    settings.spiritHealers = nil
    dead = false
    provider:RemoveAllData()
end)
check("world map: resurrection areas follow the spirit healers and the player's faction", function()
    local W = main.modules.WorldMap
    local provider = WorldMapFrame.providers[4]
    local settings = main.db.modules.WorldMap
    local savedAreas, savedSpots, savedDead = main.Data.graveyardAreas, main.Data.graveyards[1413], UnitIsDeadOrGhost
    main.Data.graveyardAreas = { [1413] = { A = { { 50, 0, 50, 100 } }, H = { { 0, 50, 100, 50 }, { 20, 0, 20, 100 } } } }
    main.Data.graveyards[1413] = { { 10, 10 }, { 20, 20, "A" }, { 30, 30, "H" } }
    local dead = true
    UnitIsDeadOrGhost = function() return dead end
    local function shownLines()
        local list = {}
        for _, line in ipairs(createdLines) do
            if line:IsVisible() and line.parent.parent == WorldMapFrame.ScrollContainer then tinsert(list, line) end
        end
        return list
    end
    -- 对方阵营专用的灵魂医者不画
    local spots = W.GraveyardsForMap(1413)
    assert(#spots == 2 and spots[2][1] == 30, "Alliance-only spirit healer shown to a Horde player")
    -- 部落角色用部落的分界线，按地图像素放置：(0, 50%) 到 (100%, 50%)
    provider:RefreshAllData()
    local lines = shownLines()
    assert(#lines == 2, ("expected 2 Horde borders, got %d"):format(#lines))
    assert(lines[1].startX == 0 and lines[1].startY == -334 and lines[1].endX == 1002 and lines[1].endY == -334,
        "border not placed in map pixels")
    assert(lines[1].thickness and lines[1].thickness > 0, "border has no thickness")
    -- 放大地图：线的粗细反向调整，屏幕上不变粗
    local savedScale = fakeMap.GetCanvasScale
    fakeMap.GetCanvasScale = function() return 2 end
    provider:OnCanvasScaleChanged()
    assert(math.abs(lines[1].thickness - 0.75) < 1e-6, "border gets thicker when zooming in")
    fakeMap.GetCanvasScale = savedScale
    -- 活着且设为“死亡时”：图钉和线都不画
    dead = false
    provider:RefreshAllData()
    assert(#shownLines() == 0, "borders shown while the spirit healers are hidden")
    dead = true
    -- 关闭复活区域：图钉照常，线不画
    settings.graveyardAreas = false
    provider:RefreshAllData()
    assert(#shownLines() == 0, "borders shown with the setting off")
    settings.graveyardAreas = nil
    -- 联盟角色换成联盟的分界线
    local savedFaction = UnitFactionGroup
    UnitFactionGroup = function() return "Alliance" end
    provider:RefreshAllData()
    assert(#shownLines() == 1 and shownLines()[1].startX == 501, "Alliance borders not used")
    UnitFactionGroup = savedFaction
    -- 两个阵营相同时用 both；没有数据的地图不画
    main.Data.graveyardAreas = { [1413] = { both = { { 1, 2, 3, 4 } } } }
    assert(W.AreaBordersForMap(1413)[1][4] == 4, "shared borders not used")
    assert(W.AreaBordersForMap(1) == nil, "borders for a map without data")
    provider:RemoveAllData()
    assert(#shownLines() == 0, "borders left after removing the data")
    main.Data.graveyardAreas, main.Data.graveyards[1413], UnitIsDeadOrGhost = savedAreas, savedSpots, savedDead
end)
check("world map: herb and mining nodes follow your professions and skill", function()
    local provider = WorldMapFrame.providers[5]
    assert(provider, "gathering provider not added")
    local spots = main.Data.gathering.maps[1413]
    assert(spots and #spots.herb > 0 and #spots.ore > 0, "no gathering data for the test map")
    local function pinsOf()
        provider:RefreshAllData()
        local list = {}
        for _, pin in ipairs(pins) do
            if pin.template == "WowHandbookGatherPinTemplate" then tinsert(list, pin) end
        end
        return list
    end
    local settings = main.db.modules.WorldMap
    local herbalism
    GetNumSkillLines = function() return herbalism and 1 or 0 end
    GetSkillLineInfo = function() return "Herbalism", false, false, herbalism, 0, 0, 150 end
    -- 默认：没学草药学、采矿，不显示
    assert(#pinsOf() == 0, "nodes shown without the professions")
    -- 草药学 60：只显示草药；够不着的变灰变淡
    herbalism = 60
    local list = pinsOf()
    assert(#list == #spots.herb, ("%d herb pins, expected %d"):format(#list, #spots.herb))
    local low, high
    for _, pin in ipairs(list) do
        if pin.whOk then low = low or pin else high = high or pin end
    end
    assert(low and high, "expected both gatherable and too-high herbs at skill 60")
    -- 小而半透明（统一 0.5）；能采的原色，够不着的染红
    assert(low.width == 7 and low.alpha == 0.5 and high.alpha == 0.5, "gathering pins are not small and half transparent")
    local lc, hc = low.whTexture.vertexColor, high.whTexture.vertexColor
    assert(lc[1] == 1 and lc[2] == 1 and lc[3] == 1, "gatherable herb is tinted")
    assert(hc[1] == 1 and hc[2] < 0.7 and hc[3] < 0.7, "too-high herb is not tinted red")
    assert(#low.whLines >= 3 and low.whLines[1] == main.L["Herb"], "herb tooltip has no node lines")
    waypoint = nil
    low:OnMouseClickAction("LeftButton")
    assert(waypoint, "clicking a node should set a waypoint")
    -- 矿点设为始终显示：没学采矿也显示，全部够不着
    settings.orePins = "always"
    assert(#pinsOf() == #spots.herb + #spots.ore, "always: mining nodes not shown")
    settings.herbPins, settings.orePins = "off", "off"
    assert(#pinsOf() == 0, "never: nodes still shown")
    settings.herbPins, settings.orePins = nil, nil
    GetNumSkillLines, GetSkillLineInfo = nil, nil
    provider:RemoveAllData()
end)
check("professions are recognized by skill line on the retail-style API, by name as a fallback", function()
    GetProfessions = function() return 1, 2 end
    GetProfessionInfo = function(index)
        if index == 1 then return "Kraeuterkunde", nil, 100, 150, 0, 0, 2944 end -- 名字对不上，按子技能线认出
        return "Mining", nil, 40, 75, 0, 0, 999999                                -- 技能线未知，按名字认出
    end
    local skills = main.ProfessionSkills()
    GetProfessions, GetProfessionInfo = nil, nil
    assert(skills.herbalism and skills.herbalism.rank == 100 and skills.herbalism.max == 150, "herbalism not found by skill line")
    assert(skills.mining and skills.mining.rank == 40, "mining not found by name")
end)
check("minimap: gathering nodes placed by distance, rotated with the minimap, only inside its circle", function()
    local W = main.modules.WorldMap
    local spot = main.Data.gathering.maps[1411].herb[1]
    local px, py = spot[1] / 100, spot[2] / 100
    local saved = { C_Map.GetWorldPosFromMapPos, C_Map.GetPlayerMapPosition, CreateVector2D, C_Minimap, C_CVar }
    -- 1411 按 1000×1000 码算；世界坐标 x 向北、y 向西
    C_Map.GetWorldPosFromMapPos = function(_, v) return 1, { x = 1000 - v.y * 1000, y = 1000 - v.x * 1000 } end
    C_Map.GetPlayerMapPosition = function() return { GetXY = function() return px, py end } end
    CreateVector2D = function(x, y) return { x = x, y = y } end
    C_Minimap = { GetViewRadius = function() return 100 end }
    Minimap:SetWidth(140)
    Minimap:Show()
    GetProfessions = function() return 1 end
    GetProfessionInfo = function() return "Herbalism", nil, 150, 150, 0, 0, 182 end
    W.RebuildMinimapGather()
    local shown = {}
    for _, pin in ipairs(W.minimapGatherPins) do
        if pin.shown then tinsert(shown, pin) end
    end
    assert(#shown > 0, "no minimap pins next to the player")
    local here
    for _, pin in ipairs(shown) do
        local dx, dy = pin.pointX, pin.pointY
        assert(dx * dx + dy * dy <= 70 * 70, "a pin is drawn outside the minimap circle")
        if math.abs(dx) < 1e-6 and math.abs(dy) < 1e-6 then here = pin end
    end
    assert(here and here.lines[1] == main.L["Herb"], "the node under the player is not at the center")
    -- 往东 5% = 50 码 = 35 像素（半径 100 码对应半宽 70 像素）；小地图旋转、面朝西时，东边的点在正下方
    px = px - 0.05
    W.UpdateMinimapGather(true)
    assert(math.abs(here.pointX - 35) < 1e-6 and math.abs(here.pointY) < 1e-6, "east offset is wrong")
    C_CVar = { GetCVar = function(name) return name == "rotateMinimap" and "1" or nil end }
    GetPlayerFacing = function() return math.pi / 2 end
    W.UpdateMinimapGather(true)
    assert(math.abs(here.pointX) < 1e-6 and math.abs(here.pointY + 35) < 1e-6, "rotation is wrong")
    -- 图层紧贴小地图（系统的采集追踪标记由引擎和地形一起画，插件只能在上面，尽量低）
    assert(here.frameLevel == Minimap:GetFrameLevel() + 1, "minimap pin is not on the lowest layer")
    -- 圆圈样式：空心圆环，能采的草药绿色，50% 半透明
    main.db.modules.WorldMap.minimapGatherStyle = "circle"
    W.UpdateMinimapGather(true)
    local green = main.Theme.colors.green
    assert(here.style == "circle" and tostring(here.icon.texture):find("GatherRing$") and here.width == 12,
        "circle style does not use the ring")
    assert(here.icon.vertexColor[1] == green[1] and here.icon.vertexColor[2] == green[2] and here.alpha == 0.5,
        "gatherable herb ring is not green and half transparent")
    main.db.modules.WorldMap.minimapGatherStyle = nil
    W.UpdateMinimapGather(true)
    assert(here.style == "icon" and here.width == 7, "icon style not restored")
    -- 关掉小地图显示
    main.db.modules.WorldMap.minimapGather = false
    W.RebuildMinimapGather()
    for _, pin in ipairs(W.minimapGatherPins) do assert(not pin.shown, "pins remain after turning it off") end
    main.db.modules.WorldMap.minimapGather = nil
    C_Map.GetWorldPosFromMapPos, C_Map.GetPlayerMapPosition, CreateVector2D, C_Minimap, C_CVar = unpack(saved, 1, 5)
    GetProfessions, GetProfessionInfo, GetPlayerFacing = nil, nil, nil
end)
check("minimap: zeppelin towers and boat berths get their own icons, following the world map switch", function()
    local W = main.modules.WorldMap
    local settings = main.db.modules.WorldMap
    local saved = { C_Map.GetWorldPosFromMapPos, C_Map.GetPlayerMapPosition, CreateVector2D, C_Minimap, C_Map.GetBestMapForUnit,
        main.PlayerFaction }
    local orgrimmar = main.Data.transport.hubs.orgrimmar
    C_Map.GetBestMapForUnit = function() return orgrimmar.map end
    C_Map.GetWorldPosFromMapPos = function(_, v) return 1, { x = 1000 - v.y * 1000, y = 1000 - v.x * 1000 } end
    C_Map.GetPlayerMapPosition = function() return { GetXY = function() return orgrimmar.x / 100, orgrimmar.y / 100 end } end
    CreateVector2D = function(x, y) return { x = x, y = y } end
    C_Minimap = { GetViewRadius = function() return 100 end }
    main.PlayerFaction = function() return "H" end
    Minimap:SetWidth(140)
    Minimap:Show()
    W.RebuildMinimapGather()
    local arrow
    for _, pin in ipairs(W.minimapGatherPins) do
        if pin.shown and pin.style == "transport" then arrow = pin end
    end
    assert(arrow, "no transport arrow on the minimap")
    assert(tostring(arrow.icon.texture):find("TransportZeppelinRed$"), "the Horde zeppelin tower should be a red zeppelin")
    local coords = arrow.icon.texCoord
    assert(coords and coords[1] == 0 and coords[2] == 1 and coords[3] == 0 and coords[4] == 1, "the arrow must not be cropped")
    assert(arrow.lines[1]:find(main.Transport.HubName("orgrimmar"), 1, true), "minimap tooltip lacks the place name")
    settings.transportPins = false
    W.RebuildMinimapGather()
    for _, pin in ipairs(W.minimapGatherPins) do
        assert(not (pin.shown and pin.style == "transport"), "arrow remains with the world map switch off")
    end
    settings.transportPins = nil
    C_Map.GetWorldPosFromMapPos, C_Map.GetPlayerMapPosition, CreateVector2D, C_Minimap, C_Map.GetBestMapForUnit,
        main.PlayerFaction = unpack(saved, 1, 6)
end)
check("minimap: trainers and spirit healers follow the world map settings, plain icons without a border", function()
    local W = main.modules.WorldMap
    local settings = main.db.modules.WorldMap
    local saved = { C_Map.GetWorldPosFromMapPos, C_Map.GetPlayerMapPosition, CreateVector2D, C_Minimap, C_Map.GetBestMapForUnit,
        UnitIsDeadOrGhost }
    -- 找一个本阵营的法师训练师，站在他身上
    local trainer
    for _, candidate in ipairs(main.Data.classTrainers.mage) do
        if candidate.x and not candidate.kind and (candidate.faction == "H" or candidate.faction == "AH") then
            trainer = candidate
            break
        end
    end
    assert(trainer, "no horde mage trainer in the data")
    local px, py = trainer.x / 100, trainer.y / 100
    C_Map.GetBestMapForUnit = function() return trainer.map end
    C_Map.GetWorldPosFromMapPos = function(_, v) return 1, { x = 1000 - v.y * 1000, y = 1000 - v.x * 1000 } end
    C_Map.GetPlayerMapPosition = function() return { GetXY = function() return px, py end } end
    CreateVector2D = function(x, y) return { x = x, y = y } end
    C_Minimap = { GetViewRadius = function() return 100 end }
    UnitIsDeadOrGhost = function() return false end
    Minimap:SetWidth(140)
    Minimap:Show()
    settings.herbPins, settings.orePins = "off", "off"
    local function shown(style)
        local list = {}
        for _, pin in ipairs(W.minimapGatherPins) do
            if pin.shown and (not style or pin.style == style) then tinsert(list, pin) end
        end
        return list
    end
    W.RebuildMinimapGather()
    local pins = shown("classTrainer")
    assert(#pins > 0, "class trainer missing from the minimap")
    local here
    for _, pin in ipairs(pins) do
        if math.abs(pin.pointX) < 1e-6 and math.abs(pin.pointY) < 1e-6 then here = pin end
    end
    assert(here and here.lines[1] == main.Name(trainer.name), "the trainer under the player is not at the center")
    -- 大小合适、不带边框：13 像素的方形图标，没有边框模板与圆形遮罩，盖在采集点上面
    assert(here.width == 13 and here.height == 13, "trainer pin size is " .. tostring(here.width))
    assert(here.template == nil and rawget(here, "masks") == nil and rawget(here.icon, "masks") == nil, "minimap pin has a border or mask")
    assert(here.icon.texture == "Interface\\Icons\\ClassIcon_Mage", "wrong class trainer icon: " .. tostring(here.icon.texture))
    assert(here.frameLevel == Minimap:GetFrameLevel() + 2, "trainer pin is not above the gathering pins")
    here.scripts.OnEnter(here)
    -- 大地图关掉职业训练师，小地图也没有
    settings.classTrainerPins = false
    W.RebuildMinimapGather()
    assert(#shown("classTrainer") == 0, "class trainer still on the minimap after turning it off")
    settings.classTrainerPins = nil
    -- 专业训练师：全部专业时显示这张地图上的；不显示时没有
    settings.trainerPins = "all"
    local professionTrainer = W.TrainersForMap(trainer.map)[1]
    if professionTrainer then
        px, py = professionTrainer.trainer.x / 100, professionTrainer.trainer.y / 100
        W.RebuildMinimapGather()
        local found
        for _, pin in ipairs(shown("trainer")) do
            if pin.lines[1] == main.Name(professionTrainer.trainer.name) then found = pin end
        end
        assert(found and found.width == 13 and found.icon.texture:find("^Interface\\Icons\\"), "profession trainer missing or wrong")
    end
    settings.trainerPins = "off"
    W.RebuildMinimapGather()
    assert(#shown("trainer") == 0, "profession trainers on the minimap while turned off")
    settings.trainerPins = nil
    -- 灵魂医者：默认只在死亡时；始终显示时活着也有
    local yard
    for mapID, points in pairs(main.Data.graveyards) do
        if points[1] then yard = { map = mapID, x = points[1][1], y = points[1][2] } break end
    end
    C_Map.GetBestMapForUnit = function() return yard.map end
    px, py = yard.x / 100, yard.y / 100
    W.RebuildMinimapGather()
    assert(#shown("graveyard") == 0, "spirit healer shown while alive with the default setting")
    UnitIsDeadOrGhost = function() return true end
    fireAll("PLAYER_DEAD")
    runTimers(2)
    assert(#shown("graveyard") > 0, "spirit healer not shown after dying")
    UnitIsDeadOrGhost = function() return false end
    fireAll("PLAYER_UNGHOST")
    runTimers(2)
    assert(#shown("graveyard") == 0, "spirit healer still shown after coming back to life")
    settings.spiritHealers = "always"
    W.RebuildMinimapGather()
    local healer = shown("graveyard")[1]
    assert(healer and healer.width == 13 and healer.icon.texture == "Interface\\Icons\\spell_holy_guardianspirit"
        and healer.alpha == 1, "spirit healer pin wrong")
    -- 没有单独的小地图开关：大地图设置关掉，小地图就没有；“小地图显示采集点”那个开关不影响训练师与灵魂医者
    settings.minimapGather = false
    W.RebuildMinimapGather()
    assert(#shown("graveyard") > 0, "the gathering switch must not hide spirit healers")
    settings.spiritHealers, settings.classTrainerPins, settings.trainerPins = "off", false, "off"
    W.RebuildMinimapGather()
    assert(#shown() == 0, "pins remain after turning everything off on the world map")
    for _, section in ipairs(main.SettingsSections) do
        for _, option in ipairs(section.options) do
            assert(option.key ~= "minimapPoi", "there should be no separate minimap switch for trainers")
        end
    end
    settings.minimapGather, settings.classTrainerPins, settings.trainerPins = nil, nil, nil
    settings.spiritHealers, settings.herbPins, settings.orePins = nil, nil, nil
    C_Map.GetWorldPosFromMapPos, C_Map.GetPlayerMapPosition, CreateVector2D, C_Minimap, C_Map.GetBestMapForUnit,
        UnitIsDeadOrGhost = unpack(saved, 1, 6)
    W.RebuildMinimapGather()
end)
check("gathering icons pick the zone's main ore by level, never a rare variant", function()
    local W = main.modules.WorldMap
    local nodes = main.Data.gathering.nodes
    local ORE = { [2770] = "copper", [2771] = "tin", [2772] = "iron", [3858] = "mithril", [10620] = "thorium" }
    -- 每张地图上混合刷新的点：图标不是稀有变种
    for mapID in pairs(main.Data.gathering.maps) do
        local spots, mine = W.GatherSpots(mapID, "ore")
        for _, spot in ipairs(spots) do
            local node = W.DescribeSpot("ore", spot, 0, mine[spot], mapID)
            local hasCommon = false
            for index = 3, #spot do hasCommon = hasCommon or not nodes[spot[index]].rare end
            assert(not (hasCommon and node.rare), ("map %d: a rare ore is used as the icon"):format(mapID))
        end
    end
    -- 各区域的主矿：最多的那种图标
    local function main_ore(mapID)
        local spots, mine = W.GatherSpots(mapID, "ore")
        local count = {}
        for _, spot in ipairs(spots) do
            local item = W.DescribeSpot("ore", spot, 0, mine[spot], mapID).item
            count[item] = (count[item] or 0) + 1
        end
        local best, n = nil, 0
        for item, c in pairs(count) do if c > n then best, n = item, c end end
        return ORE[best]
    end
    assert(main_ore(1411) == "copper", "Durotar should show copper")
    assert(main_ore(1434) == "iron", "Stranglethorn should show iron, got " .. tostring(main_ore(1434)))
    assert(main_ore(1428) == "thorium", "Burning Steppes should show thorium, got " .. tostring(main_ore(1428)))
    -- 颜色跟着图标：赤脊山（15 级起，按技能 75 挑主矿）的铜 / 锡混合点图标是锡矿；技能 50 能采铜但采不了锡，要染红
    local redridge
    for _, s in ipairs(main.Data.gathering.maps[1433].ore) do
        local hasCopper, hasTin = false, false
        for index = 3, #s do
            hasCopper = hasCopper or nodes[s[index]].item == 2770
            hasTin = hasTin or nodes[s[index]].item == 2771
        end
        if hasCopper and hasTin then redridge = redridge or s end
    end
    assert(redridge, "no copper and tin spot in Redridge")
    local tinNode, ok = W.DescribeSpot("ore", redridge, 50, nil, 1433)
    assert(tinNode.item == 2771 and tinNode.skill == 65, "Redridge mixed spot should show tin (skill 65)")
    assert(not ok, "tin icon is not tinted red at mining 50 although copper there is gatherable")
    local _, ok65 = W.DescribeSpot("ore", redridge, 65, nil, 1433)
    assert(ok65, "tin icon still red at mining 65")
    -- 提示：按技能从低到高，稀有的标出来
    local spot
    for _, s in ipairs(main.Data.gathering.maps[1413].ore) do
        for index = 3, #s do if nodes[s[index]].rare then spot = spot or s end end
    end
    assert(spot, "no spot with a rare ore in the Barrens")
    local _, _, lines = W.DescribeSpot("ore", spot, 0, nil, 1413)
    local rareLine = false
    for _, line in ipairs(lines) do rareLine = rareLine or line:find(main.L["rare"], 1, true) ~= nil end
    assert(rareLine, "rare ore is not marked in the tooltip")
end)
check("gathering log: records nodes you gather and merges them into the map", function()
    local W = main.modules.WorldMap
    local nodes = main.Data.gathering.nodes
    local copper
    for index, node in ipairs(nodes) do
        if node.item == 2770 then copper = copper or index end -- 铜矿石
    end
    local spot = main.Data.gathering.maps[1411].ore[1]
    local px, py = spot[1] / 100, spot[2] / 100
    local saved = { C_Map.GetPlayerMapPosition, IsInInstance, issecretvalue, WorldMapFrame.shown,
        C_Map.GetWorldPosFromMapPos, CreateVector2D }
    C_Map.GetPlayerMapPosition = function() return { GetXY = function() return px, py end } end
    -- 地图按 1000×1000 码算：1 个百分点 = 10 码，误差 5 码 = 0.5 个百分点的直线距离
    C_Map.GetWorldPosFromMapPos = function(_, v) return 1, { x = 1000 - v.y * 1000, y = 1000 - v.x * 1000 } end
    CreateVector2D = function(x, y) return { x = x, y = y } end
    WorldMapFrame.shown = false -- 地图关着：采集后只更新小地图，不重画大地图上的其他图钉
    local guid, loot = nil, {}
    GetLootSourceInfo = function() return guid end
    GetNumLootItems = function() return #loot end
    GetLootSlotLink = function(slot) return loot[slot] end
    main.db.gathered = nil
    -- 采了数据里已有的铜矿脉：记在已有的点上，提示多一行采过几次
    local objectID = nodes[copper].objects[1]
    guid = ("GameObject-0-1-2-3-%d-00000ABC"):format(objectID)
    W.OnGatherLoot()
    W.OnGatherLoot()
    local records = main.db.gathered[1411]
    assert(#records == 1 and records[1][3] == copper and records[1][4] == 2, "gathering the same vein twice is not one record with count 2")
    assert(records[1][1] == spot[1] and records[1][2] == spot[2], "record is not snapped to the known spot")
    -- 误差：离已知点约 4 码（各偏 3 码）采，仍记在那个点上；约 8.5 码（各偏 6 码）就另记一个点
    px, py = (spot[1] + 0.3) / 100, (spot[2] - 0.3) / 100
    W.OnGatherLoot()
    assert(#records == 1 and records[1][4] == 3, "a gather within 5 yards made a second spot")
    px, py = (spot[1] + 0.6) / 100, (spot[2] - 0.6) / 100
    W.OnGatherLoot()
    assert(#records == 2, "a gather 8 yards away was merged into the known spot")
    table.remove(records)
    px, py = spot[1] / 100, spot[2] / 100
    local spots, mine = W.GatherSpots(1411, "ore")
    assert(#spots == #main.Data.gathering.maps[1411].ore, "a record on a known spot added a new spot")
    local merged
    for _, s in ipairs(spots) do if mine[s] then merged = s end end
    assert(merged and mine[merged] == 3, "known spot does not carry your count")
    local _, _, lines = W.DescribeSpot("ore", merged, 0, mine[merged])
    local found = false
    for _, line in ipairs(lines) do found = found or line:find("3", 1, true) and line:find(main.L["You gathered here %d times"]:sub(1, 6), 1, true) end
    assert(found, "tooltip has no gathered count")
    -- 数据里没有的物件，拾取里有铜矿石：按物品认出，记成新的一处
    px, py = 0.9, 0.9
    guid, loot = "GameObject-0-1-2-3-999999-00000ABD", { "|cffffffff|Hitem:2770::::|h[Copper Ore]|h|r" }
    W.OnGatherLoot()
    spots, mine = W.GatherSpots(1411, "ore")
    assert(#spots == #main.Data.gathering.maps[1411].ore + 1, "new node was not added as its own spot")
    assert(spots[#spots][3] == copper and mine[spots[#spots]] == 1, "new spot does not list copper")
    -- 采完不用开大地图，小地图上马上出现这个新点（玩家就站在它旁边，在小地图正中）
    do
        local saved = { C_Map.GetWorldPosFromMapPos, CreateVector2D, C_Minimap, GetProfessions, GetProfessionInfo }
        C_Map.GetWorldPosFromMapPos = function(_, v) return 1, { x = 1000 - v.y * 1000, y = 1000 - v.x * 1000 } end
        CreateVector2D = function(x, y) return { x = x, y = y } end
        C_Minimap = { GetViewRadius = function() return 100 end }
        GetProfessions = function() return 1 end
        GetProfessionInfo = function() return "Mining", nil, 50, 75, 0, 0, 186 end
        Minimap:SetWidth(140)
        Minimap:Show()
        px, py = 0.35, 0.95
        guid, loot = "GameObject-0-1-2-3-999998-00000AC0", { "|cffffffff|Hitem:2770::::|h[Copper Ore]|h|r" }
        W.OnGatherLoot()
        local atPlayer = false
        for _, pin in ipairs(W.minimapGatherPins) do
            if pin.shown and math.abs(pin.pointX) < 1e-6 and math.abs(pin.pointY) < 1e-6 then atPlayer = true end
        end
        assert(atPlayer, "the node just gathered does not show on the minimap right away")
        C_Map.GetWorldPosFromMapPos, CreateVector2D, C_Minimap, GetProfessions, GetProfessionInfo = unpack(saved, 1, 5)
        local records = main.db.gathered[1411]
        table.remove(records) -- 这个点只为验证小地图，不影响下面的计数
        px, py = 0.9, 0.9
        guid, loot = "GameObject-0-1-2-3-999999-00000ABD", { "|cffffffff|Hitem:2770::::|h[Copper Ore]|h|r" }
    end
    -- 自己记过的新点同样有误差范围：在它旁边约 3 码处再采一次，不另记
    px, py = 0.902, 0.898
    W.OnGatherLoot()
    spots, mine = W.GatherSpots(1411, "ore")
    assert(#spots == #main.Data.gathering.maps[1411].ore + 1 and mine[spots[#spots]] == 2,
        "a gather next to your own recorded spot made another spot")
    -- 不记：来源不是物件、在副本里、来源是秘密值、关掉了设置
    local count = #main.db.gathered[1411]
    guid, loot = "Creature-0-1-2-3-500-00000ABE", {}
    W.OnGatherLoot()
    guid = ("GameObject-0-1-2-3-%d-00000ABF"):format(objectID)
    px, py = 0.1, 0.1
    IsInInstance = function() return true end
    W.OnGatherLoot()
    IsInInstance = saved[2]
    issecretvalue = function() return true end
    W.OnGatherLoot()
    issecretvalue = saved[3]
    main.db.modules.WorldMap.recordGather = false
    W.OnGatherLoot()
    main.db.modules.WorldMap.recordGather = nil
    -- 任务物件：拾取格子标了任务物品，或物品类别是任务物品（12），都不记
    px, py = 0.5, 0.2
    guid, loot = "GameObject-0-1-2-3-999997-00000AC1", { "|cffffffff|Hitem:2770::::|h[Copper Ore]|h|r" }
    GetLootSlotInfo = function() return nil, "Ore", 1, nil, 1, false, true end
    W.OnGatherLoot()
    GetLootSlotInfo = nil
    local savedItem = C_Item
    C_Item = setmetatable({ GetItemInfoInstant = function() return 2770, nil, nil, nil, nil, 12, 0 end },
        { __index = savedItem })
    W.OnGatherLoot()
    C_Item = savedItem
    assert(#main.db.gathered[1411] == count, "recorded something it should not")
    main.db.gathered = nil
    C_Map.GetPlayerMapPosition, WorldMapFrame.shown = saved[1], saved[4]
    C_Map.GetWorldPosFromMapPos, CreateVector2D = saved[5], saved[6]
    GetLootSourceInfo, GetNumLootItems, GetLootSlotLink = nil, nil, nil
end)
check("fishing workbench: zones, catches and your own rates beside the standard ones", function()
    local R = main.modules.Workbench
    local F = R.Fishing
    local L = main.L
    assert(F.Rate(58.8) == "58.8%" and F.Rate(40) == "40%" and F.Rate(0.07) == "0.07%" and F.Rate(0.4) == "0.4%",
        "rates are not formatted like the website")
    local durotar = F.ZoneOf(1411)
    assert(durotar and #durotar.waters == 2 and durotar.schools, "Durotar fishing data missing")
    -- 子区域按客户端语言对上水域：森金村是另一片水域，其他地方算主水域
    assert(durotar.waters[F.WaterOf(durotar, "森金村")].main == false and durotar.waters[F.WaterOf(durotar, "")].main,
        "subzone does not resolve to its water")
    local subzone, serial, loot, fishing = "", 0, {}, true
    local saved = { GetSubZoneText, GetLootSourceInfo, GetNumLootItems, GetLootSlotLink, IsFishingLoot }
    GetSubZoneText = function() return subzone end
    GetLootSourceInfo = function() return ("GameObject-0-1-2-3-35591-%08X"):format(serial) end
    GetNumLootItems = function() return #loot end
    GetLootSlotLink = function(slot) return loot[slot] end
    IsFishingLoot = function() return fishing end
    local function catch(item)
        serial = serial + 1
        loot = { ("|cffffffff|Hitem:%d::::|h[Fish]|h|r"):format(item) }
        F.OnLootOpened()
    end
    main.charDB.fishing = nil
    catch(6303)
    catch(6303)
    catch(6303)
    catch(6356)
    subzone = "森金村"
    catch(6291)
    -- 同一来源 2 秒内重复打开拾取只算一次；不是钓鱼的拾取、关掉记录时都不记
    F.OnLootOpened()
    fishing = false
    catch(6303)
    fishing = true
    main.db.modules.Workbench.recordFishing = false
    catch(6303)
    main.db.modules.Workbench.recordFishing = true
    local place = main.charDB.fishing[1411]
    assert(place.areas[""].n == 4 and place.areas[""].items[6303] == 3 and place.areas["森金村"].n == 1,
        "catches not counted by subzone")
    assert(F.OwnTotal(1411).n == 5, "zone total wrong")

    -- 钓鱼视角：地区（所在地区默认选中，右栏有标准几率与你的几率）
    R.OpenStandalone("fishing")
    local bench = R.bench
    main.db.modules.Workbench.fishing.view = "zones"
    R.Refresh()
    assert(bench.fishViews:IsShown() and not bench.views:IsShown(), "fishing lenses not shown")
    assert(bench.list.selectedID == "fz:durotar", "your zone is not selected by default")
    local function bodyHas(text)
        for _, row in ipairs(bench.rows) do
            if row.shown ~= false then
                for _, cell in pairs(row.cells) do
                    local value = cell:GetText()
                    if value and value:find(text, 1, true) then return true end
                end
            end
        end
        return false
    end
    assert(bodyHas("98%") and bodyHas("75%") and bodyHas(L["Open water"]), "zone detail lacks standard or your rates")
    -- 渔获视角与我的渔获视角
    main.db.modules.Workbench.fishing.view = "fish"
    R.Refresh()
    R.Select("ff:6303")
    assert(bench.list.selectedID == "ff:6303" and bodyHas("98%"), "fish detail does not list where it comes from")
    main.db.modules.Workbench.fishing.view = "mine"
    R.Refresh()
    assert(bench.list.selectedID == "fm:here", "your current zone is not the default in your catches")
    R.Select("fi:6303")
    assert(bodyHas(L["Where you caught it"]), "your catch detail does not say where you caught it")
    -- 采集类专业也认得出已学：钓鱼 251 / 300 是“已学”，技能上限 300 不再提示下一档训练师
    local savedProfessions = { GetProfessions, GetProfessionInfo }
    GetProfessions = function() return nil, nil, nil, 1 end
    GetProfessionInfo = function() return "钓鱼", nil, 251, 300, 0, 0, 356 end
    local learned = R.LearnedSkills().fishing
    assert(learned and learned.rank == 251 and learned.max == 300, "fishing skill not read as learned")
    main.db.modules.Workbench.fishing.view = "trainers"
    R.Refresh()
    assert(bench.skillText:GetText() == "251 / 300", "fishing skill not shown in the top bar")
    for _, entry in ipairs(bench.entries) do
        assert(not entry.target, "a trainer is marked as your next rank at skill cap 300")
    end
    -- 技能书商人、晋级任务 NPC 单独成组；钓鱼上限 225 时下一档是大师级任务（要技能 225）
    local fishingData
    for _, profession in ipairs(main.Data.professions) do
        if profession.slug == "fishing" then fishingData = profession end
    end
    local savedTrainers = fishingData.trainers
    fishingData.trainers = {
        { id = 5941, name = { enUS = "Lau'Tiki" }, faction = "H", rank = "journeyman", map = 1411, x = 53.2, y = 81.6 },
        { id = -1019, name = { enUS = "Old Man Heming" }, faction = "AH", rank = "expert", kind = "book", map = 1434, x = 27.4, y = 77 },
        { id = -1020, name = { enUS = "Nat Pagle" }, faction = "AH", rank = "artisan", kind = "quest", map = 1445, x = 58.6, y = 60 },
    }
    GetProfessionInfo = function() return "钓鱼", nil, 210, 225, 0, 0, 356 end
    R.Refresh()
    assert(bench.entries[1].id == "rank:artisan:quest"
        and bench.entries[1].text:find(L["%s: quest"]:format(main.TrainerRankName("artisan")), 1, true)
        and bench.entries[2].target, "Artisan quest giver is not first as your next rank")
    local headings = {}
    for _, entry in ipairs(bench.entries) do
        if entry.divider then headings[#headings + 1] = entry.id end
    end
    assert(table.concat(headings, ",") == "rank:artisan:quest,rank:journeyman,rank:expert:book",
        "trainer groups not ordered by rank: " .. table.concat(headings, ","))
    R.Select("t:-1020")
    assert(bodyHas(L["Gives the %s quest: finish it to raise the cap to %d"]:format(main.TrainerRankName("artisan"), 300))
        and bodyHas("225"), "quest giver detail does not explain the quest and the skill 225 requirement")
    fishingData.trainers = savedTrainers
    GetProfessions, GetProfessionInfo = savedProfessions[1], savedProfessions[2]
    main.db.modules.Workbench.fishing.view = "zones"
    bench.close.scripts.OnClick(bench.close)
    main.charDB.fishing = nil
    GetSubZoneText, GetLootSourceInfo, GetNumLootItems, GetLootSlotLink, IsFishingLoot = unpack(saved, 1, 5)
end)
check("workbench fishing pricing, expected value per 100 catches, price ranks and trend charts", function()
    local L = main.L
    local R = main.modules.Workbench
    local F = R.Fishing
    local P = main.Prices
    local today = P.Today()
    local key = P.MarketKey("faction")
    local nkey = P.MarketKey("neutral")
    local savedPrices = main.db.auctionPrices
    main.db.auctionPrices = {
        __dbversion = 6,
        [key] = {
            ["6303"] = { m = 1000, h = { [tostring(today - 2)] = 800, [tostring(today)] = 1000 }, l = {}, a = {} },
            ["6291"] = { m = 5000, h = { [tostring(today - 5)] = 4200, [tostring(today)] = 5000 }, l = {}, a = {} },
            ["6289"] = { m = 2000, h = { [tostring(today)] = 2000 }, l = {}, a = {} },
        },
        [nkey] = {
            ["6303"] = { m = 1200, h = { [tostring(today - 2)] = 1100, [tostring(today)] = 1200 }, l = {}, a = {} },
            ["6291"] = { m = 4500, h = { [tostring(today - 1)] = 4500 }, l = {}, a = {} },
        },
    }
    -- 每 100 钓期望收益：普通鱼按平均件数计价，任务/季节鱼不计入
    local ev, covered = F.ExpectedPer100({
        { 6291, 50, "", 1, 1 },
        { 6289, 25, "", 1, 3 }, -- 平均 2 件 -> 25 * 2 * 2000 = 100000
        { 6303, 10, "winter", 1, 1 }, -- 季节鱼排除
    })
    assert(ev == 350000 and covered == 75, "expected value per 100 catches wrong: " .. tostring(ev))
    local noEv = F.ExpectedPer100({ { 999999, 100, "", 1, 1 } })
    assert(noEv == nil, "unpriced table should return nil expected value")

    -- 价格排名：6291 (50s) 第 1，6289 (20s) 第 2，6303 (10s) 第 3
    local ranks, total = F.PriceRanks()
    assert(total == 3 and ranks[6291] == 1 and ranks[6289] == 2 and ranks[6303] == 3,
        "fishing price ranks wrong")

    -- 钓鱼地区页：显示拍卖行价格列、表尾期望收益，隐藏走势图
    R.OpenStandalone("fishing")
    local bench = R.bench
    main.db.modules.Workbench.fishing.view = "zones"
    R.Refresh()
    -- 地区左栏行尾展示主水域每 100 钓期望收益（丹莫罗：58.8 * 5000 + 40 * 2000 = 374000 = 37g 40s）
    local dmEntry = bench.byID["fz:dun-morogh"]
    assert(dmEntry and dmEntry.tags and dmEntry.tags:find(R.Brief(374000), 1, true),
        "fishing zone list entry missing expected value per 100 catches")
    R.Select("fz:dun-morogh")
    assert(not bench.trend:IsShown(), "fishing zone page should not show single-item trend chart")
    local function bodyHas(text)
        for _, row in ipairs(bench.rows) do
            if row.shown ~= false then
                for _, cell in pairs(row.cells) do
                    local value = cell:GetText()
                    if value and value:find(text, 1, true) then return true end
                end
            end
        end
        return false
    end
    assert(bodyHas(L["AH price"]) and bodyHas(L["Expected per 100 catches"]),
        "fishing zone detail missing AH price column or expected per 100 catches")

    -- 钓鱼渔获页：按价格排名在前，右侧显示价格排名与走势图
    main.db.modules.Workbench.fishing.view = "fish"
    R.Refresh()
    local fishOrder = {}
    for _, entry in ipairs(bench.entries) do
        if entry.item == 6291 or entry.item == 6289 or entry.item == 6303 then
            fishOrder[#fishOrder + 1] = entry.item
        end
    end
    assert(fishOrder[1] == 6291 and fishOrder[2] == 6289 and fishOrder[3] == 6303,
        "fish list not sorted by AH price rank")
    R.Select("ff:6291")
    assert(bench.trend:IsShown() and bench.trendItem == 6291, "fish detail should show trend chart for selected fish")
    assert(bench.stats[2].value:GetText():find("#1 / 3", 1, true), "fish detail header missing price rank #1 / 3")
    assert(bench.trendChart.drawnDots and bench.trendChart.drawnDots >= 3, "fish trend chart did not plot history points")

    -- 其他专业的练级、图纸、赚钱视角：选中配方显示走势图，选中路线总览或训练师隐藏走势图
    local tailor
    for _, prof in ipairs(main.Data.recipes or {}) do
        if prof.slug == "tailoring" then tailor = prof break end
    end
    local sampleRecipe
    for _, recipe in ipairs(tailor and tailor.recipes or {}) do
        if recipe.makes and recipe.skill and not recipe.nip then
            sampleRecipe = recipe
            break
        end
    end
    assert(sampleRecipe, "tailoring sample recipe not found")
    main.db.auctionPrices[key][tostring(sampleRecipe.makes)] = {
        m = 3000, h = { [tostring(today - 3)] = 2500, [tostring(today)] = 3000 }, l = {}, a = {},
    }
    R.OpenStandalone("tailoring")
    for _, view in ipairs({ "route", "sources", "profit" }) do
        main.db.modules.Workbench.panel.view = view
        if view == "profit" then
            main.db.modules.Workbench.profit.unlearned = true
        end
        R.Refresh()
        if view == "route" then
            R.Select("overview")
            assert(not bench.trend:IsShown(), "route overview should hide trend chart")
        end
        bench.pick[view] = "r:" .. sampleRecipe.id
        R.Refresh()
        assert(bench.trend:IsShown() and bench.trendItem == sampleRecipe.makes,
            "recipe detail in " .. view .. " view should show trend chart")
        assert(bench.trendChart.drawnDots and bench.trendChart.drawnDots >= 2,
            "recipe trend chart in " .. view .. " did not plot history")
    end
    -- 切换时间范围按钮（7 天 / 全部）
    bench.trendRange.buttons[7].scripts.OnClick(bench.trendRange.buttons[7])
    assert(main.db.modules.Workbench.panel.trendRange == 7, "trend range did not update to 7 days")
    bench.trendRange.buttons[0].scripts.OnClick(bench.trendRange.buttons[0])
    assert(main.db.modules.Workbench.panel.trendRange == 0, "trend range did not update to all")
    -- 训练师视角隐藏走势图
    main.db.modules.Workbench.panel.view = "trainers"
    R.Refresh()
    assert(not bench.trend:IsShown(), "trainers view should hide trend chart")

    bench.close.scripts.OnClick(bench.close)
    main.db.modules.Workbench.panel.view = "route"
    main.db.modules.Workbench.panel.trendRange = nil
    main.db.modules.Workbench.profit.unlearned = false
    main.db.auctionPrices = savedPrices
end)
check("catch window: pops up with a fishing pole, splits trips, compares these waters with yours", function()
    local R = main.modules.Workbench
    local F = R.Fishing
    local P = R.FishingPopup
    local L = main.L
    local serial, loot = 0, {}
    local saved = { GetSubZoneText, GetLootSourceInfo, GetNumLootItems, GetLootSlotLink, IsFishingLoot,
        GetInventoryItemID, C_Item.GetItemInfoInstant, C_Map.GetBestMapForUnit }
    local mapID, pole, subzone = 1411, false, ""
    GetSubZoneText = function() return subzone end
    GetLootSourceInfo = function() return ("GameObject-0-1-2-3-35591-%08X"):format(serial) end
    GetNumLootItems = function() return #loot end
    GetLootSlotLink = function(slot) return loot[slot] end
    IsFishingLoot = function() return true end
    GetInventoryItemID = function(_, slot) return slot == 16 and (pole and 6256 or 1234) or nil end
    C_Item.GetItemInfoInstant = function(id) return id, nil, nil, nil, nil, 2, id == 6256 and 20 or 7 end
    C_Map.GetBestMapForUnit = function() return mapID end
    local function catch(item)
        serial = serial + 1
        loot = { ("|cffffffff|Hitem:%d::::|h[Fish]|h|r"):format(item) }
        F.OnLootOpened()
    end
    main.charDB.fishing, main.charDB.fishingTrips = nil, nil
    main.db.modules.Workbench.fishingPopupWindow = nil
    -- 没拿鱼竿不弹出；拿起鱼竿弹出“本次”
    P.Update()
    assert(not (P.frame and P.frame:IsShown()), "catch window shown without a fishing pole")
    pole = true
    P.Update()
    assert(P.frame and P.frame:IsShown(), "catch window not shown with a fishing pole")
    assert(P.frame.summary:GetText():find(L["Your next catch starts a new trip. A trip ends by itself when you change zones or rest your rod for 15 minutes; start one yourself to keep it going until you end it."], 1, true),
        "empty trip does not explain how trips work")
    -- 自动分期：同一地图连续钓是一期；停竿超过 15 分钟、换地图都开新的一期
    catch(6303)
    catch(6303)
    catch(6356)
    local trips = F.Trips()
    assert(#trips == 1 and trips[1].n == 3 and trips[1].qty[6303] == 2 and not trips[1].manual, "catches not kept as one trip")
    assert(P.frame.rows[1]:IsShown() and P.frame.rows[1].item == 6303 and P.frame.rows[1].c:GetText():find(F.Rate(200 / 3), 1, true),
        "this trip's table does not show your rate")
    trips[1].last = trips[1].last - F.TRIP_GAP - 1
    catch(6303)
    assert(#trips == 2 and trips[2].n == 1, "a long rest does not start a new trip")
    mapID = 1413
    catch(6303)
    assert(#trips == 3 and trips[3].map == 1413, "changing zones does not start a new trip")
    -- 手动开的一期跨地图也不断，直到玩家结束
    P.frame.start.scripts.OnClick(P.frame.start)
    assert(#trips == 4 and trips[4].manual, "manual trip not started")
    mapID = 1411
    catch(6303)
    trips[4].last = trips[4].last - F.TRIP_GAP - 1
    catch(6356)
    assert(#trips == 4 and trips[4].n == 2, "a manual trip was split by zone or time")
    P.frame.stop.scripts.OnClick(P.frame.stop)
    assert(trips[4].ended and not F.ActiveTrip(1411), "manual trip not ended")
    catch(6303)
    assert(#trips == 5, "a catch after ending does not start a new trip")
    -- 本水域：标准几率表全列出，没钓到的也在，且标准几率在旁边（在杜隆塔尔主水域钓过，森金村还没钓过）
    main.db.modules.Workbench.fishingPopupWindow.view = "zone"
    P.Refresh()
    assert(P.frame.rows[1].item == 6303 and P.frame.rows[1].d:GetText():find("98%", 1, true), "these waters lack your catches")
    subzone = "森金村"
    P.Refresh()
    local standard, uncaught = false, false
    for _, row in ipairs(P.frame.rows) do
        if row:IsShown() then
            if (row.d:GetText() or ""):find("58.8%", 1, true) then standard = true end
            if row.b:GetText() and row.b:GetText():find("-", 1, true) then uncaught = true end
        end
    end
    assert(standard and uncaught, "these waters view lacks the standard table or uncaught items")
    -- 历次：新的在前，点开看明细，再返回
    main.db.modules.Workbench.fishingPopupWindow.view = "history"
    P.Refresh()
    assert(P.frame.rows[1]:IsShown() and P.frame.rows[1].c:GetText() == "1" and P.frame.rows[2].c:GetText() == "2",
        "past trips not listed newest first")
    P.frame.rows[2].onClick()
    assert(P.frame.back:IsShown() and P.frame.summary:GetText():find(L["started by you"], 1, true), "past trip detail not shown")
    P.frame.back.scripts.OnClick(P.frame.back)
    assert(not P.frame.back:IsShown(), "back button does not return to past trips")
    -- 关掉后不再弹出，换下再拿起鱼竿又弹出；关闭设置后不显示
    P.frame.close.scripts.OnClick(P.frame.close)
    P.Update()
    assert(not P.frame:IsShown(), "dismissed catch window came back")
    pole = false
    P.Update()
    pole = true
    P.Update()
    assert(P.frame:IsShown(), "catch window not shown after equipping the pole again")
    main.db.modules.Workbench.fishingPopup = false
    P.Update()
    assert(not P.frame:IsShown(), "catch window shown with the setting off")
    main.db.modules.Workbench.fishingPopup = true
    pole = false
    P.Update()
    main.charDB.fishing, main.charDB.fishingTrips = nil, nil
    main.db.modules.Workbench.fishingPopupWindow = nil
    GetSubZoneText, GetLootSourceInfo, GetNumLootItems, GetLootSlotLink, IsFishingLoot,
        GetInventoryItemID, C_Item.GetItemInfoInstant, C_Map.GetBestMapForUnit = unpack(saved, 1, 8)
end)
check("world map: profession trainers for your professions, the next rank stands out", function()
    local provider = WorldMapFrame.providers[6]
    assert(provider, "trainer provider not added")
    local alchemy
    for _, profession in ipairs(main.Data.professions) do
        if profession.slug == "alchemy" then alchemy = profession end
    end
    -- 部落玩家：找一张有中级炼金训练师（部落或中立、有坐标）的地图
    local mapID
    for _, trainer in ipairs(alchemy.trainers) do
        if trainer.rank == "journeyman" and trainer.x and trainer.faction ~= "A" then mapID = mapID or trainer.map end
    end
    assert(mapID, "no horde journeyman alchemy trainer in the data")
    local map = provider:GetMap()
    local savedMap = map.GetMapID
    map.GetMapID = function() return mapID end
    local function pinsOf()
        provider:RefreshAllData()
        local list = {}
        for _, pin in ipairs(pins) do
            if pin.template == "WowHandbookTrainerPinTemplate" then tinsert(list, pin) end
        end
        return list
    end
    GetProfessions = function() return 1 end
    local learned = false
    GetProfessionInfo = function() if learned then return "Alchemy", nil, 60, 75, 0, 0, 171 end end
    assert(#pinsOf() == 0, "trainers shown without any profession")
    learned = true
    local list = pinsOf()
    assert(#list > 0, "no alchemy trainer pins")
    local nextPin
    for _, pin in ipairs(list) do
        assert(pin.whLines[2]:find(main.Name(alchemy.name), 1, true), "a non-alchemy trainer is shown")
        assert(tostring(pin.whTexture.texture):find("trade_alchemy$"), "trainer pin does not use the profession icon")
        if pin.alpha == 1 then nextPin = pin end
    end
    assert(nextPin, "the journeyman trainer (next rank) is not highlighted")
    waypoint = nil
    nextPin:OnMouseClickAction("LeftButton")
    assert(waypoint, "clicking a trainer should set a waypoint")
    main.db.modules.WorldMap.trainerPins = "all"
    assert(#pinsOf() >= #list, "all professions shows fewer trainers")
    main.db.modules.WorldMap.trainerPins = "off"
    assert(#pinsOf() == 0, "trainers shown while turned off")
    main.db.modules.WorldMap.trainerPins = nil
    provider:RemoveAllData()
    map.GetMapID = savedMap
    GetProfessions, GetProfessionInfo = nil, nil
end)
check("world map: class trainers of your class, spells to train now in the tooltip", function()
    local W = main.modules.WorldMap
    local provider = WorldMapFrame.providers[7]
    assert(provider, "class trainer provider not added")
    -- 法师（部落）：找一张有本阵营或中立、带坐标的法师训练师与传送门训练师的地图
    local mapID
    local count = {}
    for _, trainer in ipairs(main.Data.classTrainers.mage) do
        if trainer.x and trainer.faction ~= "A" then
            count[trainer.map] = count[trainer.map] or { plain = 0, portal = 0 }
            if trainer.kind == "portal" then count[trainer.map].portal = count[trainer.map].portal + 1
            else count[trainer.map].plain = count[trainer.map].plain + 1 end
        end
    end
    for id, c in pairs(count) do if c.plain > 0 and c.portal > 0 then mapID = id end end
    assert(mapID, "no horde map with both mage and portal trainers")
    local map = provider:GetMap()
    local savedMap = map.GetMapID
    map.GetMapID = function() return mapID end
    local function pinsOf()
        provider:RefreshAllData()
        local list = {}
        for _, pin in ipairs(pins) do
            if pin.template == "WowHandbookClassTrainerPinTemplate" then tinsert(list, pin) end
        end
        return list
    end
    local list = pinsOf()
    assert(#list == #W.ClassTrainersForMap(mapID) and #list == count[mapID].plain + count[mapID].portal,
        ("%d class trainer pins on the map"):format(#list))
    local plain, portal
    for _, pin in ipairs(list) do
        local texture = tostring(pin.whTexture.texture)
        if texture:find("ClassIcon_Mage$") then plain = plain or pin end
        if texture:find("Spell_Arcane_PortalIronForge$") then portal = portal or pin end
        for _, trainer in ipairs(main.Data.classTrainers.warrior) do
            assert(pin.whLines[1] ~= main.Name(trainer.name), "a warrior trainer is shown to a mage")
        end
    end
    assert(plain and portal, "mage trainer or portal trainer icon is wrong")
    local spellsLine = plain.whLines[3]
    assert(spellsLine:find(main.L["Nothing new to train yet"], 1, true) or spellsLine:find("%d"),
        "mage trainer tooltip has no spells-to-train line")
    waypoint = nil
    plain:OnMouseClickAction("LeftButton")
    assert(waypoint, "clicking a class trainer should set a waypoint")
    main.db.modules.WorldMap.classTrainerPins = false
    assert(#pinsOf() == 0, "class trainers shown while turned off")
    main.db.modules.WorldMap.classTrainerPins = true
    provider:RemoveAllData()
    map.GetMapID = savedMap
end)
check("world map: transmogrifiers of your faction, off switch, waypoint on click", function()
    local W = main.modules.WorldMap
    local provider = WorldMapFrame.providers[8]
    assert(provider, "transmogrifier provider not added")
    assert(#main.Data.transmogrifiers == 3, "expected the three transmogrifiers")
    local savedFaction = main.PlayerFaction
    local map = provider:GetMap()
    local savedMap = map.GetMapID
    local function pinsOf(mapID)
        map.GetMapID = function() return mapID end
        provider:RefreshAllData()
        local list = {}
        for _, pin in ipairs(pins) do
            if pin.template == "WowHandbookTransmogPinTemplate" then tinsert(list, pin) end
        end
        return list
    end
    main.PlayerFaction = function() return "A" end
    local stormwind = pinsOf(1453)
    assert(#stormwind == 1 and stormwind[1].whLines[1] == "Fyrenz Vishonar", "Stormwind transmogrifier missing for the Alliance")
    assert(#pinsOf(1454) == 0, "an Alliance player sees the Orgrimmar transmogrifier")
    assert(#pinsOf(1416) == 1, "Dalaran transmogrifier missing for the Alliance")
    main.PlayerFaction = function() return "H" end
    assert(#pinsOf(1453) == 0 and #pinsOf(1416) == 0, "a Horde player sees Alliance transmogrifiers")
    local orgrimmar = pinsOf(1454)
    assert(#orgrimmar == 1 and orgrimmar[1].whLines[1] == "Mon'ye" and orgrimmar[1].whLines[2] == main.L["Transmogrifier"],
        "Orgrimmar transmogrifier tooltip is wrong")
    waypoint = nil
    orgrimmar[1]:OnMouseClickAction("LeftButton")
    assert(waypoint, "clicking a transmogrifier should set a waypoint")
    main.db.modules.WorldMap.transmogPins = false
    assert(#pinsOf(1454) == 0, "transmogrifiers shown while turned off")
    main.db.modules.WorldMap.transmogPins = nil
    provider:RemoveAllData()
    map.GetMapID = savedMap
    main.PlayerFaction = savedFaction
end)
check("world map: riding trainers of your faction, your race marked, Skyborne for both, off switch", function()
    local W = main.modules.WorldMap
    local provider = WorldMapFrame.providers[11]
    assert(provider, "riding trainer provider not added")
    assert(#main.Data.ridingTrainers == 9, "expected eight racial riding trainers and the Skyborne one")
    local savedFaction, savedRace = main.PlayerFaction, UnitRace
    local map = provider:GetMap()
    local savedMap = map.GetMapID
    local function pinsOf(mapID)
        map.GetMapID = function() return mapID end
        provider:RefreshAllData()
        local list = {}
        for _, pin in ipairs(pins) do
            if pin.template == "WowHandbookRidingTrainerPinTemplate" then tinsert(list, pin) end
        end
        return list
    end
    main.PlayerFaction = function() return "H" end
    UnitRace = function() return "Orc", "Orc" end
    local orgrimmar = pinsOf(1454)
    assert(#orgrimmar == 1 and orgrimmar[1].whLines[1] == main.Name({ enUS = "Kildar", zhCN = "基尔达" }) and orgrimmar[1].whLines[2] == main.L["Riding trainer"],
        "Orgrimmar riding trainer missing for the Horde")
    assert(orgrimmar[1].whLines[3]:find(main.L["Your race's riding trainer"], 1, true), "own race not marked")
    local tirisfal = pinsOf(1420)
    assert(#tirisfal == 1 and tirisfal[1].whLines[3]:find(main.L["Other races need Exalted reputation with this race first"], 1, true),
        "other races' trainers should mention the reputation")
    assert(#pinsOf(1429) == 0, "a Horde player sees the Alliance riding trainer")
    local skyborne = pinsOf(2521)
    assert(#skyborne == 1 and skyborne[1].whLines[3] == main.L["Click to set a waypoint here."], "Skyborne trainer for the Horde")
    main.PlayerFaction = function() return "A" end
    assert(#pinsOf(2521) == 1 and #pinsOf(1426) == 2 and #pinsOf(1454) == 0, "Alliance trainers wrong")
    waypoint = nil
    pinsOf(1429)[1]:OnMouseClickAction("LeftButton")
    assert(waypoint, "clicking a riding trainer should set a waypoint")
    main.db.modules.WorldMap.ridingTrainerPins = false
    assert(#pinsOf(1429) == 0 and #W.RidingTrainersForMap(1429) == 0, "riding trainers shown while turned off")
    main.db.modules.WorldMap.ridingTrainerPins = nil
    provider:RemoveAllData()
    map.GetMapID = savedMap
    main.PlayerFaction, UnitRace = savedFaction, savedRace
end)
check("world map: zeppelin and boat pins show the next stop, loops the next two", function()
    local provider = WorldMapFrame.providers[9]
    assert(provider, "transport provider not added")
    local savedFaction, savedTaxi = main.PlayerFaction, C_TaxiMap.GetTaxiNodesForMap
    local function name(id) return main.Transport.HubName(id) end
    local map = provider:GetMap()
    local savedMap = map.GetMapID
    local function pinsOf(mapID)
        map.GetMapID = function() return mapID end
        provider:RefreshAllData()
        local list = {}
        for _, pin in ipairs(pins) do
            if pin.template == "WowHandbookTransportPinTemplate" then tinsert(list, pin) end
        end
        return list
    end
    C_TaxiMap.GetTaxiNodesForMap = function(mapID)
        if mapID == 1437 then
            return { { nodeID = 7, position = { GetXY = function() return 0.10, 0.60 end } } }
        elseif mapID == 1439 then
            return { { nodeID = 26, position = { GetXY = function() return 0.35, 0.45 end } } }
        elseif mapID == 1424 then
            return { { nodeID = 14, position = { GetXY = function() return 0.50, 0.50 end } } }
        end
        return {}
    end
    main.PlayerFaction = function() return "H" end
    local durotar = pinsOf(1411)
    assert(#durotar == 1, "Orgrimmar zeppelin tower missing for the Horde")
    local zeppelin = main.L["%s (zeppelin)"]
    assert(durotar[1].whLines[1] == zeppelin:format(name("orgrimmar") .. " → " .. name("undercity"))
        and durotar[1].whLines[2] == zeppelin:format(name("orgrimmar") .. " → " .. name("gromgol")),
        "a two-stop zeppelin line should only name its other end: " .. table.concat(durotar[1].whLines, " | "))
    assert(#pinsOf(1437) == 0, "a Horde player sees Alliance boats")
    main.PlayerFaction = function() return "A" end
    assert(#pinsOf(1411) == 0, "an Alliance player sees Horde zeppelins")
    local wetlands = pinsOf(1437)
    assert(#wetlands == 2, "Menethil Harbor needs one pin per berth (Theramore, Southshore ferry), got " .. #wetlands)
    local byText = {}
    for _, pin in ipairs(wetlands) do
        local text = table.concat(pin.whLines, "\n")
        if text:find(name("theramore"), 1, true) then byText.theramore = { pin = pin, text = text } end
        if text:find(" → " .. name("southshore") .. " → " .. name("auberdine"), 1, true) then
            byText.loop = { pin = pin, text = text }
        end
    end
    assert(byText.theramore and byText.loop, "a Menethil berth is missing a destination")
    assert(not byText.loop.text:find(name("auberdine") .. " → " .. name("menethil"), 1, true), "the loop named more than two stops")
    local direct = main.L["%s (boat)"]:format(name("menethil") .. " → " .. name("auberdine"))
    assert(not byText.loop.text:find(direct, 1, true),
        "Menethil Harbor has no direct boat to Auberdine, only the loop through Southshore")
    for _, entry in pairs(byText) do
        assert(not entry.text:find(main.L["Position is approximate."], 1, true),
            "a berth with recorded coordinates must not say it is approximate")
    end
    local berthSpots = {}
    for _, entry in ipairs(main.Transport.HubsForMap(1437, "A")) do
        berthSpots[("%.1f:%.1f"):format(entry.spot.x, entry.spot.y)] = true
    end
    assert(berthSpots["5.0:63.5"] and berthSpots["4.6:57.1"], "berth coordinates not used")
    assert(#pinsOf(1439) == 3, "Auberdine needs one pin per berth (Menethil, Rut'theran, Stormwind)")
    local zephras = pinsOf(2521)
    assert(#zephras == 1 and zephras[1].whLines[1] == main.L["%s (zeppelin)"]:format(name("zephras") .. " → " .. name("dalaran")),
        "an Alliance player on Zephras Isle should see only the airship to Dalaran")
    assert(#pinsOf(1416) == 1 and #pinsOf(1412) == 0, "the Dalaran landing is Alliance, Thunder Bluff's is Horde")
    main.PlayerFaction = function() return "H" end
    zephras = pinsOf(2521)
    assert(#zephras == 1 and zephras[1].whLines[1]:find(name("thunderbluff"), 1, true) and #pinsOf(1412) == 1,
        "a Horde player on Zephras Isle should see only the airship to Thunder Bluff")
    main.PlayerFaction = function() return "A" end
    for _, pin in ipairs(wetlands) do
        assert(tostring(pin.whTexture.texture):find("TransportShipBlue$"), "an Alliance boat berth should be a blue ship")
    end
    local savedTexture = C_Texture
    C_Texture = { GetAtlasInfo = function(atlas) return atlas:find("^TaxiNode_Continent_") and { width = 32 } or nil end }
    local native = {}
    main.Transport.ApplyIcon({ SetAtlas = function(_, atlas) native.atlas = atlas end },
        main.Transport.HubsForMap(1437, "A")[1])
    local neutralAtlas = main.Transport.IconAtlas({ kind = "dock", lines = { { faction = "A" }, {} } })
    local hordeAtlas = main.Transport.IconAtlas({ kind = "zeppelin", lines = { { faction = "H" } } })
    C_Texture = savedTexture
    assert(native.atlas == "TaxiNode_Continent_Alliance", "an Alliance berth should use the client's blue travel icon")
    assert(neutralAtlas == "TaxiNode_Continent_Neutral" and hordeAtlas == "TaxiNode_Continent_Horde",
        "travel icon colours should follow the faction")
    assert(main.Transport.IconAtlas({ kind = "dock", lines = { {} } }) == nil,
        "without the client atlas the drawn icons are the fallback")
    local neutral = main.Transport.IconTexture({ kind = "dock", lines = { { faction = "A" }, {} } })
    assert(neutral:find("TransportShipGold$"), "a berth any faction can use should be gold")
    assert(main.Transport.IconTexture({ kind = "zeppelin", lines = { { faction = "H" } } }):find("TransportZeppelinRed$"),
        "a Horde zeppelin tower should be a red zeppelin")
    assert(not table.concat(pinsOf(1424)[1].whLines, "\n"):find(main.L["Position is approximate."], 1, true),
        "Southshore has a measured position")
    local southshoreHub = main.Data.transport.hubs.southshore
    local savedX, savedY = southshoreHub.x, southshoreHub.y
    southshoreHub.x, southshoreHub.y = nil, nil
    local southshore = pinsOf(1424)
    southshoreHub.x, southshoreHub.y = savedX, savedY
    assert(#southshore == 1, "Southshore landing missing")
    assert(table.concat(southshore[1].whLines, "\n"):find(main.L["Position is approximate."], 1, true),
        "a landing without recorded coordinates must say it is approximate")
    main.db.modules.WorldMap.transportPins = false
    assert(#pinsOf(1437) == 0, "transport pins shown while turned off")
    main.db.modules.WorldMap.transportPins = nil
    provider:RemoveAllData()
    map.GetMapID = savedMap
    C_TaxiMap.GetTaxiNodesForMap = savedTaxi
    main.PlayerFaction = savedFaction
end)
check("transport: place names come from the client by area id, with the data's own names as fallback", function()
    local saved = C_Map.GetAreaInfo
    C_Map.GetAreaInfo = function(id) return id == 150 and "Client Menethil" or nil end
    assert(main.Transport.HubName("menethil") == "Client Menethil", "the client name is not used")
    assert(main.Transport.HubName("orgrimmar") == main.Name(main.Data.transport.hubs.orgrimmar.name),
        "a missing client name must fall back to the data name")
    C_Map.GetAreaInfo = saved
    -- 没有区域编号的枢纽（泽风岛、达拉然一端）用数据自带的中英文名
    for id, hub in pairs(main.Data.transport.hubs) do
        assert(hub.area or (hub.name and hub.name.enUS and hub.name.zhCN), "hub " .. id .. " has neither an area id nor names")
    end
    assert(main.Transport.HubName("zephras") == main.Name(main.Data.transport.hubs.zephras.name),
        "a hub without an area id should use its data name")
end)
check("world map: zone paths point toward the neighbour, rotate by direction and follow the switch", function()
    local provider = WorldMapFrame.providers[10]
    assert(provider, "path provider not added")
    local map = provider:GetMap()
    local savedMap, savedInfo = map.GetMapID, C_Map.GetMapInfo
    C_Map.GetMapInfo = function(id) return { name = "Map" .. id } end
    local function pinsOf(mapID)
        map.GetMapID = function() return mapID end
        provider:RefreshAllData()
        local list = {}
        for _, pin in ipairs(pins) do
            if pin.template == "WowHandbookPathPinTemplate" then tinsert(list, pin) end
        end
        return list
    end
    -- 灰谷（1440）通往石爪山脉（1442）：数据里方向为左下，逆时针 225 度
    local ashenvale, found = pinsOf(1440), nil
    assert(#ashenvale >= 5, "Ashenvale has several paths, got " .. #ashenvale)
    for _, pin in ipairs(ashenvale) do
        if pin.whLines[1] == main.L["Path to %s"]:format("Map1442") then found = pin end
    end
    assert(found, "the path from Ashenvale to Stonetalon is missing")
    assert(found.whAngle == 225, "wrong direction for Ashenvale to Stonetalon: " .. tostring(found.whAngle))
    assert(math.abs(found.whTexture.rotation - math.rad(225)) < 1e-9, "the arrow texture is not rotated")
    assert(tostring(found.whTexture.texture):find("PathArrow$"), "paths use the gold arrow")
    -- 首都出口与入口也有，提示用词不同
    local orgrimmar = pinsOf(1454)
    local toDurotar
    for _, pin in ipairs(orgrimmar) do
        if pin.whLines[1] == main.L["Exit to %s"]:format("Map1411") then toDurotar = pin end
    end
    assert(toDurotar and toDurotar.whAngle == 270, "Orgrimmar exit to Durotar missing or not pointing down")
    local durotar = pinsOf(1411)
    local entrance
    for _, pin in ipairs(durotar) do
        if pin.whLines[1] == main.L["Entrance to %s"]:format("Map1454") then entrance = pin end
    end
    assert(entrance, "Durotar entrance to Orgrimmar missing")
    -- 一个路口通往两张地图：多一行
    local winterspring = pinsOf(1452)
    local both
    for _, pin in ipairs(winterspring) do
        if pin.whLines[2] then both = pin end
    end
    assert(both and both.whLines[2] == main.L["Also leads to %s"]:format("Map1448"), "a path to two zones names both")
    main.db.modules.WorldMap.pathPins = false
    assert(#pinsOf(1440) == 0, "paths shown while turned off")
    main.db.modules.WorldMap.pathPins = nil
    provider:RemoveAllData()
    map.GetMapID, C_Map.GetMapInfo = savedMap, savedInfo
end)
check("spirit healers: game list and plugin data are merged, same spot drawn once", function()
    local W = main.modules.WorldMap
    local saved = C_DeathInfo
    -- 游戏只给湿地米奈希尔港附近的一个墓地（坐标与插件数据略有出入）
    C_DeathInfo = { GetGraveyardsForMap = function(mapID)
        if mapID == 1437 then
            return { { name = "Menethil Harbor", position = { GetXY = function() return 0.112, 0.436 end } } }
        end
        return {}
    end }
    local spots = W.GraveyardsForMap(1437)
    C_DeathInfo = saved
    assert(#spots == 2, ("expected 2 spirit healers in the Wetlands, got %d"):format(#spots))
    assert(spots[1][3] == "Menethil Harbor", "game graveyard not first")
    -- 湿地中部的灵魂医者（坐标随实测数据微调，按大致位置判断）
    assert(math.abs(spots[2][1] - 49.3) < 1 and math.abs(spots[2][2] - 41.8) < 1, "central Wetlands spirit healer missing")
end)
check("world map: native-style flight pins", function()
    assert(WorldMapFrame.provider, "data provider not added")
    WorldMapFrame.provider:RefreshAllData()
    assert(#pins == 2, "expected 2 pins for a Horde player, got " .. #pins)
    assert(pins[1].template == "WowHandbookFlightPinTemplate" and pins[1].poiInfo.name == "Crossroads")
    assert(pins[2].poiInfo.isUndiscovered and pins[2].poiInfo.description == "Undiscovered flight point")
end)
check("world map: tower and druid-only flight nodes are not drawn", function()
    local savedTaxi, savedClass = C_TaxiMap.GetTaxiNodesForMap, playerClass
    local function node(id)
        return { nodeID = id, faction = 0, position = { GetXY = function() return 0.5, 0.5 end } }
    end
    C_TaxiMap.GetTaxiNodesForMap = function() return { node(62), node(68), node(84), node(85), node(86), node(87) } end
    local function drawn()
        WorldMapFrame.provider:RefreshAllData()
        local ids = {}
        for _, pin in ipairs(pins) do
            if pin.template == "WowHandbookFlightPinTemplate" then tinsert(ids, pin.poiInfo.nodeID) end
        end
        return table.concat(ids, ",")
    end
    playerClass = { "Warrior", "WARRIOR" }
    assert(drawn() == "68", "warrior sees " .. drawn())
    playerClass = { "Druid", "DRUID" }
    assert(drawn() == "62,68", "druid sees " .. drawn())
    C_TaxiMap.GetTaxiNodesForMap, playerClass = savedTaxi, savedClass
    WorldMapFrame.provider:RefreshAllData()
end)
check("world map: full map draws only unexplored areas", function()
    local overlays = main.Data.mapOverlays[1413]
    assert(overlays and #overlays > 1, "no overlay data for 1413")
    local first = overlays[1]
    C_MapExplorationInfo = { GetExploredMapTextures = function()
        return { { offsetX = first[3], offsetY = first[4] } }
    end }
    local revealProvider = WorldMapFrame.providers[2]
    assert(revealProvider, "reveal provider not added")
    local created = 0
    local canvas = WorldMapFrame.ScrollContainer
    local originalCreate = CreateFrame
    CreateFrame = function(...)
        local frame = originalCreate(...)
        local originalTexture = frame.CreateTexture
        frame.CreateTexture = function(...)
            created = created + 1
            return originalTexture(...)
        end
        return frame
    end
    local ok, err = pcall(function() revealProvider:RefreshAllData() end)
    CreateFrame = originalCreate
    assert(ok, err)
    local expected = 0
    for index = 2, #overlays do
        expected = expected + (#overlays[index] - 4)
    end
    assert(created == expected, ("expected %d unexplored tiles, drew %d"):format(expected, created))
    assert(canvas)
end)
check("world map: dungeon map inside an instance (client art, fan map floors, toggle)", function()
    local provider
    for _, candidate in ipairs(WorldMapFrame.providers) do
        if rawget(candidate, "OnCanvasSizeChanged") then provider = candidate end
    end
    assert(provider, "instance map provider not added")
    local saved = { GetInstanceInfo, C_Map.GetBestMapForUnit, MapUtil, provider.GetMap }
    -- 地图本身是框架（选层与切换按钮挂在它上面），其余方法与其他图层用的假地图相同
    local map = CreateFrame("Frame")
    for key, value in pairs(fakeMap) do map[key] = value end
    local clickHandler
    map.AddCanvasClickHandler = function(_, handler) clickHandler = handler end
    map.GetCanvasContainer = function() return WorldMapFrame.ScrollContainer end
    local topPin = CreateFrame("Frame")
    topPin:SetFrameLevel(40)
    map.EnumerateAllPins = function()
        local done = false
        return function() if not done then done = true return topPin end end
    end
    provider.GetMap = function() return map end
    MapCanvasDataProviderMixin.OnAdded = function(self, owner) self.owningMap = owner end
    provider:OnAdded(map)
    MapCanvasDataProviderMixin.OnAdded = nil
    assert(clickHandler, "no canvas click handler")
    -- 客户端给得出玩家地图：不插手
    provider:RefreshAllData()
    local module = main.modules.InstanceMap
    local function artFrame()
        for _, frame in ipairs(allFrames) do
            if rawget(frame, "tiles") and rawget(frame, "content") then return frame end
        end
    end
    assert(not (artFrame() and artFrame().shown), "dungeon map drawn while the client has a player map")
    -- 怒焰裂谷：客户端没有副本地图，大地图退回世界地图
    C_Map.GetBestMapForUnit = function() return nil end
    MapUtil = { GetDisplayableMapForPlayer = function() return 1413 end }
    provider:RefreshAllData()
    local art = assert(artFrame(), "no dungeon map frame")
    assert(art.shown, "dungeon map not shown in Ragefire Chasm")
    assert(art:GetFrameLevel() > 40, "dungeon map below the world map pins")
    local floor = main.Data.instanceMaps[389].floors[1]
    assert(#floor.textures == 12 and art.tiles[1].texture == floor.textures[1], "client floor tiles not drawn")
    assert(not art.credit.shown, "credit shown for client art")
    assert(clickHandler(map, "LeftButton", 0.5, 0.5) == true, "canvas click not consumed over the dungeon map")
    local controls
    for _, frame in ipairs(allFrames) do
        if rawget(frame, "toggle") and rawget(frame, "dropdown") then controls = frame end
    end
    assert(controls and controls.shown and controls.toggle:GetText() == main.L["Show world map"], "no world map toggle")
    assert(not controls.dropdown.shown, "floor selector shown for a single-floor dungeon")
    -- 切到世界地图，再切回来
    controls.toggle:Click()
    assert(not art.shown and controls.toggle:GetText() == main.L["Show dungeon map"], "toggle did not hide the dungeon map")
    assert(not clickHandler(map, "LeftButton", 0.5, 0.5), "canvas click consumed over the world map")
    controls.toggle:Click()
    assert(art.shown, "toggle did not bring the dungeon map back")
    -- 玩家自制地图（两层，可选层，署名作者）：随插件分发前要作者授权，数据里暂时没有，这里放一份示例
    assert(not main.Data.instanceMaps[2959], "fan-made maps must not ship until the author confirms permission")
    local function fanFloor(name, label)
        return { width = 1024, height = 690, tile = 512, columns = 2, label = label,
            textures = { name .. "-1", name .. "-2", name .. "-3", name .. "-4" } }
    end
    main.Data.instanceMaps[2959] = { artist = "Santiago Reyes",
        floors = { fanFloor("city-1", "City"), fanFloor("city-2", "Underbelly") } }
    GetInstanceInfo = function() return "City of Dalaran", "party", 1, "", 5, 0, false, 2959 end
    provider:RefreshAllData()
    assert(controls.dropdown.shown and controls.dropdown.generator, "no floor selector for Dalaran")
    assert(art.credit.shown and art.credit:GetText():find("Santiago Reyes", 1, true), "fan map not credited")
    local radios = {}
    controls.dropdown.generator(controls.dropdown, { CreateRadio = function(_, label, isSelected, setSelected, index)
        tinsert(radios, { label = label, isSelected = isSelected, setSelected = setSelected, index = index })
    end })
    assert(#radios == 2 and radios[2].label == main.L["Underbelly"] and radios[1].isSelected(1), "floor menu wrong")
    radios[2].setSelected(2)
    local underbelly = main.Data.instanceMaps[2959].floors[2]
    assert(art.tiles[1].texture == underbelly.textures[1], "floor 2 not drawn")
    assert(module.SelectedFloor(2959, main.Data.instanceMaps[2959]) == 2, "floor choice not kept")
    -- 换到别的地图（导航栏）：副本地图隐藏
    map.GetMapID = function() return 1411 end
    provider:RefreshAllData()
    assert(not art.shown and not controls.shown, "dungeon map still shown on another map")
    -- 离开副本
    map.GetMapID = fakeMap.GetMapID
    GetInstanceInfo = function() return "Durotar", "none", 0, "", 0, 0, false, 1 end
    provider:RefreshAllData()
    assert(not art.shown, "dungeon map shown outside an instance")
    GetInstanceInfo, C_Map.GetBestMapForUnit, MapUtil, provider.GetMap = saved[1], saved[2], saved[3], saved[4]
    main.Data.instanceMaps[2959] = nil
end)
check("world map: level range under the native zone name", function()
    main.Data.zones[1411] = main.Data.zones[1411] or { levels = { 1, 10 } }
    areaLabel:SetLabel(3, "Durotar", nil)
    local info = areaLabel.labelInfoByType[3]
    assert(info.description and info.description:find("1%-10"), "no level in description: " .. tostring(info.description))
end)
check("entrance button marks and opens the world map", function()
    main.Waypoints:ShowOnMap(1454, 52.9, 48.8, "Ragefire Chasm")
    assert(openedMap == 1454, "world map not opened")
end)
check("loot filter: categories, armor types and class usability", function()
    local F = main.ItemFilter
    local fake = {
        [901] = { "INVTYPE_CHEST", 4, 4 },   -- 板甲
        [902] = { "INVTYPE_2HWEAPON", 2, 10 }, -- 法杖
        [903] = { "INVTYPE_FINGER", 4, 0 },  -- 戒指
        [904] = { "", 12, 0 },               -- 任务物品
        [905] = { "INVTYPE_CLOAK", 4, 1 },   -- 披风
    }
    local original = C_Item.GetItemInfoInstant
    C_Item.GetItemInfoInstant = function(id)
        local f = fake[id]
        return id, "", "", f[1], 0, f[2], f[3]
    end
    local ok, err = pcall(function()
        local all = { category = "all", armor = "all" }
        assert(not F.Matches(901, { class = "WARLOCK", category = "all", armor = "all" }), "warlocks cannot wear plate")
        assert(F.Matches(901, { class = "WARRIOR", category = "all", armor = "all" }))
        assert(F.Matches(902, { class = "WARLOCK", category = "weapon", armor = "all" }))
        assert(not F.Matches(902, { class = "ROGUE", category = "all", armor = "all" }), "rogues cannot use staves")
        assert(F.Matches(903, all) and F.Matches(904, all))
        assert(not F.Matches(904, { category = "armor", armor = "all" }))
        assert(F.Matches(901, { category = "armor", armor = "plate" }))
        assert(not F.Matches(903, { category = "armor", armor = "plate" }))
        assert(F.Matches(905, { class = "WARRIOR", category = "armor", armor = "accessory" }), "cloaks count as accessories")
    end)
    C_Item.GetItemInfoInstant = original
    assert(ok, err)
end)
check("loot filters only show on the loot tab", function()
    local D = main.modules.Dungeons
    local shown = {}
    local bar
    assert(D:Select(1, "loot"))
    bar = D.page and D.page.detail and D.page.detail.lootFilters
    assert(bar, "detail page not created")
    shown.loot = bar:IsShown()
    assert(D:Select(1, "quests"))
    shown.quests = bar:IsShown()
    assert(shown.loot and not shown.quests, "filter bar visible on the quest tab")
end)
check("quest list: compact status icons and chain progress, names never run under the tags", function()
    local D = main.modules.Dungeons
    local deadmines
    for _, d in ipairs(main.Data.dungeons) do if d.slug == "deadmines" then deadmines = d end end
    local savedFaction = UnitFactionGroup
    UnitFactionGroup = function() return "Alliance" end
    local entries = D.QuestEntries(deadmines)
    UnitFactionGroup = savedFaction
    local chainRow
    for _, entry in ipairs(entries) do
        if entry.id == 92753 then chainRow = entry end
        if entry.tags and not entry.divider then
            assert(not entry.tags:find(main.L["Chain"], 1, true), "chain word still in the tags: " .. entry.tags)
            for _, word in ipairs({ "Ready to pick up", "Needs earlier quests", "Level too low", "Accepted", "Completed" }) do
                assert(not entry.tags:find(main.L[word], 1, true), "status word still in the tags: " .. entry.tags)
            end
        end
    end
    assert(chainRow and chainRow.tags:find("%d+/10"), "chain progress not compact: " .. tostring(chainRow and chainRow.tags))
    -- 列表行：名字的右边界是右侧标签，不是写死的宽度
    local list = main.UI:List(CreateFrame("Frame"), 22, function() end)
    list:SetData({ { id = 1, text = "A very long quest name that would run under the tags", tags = "4/10" } })
    local row
    for _, f in ipairs(allFrames) do
        if rawget(f, "label") and rawget(f, "tags") and f.label.text == "A very long quest name that would run under the tags" then row = f end
    end
    assert(row and row.label.relativeTo == row.tags, "list label is not bounded by the tags")
end)
check("quest list: an expanded chain keeps the dungeon quest on top and lists it again as the last step", function()
    local D = main.modules.Dungeons
    local deadmines
    for _, d in ipairs(main.Data.dungeons) do if d.slug == "deadmines" then deadmines = d end end
    local savedFaction = UnitFactionGroup
    UnitFactionGroup = function() return "Alliance" end
    D.questState.expanded[92753] = true
    local entries = D.QuestEntries(deadmines)
    D.questState.expanded[92753] = nil
    local collapsed = D.QuestEntries(deadmines)
    UnitFactionGroup = savedFaction
    local _, chain = D.Classify(92753)
    local owner
    for i, entry in ipairs(entries) do
        if entry.id == 92753 then owner = i end
    end
    assert(owner and entries[owner].chainOwner == 92753, "dungeon quest header row missing")
    for i, stepID in ipairs(chain) do
        assert(entries[owner + i].step == stepID, "chain step out of order at " .. i)
    end
    assert(entries[owner + #chain].step == 92753, "dungeon quest is not the last step")
    for _, entry in ipairs(collapsed) do
        assert(not (entry.step and tostring(entry.id):find(":92753:", 1, true)), "collapsed chain still shows steps")
    end
end)
check("quest list: flat, no quest shown twice", function()
    local D = main.modules.Dungeons
    for _, dungeon in ipairs(main.Data.dungeons) do
        local entries, info = D.QuestEntries(dungeon)
        local top = {}
        for _, entry in ipairs(entries) do
            assert(not entry.header, "group header rows should be gone")
            if not entry.step and not entry.divider then
                assert(not top[entry.id], "quest listed twice: " .. entry.id)
                top[entry.id] = true
            end
        end
        for id in pairs(top) do
            for _, step in ipairs(info[id].chain) do
                assert(step == id or not top[step], ("quest %d also appears in chain of %d"):format(step, id))
            end
        end
    end
end)
check("quest list: outside quests above the divider, inside quests below", function()
    local D = main.modules.Dungeons
    local checked = 0
    for _, dungeon in ipairs(main.Data.dungeons) do
        local entries = D.QuestEntries(dungeon)
        local section
        for _, entry in ipairs(entries) do
            if entry.divider then
                section = entry.id
            elseif not entry.step then
                local want = main.Data.quests[entry.id].inside and "section:inside" or "section:outside"
                assert(section == want, ("quest %d under %s"):format(entry.id, tostring(section)))
                checked = checked + 1
            end
        end
    end
    assert(checked > 0)
end)
check("quest view: expand a chain and select a step", function()
    local D = main.modules.Dungeons
    for index, dungeon in ipairs(main.Data.dungeons) do
        for _, id in ipairs(dungeon.quests or {}) do
            local _, chain = D.Classify(id)
            if #chain > 1 then
                D.questState.expanded[id] = true
                D.questState.selected = chain[1]
                assert(D:Select(index, "quests"))
                D.questState.selected = id
                assert(D:Select(index, "quests"))
                return
            end
        end
    end
    error("no chained quest found")
end)
check("gear info: item level and durability on equipped slots", function()
    local Module = main.modules.GearInfo
    local saved = { GetInventoryItemLink, GetInventoryItemDurability, C_Item.GetDetailedItemLevelInfo }
    GetInventoryItemLink = function(_, id) return id == 1 and "item:1" or nil end
    GetInventoryItemDurability = function(id) if id == 1 then return 3, 20 end end
    C_Item.GetDetailedItemLevelInfo = function() return 42 end
    local oldFrame = CharacterFrame
    CharacterFrame = CreateFrame("Frame", "CharacterFrame", UIParent)
    local head = CreateFrame("Button", "CharacterHeadSlot", CharacterFrame)
    head.GetID = function() return 1 end
    CharacterFrame.shown = true
    Module.Refresh()
    local seen = {}
    for _, f in ipairs(allFrames) do
        if f.parent == head and f.level and f.durability then seen = { f.level.text, f.durability.text } end
    end
    assert(seen[1] == "42" and seen[2] == "15%", tostring(seen[1]) .. " " .. tostring(seen[2]))
    GetInventoryItemDurability = function(id) if id == 1 then return 20, 20 end end
    Module.Refresh()
    for _, f in ipairs(allFrames) do
        if f.parent == head and f.durability then assert(f.durability.text == "", "full durability should be hidden") end
    end
    assert(Module.DurabilityColor(15) == "red" and Module.DurabilityColor(40) == "gold")
    main:DisableModule(Module)
    main:EnableModule(Module)
    CharacterFrame, CharacterHeadSlot = oldFrame, nil
    GetInventoryItemLink, GetInventoryItemDurability, C_Item.GetDetailedItemLevelInfo = unpack(saved, 1, 3)
end)
check("gear info: item level on equipment flyout buttons", function()
    local Module = main.modules.GearInfo
    local saved = { GetInventoryItemLink, C_Item.GetDetailedItemLevelInfo, C_Container, EquipmentFlyout_DisplayButton }
    GetInventoryItemLink = function() return nil end
    C_Item.GetDetailedItemLevelInfo = function(link) return link == "bag:1:3" and 37 or nil end
    C_Container = { GetContainerItemLink = function(bag, slot) return "bag:" .. bag .. ":" .. slot end }
    EquipmentManager_GetLocationData = function() return { isBags = true, isPlayer = true, bag = 1, slot = 3 } end
    EQUIPMENTFLYOUT_FIRST_SPECIAL_LOCATION = 1000
    EquipmentFlyout_DisplayButton = function() end
    main:DisableModule(Module)
    main:EnableModule(Module)
    local button = CreateFrame("Button", "TestFlyoutButton", UIParent)
    local function Overlay()
        for _, f in ipairs(allFrames) do
            if f.parent == button and f.level then return f end
        end
    end
    button.location = 5
    EquipmentFlyout_DisplayButton(button)
    assert(Overlay() and Overlay().level.text == "37", "flyout item level missing")
    button.location = 1001
    EquipmentFlyout_DisplayButton(button)
    assert(not Overlay().shown, "special button should show no level")
    GetInventoryItemLink, C_Item.GetDetailedItemLevelInfo, C_Container, EquipmentFlyout_DisplayButton = unpack(saved, 1, 4)
    EquipmentManager_GetLocationData, EQUIPMENTFLYOUT_FIRST_SPECIAL_LOCATION = nil, nil
end)
check("level-up notice lists spells", function()
    fireAll("PLAYER_LEVEL_UP", 14)
end)
check("no main addon errors in modules", function()
    main.MainFrame:SelectTab("home")
end)
check("home dashboard: status and cards, no coming-up timeline", function()
    assert(main.Home.page == nil or rawget(main.Home.page, "timeline") == nil, "coming-up timeline still on the home page")
    local Home = main.Home
    main.MainFrame:SelectTab("home")
    local p = Home.page
    assert(p and p.cards, "home page not created")
    -- 部落 13 级：怒焰裂谷（13 级）应在推荐里，并有进本前先接的任务
    local savedLevel = playerLevel
    playerLevel = 13
    local rfc
    for index, dungeon in ipairs(main.Data.dungeons) do
        if dungeon.slug == "ragefire-chasm" then rfc = index end
    end
    local summary = main.modules.Dungeons.Summary(3, 4)
    local recommended = false
    for _, item in ipairs(summary.recommended) do
        if item.index == rfc then recommended = true end
    end
    assert(recommended, "Ragefire Chasm not recommended at level 13")
    assert(#summary.prep > 0, "nothing to prepare at level 13")
    for _, item in ipairs(summary.prep) do
        assert(not main.Data.quests[item.quest].inside, "prep lists an inside quest")
    end
    -- 任务日志里有一个已完成的副本任务
    local questID
    for _, id in ipairs(main.Data.dungeons[rfc].quests) do
        if not completedQuests[id] and main.Data.quests[id].faction ~= "A" then questID = id break end
    end
    activeQuests[questID], completeQuests[questID] = true, true
    Home.Refresh()
    local line = p.cards.quests.lines[1]
    assert(line:IsShown() and line.note:GetText():find(main.L["Ready to turn in"], 1, true), "turn-in not shown")
    assert(p.cards.quests.title:GetText() == main.L["Dungeon quests in your log"], "quest card should show the log")
    assert(p.character:GetText():find("13"), "level missing: " .. tostring(p.character:GetText()))
    assert(p.xpText:GetText():find("25"), "xp percent missing: " .. tostring(p.xpText:GetText()))
    activeQuests[questID], completeQuests[questID] = nil, nil
    Home.Refresh()
    assert(p.cards.quests.title:GetText() == main.L["Pick up before you go"], "quest card should fall back to prep")
    -- 练级区域：13 级有匹配区域，且不含主城与另一阵营的领地
    local zones = Home.RecommendedZones(4)
    assert(#zones > 0, "no zones recommended at level 13")
    for _, item in ipairs(zones) do
        assert(item.zone.kind == "zone", "city recommended")
        assert(item.zone.faction ~= "alliance", "enemy territory recommended: " .. item.zone.slug)
        assert(13 >= item.zone.levels[1] - 1 and 13 <= item.zone.levels[2], "zone level out of range")
    end
    assert(p.cards.zones.lines[1]:IsShown(), "zone card empty")
    -- 推荐副本：不推荐“数据待补”与没有数据的副本，满级前不推荐团本
    for _, testLevel in ipairs({ 37, 45, 59 }) do
        playerLevel = testLevel
        for _, item in ipairs(main.modules.Dungeons.Summary(4, 4).recommended) do
            local dungeon = main.Data.dungeons[item.index]
            assert(not dungeon.dataPending, "data-pending dungeon recommended: " .. dungeon.slug)
            assert(dungeon.kind ~= "raid", "raid recommended before max level: " .. dungeon.slug)
        end
    end
    -- 领主大厅不推荐给部落角色，但副本手册里照样列出（怒焰裂谷对联盟同理）
    playerLevel = 14
    for _, item in ipairs(main.modules.Dungeons.Summary(4, 4).recommended) do
        assert(main.Data.dungeons[item.index].slug ~= "hall-of-thanes", "Hall of Thanes recommended to Horde")
    end
    do
        local D = main.modules.Dungeons
        D:ShowHome()
        local listed = {}
        for _, card in ipairs(D.page.home.cards) do
            if card.shown ~= false and card.index then listed[main.Data.dungeons[card.index].slug] = true end
        end
        assert(listed["hall-of-thanes"] and listed["ragefire-chasm"], "the dungeon guide does not list both factions' dungeons")
    end
    playerLevel = savedLevel
    Home.Refresh()
end)
check("home: zones to level in ascending level order, with their continent", function()
    local Home = main.Home
    local savedInfo, savedLevel = C_Map.GetMapInfo, playerLevel
    Enum.UIMapType = { Continent = 2, Zone = 3 }
    local kalimdor = { [1411] = true, [1412] = true, [1413] = true, [1438] = true, [1439] = true, [1440] = true, [1441] = true, [1442] = true }
    C_Map.GetMapInfo = function(id)
        if id == 1414 then return { name = "Kalimdor", mapType = 2 } end
        if id == 1415 then return { name = "Eastern Kingdoms", mapType = 2 } end
        return { name = "Zone " .. id, mapType = 3, parentMapID = kalimdor[id] and 1414 or 1415 }
    end
    playerLevel = 20
    local zones = Home.RecommendedZones(4)
    assert(#zones >= 2, "not enough zones at level 20")
    for i = 2, #zones do
        local a, b = zones[i - 1].zone.levels, zones[i].zone.levels
        assert(a[1] < b[1] or (a[1] == b[1] and a[2] <= b[2]), "zones not in ascending level order")
    end
    main.MainFrame:Open("home")
    Home.Refresh()
    local note = Home.page.cards.zones.lines[1].note:GetText()
    local expected = main.ContinentName(zones[1].id)
    C_Map.GetMapInfo, playerLevel = savedInfo, savedLevel
    Enum.UIMapType = nil
    assert(expected == "Kalimdor" or expected == "Eastern Kingdoms", "continent not found: " .. tostring(expected))
    assert(note:find(expected, 1, true), "zone line has no continent: " .. note)
end)
check("switch back to home page", function()
    main.MainFrame:SelectTab("home")
    if hasCollector then
        main.MainFrame:SelectTab("collected")
    end
end)
collectorCheck("collected page is localized for zhCN", function()
    assert(collector.L["Collected data"] == "采集数据", "zhCN translation missing")
    assert(collector.Browser.Detail("quests", 5722):find("任务正文"), "detail not in Chinese")
end)
check("copy link dialog", function()
    SlashCmdList.WOWHANDBOOK("link")
    assert(WowHandbookLinkDialog and WowHandbookLinkDialog.shown, "dialog not shown")
end)
check("widgets: list scroll, checkbox, search, scrollbar drag", function()
    local UI = main.UI
    local parent = CreateFrame("Frame")
    local list = UI:List(parent, 22, function() end)
    local data = {}
    for i = 1, 50 do data[i] = { id = i, text = "row " .. i, tags = "t" } end
    list:SetData(data, 3)
    list.scripts.OnMouseWheel(list, -1)
    list:ScrollTo(40)
    local check = UI:Checkbox(parent, "x", function() end)
    check:Click()
    assert(check:GetChecked() == true)
    local box = UI:SearchBox(parent, 100, "search", function() end)
    box:SetText("abc")
    box.scripts.OnTextChanged(box)
    local area = UI:ScrollArea(parent)
    area:SetContentHeight(500)
    area.scripts.OnMouseWheel(area, -1)
    local tile = UI:StatTile(parent, "t")
    tile:Set("1/2", "note", 0.5)
    tile.scripts.OnSizeChanged(tile)
end)

check("quest view stays inside the selected dungeon (R02)", function()
    local D = main.modules.Dungeons
    local withQuests = {}
    for index, dungeon in ipairs(main.Data.dungeons) do
        local entries, info = D.QuestEntries(dungeon)
        local first
        for _, entry in ipairs(entries) do
            if not entry.step and not entry.divider then first = entry.id break end
        end
        if first then tinsert(withQuests, { index = index, first = first, info = info }) end
        if #withQuests == 2 then break end
    end
    local a, b = withQuests[1], withQuests[2]
    assert(a and b, "need two dungeons with quests")
    assert(not b.info[a.first], "test dungeons share a quest")
    D.questState.selected, D.questState.selectedRow = nil, nil
    assert(D:Select(a.index, "quests"))
    D.questState.selected, D.questState.selectedRow = a.first, a.first
    assert(D:Select(b.index, "quests"))
    assert(D.questState.selected == b.first and D.questState.selectedRow == nil,
        "dungeon B still shows quest " .. tostring(D.questState.selected) .. " from dungeon A")
    -- 首页跳转预先指定的任务属于本副本时保留
    local target
    for id in pairs(a.info) do if id ~= a.first then target = id break end end
    if target then
        D.questState.selected, D.questState.selectedRow = target, target
        assert(D:Select(a.index, "quests"))
        assert(D.questState.selected == target, ("preselected quest %s from the home page was dropped, got %s"):format(target, tostring(D.questState.selected)))
    end
end)
check("dungeon recommendations: none below every dungeon, highest above them (R05)", function()
    local saved = playerLevel
    playerLevel = 1
    local low = main.modules.Dungeons.Summary(3).recommended
    playerLevel = 70
    local high = main.modules.Dungeons.Summary(3).recommended
    playerLevel = saved
    assert(#low == 0, "level 1 was recommended " .. tostring(low[1] and low[1].name))
    assert(#high > 0, "no fallback above every dungeon")
end)
check("full map edge tiles sample the whole edge texture (R03)", function()
    local size = main.modules.WorldMap.TileFileSize
    assert(size(256, 256) == 256 and size(128, 256) == 128 and size(25, 256) == 32)
    assert(size(100, 256) == 128 and size(1, 256) == 16 and size(16, 256) == 16 and size(17, 256) == 32)
    -- 实际绘制：最右一列只剩 128 像素时，横向应取满贴图（1），而不是 128/256
    local revealProvider = WorldMapFrame.providers[2]
    local originalData = main.Data.mapOverlays[1413]
    main.Data.mapOverlays[1413] = { originalData[1], { 384, 256, 0, 0, 11, 12 } }
    C_MapExplorationInfo = { GetExploredMapTextures = function() return {} end }
    local coords = {}
    local originalSet = frameMethods.SetTexCoord
    frameMethods.SetTexCoord = function(self, l, r, t, b) tinsert(coords, { r, b }) originalSet(self, l, r, t, b) end
    local ok, err = pcall(function() revealProvider:RefreshAllData() end)
    frameMethods.SetTexCoord = originalSet
    main.Data.mapOverlays[1413] = originalData
    assert(ok, err)
    local found = false
    for _, c in ipairs(coords) do
        assert(c[1] <= 1 and c[2] <= 1, "texture coordinate above 1")
        if c[1] == 1 and c[2] == 1 then found = true end
    end
    assert(#coords >= 2 and found, "edge tile coordinates wrong")
end)
check("known spell cache refreshes without the spellbook modules (R04)", function()
    local before = main.KnownSpells()
    assert(not before["frost nova"], "test spell already known")
    local original = C_SpellBook.GetSpellBookSkillLineInfo
    local originalItem = C_SpellBook.GetSpellBookItemInfo
    C_SpellBook.GetSpellBookSkillLineInfo = function() return { itemIndexOffset = 0, numSpellBookItems = 3, shouldHide = false } end
    C_SpellBook.GetSpellBookItemInfo = function(slot, bank)
        if slot == 3 and bank ~= 1 then return { spellID = 122, name = "Frost Nova", subName = "Rank 1" } end
        return originalItem(slot, bank)
    end
    fireAll("SPELLS_CHANGED")
    local after = main.KnownSpells()
    C_SpellBook.GetSpellBookSkillLineInfo, C_SpellBook.GetSpellBookItemInfo = original, originalItem
    fireAll("SPELLS_CHANGED")
    assert(after["frost nova"], "cache not invalidated by the core")
end)
check("settings: category nav with one list of rows, About on its own page, language switch", function()
    main.MainFrame:SelectTab("settings")
    local page
    for _, f in ipairs(allFrames) do
        if rawget(f, "ShowCategory") then page = f end
    end
    assert(page and page.scroll and page.list.parent == page.scroll.scrollChild, "settings body not in a scroll area")
    -- 每个分类都能打开，列表高度覆盖全部内容
    for _, id in ipairs({ "general", "dungeons", "quests", "spells", "professions", "map", "about" }) do
        page.ShowCategory(id)
        assert(page.category == id and page.list.shown ~= false, "category did not open: " .. id)
        assert(page.contentHeight > 0, "empty category: " .. id)
    end
    assert(page.about and page.about.parent == page.list, "About is not on the About page")
    -- 版本号与作者只在“关于”里；主窗口标题栏不再显示版本号
    assert(page.about.rows.Version:GetText() == main.version and page.about.rows.Author:GetText() == main.author,
        "About does not show the version and author")
    assert(page.about.rows.Organization:GetText() == main.organization, "About does not show the organization")
    local toc = assert(io.open("WowHandbook/WowHandbook.toc")):read("a")
    assert(toc:find("## Author: AntaresBuild", 1, true) and toc:find("## X-Organization: ArcaneStudio", 1, true),
        "TOC author or organization changed unexpectedly")
    assert(page.about.rows.Website:GetText() == "wowhandbook.com" and page.about.rows.License:GetText() == "GPL-3.0",
        "About is missing the website or license")
    -- 标题栏是字标贴图（网站标题字体渲染的图片），不带版本号；贴图文件存在且边长是 2 的幂
    local title = WowHandbookMainFrame.title
    assert(title.kind == "Texture" and title.texture == "Interface\\AddOns\\WowHandbook\\Media\\Wordmark",
        "title bar should show the wordmark texture: " .. tostring(title.texture))
    assert(title.width == 192 and title.height == 24 and title.vertexColor[1] == main.Theme.colors.text[1],
        "wordmark size or tint wrong")
    local tga = assert(io.open("WowHandbook/Media/Wordmark.tga", "rb"), "Wordmark.tga missing")
    local head = tga:read(18)
    tga:close()
    local w, h = head:byte(13) + head:byte(14) * 256, head:byte(15) + head:byte(16) * 256
    assert(w == 512 and h == 64 and head:byte(3) == 2 and head:byte(17) == 32, "Wordmark.tga is not a 512x64 32-bit TGA")
    -- 语言：选了中文存进存档，重载前不改当前界面
    page.ShowCategory("general")
    local before = main.locale
    local dropdown = page.list.languageDropdown
    assert(dropdown, "no language setting")
    dropdown.onChange("zhCN")
    assert(main.db.language == "zhCN" and main.locale == before, "language choice not saved, or applied before reload")
    main:ApplyLanguage(main.db.language)
    assert(main.L["Copy website link"] == "复制网站链接", "Chinese not applied after choosing it")
    main:ApplyLanguage("enUS")
    assert(main.L["Copy website link"] == "Copy website link", "English not applied")
    dropdown.onChange("auto")
    assert(main.db.language == nil, "game language not stored as the default")
    main:ApplyLanguage(nil)
    assert(main.locale == before, "auto does not follow the client")
end)
check("appearance: accent follows the class by default, schemes and background opacity apply at once", function()
    local Theme = main.Theme
    local function near(color, r, g, b) return math.abs(color[1] - r) + math.abs(color[2] - g) + math.abs(color[3] - b) < 0.01 end
    -- 测试角色是法师：默认配色跟随职业
    assert(main.db.appearance.scheme == "class" and main.db.appearance.opacity == 100, "wrong appearance defaults")
    assert(near(Theme.colors.gold, 0x3f / 255, 0xc7 / 255, 0xeb / 255), "accent does not follow the mage class color")
    assert(Theme.hex.gold == "ff3fc7eb", "inline accent hex not updated: " .. Theme.hex.gold)
    assert(Theme:Color("x", "gold") == "|cff3fc7ebx|r", "Theme:Color does not use the scheme accent")
    main.MainFrame:Open("settings")
    local page
    for _, f in ipairs(allFrames) do
        if rawget(f, "ShowCategory") then page = f end
    end
    page.ShowCategory("general")
    local list = page.list
    assert(list.schemeDropdown and #list.schemeDropdown.items == 11, "scheme list should be: my class, gold and 9 classes")
    -- 换成金色：颜色表原地改写，已创建的窗口、导航立即重刷
    local frame = WowHandbookMainFrame
    list.schemeDropdown.onChange("gold")
    assert(main.db.appearance.scheme == "gold" and near(Theme.colors.gold, 0xe0 / 255, 0xb4 / 255, 0x58 / 255),
        "gold scheme not applied")
    assert(Theme.hex.gold == "ffe0b458", "gold hex not restored")
    assert(near(WowHandbookFontHeading.textColor, 0xe0 / 255, 0xb4 / 255, 0x58 / 255), "heading font did not follow the scheme")
    local selectedNav
    for _, button in ipairs(frame.navButtons) do
        if button.tabID == "settings" then selectedNav = button end
    end
    assert(near(selectedNav.label.textColor, 0xe0 / 255, 0xb4 / 255, 0x58 / 255), "selected nav label not repainted")
    assert(near(selectedNav.accent.color, 0xe0 / 255, 0xb4 / 255, 0x58 / 255), "nav accent bar not repainted")
    list.schemeDropdown.onChange("druid")
    assert(Theme.hex.gold == "ffff7c0a" and near(selectedNav.accent.color, 1, 0x7c / 255, 0x0a / 255), "class scheme not applied")
    assert(Theme.colors.goldDim[1] < Theme.colors.gold[1] and Theme.colors.selected[4] < 0.2, "derived accent colors wrong")
    -- 背景不透明度：滑条每格 10%，不低于 30%；只影响大面积底色，菜单与文字不变
    assert(math.abs(frame.backdropColor[4] - 0.97) < 0.001, "window should start solid")
    assert(list.opacitySlider and list.opacitySlider.value == 10, "opacity slider missing or not at 100%")
    list.opacitySlider.onChange(9)
    assert(main.db.appearance.opacity == 90 and list.opacityValue:GetText() == "90%", "opacity step not saved or shown")
    assert(math.abs(frame.backdropColor[4] - 0.97 * 0.9) < 0.001, "window background did not become translucent")
    assert(math.abs(Theme.colors.sidebar[4] - 0.9) < 0.001 and math.abs(Theme.colors.panel[4] - 0.9) < 0.001,
        "sidebar and cards did not follow the opacity")
    assert(Theme.colors.menu[4] == 0.97 and Theme.colors.text[4] == 1 and Theme.colors.line[4] == 1,
        "menus, text and borders must stay solid")
    list.opacitySlider.onChange(1)
    assert(main.db.appearance.opacity == 30, "opacity went below the minimum")
    list.opacitySlider.onChange(10)
    assert(main.db.appearance.opacity == 100 and math.abs(frame.backdropColor[4] - 0.97) < 0.001, "opacity did not return to solid")
    -- 幽灵按钮未悬停时是透明的，不会在半透明窗口上叠出深色块
    assert(Theme.colors.none[4] == 0, "no transparent color for ghost buttons")
    list.schemeDropdown.onChange("class")
    assert(Theme.hex.gold == "ff3fc7eb", "did not return to the class scheme")
end)
check("talent rules: every class has data, points follow the game rules, builds are saved and shareable", function()
    local Module = main.modules.Talents
    assert(Module and Module.enabled, "talent module not enabled")
    local Rules = Module.Rules
    -- 主窗口不再有天赋标签（界面在游戏天赋窗口的方案视图里）
    assert(not main.MainFrame:HasTab("talents"), "talents tab still registered in the main window")
    Module.SelectClass()
    -- 默认是当前角色的职业（法师）
    assert(Module.State.class == "mage", "should start on the player's class: " .. tostring(Module.State.class))
    local classes = main.Data.talents
    for _, class in ipairs(main.Theme.CLASS_ORDER) do
        assert(classes[class] and #classes[class].trees == 3, "no talent data for " .. class)
        Module.SelectClass(class)
        assert(Module.State.class == class, "class did not switch")
        for t, tree in ipairs(classes[class].trees) do
            for index, talent in ipairs(tree.talents) do
                assert(talent.max >= 1 and talent.max <= 5 and #talent.ranks.enUS == talent.max and #talent.ranks.zhCN == talent.max,
                    "rank texts missing: " .. talent.name.enUS)
                assert(talent.row >= 1 and talent.row <= 7 and talent.col >= 1 and talent.col <= 4, "talent off the grid")
                assert(not talent.req or (tree.talents[talent.req] and tree.talents[talent.req].row <= talent.row),
                    "bad prerequisite: " .. talent.name.enUS)
                Module.ShowTooltip({ treeIndex = t, talentIndex = index }) -- 鼠标提示不报错
            end
        end
    end
    -- 战士武器系：第一层可点，第二层要先投 5 点
    Module.SelectClass("warrior")
    Module.Reset()
    local trees = classes.warrior.trees
    local arms = trees[1]
    local first, second
    for index, talent in ipairs(arms.talents) do
        if talent.row == 1 and not first then first = index end
        if talent.row == 2 and not talent.req and not second then second = index end
    end
    assert(not Rules.IsAvailable(arms, Module.State.build[1], second), "row 2 open before 5 points in the tree")
    Module.Spend(1, second, 1)
    assert(Module.State.build[1][second] == 0, "row 2 took a point before 5 points in the tree")
    for _ = 1, arms.talents[first].max + 2 do Module.Spend(1, first, 1) end
    assert(Module.State.build[1][first] == arms.talents[first].max, "left-click did not fill the talent to its maximum")
    -- 第一层凑满 5 点后第二层开放
    for index, talent in ipairs(arms.talents) do
        if talent.row == 1 then
            while Rules.PointsBelow(arms, Module.State.build[1], 2) < 5 and Module.Spend(1, index, 1) do end
        end
    end
    assert(Rules.PointsBelow(arms, Module.State.build[1], 2) == 5, "could not put 5 points in row 1")
    assert(Rules.IsAvailable(arms, Module.State.build[1], second), "row 2 did not open after 5 points")
    Module.Spend(1, second, 1)
    assert(Module.State.build[1][second] == 1, "row 2 did not take a point after 5 points")
    -- 第二层有点时，第一层不能减到 5 点以下
    Module.Spend(1, first, -1)
    assert(Rules.PointsBelow(arms, Module.State.build[1], 2) == 5, "right-click removed a point the next row depends on")
    Module.Spend(1, second, -1)
    assert(Module.State.build[1][second] == 0, "right-click did not remove a point")
    -- 前置天赋：没点满前置不能点
    local dependent
    for index, talent in ipairs(arms.talents) do
        if talent.req then dependent = index break end
    end
    local req = arms.talents[dependent].req
    local ranks = Rules.Empty(trees)[1]
    for index, talent in ipairs(arms.talents) do
        if talent.row < arms.talents[dependent].row and index ~= req then ranks[index] = talent.max end
    end
    assert(Rules.RowOpen(arms, ranks, arms.talents[dependent].row) and not Rules.IsAvailable(arms, ranks, dependent),
        "a talent opened without its prerequisite")
    ranks[req] = arms.talents[req].max
    assert(Rules.IsAvailable(arms, ranks, dependent), "a talent stayed locked with its prerequisite maxed")
    -- 总共 51 点
    Module.Reset()
    local spent = true
    while spent do
        spent = false
        for t, tree in ipairs(trees) do
            for index in ipairs(tree.talents) do
                if Module.Spend(t, index, 1) then spent = true end
            end
        end
    end
    assert(Rules.Total(Module.State.build) == 51 and Rules.RequiredLevel(51) == 60, "the build should stop at 51 points")
    assert(Rules.PointsAtLevel(9) == 0 and Rules.PointsAtLevel(10) == 1 and Rules.PointsAtLevel(60) == 51, "points per level wrong")
    -- 分享码与网站格式一致：每个天赋一位数字，末尾的 0 去掉；存档按职业保存，换职业再回来还在
    local code = Module.Code()
    assert(code:match("^[%d%-]+$") and Rules.Encode(Rules.Decode(trees, code)) == code, "share code does not round-trip")
    assert(main.db.modules.Talents.builds.warrior == code, "build not saved")
    Module.SelectClass("mage")
    Module.SelectClass("warrior")
    assert(Module.Code() == code, "build lost after switching class")
    assert(Rules.Encode(Rules.Decode(trees, "9")) == "" and Rules.Encode(Rules.Decode(trees, "abc")) == "",
        "an illegal code should decode to an empty build")
    assert(Rules.Encode({ { 3, 0, 2, 0 }, { 0, 0 }, { 0, 1 } }) == "302--01", "share code format differs from the website")
    -- 网站链接：职业页加分享码；空加点不带 #
    local expected = main.Links:Build("talents", "warrior") .. "#" .. code
    assert(main.Links:Build("talents", Module.State.class, code) == expected, "wrong build link")
    assert(expected:find("/talents/warrior/#", 1, true), "talent link has the wrong route")
    Module.Reset(1)
    assert(Rules.TreeTotal(Module.State.build[1]) == 0 and Rules.Total(Module.State.build) > 0, "tree reset should clear one tree only")
    Module.Reset()
    assert(Module.Code() == "" and main.db.modules.Talents.builds.warrior == nil, "reset did not clear the build")
    assert(main.Links:Build("talents", "warrior"):sub(-1) == "/", "an empty build should link to the plain class page")
    assert(not pcall(main.Links.Build, main.Links, "talents", "warrior", "x<y"), "unsafe link fragment accepted")
    Module.SelectClass("mage")
end)
check("talent plans: website plans level by level, respec marked, editing a point leaves the plan", function()
    local Module = main.modules.Talents
    local Rules = Module.Rules
    local plans = main.Data.talentPlans
    assert(plans and plans.mage and #plans.mage.plans > 0, "no talent plans exported")
    -- 没选过方案也没有自己的加点：用网站的默认方案，停在角色当前等级
    main.db.modules.Talents.plans.mage = nil
    main.db.modules.Talents.builds.mage = nil
    Module.SelectClass("mage")
    local plan = Module.State.plan
    assert(plan and plan.id == plans.mage.default, "default plan not picked: " .. tostring(plan and plan.id))
    assert(Module.State.level == math.max(10, main.PlayerLevel()), "plan should start at the player's level")
    -- 每一级的点法就是这一级的分享码，加的点数等于等级减 9
    local trees = main.Data.talents.mage.trees
    for level = plan.first, plan.last do
        Module.SetLevel(level)
        assert(Module.State.level == level, "slider did not move the plan")
        assert(Rules.Encode(Module.State.build) == plan.codes[level - plan.first + 1], "build differs from the plan at " .. level)
        assert(Rules.Total(Module.State.build) == level - 9, "points do not match level " .. level)
        local picked = 0
        for t in ipairs(trees) do
            for _ in pairs(Module.State.picks[t]) do picked = picked + 1 end
        end
        if not Module.State.respec then
            assert(picked == 1, ("level %d should add exactly one point, got %d"):format(level, picked))
        end
    end
    -- 先奥后冰：40 级洗天赋，等级条上标出
    local arcaneFrost = Module.FindPlan("mage-arcane-frost-leveling")
    assert(arcaneFrost and arcaneFrost.respecs and arcaneFrost.respecs[1] == 40, "respec level missing")
    Module.UsePlan(Module.FindPlan(arcaneFrost.id))
    Module.SetLevel(40)
    assert(Module.State.respec, "level 40 should be a respec")
    -- 这一级点的天赋只有一个
    Module.SetLevel(41)
    local highlighted = 0
    for t in ipairs(trees) do
        for _ in pairs(Module.State.picks[t]) do highlighted = highlighted + 1 end
    end
    assert(highlighted == 1 and not Module.State.respec, "level 41 should pick exactly one talent")
    -- 方案不会改动玩家自己的加点；改动一点就变回“我的加点”，从这一级的点法出发
    assert(main.db.modules.Talents.builds.mage == nil, "viewing a plan overwrote the saved build")
    local code = Module.Code()
    local spent = false
    for t, tree in ipairs(trees) do
        for index in ipairs(tree.talents) do
            if not spent and Module.Spend(t, index, 1) then spent = true end
        end
    end
    assert(spent and Module.State.plan == nil and main.db.modules.Talents.plans.mage == "", "editing did not leave the plan")
    assert(Module.Code() ~= code and main.db.modules.Talents.builds.mage == Module.Code(), "edited build not saved")
    Module.SelectClass("warrior")
    Module.SelectClass("mage")
    assert(Module.State.plan == nil, "my build choice not remembered")
    Module.UsePlan(Module.FindPlan(arcaneFrost.id))
    Module.SelectClass("warrior")
    Module.SelectClass("mage")
    assert(Module.State.plan == arcaneFrost, "plan choice not remembered")
    Module.UsePlan(Module.FindPlan(""))
    assert(Module.State.plan == nil, "my build should leave the plan")
end)
check("game windows: our tabs join the game's own tab bars and open native-looking pages", function()
    local Module = main.modules.NativeTabs
    assert(Module and Module.enabled, "native tabs module not enabled")
    fireAll("ADDON_LOADED", "Blizzard_PlayerSpells")
    local book, talents = Module.hosts.spellbook, Module.hosts.talents
    assert(book and talents, "hosts not built")
    -- 技能书里只有“按等级学习”一页（专业页已撤掉）
    assert(#book.tabs == 1 and #talents.tabs == 1, ("tab counts %d / %d"):format(#book.tabs, #talents.tabs))
    -- 用暴雪同一栏的模板：技能书是图标标签（提示写名字），天赋是文字标签；接在暴雪标签栏右侧
    assert(book.tabs[1].template == "SpellBookCategoryTabTemplate" and book.tabs[1].tabIcon and book.tabs[1].tooltipText,
        "spellbook tab should be an icon category tab")
    assert(talents.tabs[1].template == "ClassTalentsFrameTabTemplate" and talents.tabs[1].tabText, "talent tab should be a text tab")
    assert(book.tabs[1].relativeTo == PlayerSpellsFrame.SpellBookFrame.CategoryTabSystem, "tab not placed after the game's tab bar")
    -- 标签模板点击时调用父框架的 SetTab：父框架是插件自己的容器，暴雪的标签栏不受影响
    local function ClickTab(host, id) host.strip:SetTab(id, true) end
    local inner = PlayerSpellsFrame.SpellBookFrame
    inner.shown = true
    PlayerSpellsFrame.shown = true
    -- 按等级学习：插件自己的一份暴雪分页列表，条目用暴雪技能书模板；暴雪自己的列表藏起来
    ClickTab(book, 1)
    local list = book.view
    assert(list and list.template == "WowHandbookSpellListTemplate" and list.shown and list.kind == "spells", "spell list not shown")
    assert(not inner.PagedSpellsFrame.shown, "the game's own list should hide under ours")
    assert(list.templateData.SPELL.template == "SpellBookItemTemplate" and list.templateData.HEADER.template == "SpellBookHeaderTemplate",
        "list should use the game's spellbook templates")
    local groups = list.provider
    assert(groups and #groups > 0 and groups[1].header and #groups[1].elements > 0, "no spell groups")
    -- 条目画成暴雪“未学”的样子：没到等级的图标置灰、写“%d级可学”；现在能学的带“可训练”底板
    local later, ready
    for _, group in ipairs(groups) do
        for _, element in ipairs(group.elements) do
            if element.trainable then ready = ready or element elseif not element.ready then later = later or element end
        end
    end
    assert(later, "no future spell in the list")
    local item = CreateFrame("Frame", nil, list, "SpellBookItemTemplate")
    list.templateData.SPELL.initFunc(item, later)
    assert(item.Name:GetText() ~= "" and item.RequiredLevel:GetText():find("Available at level", 1, true), "future spell text wrong")
    assert(item.Button.Icon.desaturated and item.borderAtlas == "spellbook-item-iconframe-inactive", "future spell should look unlearned")
    assert(item.Button.scripts.OnEnter and item.Button.scripts.OnDragStart == nil, "our item should not use the game's drag and cast")
    item.Button.scripts.OnEnter(item.Button)
    assert(GameTooltip.spellID == later.spellID, "tooltip should show the spell")
    if ready then
        list.templateData.SPELL.initFunc(item, ready)
        assert(item.Button.TrainableBackplate.shown and not item.Button.Icon.desaturated, "trainable spell look wrong")
    end
    -- 跟随暴雪技能书收起成一页
    inner:SetMinimized(true)
    assert(list.viewsPerPage == 1 and not list.View2.shown, "list should follow the minimized spellbook")
    inner:SetMinimized(false)
    assert(list.viewsPerPage == 2, "list should follow the maximized spellbook")
    assert(book.tabs[1].isSelected, "tab selection not painted")
    -- 替身：盖在暴雪选中的标签上，同样的图标，未选中
    local native = inner.CategoryTabSystem.buttons[1]
    assert(book.standIn.shown and book.standIn.relativeTo == native and book.standIn.tabIcon == native.tabIcon,
        "stand-in tab should cover the game's selected tab")
    assert(inner.CategoryTabSystem.selectedTabID == 1, "the game's tab bar was changed")
    -- 点替身回到暴雪内容，暴雪列表还原
    ClickTab(book, 0)
    assert(not list.shown and inner.PagedSpellsFrame.shown and not book.standIn.shown, "stand-in did not bring back the spellbook")
    -- 玩家点暴雪的其他分类标签、或用搜索：我们的页面跟着收起
    ClickTab(book, 1)
    -- 暴雪刷新技能数据时重新选中当前标签：页面不收起
    inner:SetTab(1)
    assert(list.shown, "a refresh of the current category should keep our page")
    -- 玩家点暴雪的其他分类标签（走标签栏记下的切换函数，不经过 inner.SetTab 字段）
    inner.CategoryTabSystem:ClickNative(2)
    assert(not list.shown and inner.PagedSpellsFrame.shown, "switching the game's category should close our page")
    inner.CategoryTabSystem:ClickNative(1)
    ClickTab(book, 1)
    inner:DisplayFullSearchResults()
    assert(not list.shown, "searching the spellbook should close our page")
    -- 搜索框：暴雪算完宽度后让出我们标签的宽度
    inner:ResizeSearchBox()
    assert(inner.SearchBox.width < 300, "search box should make room for our tabs")
    -- 重新打开技能书回到暴雪自己的内容
    ClickTab(book, 1)
    inner:Hide()
    inner:Show()
    assert(not list.shown and not book.tabs[1].isSelected, "reopening should show the game's own spellbook")

    -- 天赋窗口：原生样子的方案视图，盖住天赋画布；替身是带文字的天赋组标签
    PlayerSpellsFrame.TalentsFrame.shown = true
    ClickTab(talents, 1)
    local view = talents.view
    assert(view and view.shown and talents.standIn.shown and talents.standIn.tabText == "Native 1", "talent view not shown")
    local Talents = main.modules.Talents
    assert(Talents.State.class == "mage", "the game's talent window should show the player's class")
    local count = 0
    for _, tree in ipairs(main.Data.talents.mage.trees) do count = count + #tree.talents end
    local shown = 0
    for _, node in ipairs(view.nodes) do if node.shown then shown = shown + 1 end end
    assert(shown == count, ("%d nodes for %d talents"):format(shown, count))
    assert(view.headers[1].template == "ClassTalentTreeHeaderTemplate" and view.headers[1].Name:GetText() ~= "", "tree header wrong")
    assert(view.planDropdown.template == "WowStyle1DropdownTemplate" and view.planDropdown.generator, "plan dropdown missing")
    -- 菜单：我的加点、练级方案、分隔线后是 60 级毕业方案
    do
        local entries = {}
        view.planDropdown.generator(nil, {
            CreateRadio = function(_, _, _, _, value) tinsert(entries, value) end,
            CreateDivider = function() tinsert(entries, "|") end,
        })
        local text = table.concat(entries, ",")
        assert(entries[1] == "" and text:find("mage%-arcane%-frost%-leveling.-|,mage%-arcane%-raid"), "plan menu not grouped: " .. text)
        for index, value in ipairs(entries) do
            local plan = value ~= "" and value ~= "|" and Talents.FindPlan(value)
            if plan and plan.endgame then
                local last = entries[index - 1]
                assert(last == "|" or Talents.FindPlan(last).endgame, "endgame plan listed among leveling plans")
            end
        end
    end
    assert(view.slider.template == "MinimalSliderWithSteppersTemplate", "level slider missing")
    -- 选方案、拖等级：这一级点的天赋带“可学”加号
    local plan = Talents.FindPlan("mage-arcane-frost-leveling")
    Talents.UsePlan(plan)
    view:Refresh()
    assert(view.slider.shown and view.slider.low == plan.first and view.slider.high == plan.last, "slider range wrong")
    view.slider.onValue(25)
    assert(Talents.State.level == 25, "slider did not move the plan")
    local plus = 0
    for _, node in ipairs(view.nodes) do if node.shown and node.plus.shown then plus = plus + 1 end end
    assert(plus == 1 and view.pick:GetText() ~= "", "the talent of this level should carry the plus")
    -- 左键加点：从方案变成我的加点
    for _, node in ipairs(view.nodes) do
        if node.shown and Talents.Rules.CanAdd(Talents.Trees(), Talents.State.build, node.treeIndex, node.talentIndex) then
            node.scripts.OnClick(node, "LeftButton")
            break
        end
    end
    assert(Talents.State.plan == nil, "spending a point should leave the plan")
    ClickTab(talents, 0)
    assert(not view.shown, "stand-in did not bring back the game's talents")
    -- 点暴雪的另一个天赋组标签：方案视图收起
    ClickTab(talents, 1)
    PlayerSpellsFrame.TalentsFrame.TabSystem:ClickNative(2)
    assert(not view.shown, "switching the game's spec tab should close the plan view")
    PlayerSpellsFrame.TalentsFrame.TabSystem:ClickNative(1)
    -- 暴雪天赋按钮：盖板压在最高的天赋按钮之上；按钮上方标出方案在第几级点这个天赋
    ClickTab(talents, 0)
    local plan = main.modules.Talents.FindPlan("mage-arcane-frost-leveling")
    main.db.modules.Talents.plans.mage = plan.id
    local trees = main.Data.talents.mage.trees
    local function NameAt(step) return main.Name(trees[math.floor(step / 100)].talents[step % 100].name) end
    local early, final = plan.orders[1], plan.orders[#plan.orders]
    local spellNames = { [9001] = NameAt(early.steps[1]), [9002] = NameAt(final.steps[#final.steps]), [9003] = "Not a talent" }
    local originalName = C_Spell.GetSpellName
    C_Spell.GetSpellName = function(id) return spellNames[id] or (originalName and originalName(id)) end
    local inner = PlayerSpellsFrame.TalentsFrame
    inner.nodeIDToButton = {}
    for id = 9001, 9003 do
        local button = CreateFrame("Button", nil, inner)
        button.GetSpellID = function() return id end
        button.frameLevel = 2400
        inner.nodeIDToButton[id] = button
    end
    main.modules.NativeTabs.RefreshBadges()
    assert(talents.view.frameLevel >= 2410 and talents.badges.frameLevel >= 2410 and talents.view.frameLevel > talents.badges.frameLevel,
        "the plan view must sit above the highest talent button and the badges")
    local function BadgeText(id)
        local badge = talents.badgeByButton[inner.nodeIDToButton[id]]
        return badge and badge.text.shown and badge.text:GetText()
    end
    -- 角色 40 级前按洗天赋前的那一段标；第一点在 10 级
    assert(main.PlayerLevel() < 40, "test expects a character below the respec level")
    assert(BadgeText(9001) and BadgeText(9001):find("10", 1, true), "first pick of the early order should show level 10: " .. tostring(BadgeText(9001)))
    assert(not BadgeText(9003), "a button that is not one of our talents got a badge")
    ClickTab(talents, 1)
    assert(not talents.badges.shown, "badges should hide under our page")
    ClickTab(talents, 0)
    main.db.modules.Talents.plans.mage = ""
    main.modules.NativeTabs.RefreshBadges()
    assert(not BadgeText(9001), "my build has no plan levels to show")
    C_Spell.GetSpellName = originalName
    inner.nodeIDToButton = nil
    -- 关闭模块：盖板与标签收起
    main:DisableModule(Module)
    assert(not book.strip.shown and not talents.strip.shown and not talents.view.shown, "disabled module left tabs behind")
    main:EnableModule(Module)
    assert(book.strip.shown, "re-enabled module did not bring the tabs back")
end)
check("hidden pages stop refreshing; item requests are deduplicated with backoff (R07)", function()
    local D = main.modules.Dungeons
    assert(D:Select(1, "loot"))
    local title = D.page.detail.title
    local renders = 0
    local originalSetText = frameMethods.SetText
    title.SetText = function(self, t) renders = renders + 1 originalSetText(self, t) end
    fireAll("QUEST_LOG_UPDATE")
    runTimers(1)
    local visibleRenders = renders
    main.MainFrame:Hide()
    renders = 0
    fireAll("QUEST_LOG_UPDATE")
    runTimers(1)
    title.SetText = nil
    assert(visibleRenders > 0, "visible page did not refresh")
    assert(renders == 0, "hidden page refreshed " .. renders .. " times")
    -- 物品请求：等待中不重复；失败后退避，到时间再试；不是本插件请求的物品不触发刷新
    local id = 888888
    loadedItemRequests[id] = nil
    main.ItemLink(id)
    main.ItemLink(id)
    assert(loadedItemRequests[id] == 1, "duplicate request while pending")
    fireAll("GET_ITEM_INFO_RECEIVED", id, false)
    main.ItemLink(id)
    assert(loadedItemRequests[id] == 1, "retried without backoff")
    runTimers(6)
    main.ItemLink(id)
    assert(loadedItemRequests[id] == 2, "never retried after backoff")
    local notified = 0
    main.OnItemLoaded(function() notified = notified + 1 end)
    fireAll("GET_ITEM_INFO_RECEIVED", 777777, true)
    fireAll("GET_ITEM_INFO_RECEIVED", id, true)
    assert(notified == 1, "listeners notified " .. notified .. " times")
    main.MainFrame:Open("home")
end)
check("dungeon home: one grid, suitable dungeons highlighted, faction watermarks, no site link on the dungeon page", function()
    local D = main.modules.Dungeons
    local function indexOf(slug) for i, d in ipairs(main.Data.dungeons) do if d.slug == slug then return i end end end
    assert(D.Territory(indexOf("hall-of-thanes")) == "alliance", "hall of thanes not alliance territory")
    assert(D.Territory(indexOf("ragefire-chasm")) == "horde", "ragefire chasm not horde territory")
    assert(D.Territory(indexOf("gnomeregan")) == "alliance" and D.Territory(indexOf("zulfarrak")) == "contested")
    local saved = playerLevel
    playerLevel = 16
    main.MainFrame:Open("dungeons")
    D:ShowHome()
    local cards = D.page.home.cards
    local highlighted, watermarks = 0, 0
    for _, card in ipairs(cards) do
        if card.shown then
            local dungeon = main.Data.dungeons[card.index]
            assert(card.highlighted == D.Suitable(dungeon), "highlight does not match suitability: " .. dungeon.slug)
            if card.highlighted then
                highlighted = highlighted + 1
                assert(card.badge.shown, "suitable card has no badge")
            end
            if card.watermark.shown then
                watermarks = watermarks + 1
                assert(tostring(card.watermark.texture):find("Media\\Faction"), "watermark is not the site emblem")
            end
            assert(card.quests:GetText() ~= "", "card stats row empty")
            assert(not card.meta:GetText():find(main.L["Level"], 1, true), "card still spells out the level label")
        end
    end
    -- 卡片用图标代替文字，完整说明在悬停提示里
    local rfcCard
    for _, card in ipairs(cards) do
        if card.shown and main.Data.dungeons[card.index].slug == "ragefire-chasm" then rfcCard = card end
    end
    assert(rfcCard.quests:GetText():find(D.CARD_ICON.boss, 1, true), "card has no boss icon")
    assert(not rfcCard.where:GetText():find(main.L["Entrance in %s"]:gsub("%%s", ""), 1, true), "card still says entrance in")
    GameTooltip.lines = {}
    rfcCard:onHover(true)
    local tip = table.concat(GameTooltip.lines, "\n")
    assert(tip:find((main.L["%d bosses"]):format(main.BossCount(main.Data.dungeons[rfcCard.index])), 1, true),
        "card tooltip has no boss count")
    assert(tip:find(main.L["Entrance in %s"]:gsub("%%s", ""), 1, true), "card tooltip has no entrance")
    rfcCard:onHover(false)
    assert(highlighted > 0 and watermarks > 0, ("highlighted %d watermarks %d"):format(highlighted, watermarks))
    assert(D.homeFirstSuitableRow ~= nil, "no suitable row found at level 16")
    playerLevel = saved
    D:ShowHome()
    -- 副本详情页：没有网站链接按钮，右上角是入口标记
    assert(D:Select(indexOf("ragefire-chasm"), "quests"))
    local detail = D.page.detail
    for _, f in ipairs(allFrames) do
        if f.parent == detail and f.label and tostring(f.label.text):find(main.L["Copy website link"], 1, true) then
            error("dungeon page still has a website link")
        end
    end
    assert(detail.markEntrance.shown, "no entrance button on the dungeon page")
    main.MainFrame:Hide()
end)
check("Toxic Soil is outside; expanded chain lists the owner once more as its last step", function()
    local D = main.modules.Dungeons
    local savedFaction = main.PlayerFaction
    main.PlayerFaction = function() return "A" end
    local saved = D.questState.expanded[92753]
    D.questState.expanded[92753] = true
    local ok, err = pcall(function()
        local rows = D.QuestEntries({ quests = { 92753 } })
        assert(rows[1].id == "section:outside", "explosives incorrectly start inside")
        local owners, steps = 0, 0
        for _, row in ipairs(rows) do
            if row.id == 92753 then owners = owners + 1 end
            if row.step then steps = steps + 1 end
        end
        -- 用户 2026-09-29：展开时副本任务行仍在最上面，链的最后一步再列出副本任务本身
        assert(owners == 1 and steps == 10 and rows[#rows].step == 92753, "wrong main/step row counts")
    end)
    D.questState.expanded[92753] = saved
    main.PlayerFaction = savedFaction
    assert(ok, err)
end)
check("external class quests have their own section and do not inflate dungeon recommendations", function()
    local D = main.modules.Dungeons
    local savedQuest, savedClass = main.Data.quests[1654], playerClass
    local savedFaction = UnitFactionGroup
    UnitFactionGroup = function() return "Alliance" end
    main.Data.quests[1654] = { min = 20, relatedExternal = true, classes = { "PALADIN" } }
    local dungeon = { quests = { 1654 } }
    playerClass = { "Paladin", "PALADIN" }
    local entries = D.QuestEntries(dungeon)
    assert(#entries == 2 and entries[1].id == "section:external", "external quest missing its section")
    assert(entries[2].id == 1654 and entries[2].tags:find(main.L["%s class quest"]:format(main.ItemFilter.ClassName("PALADIN")), 1, true),
        "external quest missing class label")
    local total, done, ready, active = D.QuestSummary(dungeon)
    assert(total == 0 and done == 0 and ready == 0 and active == 0, "external quest counted as ordinary dungeon quest")
    for _, entry in ipairs(D.Summary(100).prep) do
        assert(entry.quest ~= 1654, "external quest recommended as dungeon preparation")
    end
    playerClass = { "Warrior", "WARRIOR" }
    assert(#D.QuestEntries(dungeon) == 0, "paladin quest offered to another class")
    main.Data.quests[1654], playerClass = savedQuest, savedClass
    UnitFactionGroup = savedFaction
end)
check("class quests show only to their class, with the pickup and chain of the player's faction", function()
    local D, Tracker = main.modules.Dungeons, main.modules.InstanceTracker
    local savedClass, savedFaction = playerClass, UnitFactionGroup
    local quests = main.Data.quests
    local function Has(dungeon, questID)
        local _, info = D.QuestEntries(dungeon)
        return info[questID] ~= nil
    end
    local uldaman = { quests = { 1956 } }
    playerClass = { "Warrior", "WARRIOR" }
    UnitFactionGroup = function() return "Alliance" end
    assert(not Has(uldaman, 1956), "mage quest shown to a warrior")
    assert(D.QuestSummary(uldaman) == 0, "mage quest counted for a warrior")
    playerClass = { "Mage", "MAGE" }
    assert(Has(uldaman, 1956), "mage quest hidden from a mage")
    local _, chain, nextStep = D.Classify(1956)
    assert(chain[1] == 1953 and nextStep == 1953, "wrong first step")
    assert(main.QuestStart(quests[1953]).map == 1453 and Tracker.TrackTarget(1953).map == 1453, "alliance mage not sent to Stormwind")
    UnitFactionGroup = function() return "Horde" end
    assert(main.QuestStart(quests[1953]).map == 1454 and Tracker.TrackTarget(1953).map == 1454, "horde mage not sent to Orgrimmar")

    -- 种族限制：《堕落者纲要》亡灵接不了
    local savedRace, monastery = UnitRace, { quests = { 1049 } }
    UnitRace = function() return "Undead", "Scourge" end
    assert(not Has(monastery, 1049) and D.QuestSummary(monastery) == 0, "Compendium of the Fallen shown to undead")
    UnitRace = function() return "Tauren", "Tauren" end
    assert(Has(monastery, 1049), "Compendium of the Fallen hidden from tauren")
    UnitRace = savedRace
    -- 无限服有亡灵圣骑士与矮人萨满：厄运之槌的典籍任务两个阵营都能接
    playerClass = { "Paladin", "PALADIN" }
    assert(Has({ quests = { 7501 } }, 7501), "paladin tome hidden from horde paladins")
    playerClass = { "Shaman", "SHAMAN" }
    UnitFactionGroup = function() return "Alliance" end
    assert(Has({ quests = { 7505 } }, 7505), "shaman tome hidden from alliance shamans")

    -- 每个种族、职业组合：列出的任务与任务链每一步都必须是自己能做的
    local classes = { "WARRIOR", "PALADIN", "HUNTER", "ROGUE", "PRIEST", "SHAMAN", "MAGE", "WARLOCK", "DRUID" }
    local races = { Alliance = { "Human", "Dwarf", "NightElf", "Gnome", "Skyborne" },
        Horde = { "Orc", "Scourge", "Tauren", "Troll", "Skyborne" } }
    local combos = {}
    for side, list in pairs(races) do
        for _, race in ipairs(list) do
            for _, class in ipairs(classes) do
                tinsert(combos, { side, race, class })
            end
        end
    end
    do
        for _, combo in ipairs(combos) do
            local side, race, class = unpack(combo)
            UnitFactionGroup = function() return side end
            UnitRace = function() return race, race end
            playerClass = { class, class }
            for _, dungeon in ipairs(main.Data.dungeons) do
                local _, info = D.QuestEntries(dungeon)
                for questID, item in pairs(info) do
                    for _, stepID in ipairs(item.chain) do
                        assert(not quests[stepID] or main.QuestFits(quests[stepID]),
                            ("%s %s: quest %d has step %d"):format(race, class, questID, stepID))
                    end
                end
            end
        end
    end
    -- T0.5 链：部落法师走自己的版本
    UnitFactionGroup, UnitRace = function() return "Horde" end, savedRace
    playerClass = { "Mage", "MAGE" }
    local steps = {}
    for _, id in ipairs(select(2, D.Classify(8948))) do steps[id] = true end
    assert(steps[8915] and steps[8923] and steps[8978] and steps[8939] and steps[8930], "horde mage versions missing")
    assert(not steps[8905] and not steps[8926], "alliance druid versions left in the chain")
    playerClass, UnitFactionGroup, UnitRace = savedClass, savedFaction, savedRace
end)
check("dungeon card: a dungeon whose quests are all for the other faction says so", function()
    local D = main.modules.Dungeons
    local savedFaction = UnitFactionGroup
    local savedQuests = { main.Data.quests[-101], main.Data.quests[-102] }
    main.Data.quests[-101], main.Data.quests[-102] = { faction = "A", min = 10 }, { faction = "A", min = 12 }
    local dungeon = { quests = { -101, -102 } }
    UnitFactionGroup = function() return "Horde" end
    local total, _, _, _, others = D.QuestSummary(dungeon)
    assert(total == 0 and others == 2, ("horde sees total %d others %d"):format(total, others))
    UnitFactionGroup = function() return "Alliance" end
    total, _, _, _, others = D.QuestSummary(dungeon)
    assert(total == 2 and others == 0, "alliance does not see its own quests")
    main.Data.quests[-101], main.Data.quests[-102] = savedQuests[1], savedQuests[2]
    UnitFactionGroup = savedFaction
end)
check("dungeon card: only final dungeon quests count, and the badge follows accepted and done", function()
    local D = main.modules.Dungeons
    local saved = { main.Data.quests[-201], main.Data.quests[-202], main.Data.quests[-203] }
    local savedCompleted, savedActive = completedQuests, activeQuests
    -- -201 是 -202 的任务链前置步骤：副本任务只有 -202 与 -203 两个
    main.Data.quests[-201] = { min = 10 }
    main.Data.quests[-202] = { min = 12, before = { -201 } }
    main.Data.quests[-203] = { min = 12 }
    local dungeon = { quests = { -201, -202, -203 } }
    completedQuests, activeQuests = {}, {}
    local total, done, _, active = D.QuestSummary(dungeon)
    assert(total == 2, ("chain step counted as a dungeon quest: total %d"):format(total))
    assert(D.QuestBadge(total, done, active) == D.CARD_ICON.ready, "untaken quests are not shown with !")
    -- 前置正在做、另一个也接了：都接了没做完，用 ?
    activeQuests = { [-201] = true, [-203] = true }
    total, done, _, active = D.QuestSummary(dungeon)
    assert(active == 2 and D.QuestBadge(total, done, active) == D.CARD_ICON.active, "all taken but unfinished is not ?")
    -- 全部完成：绿勾
    completedQuests, activeQuests = { [-201] = true, [-202] = true, [-203] = true }, {}
    total, done, _, active = D.QuestSummary(dungeon)
    assert(done == 2 and D.QuestBadge(total, done, active) == D.CARD_ICON.done, "all done is not a check")
    completedQuests, activeQuests = savedCompleted, savedActive
    main.Data.quests[-201], main.Data.quests[-202], main.Data.quests[-203] = saved[1], saved[2], saved[3]
end)
check("dungeon card: quests in the log are not counted as to pick up", function()
    local D = main.modules.Dungeons
    local dungeon
    for _, d in ipairs(main.Data.dungeons) do if d.slug == "hall-of-thanes" then dungeon = d end end
    local savedFaction = UnitFactionGroup
    UnitFactionGroup = function() return "Alliance" end
    local savedCompleted, savedActive = completedQuests, activeQuests
    completedQuests, activeQuests = {}, {}
    local total = D.QuestSummary(dungeon)
    -- 全部接了、除了一个都交了
    local all = {}
    for _, id in ipairs(dungeon.quests) do
        local q = main.Data.quests[id]
        if not q.extra and (not q.faction or q.faction == "A") then tinsert(all, id) end
    end
    for i, id in ipairs(all) do
        if i == 1 then activeQuests[id] = true else completedQuests[id] = true end
        for _, step in ipairs(select(2, D.Classify(id)) or {}) do
            if step ~= id then completedQuests[step] = true end
        end
    end
    local _, done, ready, active = D.QuestSummary(dungeon)
    completedQuests, activeQuests = savedCompleted, savedActive
    UnitFactionGroup = savedFaction
    assert(total == #all and done == #all - 1 and ready == 0 and active == 1,
        ("total %d done %d ready %d active %d"):format(total, done, ready, active))
end)
check("instance tracker: external class quests only track accepted quests for their class", function()
    local savedClass, savedStatus, savedFaction = main.PlayerClass, main.QuestStatus, main.PlayerFaction
    main.PlayerClass = function() return "paladin" end
    main.QuestStatus = function() return "available" end
    main.PlayerFaction = function() return "A" end
    local dungeon = { quests = { 1654 } }
    local rows, done, outside = main.modules.InstanceTracker.QuestRows(dungeon)
    assert(#rows == 0 and done == 0 and outside == 0, "external quest counted as preparation")
    main.QuestStatus = function() return "active" end
    rows = main.modules.InstanceTracker.QuestRows(dungeon)
    assert(#rows == 1, "accepted class quest not tracked")
    main.PlayerClass = function() return "warrior" end
    rows = main.modules.InstanceTracker.QuestRows(dungeon)
    assert(#rows == 0, "wrong class quest tracked")
    main.PlayerClass, main.QuestStatus, main.PlayerFaction = savedClass, savedStatus, savedFaction
end)
check("instance tracker: shows in an instance, tracks kills per instance copy, quests and sections", function()
    local T = main.modules.InstanceTracker
    local f = WowHandbookInstanceFrame
    assert(T.enabled and f and f.shown, "tracker not shown inside Ragefire Chasm")
    local runs = main.charDB.instanceRuns
    local function killed(encounterName, units)
        fireAll("ENCOUNTER_END", 1, encounterName, 1, 5, 1, units or {})
    end
    local function targetGUID(guid)
        local saved = UnitGUID
        UnitGUID = function(unit) if unit == "target" then return guid end return saved(unit) end
        fireAll("PLAYER_TARGET_CHANGED")
        UnitGUID = saved
    end
    local function progress()
        return (f.progress:GetText():gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""):gsub("(%d)/(%d)", "%1 / %2"))
    end
    assert(progress() == "0 / 4", "progress: " .. progress())
    -- 首领战结束：按本场首领的 creatureID 对应
    targetGUID("Creature-0-1-389-100-9999-0000AAAA")
    killed("Bazzalan", { { creatureID = 11519, creatureName = "Bazzalan", remainingHealthPercent = 0 } })
    assert(runs[389].killed["npc:11519"] and progress() == "1 / 4", "kill by creature ID not tracked")
    killed("Some Trogg", { { creatureID = 9999, creatureName = "Some Trogg", remainingHealthPercent = 0 } })
    assert(progress() == "1 / 4", "trash counted as a boss")
    fireAll("ENCOUNTER_END", 1, "Oggleflint", 1, 5, 0, { { creatureID = 11517, creatureName = "Oggleflint" } })
    assert(not runs[389].killed["npc:11517"], "a wipe counted as a kill")
    -- 同一实例里死亡跑尸、重进：保留；选中另一个实例编号的怪：新进度，清空
    fireAll("PLAYER_ENTERING_WORLD")
    assert(runs[389].killed["npc:11519"], "kills lost on re-entering the same instance")
    targetGUID("Creature-0-1-389-200-9999-0000BBBB")
    assert(not runs[389].killed["npc:11519"], "new instance copy did not reset kills")
    killed("Oggleflint", { { creatureID = 11517, creatureName = "Oggleflint" } })
    assert(runs[389].killed["npc:11517"], "kill after reset not tracked")
    -- 秘密值：creatureID、名字都加密时跳过不报错；creatureID 加密时按名字对应
    targetGUID(SECRET)
    killed(SECRET, { { creatureID = SECRET, creatureName = SECRET } })
    assert(not runs[389].killed["npc:11518"], "secret values counted as a kill")
    killed("Jergosh", { { creatureID = SECRET, creatureName = "Jergosh the Invoker" } })
    assert(runs[389].killed["npc:11518"], "kill with a secret creature ID not matched by name")
    -- 没有首领列表时按首领战名字对应
    killed("Taragaman the Hungerer")
    assert(runs[389].killed["npc:11520"], "encounter end not matched by name")
    -- 战斗记录是受限事件：任何时候都不订阅
    for _, frame in ipairs(allFrames) do
        assert(not frame.events.COMBAT_LOG_EVENT_UNFILTERED, "combat log subscribed (blocked by the client)")
    end
    -- 任务：已接的列出进度，未接的只给数量
    local rfc
    for index, dungeon in ipairs(main.Data.dungeons) do if dungeon.slug == "ragefire-chasm" then rfc = index end end
    local questID
    for _, id in ipairs(main.Data.dungeons[rfc].quests) do
        local q = main.Data.quests[id]
        if q.faction ~= "A" and not completedQuests[id] then questID = id break end
    end
    activeQuests[questID] = true
    questObjectives[questID] = { { text = "Ragefire Trogg slain: 3/8", finished = false } }
    local rows = T.QuestRows(main.Data.dungeons[rfc])
    assert(rows[1] and rows[1].id == questID and rows[1].kind == "active", "active quest not listed")
    T.Refresh()
    completeQuests[questID] = true
    rows = T.QuestRows(main.Data.dungeons[rfc])
    assert(rows[1].kind == "complete", "complete quest not marked")
    activeQuests[questID], completeQuests[questID], questObjectives[questID] = nil, nil, nil
    -- 卡片：首领行悬停显示掉落，点击打开手册掉落页；任务行悬停显示目标与奖励，点击打开任务页并选中
    T.Refresh()
    local bossRow, questRow
    for _, row in ipairs(f.rows) do
        if row.shown and rawget(row, "boss") and not bossRow then bossRow = row end
        if row.shown and rawget(row, "questID") and not questRow then questRow = row end
    end
    assert(bossRow and bossRow.scripts.OnEnter, "no hoverable boss row")
    GameTooltip.lines, GameTooltip.doubleLines = {}, {}
    GameTooltip.AddDoubleLine = function(self, left) tinsert(self.doubleLines, left) end
    bossRow.scripts.OnEnter(bossRow)
    local lootCount = 0
    for _, entry in ipairs(bossRow.boss.items or {}) do lootCount = lootCount + 1 end
    assert(#GameTooltip.doubleLines == math.min(lootCount, 14), ("boss tooltip lists %d of %d items"):format(#GameTooltip.doubleLines, lootCount))
    bossRow.scripts.OnLeave(bossRow)
    bossRow.scripts.OnClick(bossRow)
    assert(WowHandbookMainFrame.shown and main.modules.Dungeons.page.detail.shown, "boss click did not open the loot page")
    main.MainFrame:Hide()
    activeQuests[questID] = true
    questObjectives[questID] = { { text = "Ragefire Trogg slain: 3/8", finished = false } }
    T.Refresh()
    for _, row in ipairs(f.rows) do
        if row.shown and rawget(row, "questID") == questID then questRow = row end
    end
    assert(questRow and questRow.tag:GetText():find("3/8", 1, true), "quest row does not show the objective count")
    -- 多个目标：各自显示数量，接口给的数量优先于文字
    questObjectives[questID] = { { text = "Ragefire Trogg slain: 3/8", finished = false },
        { text = "Hide", numFulfilled = 5, numRequired = 5, finished = true } }
    T.Refresh()
    -- 已完成的目标换成绿勾，不再写 5/5
    assert(questRow.tag:GetText():find("3/8", 1, true) and questRow.tag:GetText():find(T.QUEST_ICON.done, 1, true)
        and not questRow.tag:GetText():find("5/5", 1, true), "quest row does not show every objective count")
    questObjectives[questID] = { { text = "Ragefire Trogg slain: 3/8", finished = false } }
    GameTooltip.lines = {}
    questRow.scripts.OnEnter(questRow)
    local found = false
    for _, line in ipairs(GameTooltip.lines) do if line == "Ragefire Trogg slain: 3/8" then found = true end end
    assert(found, "quest tooltip has no objectives")
    -- 左键在地图上标记该找的人（副本里不标副本入口）；右键弹出菜单，选“在手册中查看”打开任务页并选中
    waypoint = nil
    questRow.scripts.OnClick(questRow, "LeftButton")
    assert(not (WowHandbookMainFrame and WowHandbookMainFrame.shown), "left click opened the handbook")
    main.modules.Dungeons.questState.selected = nil
    questRow.scripts.OnClick(questRow, "RightButton")
    assert(WowHandbookContextMenu.shown and not (WowHandbookMainFrame and WowHandbookMainFrame.shown),
        "quest right-click should open a menu, not the handbook")
    assert(WowHandbookContextMenu.rows[1].entry.kind == "title", "row menu has no title")
    contextClick(main.L["Open in WoW Handbook"])
    assert(not WowHandbookContextMenu.shown, "menu stayed open after choosing an action")
    assert(main.modules.Dungeons.questState.selected == questID, "menu did not open the quest in the handbook")
    main.MainFrame:Hide()
    activeQuests[questID], questObjectives[questID] = nil, nil
    GameTooltip.AddDoubleLine = nil
    -- 收起、关闭：关闭后同一次副本内不再自动弹出，/wh instance 可以再打开
    local tall = f.height
    main.db.modules.InstanceTracker.collapsed = true
    T.Refresh()
    assert(f.height < tall, "collapse did not shrink the window")
    assert(f.nextRow.shown and f.nextRow.boss and not f.nextRow.killed, "collapsed card does not show the next boss")
    assert(f.nextRow.name:GetText():find(main.BossName(f.nextRow.boss), 1, true), "collapsed next boss has the wrong name")
    main.db.modules.InstanceTracker.collapsed = false
    T.Refresh()
    assert(not f.nextRow.shown, "next boss row stays when expanded")
    main.db.modules.InstanceTracker.collapsed = true
    T.Refresh()
    main.db.modules.InstanceTracker.collapsed = false
    f.close.scripts.OnClick(f.close)
    assert(not f.shown, "close did not hide")
    fireAll("ZONE_CHANGED_NEW_AREA")
    assert(not f.shown, "reopened after closing")
    SlashCmdList.WOWHANDBOOK("instance")
    assert(f.shown, "/wh instance did not reopen")
    -- 共用副本 ID 的分区：哪个分区的首领死了就切到哪个区
    local savedInstance = GetInstanceInfo
    GetInstanceInfo = function() return "Scarlet Monastery", "party", 1, "", 5, 0, false, 189 end
    fireAll("PLAYER_ENTERING_WORLD")
    assert(f.section.shown, "no section selector for a shared instance")
    local library, libraryBoss
    for index, dungeon in ipairs(main.Data.dungeons) do
        if dungeon.slug == "scarlet-monastery-library" then
            library = dungeon
            for _, boss in ipairs(dungeon.bosses) do if boss.npcID then libraryBoss = boss break end end
        end
    end
    killed(libraryBoss.name.enUS, { { creatureID = libraryBoss.npcID, creatureName = libraryBoss.name.enUS } })
    assert(f.title:GetText() == main.Name(library.name), "did not switch to the library: " .. tostring(f.title:GetText()))
    -- 离开副本：换成副本外的任务小窗（显示刚才的副本），注销首领事件
    GetInstanceInfo = function() return "Durotar", "none", 0, "", 0, 0, false, 1 end
    fireAll("PLAYER_ENTERING_WORLD")
    assert(f.shown and f.arrow.shown and not f.section.shown, "outside mode not shown after leaving")
    assert(main.Data.dungeons[T.SelectedIndex()].instanceID == 189, "outside window did not keep the last instance")
    for _, frame in ipairs(allFrames) do
        assert(not frame.events.ENCOUNTER_END, "encounter events still registered outside instances")
    end
    GetInstanceInfo = savedInstance
end)
check("XML pin templates match the names used in code and only inherit templates the client has", function()
    local xml = assert(io.open("WowHandbook/UI/MapPins.xml")):read("a")
    -- 已对照 1.60.1 客户端界面源码确认存在的暴雪模板；新增继承前先核对源码再加进来
    local CLIENT_TEMPLATES = { FlightPointPinTemplate = true }
    for parents in xml:gmatch('inherits="([^"]+)"') do
        for parent in parents:gmatch("[%w_]+") do
            assert(CLIENT_TEMPLATES[parent], "inherits a template not confirmed in the client: " .. parent)
        end
    end
    -- 不继承模板的图钉必须在创建时混入基础图钉方法，否则地图放置图钉时会调用空值
    for tag in xml:gmatch("<Frame[^>]-/?>") do
        if not tag:find("inherits=") and not tag:find("/>$") then
            local name = tag:match('name="([^"]+)"')
            local body = xml:match('name="' .. name .. '".-</Frame>')
            assert(body and body:find("Mixin%(self, MapCanvasPinMixin%)"), name .. " has no pin methods")
        end
    end
    local defined = {}
    for name in xml:gmatch('name="(WowHandbook[%w_]+)"') do defined[name] = true end
    local lua = assert(io.open("WowHandbook/Modules/WorldMap.lua")):read("a")
    local used = 0
    for name in lua:gmatch('"(WowHandbook[%w_]+Template)"') do
        used = used + 1
        assert(defined[name], "template not defined in MapPins.xml: " .. name)
    end
    assert(used > 0, "no templates referenced")
end)

check("game-window pages only use templates confirmed in the forever client source", function()
    -- 已对照 Gethe/wow-ui-source forever 分支确认存在的暴雪模板（技能书、天赋窗口、分页列表、菜单与滑条）；
    -- 新用一个暴雪模板前先核对源码再加进来
    local CLIENT_TEMPLATES = {
        PagedCondensedVerticalGridContentFrameTemplate = true, StaticGridLayoutFrame = true,
        PagingControlsHorizontalTemplate = true, SpellBookItemTemplate = true, SpellBookHeaderTemplate = true,
        SpellBookCategoryTabTemplate = true, ClassTalentsFrameTabTemplate = true, ClassTalentTreeHeaderTemplate = true,
        WowStyle1DropdownTemplate = true, MinimalSliderWithSteppersTemplate = true, UIPanelButtonTemplate = true,
        -- 角色窗口（Camelot 版 CharacterFrame.xml 与 SharedUIPanelTemplates.xml）
        LargeSideTabButtonTemplate = true, CharacterStatFrameCategoryTemplate = true, MinimalScrollBar = true,
        ModelSceneMixinTemplate = true, BackdropTemplate = true,
        -- 战利品窗口（LootHistory.xml 用的同一套面板；标签见 SharedUIPanelTemplates.xml）
        DefaultPanelFlatTemplate = true, PanelTabButtonTemplate = true,
    }
    local xml = assert(io.open("WowHandbook/UI/NativeTemplates.xml")):read("a")
    local defined = {}
    for name in xml:gmatch('name="(WowHandbook[%w_]+)"') do defined[name] = true end
    for parents in xml:gmatch('inherits="([^"]+)"') do
        for parent in parents:gmatch("[%w_]+") do
            assert(CLIENT_TEMPLATES[parent], "inherits a template not confirmed in the client: " .. parent)
        end
    end
    for _, file in ipairs({ "NativeSpellList", "NativeTalentView", "NativeTabs", "InstanceMap", "BisGear", "Mail",
        "LootView" }) do
        local lua = assert(io.open("WowHandbook/Modules/" .. file .. ".lua")):read("a")
        for name in lua:gmatch('"([%w_]+Template)"') do
            assert(CLIENT_TEMPLATES[name] or defined[name], file .. " uses an unconfirmed template: " .. name)
        end
    end
end)

check("rare pets: hunters only, tame-now filter, auto and manual tamed, tooltip line", function()
    local module = main.modules.HunterPets
    local pets = main.Data.hunterPets
    assert(pets and next(pets.beasts) and #pets.families > 0, "no rare pet data")
    assert(pets.abilities == nil, "pet abilities should live on the website only")
    for id, beast in pairs(pets.beasts) do
        assert(beast.rank == "rare" or beast.rank == "rareelite" or beast.featured, "non-rare beast exported: " .. id)
    end
    assert(not main.MainFrame:HasTab("hunterPets"), "pet tab registered for a mage")
    local savedClass, savedGUID = playerClass, UnitGUID
    playerClass = { "Hunter", "HUNTER" }
    main.charDB.tamedPets = nil
    module.enabled = false
    main:EnableModule(module)
    assert(main.MainFrame:HasTab("hunterPets"), "pet tab not registered for a hunter")
    main.MainFrame:Open("hunterPets")
    assert(module.page and module.page:IsVisible(), "pet page not visible")
    -- 现在能驯服：都不高于玩家等级，按等级升序；Humar（23 级）在 20 级时不在里面
    local now = module.Pets("now", 20)
    assert(#now > 0, "no rare pet tameable at 20")
    for index, row in ipairs(now) do
        assert(row.beast.levels[1] <= 20, "a rare pet above level 20 listed as tameable")
        assert(index == 1 or now[index - 1].beast.levels[1] <= row.beast.levels[1], "not sorted by level")
        assert(row.id ~= 5828, "Humar listed at level 20")
    end
    -- 召出 Humar：宠物 GUID 里的生物 ID 自动记为已驯服
    UnitGUID = function(unit) if unit == "pet" then return "Pet-0-1-0-1-5828-0100ABCDEF" end return savedGUID(unit) end
    module.CheckPet()
    assert(module.IsTamed(5828), "summoned rare pet not checked off")
    local tamed = module.Pets("tamed", 20)
    assert(#tamed == 1 and tamed[1].id == 5828, "tamed filter wrong")
    -- 普通宠物（不在追踪表里）不记
    UnitGUID = function(unit) if unit == "pet" then return "Pet-0-1-0-1-1-0100ABCDEF" end return savedGUID(unit) end
    module.CheckPet()
    assert(main.charDB.tamedPets[1] == nil, "untracked pet recorded")
    main.db.modules.HunterPets.selected = "tamed"
    module.Refresh()
    assert((module.page.summary:GetText() or ""):find("1", 1, true), "summary missing tamed count")
    main.db.modules.HunterPets.selected = "cat"
    module.Refresh()
    -- 指向 Humar 那一行：提示里有攻击间隔、网站看点与驯服提示
    local humarRow
    for _, row in ipairs(module.page.rows) do
        if row.data and row.data.id == 5828 then humarRow = row end
    end
    assert(humarRow and humarRow.specials:GetText() ~= "", "Humar row has no specials line")
    GameTooltip.lines = {}
    humarRow:GetScript("OnEnter")(humarRow)
    local text = table.concat(GameTooltip.lines, "\n")
    assert(text:find(main.Name(pets.beasts[5828].why), 1, true) and text:find("1.3", 1, true),
        "pet tooltip misses why or swing: " .. text)
    local catName = main.Name(pets.families[2].name)
    assert(pets.families[2].slug == "cat", "family order changed")
    assert((module.page.title:GetText() or ""):find(catName, 1, true), "family title missing")
    -- 特点：Humar 攻击间隔 1.3 秒（快 54%）、网站标签；没有特点的宠物显示家族专属技能
    local humar = pets.beasts[5828]
    assert(humar.attack == 1.3 and humar.why and humar.tags, "Humar specials not exported")
    local specials = module.Specials(humar)
    assert(specials:find("54", 1, true) and specials:find(main.L["Unique look"], 1, true), "specials wrong: " .. specials)
    for _, beast in pairs(pets.beasts) do
        if not (beast.attack or beast.teaches or beast.tags) then
            assert(module.Specials(beast):find((main.L["Family ability: %s"]):gsub("%%s", ""), 1, true),
                "plain rare pet shows no family ability")
            break
        end
    end
    local worg = pets.beasts[9696]
    assert(worg and worg.teaches and #worg.teaches == 2, "Bloodaxe Worg taught ranks missing")
    -- 宠物名以客户端为准：NPC 鼠标提示第一行（Ghostfang 网站自译“幽牙”，游戏里是“幽魂之牙”）
    local savedTooltipInfo = C_TooltipInfo
    C_TooltipInfo = { GetItemByID = savedTooltipInfo.GetItemByID, GetHyperlink = function(link)
        if link == "unit:Creature-0-0-0-0-276111-0" then return { lines = { { leftText = "幽魂之牙" } } } end
    end }
    main.db.modules.HunterPets.selected = "all"
    module.Refresh()
    local found = false
    for _, row in ipairs(module.page.rows) do
        if row.data and row.data.id == 276111 and row:IsShown() then
            found = (row.name:GetText() or ""):find("幽魂之牙", 1, true) ~= nil
        end
    end
    assert(found, "client NPC name not used for Ghostfang")
    assert(main.NpcName(1) == nil, "unknown NPC got a name")
    C_TooltipInfo = savedTooltipInfo
    -- 鼠标提示：Humar 是稀有豹，已驯服
    local line = module.TooltipLine(5828)
    assert(line and line:find(catName, 1, true) and line:find(main.L["Rare pet"], 1, true)
        and line:find(main.L["Tamed"], 1, true), "tooltip line wrong: " .. tostring(line))
    assert(module.TooltipLine(1) == nil, "non-tracked beast got a tooltip line")
    main.db.modules.HunterPets.selected = nil
    main.charDB.tamedPets = nil
    UnitGUID, playerClass = savedGUID, savedClass
end)

check("dungeon helper outside instances: suitable dungeons first, chains and quest-giver waypoints", function()
    local T = main.modules.InstanceTracker
    local settings = main.db.modules.InstanceTracker
    local savedInstance = GetInstanceInfo
    GetInstanceInfo = function() return "Durotar", "none", 0, "", 0, 0, false, 1 end
    fireAll("PLAYER_ENTERING_WORLD")
    local f = WowHandbookInstanceFrame
    assert(settings.shown == true and f.shown and f.arrow.shown, "outside quest window not shown by default")
    for _, frame in ipairs(allFrames) do
        assert(not frame.events.ENCOUNTER_END, "boss events registered outside instances")
    end
    -- 选择器：适合当前等级的在前，且都在等级区间前后 2 级内
    local suitable, others = T.DungeonOrder()
    assert(#suitable > 0 and #others > 0, "dungeon order empty")
    for _, index in ipairs(suitable) do
        local levels = main.Data.dungeons[index].levels
        assert(levels[1] - 2 <= 20 and levels[2] + 2 >= 20, "unsuitable dungeon listed first")
    end
    main.charDB.dungeonQuests = { dungeon = main.Data.dungeons[others[1]].slug }
    T.Refresh()
    assert(T.SelectedIndex() == others[1], "picked dungeon not kept")
    f.titleHover.scripts.OnClick(f.titleHover)
    local first = T.MenuRow(1)
    assert(first and first.shown and first.index == suitable[1], "menu does not start with the most suitable dungeon")
    first.scripts.OnClick(first)
    assert(T.SelectedIndex() == suitable[1], "menu click did not switch dungeon")
    -- 找一个有任务链、该做的一步在副本外接且有坐标的副本任务
    local found
    for index, dungeon in ipairs(main.Data.dungeons) do
        if not found and not dungeon.aggregateOnly and dungeon.faction ~= "alliance" then
            for _, item in ipairs(T.QuestGroups(dungeon).outside) do
                local step = main.Data.quests[item.nextStep or item.id]
                if not found and #item.chain > 1 and step and step.start and step.start.map and step.start.x then
                    found = { index = index, item = item, step = step }
                end
            end
        end
    end
    assert(found, "no dungeon quest chain to test")
    T.Select(found.index)
    local function visibleRows()
        local n = 0
        for _, row in ipairs(f.rows) do if row.shown then n = n + 1 end end
        return n
    end
    local before = visibleRows()
    local chainRow
    for _, row in ipairs(f.rows) do
        if row.shown and rawget(row, "item") and row.item.id == found.item.id and not rawget(row, "isStep") then chainRow = row end
    end
    assert(chainRow and chainRow.toggle.shown, "chain quest row missing")
    chainRow.toggle.scripts.OnClick(chainRow.toggle)
    assert(visibleRows() == before + #found.item.chain, "chain steps not expanded")
    waypoint = nil
    chainRow.scripts.OnClick(chainRow, "LeftButton")
    assert(waypoint and waypoint.map == found.step.start.map, "quest giver not marked")
    -- 已接且可交：标记交任务的人
    local target = found.item.nextStep or found.item.id
    local quest = main.Data.quests[target]
    if quest.finish and quest.finish.map then
        activeQuests[target], completeQuests[target] = true, true
        local source, role = T.TrackTarget(target, found.index)
        assert(role == "finish" and source == quest.finish, "turn-in NPC not targeted")
        activeQuests[target], completeQuests[target] = nil, nil
    end
    -- 收起只剩标题行
    local tall = f.height
    settings.collapsed = true
    T.Refresh()
    assert(f.height < tall, "collapse did not shrink the outside window")
    settings.collapsed = false
    T.Refresh()
    -- /wh quests 关闭并记住；设置里打开立即显示
    SlashCmdList.WOWHANDBOOK("quests")
    assert(not f.shown and settings.shown == false, "/wh quests did not hide")
    fireAll("ZONE_CHANGED_NEW_AREA")
    assert(not f.shown, "hidden outside window came back on zone change")
    settings.shown = true
    T:Refresh()
    assert(f.shown, "settings toggle did not show the window")
    -- 回到副本：换成首领进度
    GetInstanceInfo = savedInstance
    fireAll("PLAYER_ENTERING_WORLD")
    assert(f.shown and not f.arrow.shown, "inside mode not restored")
end)

check("BiS page: a side tab on the character window opens native-looking BiS gear slots", function()
    local Module = main.modules.BisGear
    assert(Module and Module.enabled, "BiS module not enabled")
    assert(main.Data.bisGear == nil and packLoads == 0, "BiS data must not load at login")
    disabledPack = true
    assert(not main.LoadData("bisGear"), "a disabled data pack should report failure")
    disabledPack = false
    assert(main.LoadData("bisGear") and main.LoadData("bisGear") and packLoads == 1, "the data pack should load once")
    local data = main.Data.bisGear
    assert(data and data.classes.mage and #data.classes.mage.specs == 3, "no BiS data for mages")
    assert(not Module.host(), "the page was built before the character window existed")
    -- 模拟角色窗口（forever 分支 Camelot 版 CharacterFrame）：竖排模式标签、左栏宿主与暴雪按方法名调用的切换函数
    CharacterFrame = CreateFrame("Frame", "CharacterFrame", UIParent)
    CharacterFrame.shown = false
    CharacterFrame:SetWidth(631)
    CharacterFrame.LeftPaneHost = CreateFrame("Frame", nil, CharacterFrame)
    CharacterFrame.LeftPaneHost:SetWidth(398)
    CharacterFrame.ModeTabs = CreateFrame("Frame", nil, CharacterFrame)
    CharacterFrame.ModeTabs.Tabs = {}
    for i = 1, 6 do
        CharacterFrame.ModeTabs.Tabs[i] = CreateFrame("Frame", nil, CharacterFrame.ModeTabs, "LargeSideTabButtonTemplate")
    end
    CharacterFrame.ModeTabs.CharacterTab = CharacterFrame.ModeTabs.Tabs[1]
    CharacterFrame.ModeTabs.Tabs[6].shown = false -- 例如没有统计页时，最后一个标签隐藏
    CharacterFrame.selectedTab = 1
    CharacterModelScene = CreateFrame("Frame", "CharacterModelScene", CharacterFrame)
    local subframe
    CharacterFrame.ShowSubFrame = function(_, name) subframe = name end
    CharacterFrame.OnModeTabClicked = function() end
    CharacterFrame.UpdateTabLayout = function() end
    CharacterFrame.RefreshDisplay = function() end
    local slotIDs = {}
    GetInventorySlotInfo = function(slot)
        slotIDs[slot] = slotIDs[slot] or (#(function() local n = {} for k in pairs(slotIDs) do n[#n + 1] = k end return n end)() + 1)
        return slotIDs[slot], "Interface\\PaperDoll\\UI-PaperDoll-Slot-" .. slot
    end
    local worn = {}
    GetInventoryItemID = function(_, id) return worn[id] end
    GetInventoryItemLink = function(_, id) return worn[id] and ("item:" .. worn[id]) end
    local savedInfo, savedName = C_Item.GetItemInfo, C_Item.GetItemNameByID
    local altMinLevel = 1
    C_Item.GetItemInfo = function(id) return "Item " .. id, "item:" .. id, 3, 20, altMinLevel end
    C_Item.GetItemNameByID = function(id) return "Item " .. id end
    C_Item.GetItemStats = function() return { ITEM_MOD_STAMINA_SHORT = 4 } end
    C_Item.GetItemStatDelta = function() return { ITEM_MOD_STAMINA_SHORT = 3, ITEM_MOD_INTELLECT_SHORT = -1 } end
    ITEM_MOD_STAMINA_SHORT, ITEM_MOD_INTELLECT_SHORT = "耐力", "智力"

    main:DisableModule(Module)
    main:EnableModule(Module)
    local host = Module.host()
    assert(host and host.tab.template == "LargeSideTabButtonTemplate", "BiS tab should use the game's side tab template")
    assert(host.tab.relativeTo == CharacterFrame.ModeTabs.Tabs[5], "tab not placed below the last shown game tab")
    assert(host.tab.parent ~= CharacterFrame.ModeTabs, "our tab must not join the game's tab list")
    assert(#CharacterFrame.ModeTabs.Tabs == 6, "the game's tab list was changed")
    CharacterFrame:Show()
    assert(not host.view, "the page should only be built when opened")

    -- 打开：19 个装备栏按原生布局，20 级的角色看 20 级组；部落角色看不到联盟独有的装备
    -- 数据包被停用时点标签不打开页面也不报错；启用后点标签才加载
    main.Data.bisGear, disabledPack = nil, true
    host.tab.customMouseUpHandler(host.tab, "LeftButton", true)
    assert(not host.selected and not host.view, "the page opened without its data")
    disabledPack = false
    host.tab.customMouseUpHandler(host.tab, "LeftButton", true)
    assert(main.Data.bisGear and packLoads == 2, "clicking the tab did not load the data pack")
    main.Data.bisGear = data
    local view = host.view
    assert(view and view.shown and host.tab.checked, "BiS page not shown")
    assert(not CharacterModelScene.shown, "the game's character model should hide under the BiS page")
    local count = 0
    for _ in pairs(view.slots) do count = count + 1 end
    assert(count == 19, "expected 19 gear slots, got " .. count)
    assert(view.set and view.set.id == "20" and not view.set.kind, "level 20 set not chosen by default")
    for _, entry in pairs(view.filled) do
        assert(entry[3] ~= "A", "alliance-only pick shown to a horde character")
    end
    -- 模型：原生角色信息同款场景，玩家模型不自动穿身上的装备，改为试穿推荐装备
    local actor = view.model.actor
    assert(view.model.template == "ModelSceneMixinTemplate" and view.model.sceneID == 595, "model should use the character sheet scene")
    local filledCount = 0
    for _ in pairs(view.filled) do filledCount = filledCount + 1 end
    assert(actor.unit == "player" and actor.autoDress == false and #actor.tried == filledCount, "model not dressed in the BiS gear")
    assert(actor.tried[1]:find("^item:%d+$"), "model should try on the full item link")
    -- 客户端还没有数据的物品不试穿（否则模型上画成黑影），数据到了刷新时补上
    local cachedInfo = C_Item.GetItemInfo
    C_Item.GetItemInfo = function() return nil end
    view:Refresh()
    assert(#actor.tried == 0, "uncached items should not be tried on")
    C_Item.GetItemInfo = cachedInfo
    view:Refresh()
    assert(#actor.tried == filledCount, "model not re-dressed once item data arrived")
    -- 有推荐的一格（没学专业时，低等级的头部可能空着：那时的头盔多是专业装备）
    local headSlot
    for _, slot in ipairs({ "ChestSlot", "LegsSlot", "MainHandSlot", "HeadSlot" }) do
        headSlot = headSlot or (view.slots[slot].entry and slot)
    end
    local head = headSlot and view.slots[headSlot]
    assert(head and head.entry and head.icon.texture, "no filled gear slot")
    assert(not view.slots.ShirtSlot.entry and view.slots.ShirtSlot.icon.texture:find("ShirtSlot"), "shirt slot should look empty")
    assert(host.standIn.shown and host.standIn.relativeTo == CharacterFrame.ModeTabs.Tabs[1] and not host.standIn.checked,
        "stand-in tab should cover the game's selected tab")
    local rows = 0
    for _, row in ipairs(view.rows) do if row.shown then rows = rows + 1 end end
    assert(rows > 10 and view.rows[1].text.text ~= "" and view.rows[1].name.text ~= "", "source list empty")
    -- 来源列表在滚动区域里，高度随行数变化
    assert(view.rows[1].parent == view.list and view.list.height == rows * 32, "source list not inside the scroll area")
    -- 按住 Alt：只展开鼠标所在那一格的备选（像原生换装备的弹出栏），其他格不动
    local function ShownAlts()
        local shown = {}
        for slot, button in pairs(view.slots) do
            for _, alt in ipairs(button.alts) do
                if alt.shown then shown[slot] = (shown[slot] or 0) + 1 end
            end
        end
        return shown
    end
    local hoverSlot
    for _, slot in ipairs({ "Finger1Slot", "HeadSlot", "ChestSlot", "LegsSlot", "MainHandSlot" }) do
        local button = view.slots[slot]
        if button.entry and #button.entry > 0 then
            for _, entry in ipairs(view.set.alts) do
                if entry[2] == button.entry[2] then hoverSlot = hoverSlot or slot end
            end
        end
    end
    assert(hoverSlot, "no slot with alternatives to hover")
    local hovered = view.slots[hoverSlot]
    hovered.IsMouseOver = function() return true end
    hovered.scripts.OnEnter(hovered)
    assert(not next(ShownAlts()), "alternatives shown without Alt")
    altDown = true
    fireAll("MODIFIER_STATE_CHANGED", "LALT", 1)
    local shown = ShownAlts()
    assert(shown[hoverSlot] and shown[hoverSlot] > 0, "hovered slot did not open its alternatives")
    for slot in pairs(shown) do assert(slot == hoverSlot, "alternatives opened on a slot not under the mouse: " .. slot) end
    local firstAlt = hovered.alts[1]
    assert(firstAlt.entry[2] == hovered.entry[2], "alternative for the wrong slot")
    GameTooltip.lines = {}
    firstAlt.scripts.OnEnter(firstAlt)
    assert(not table.concat(GameTooltip.lines, "\n"):find(main.L["Alternatives:"], 1, true), "alternative tooltip should not list alternatives again")
    -- 鼠标从装备格移到它的备选格上：弹出栏保持；所选等级还穿不上的备选不列
    hovered.IsMouseOver = function() return false end
    firstAlt.IsMouseOver = function() return true end
    hovered.scripts.OnLeave(hovered)
    runTimers(0)
    assert(firstAlt.shown, "flyout closed while the mouse is on it")
    altMinLevel = 99
    view:Refresh()
    assert(not firstAlt.shown, "alternative above the chosen level shown")
    altMinLevel = 1
    view:Refresh()
    assert(firstAlt.shown, "flyout not restored after refresh")
    -- 鼠标离开整组：收起
    firstAlt.IsMouseOver = function() return false end
    firstAlt.scripts.OnLeave(firstAlt)
    runTimers(0)
    assert(not next(ShownAlts()), "flyout still open after the mouse left")
    -- 松开 Alt 也收起
    hovered.IsMouseOver = function() return true end
    hovered.scripts.OnEnter(hovered)
    assert(next(ShownAlts()), "flyout did not reopen")
    altDown = false
    fireAll("MODIFIER_STATE_CHANGED", "LALT", 0)
    assert(not next(ShownAlts()), "alternatives still shown after releasing Alt")
    hovered.IsMouseOver = nil

    -- 鼠标提示：客户端的物品提示 + 获取途径 + 换上后的属性变化 + 备选
    GameTooltip.SetItemByID = function(self, id) self.itemID = id end
    GameTooltip.lines = {}
    head.scripts.OnEnter(head) -- 这一格身上没穿东西：列出这件的全部属性
    assert(table.concat(GameTooltip.lines, "\n"):find("+4 耐力", 1, true), "tooltip lacks the item's stats")
    worn[slotIDs[headSlot]] = 999999 -- 身上穿着别的：列出换上后的变化
    GameTooltip.lines = {}
    head.scripts.OnEnter(head)
    local text = table.concat(GameTooltip.lines, "\n")
    assert(GameTooltip.itemID == head.entry[1], "tooltip should show the client's item tooltip")
    assert(text:find(Module.SourceText(head.entry), 1, true), "tooltip lacks the source")
    assert(text:find("+3 耐力", 1, true) and text:find("-1 智力", 1, true), "tooltip lacks the stat changes")

    -- 已穿上：打勾，数量计入
    worn[slotIDs[headSlot]] = head.entry[1]
    fireAll("PLAYER_EQUIPMENT_CHANGED")
    runTimers(1)
    assert(head.check.shown and view.summary.text:find("1"), "worn piece not marked")

    -- 等级条：逐级推荐（网站算法每一级的结果），默认角色等级；拖到别的等级换成那一级的装备
    assert(view.levelSlider.value == 20 and view.levelSlider.low == 1 and view.levelSlider.high == 60, "level bar not set to the character level")
    local spec = data.classes.mage.specs[data.classes.mage.default]
    local changes = 0
    for _, row in ipairs(spec.timeline) do if row[1] > 1 and row[1] <= 60 then changes = changes + 1 end end
    assert(changes > 20, "no per-level changes in the BiS data")
    view.levelSlider.onValue(35)
    assert(view.set.level == 35 and view.set.id == "40" and view.set.site, "level 35 should use the 31-40 band")
    for _, entry in ipairs(view.set.gear) do assert(entry[3] ~= "A", "alliance-only pick at level 35") end
    view.levelSlider.onValue(7)
    assert(view.set.level == 7 and view.set.id == "10" and not view.set.site, "level 7 should use the 1-10 band")
    -- 专业装备：没学专业用基础组；学了专业（技能高低不论）从数据的 cut 那一级起换成该专业的推荐
    do
        local savedSkills = main.ProfessionSkills
        local learned = {}
        main.ProfessionSkills = function() return learned end
        local function Latest(rows, key, level, before)
            local id
            for _, row in ipairs(rows or {}) do
                if row[2] == key and row[1] <= level and row[1] < (before or math.huge) and (row[3] == "" or row[3] == "H") then
                    id = row[4]
                end
            end
            return id
        end
        local function Has(set, id)
            for _, entry in ipairs(set.gear) do
                if entry[1] == id then return true end
            end
            return false
        end
        local tried = 0
        for profession, entry in pairs(spec.professions or {}) do
            for key, level in pairs(not profession:find("+", 1, true) and entry.cut or {}) do
                local own, inBase = Latest(entry.timeline, key, level), false
                for _, k in ipairs({ "Weapon", "Off Hand", "Ranged", "Head", "Neck", "Shoulder", "Back", "Chest", "Wrist",
                    "Hands", "Waist", "Legs", "Feet", "Finger1", "Finger2", "Trinket1", "Trinket2" }) do
                    inBase = inBase or Latest(spec.timeline, k, level) == own
                end
                if own and own ~= 0 and not inBase then
                    tried = tried + 1
                    view.levelSlider.onValue(level)
                    learned = {}
                    view:Refresh()
                    assert(not Has(view.set, own), profession .. " gear recommended without the profession")
                    learned = { [profession] = { rank = 1, max = 75 } }
                    view:Refresh()
                    assert(Has(view.set, own), profession .. " gear missing for a character with the profession")
                end
            end
        end
        assert(tried > 0, "no profession variant to check in the mage data")
        -- 备选：要没学的专业才能拿到的不列
        local restrictedAlt
        for level = 10, 60, 10 do
            view.levelSlider.onValue(level)
            for _, alt in ipairs(view.set.alts) do
                if data.restricted[alt[1]] and (alt[3] == "" or alt[3] == "H") then restrictedAlt = restrictedAlt or { level, alt } end
            end
        end
        assert(restrictedAlt, "no profession gear among the mage alternatives")
        view.levelSlider.onValue(restrictedAlt[1])
        local function Listed()
            for _, alt in ipairs(Module.Alternatives(view.set, restrictedAlt[2][2])) do
                if alt[1] == restrictedAlt[2][1] then return true end
            end
            return false
        end
        learned = {}
        view:Refresh()
        assert(not Listed(), "alternative needing an unlearned profession listed")
        learned = { [data.restricted[restrictedAlt[2][1]]] = { rank = 300, max = 300 } }
        view:Refresh()
        assert(Listed() or Has(view.set, restrictedAlt[2][1]), "alternative of a learned profession missing")
        main.ProfessionSkills = savedSkills
        view.levelSlider.onValue(7)
    end
    -- 天赋菜单：三个天赋与 60 级三套；天赋按职业记在存档里
    local function Menu(dropdown)
        local radios, checks = {}, {}
        dropdown.generator(nil, {
            CreateRadio = function(_, label, isSelected, set, value)
                tinsert(radios, { label = label, set = set, value = value, isSelected = isSelected })
            end,
            CreateCheckbox = function(_, label, isChecked, toggle) tinsert(checks, { label = label, isChecked = isChecked, toggle = toggle }) end,
            CreateDivider = function() end,
        })
        return radios, checks
    end
    local specs, checks = Menu(view.specDropdown)
    assert(#specs == 6 and specs[2].label ~= "", "expected 3 specs and 3 level 60 sets")
    -- 勾选项只来自接入数值的插件（装了本地扩展时有一个），默认不勾
    assert(#checks <= 1 and not (checks[1] and checks[1].isChecked()), "unexpected switch in the spec menu")
    -- 60 级三套：团本前（T0.5）、P1 团本（T1）、PvP；拖动等级条离开团本与 PvP 组
    local function Selected(radio) return radio.isSelected(radio.value) end
    assert(not Selected(specs[4]), "a level 60 set marked at a lower level")
    for i, id in ipairs({ "60", "60-raid", "60-pvp" }) do
        specs[i + 3].set(specs[i + 3].value)
        assert(view.set.id == id and view.set.level == 60 and view.set.site and next(view.filled), "set not chosen: " .. id)
        for j = 1, 3 do assert(Selected(specs[j + 3]) == (i == j), "wrong set marked for " .. id) end
    end
    view.levelSlider.onValue(30)
    assert(view.set.id == "30" and not view.set.kind and not Selected(specs[6]), "level bar did not leave the PvP set")
    -- 副本手册的首领与掉落分组都有中文名
    for _, dungeon in ipairs(main.Data.dungeons) do
        for _, boss in ipairs(dungeon.bosses or {}) do
            assert(boss.name.zhCN, "no Chinese name: " .. dungeon.slug .. " " .. boss.name.enUS)
        end
    end
    assert(main.BossName({ name = { enUS = "Plans" } }) == main.L["Plans and patterns"], "Plans should read as a loot group")
    -- 获取途径写清是谁、在哪里：中文客户端不出现英文名，知道地点的都带地点
    do
        local savedLocale, savedHyperlink = main.locale, C_TooltipInfo.GetHyperlink
        main.locale = "zhCN"
        C_TooltipInfo.GetHyperlink = nil
        local function Source(...)
            return Module.SourceText({ 1, "Head", "", ... })
        end
        local known, total = 0, 0
        for id, npc in pairs(data.npcs) do
            total, known = total + 1, known + (npc.place and 1 or 0)
            local text = Source("mob", id)
            assert(text:find(main.Name(npc), 1, true), "mob source lacks its name: " .. text)
            assert(not npc.place or text ~= (main.L["Drop: %s"]):format(main.Name(npc)), "mob source lacks its place: " .. text)
        end
        assert(known > total * 0.95, "too few NPC sources know their place")
        for name, boss in pairs(data.bosses) do
            assert(boss.zhCN or name == "Trash mobs", "boss without a Chinese name: " .. name)
        end
        assert(Source("quest", 1503):find("锻造好的钢锭", 1, true) and Source("quest", 1503):find(main.MapName(1413), 1, true),
            "class quest source lacks its name or zone: " .. Source("quest", 1503))
        C_TooltipInfo.GetHyperlink = function() return { lines = { { leftText = "客户端名字" } } } end
        assert(Source("vendor", 14581):find("客户端名字", 1, true), "the client's NPC name should win")
        main.locale, C_TooltipInfo.GetHyperlink = savedLocale, savedHyperlink
    end
    -- 每个职业、天赋、等级与两个阵营：首选与备选的获取途径都能写出来
    do
        local savedClass, savedFaction, savedCurrent = main.PlayerClass, main.PlayerFaction, main:GetModuleSettings(Module).specs
        for class, classData in pairs(data.classes) do
            main.PlayerClass = function() return class end
            for _, item in ipairs(classData.specs) do
                main:GetModuleSettings(Module).specs = { [class] = item.slug }
                for _, faction in ipairs({ "A", "H" }) do
                    main.PlayerFaction = function() return faction end
                    local function Check()
                        local set = Module.CurrentSet()
                        for _, list in ipairs({ set.gear, set.alts }) do
                            for _, entry in ipairs(list) do
                                local where = class .. "/" .. item.slug .. " " .. set.id .. " level " .. set.level .. " item " .. entry[1]
                                assert(Module.SourceText(entry) ~= "", "no source text: " .. where)
                            end
                        end
                    end
                    for level = 1, 60 do
                        Module.SetState(level, nil)
                        Check()
                    end
                    Module.SetState(nil, "raid")
                    Check()
                    Module.SetState(nil, "pvp")
                    Check()
                end
            end
        end
        main.PlayerClass, main.PlayerFaction = savedClass, savedFaction
        main:GetModuleSettings(Module).specs = savedCurrent
        Module.SetState(nil, nil)
    end
    -- 装备格角上默认是装等；其他插件可以接入另一种数值，菜单里多一个勾选项
    do
        local savedLevel = C_Item.GetDetailedItemLevelInfo
        C_Item.GetDetailedItemLevelInfo = function() return 66 end
        specs[5].set(specs[5].value)
        local chest = view.slots.ChestSlot
        assert(chest.value.text == "66" and view.slots.ShirtSlot.value.text == "", "item level not shown")
        local on, asked = false, nil
        WowHandbookAPI.BisGear.SetItemValues({ label = "Score", isOn = function() return on end, setOn = function(v) on = v end,
            value = function(item) asked = item return item.slot == "Chest" and 12.6 or nil end })
        runTimers(1)
        assert(chest.value.text == "66", "provided values shown before they are turned on")
        local _, boxes = Menu(view.specDropdown)
        assert(#boxes == 1 and boxes[1].label == "Score" and not boxes[1].isChecked(), "no switch for the provided values")
        boxes[1].toggle()
        assert(on and chest.value.text == "13" and view.slots.LegsSlot.value.text == "", "provided values not shown")
        assert(asked.class == "mage" and asked.level == 60 and asked.set == "raid" and asked.spec and asked.id, "bad provider input")
        boxes[1].toggle()
        assert(chest.value.text == "66", "did not switch back to item level")
        WowHandbookAPI.BisGear.SetItemValues(nil)
        runTimers(1)
        C_Item.GetDetailedItemLevelInfo = savedLevel
        specs[6].set(specs[6].value)
        assert(view.title.text:find("PvP"), "PvP title missing")
    end
    specs[2].set(specs[2].value)
    assert(main:GetModuleSettings(Module).specs.mage == specs[2].value, "spec choice not saved")

    -- 网站链接：职业/天赋与装备组，中文客户端走 /zh/
    local savedCopy, copied = main.Links.ShowCopyDialog, nil
    main.Links.ShowCopyDialog = function(_, url) copied = url end
    for _, child in ipairs(view.pane.children) do
        if child.template == "UIPanelButtonTemplate" then child:Click() end
    end
    main.Links.ShowCopyDialog = savedCopy
    assert(copied == "https://wowhandbook.com/zh/bis/mage/" .. data.classes.mage.specs[2].slug .. "/#lv-60-pvp",
        "unexpected BiS link " .. tostring(copied))

    -- 玩家切到暴雪的其他分页：收起我们的页面；点替身标签也回到暴雪内容
    CharacterFrame:ShowSubFrame("ReputationFrame")
    assert(subframe == "ReputationFrame" and not view.shown and not host.standIn.shown, "page not closed on a game tab switch")
    assert(CharacterModelScene.shown, "the game's character model not restored")
    host.tab.customMouseUpHandler(host.tab, "LeftButton", true)
    host.standIn.customMouseUpHandler(host.standIn, "LeftButton", true)
    assert(not view.shown and not host.tab.checked, "stand-in did not return to the game's page")
    -- 重新打开角色窗口时回到暴雪自己的内容
    host.tab.customMouseUpHandler(host.tab, "LeftButton", true)
    CharacterFrame:Hide()
    CharacterFrame:Show()
    assert(not view.shown, "the game's own page should come first when the window opens")

    -- 战斗中不建页面
    Module.host().view = nil
    inCombat = true
    host.tab.customMouseUpHandler(host.tab, "LeftButton", true)
    assert(not host.view and not host.tab.checked, "page built in combat")
    inCombat = false
    host.view = view

    -- 关闭模块：标签消失，换装备不再刷新
    main:DisableModule(Module)
    assert(not host.strip.shown, "BiS tab still shown after disabling")
    local refreshed = false
    view.Refresh = function() refreshed = true end
    view.shown = true
    fireAll("PLAYER_EQUIPMENT_CHANGED")
    runTimers(1)
    assert(not refreshed, "disabled module still refreshes")
    view.shown = false
    main:EnableModule(Module)
    C_Item.GetItemInfo, C_Item.GetItemNameByID = savedInfo, savedName
    CharacterFrame:Hide()
end)

check("auction house: searches and a full scan record prices, the corner scan button, tooltip price", function()
    local Module = main.modules.AuctionHouse
    -- 之前的用例在没有服务器名时记下的价格（空服务器名的键）会并进 Test Realm；这里要从空库开始，先清掉
    for _, field in ipairs({ "auctionPrices", "auctionDepth", "auctionScanDays", "auctionScans" }) do
        for key in pairs(main.db[field] or {}) do
            if type(key) == "string" and key:sub(1, 1) == " " then main.db[field][key] = nil end
        end
    end
    GetRealmName = function() return "Test Realm" end
    main.Prices.ResetRealm()
    -- 模拟按需加载的拍卖行：浏览结果、商品与物品报价、全量扫描（下标从 0 开始，共 2500 条）
    local replicateRequests = 0
    local replicate = {}
    for i = 0, 2499 do
        replicate[i] = { itemID = 2589 + (i % 3), count = 5, buyout = 1000 + i }
    end
    replicate[7] = { itemID = 2592, count = 1, buyout = 0 } -- 只能竞拍的不算
    -- 全量扫描的一口价是整条挂单的：一条 20 件的背包按总价除以件数（与 Auctionator 的全量扫描相同）
    replicate[8] = { itemID = 5763, count = 20, buyout = 39900 }
    C_AuctionHouse = {
        GetBrowseResults = function()
            return { { itemKey = { itemID = 2770, battlePetSpeciesID = 0 }, minPrice = 150 },
                { itemKey = { itemID = 2770, battlePetSpeciesID = 0 }, minPrice = 120 },
                { itemKey = { itemID = 9999, battlePetSpeciesID = 42 }, minPrice = 5 } }
        end,
        GetCommoditySearchResultInfo = function(itemID, index)
            if itemID == 2771 and index == 1 then return { itemID = 2771, unitPrice = 75 } end
        end,
        GetNumItemSearchResults = function() return 2 end,
        GetItemSearchResultInfo = function(_, index)
            -- buyoutAmount 是单件价：一条 82 件、每件 1995 的背包不能除成 24
            return ({ { quantity = 1, buyoutAmount = 30000 }, { quantity = 82, buyoutAmount = 25000 } })[index]
        end,
        ReplicateItems = function() replicateRequests = replicateRequests + 1 end,
        GetNumReplicateItems = function() return 2500 end,
        GetReplicateItemInfo = function(index)
            local r = replicate[index]
            return "Scanned " .. r.itemID, nil, r.count, 1, true, 1, nil, 0, 0, r.buyout, 0, nil, nil, nil, nil, 0, r.itemID, true
        end,
    }
    main:DisableModule(Module)
    main:EnableModule(Module)
    -- 暴雪拍卖行：按钮在框体内部右下角（不在下沿外侧，那里常被其他插件占用），不动暴雪的标签与子页面；
    -- 查看单件物品时暴雪的“一口价”按钮占着右下角，这期间收起
    AuctionHouseFrame = CreateFrame("Frame", "AuctionHouseFrame", UIParent)
    local host = AuctionHouseFrame
    host.ItemBuyFrame = CreateFrame("Frame", nil, host)
    host.ItemBuyFrame:Hide()
    fireAll("AUCTION_HOUSE_SHOW")
    local button, status = Module.Button()
    assert(button and button.template == "UIPanelButtonTemplate" and button.shown, "scan button missing")
    assert(button:GetParent() == host, "scan button not on the auction house frame")
    assert(button.point == "BOTTOMRIGHT" and button.relativeTo == host and button.pointX < 0 and button.pointY > 0,
        "scan button not inside the bottom-right corner of the auction house frame")
    host.ItemBuyFrame:Show()
    assert(not button.shown, "scan button covers the native buyout button")
    host.ItemBuyFrame:Hide()
    assert(button.shown, "scan button not back after leaving the item view")
    assert(status.text and status.text ~= "", "scan status text empty")

    -- 搜索：浏览列表取同一物品的最低价、跳过战斗宠物；商品取第一条单价；物品逐条按单价比
    fireAll("AUCTION_HOUSE_BROWSE_RESULTS_UPDATED")
    runTimers(1)
    assert(main.Prices.Auction(2770) == 120, "browse minimum not recorded")
    assert(main.Prices.Auction(9999) == nil, "battle pet recorded")
    fireAll("COMMODITY_SEARCH_RESULTS_UPDATED", 2771)
    assert(main.Prices.Auction(2771) == nil, "commodity results read before the merge delay")
    runTimers(1)
    assert(main.Prices.Auction(2771) == 75, "commodity price not recorded")
    fireAll("ITEM_SEARCH_RESULTS_UPDATED", { itemID = 2772, battlePetSpeciesID = 0 })
    runTimers(1)
    assert(main.Prices.Auction(2772) == 25000, "item search buyout is per unit, not per listing: " .. tostring(main.Prices.Auction(2772)))
    -- 分页到达的后续结果（Auctionator 与长列表常见）也记：商品与物品的 _ADDED 事件，同一件多次事件只读一次
    local commodityReads = 0
    local commodityInfo = C_AuctionHouse.GetCommoditySearchResultInfo
    C_AuctionHouse.GetCommoditySearchResultInfo = function(itemID, index)
        if itemID == 2774 and index == 1 then
            commodityReads = commodityReads + 1
            return { itemID = 2774, unitPrice = 60 }
        end
        return commodityInfo(itemID, index)
    end
    fireAll("COMMODITY_SEARCH_RESULTS_ADDED", 2774)
    fireAll("COMMODITY_SEARCH_RESULTS_ADDED", 2774)
    fireAll("COMMODITY_SEARCH_RESULTS_UPDATED", 2774)
    runTimers(1)
    assert(main.Prices.Auction(2774) == 60 and commodityReads == 1, "later commodity pages not recorded once")
    C_AuctionHouse.GetCommoditySearchResultInfo = commodityInfo
    fireAll("ITEM_SEARCH_RESULTS_ADDED", { itemID = 2775, battlePetSpeciesID = 0 })
    runTimers(1)
    assert(main.Prices.Auction(2775) == 25000, "later item pages not recorded")
    assert(main.Prices.ItemName(2775) == nil, "remembered a name the client did not have")
    local savedItemName = C_Item.GetItemNameByID
    C_Item.GetItemNameByID = function(id) return id == 2775 and "Searched Bag" or nil end
    fireAll("ITEM_SEARCH_RESULTS_ADDED", { itemID = 2775, battlePetSpeciesID = 0 })
    runTimers(1)
    C_Item.GetItemNameByID = savedItemName
    assert(main.Prices.ItemName(2775) == "Searched Bag", "search did not remember the item name")
    -- 关掉“记录搜索价格”后不再记
    main.db.modules.AuctionHouse.recordSearches = false
    fireAll("COMMODITY_SEARCH_RESULTS_UPDATED", 2773)
    runTimers(1)
    assert(main.Prices.Auction(2773) == nil, "recorded with the option off")
    main.db.modules.AuctionHouse.recordSearches = true

    -- 全量扫描：分批读，读完一次写入；冷却期间再点不发请求
    button:Click()
    assert(replicateRequests == 1 and Module.ScanState() == "waiting", "scan not requested")
    fireAll("REPLICATE_ITEM_LIST_UPDATE")
    assert(Module.ScanState() == "processing", "scan not processing")
    assert(main.Prices.Auction(2589) == nil, "wrote before the scan finished")
    runTimers(1)
    assert(Module.ScanState() == "idle", "scan did not finish")
    -- 2589 最便宜的一条是第 0 条：5 个一组 1000 铜，单价 200
    assert(main.Prices.Auction(2589) == 200, "scan unit price wrong: " .. tostring(main.Prices.Auction(2589)))
    assert(main.Prices.Auction(2592) == nil, "bid-only auction recorded")
    assert(main.Prices.Auction(5763) == 1995, "scan listing total not divided by its count: "
        .. tostring(main.Prices.Auction(5763)))
    -- 扫描时记下物品 ID 与名字的对应，长期保存（按客户端语言），下次扫描或搜索时覆盖成新名字
    assert(main.Prices.ItemName(2589) == "Scanned 2589" and main.Prices.ItemName(2592) == "Scanned 2592",
        "scan did not remember item names")
    assert(main.db.auctionNames[main.clientLocale][2589] == "Scanned 2589", "item names not stored per client locale")
    assert(main.Prices.RecordNames({ [2589] = "Linen Cloth", [2590] = "Scanned 2590" }) == 1
        and main.Prices.ItemName(2589) == "Linen Cloth", "a newer name did not replace the stored one")
    -- 存档与 Auctionator 价格库同构：“服务器 阵营”下按字符串物品 ID 存 m / h / l / a，天数从 2020-01-01 算
    local store = main.db.auctionPrices
    assert(store.__dbversion == 6 and type(store["Test Realm Horde"]) == "table", "price database key or version wrong")
    local entry = store["Test Realm Horde"]["2589"]
    local today = tostring(math.floor((time() - time({ year = 2020, month = 1, day = 1, hour = 0 })) / 86400))
    assert(entry and entry.m == 200 and entry.h[today] == 200 and entry.a[today] == 834 * 5,
        "Auctionator-format entry wrong")
    assert(main.Prices.Auction(2589) == 200 and select(2, main.Prices.Auction(2589)) == 0, "age in days wrong")
    -- 冷却中写上次成功扫描的时刻与还要多久
    assert(status.text == main.L["Last successful scan %s"]:format(main.Prices.FormatStamp(main.Prices.LastScan()))
        .. " · " .. main.L["Next full scan in %s"]:format(main.Prices.FormatAge(15 * 60)),
        "status does not show the last scan and the cooldown: " .. tostring(status.text))
    button:Click()
    assert(replicateRequests == 1, "scan allowed during the cooldown")

    -- 测试里清掉冷却：上次全量扫描，以及最近一次全量请求（改成一小时前，保留发起者供日志诊断断言）
    local function ClearCooldown()
        main.Prices.SetLastScan(nil)
        local request = main.db.auctionLastRequest
        if type(request) == "table" then request.t = time() - 3600 end
    end
    -- 冷却从请求发出时算，没等到数据也算：刚请求过就不能再发
    main.Prices.SetLastScan(nil)
    button:Click()
    assert(replicateRequests == 1, "scan allowed right after a request")
    -- 扫描中关闭拍卖行：中止，不写入
    ClearCooldown()
    replicate[0] = { itemID = 2600, count = 1, buyout = 10 }
    button:Click()
    fireAll("REPLICATE_ITEM_LIST_UPDATE")
    fireAll("AUCTION_HOUSE_CLOSED")
    runTimers(1)
    assert(Module.ScanState() == "idle" and main.Prices.Auction(2600) == nil, "closed scan still wrote prices")

    -- 扫描日志：发请求、等待中的状态、超时、迟到的数据、读完与中止各记一条，/wh scanlog 列出
    local log = main.db.auctionScanLog
    local function codes(from)
        local list = {}
        for index = from, #log do tinsert(list, log[index].code) end
        return table.concat(list, ",")
    end
    assert(type(log) == "table" and codes(1):find("request,data,done", 1, true)
        and codes(1):find("closedReading", 1, true), "scan log missing steps: " .. codes(1))
    local doneEntry
    for _, entry in ipairs(log) do if entry.code == "done" then doneEntry = entry end end
    assert(doneEntry[1] == 2500 and doneEntry[5] == 1 and doneEntry[6] == 0, "done entry counts wrong")
    assert(Module.LogLine(doneEntry):find("2500", 1, true), "done line not formatted")
    -- 超时：每 30 秒记一次请求通道与现有数据，2 分钟后超时并提示看日志；之后才到的数据记为迟到、照样读
    ClearCooldown()
    local mark = #log + 1
    C_AuctionHouse.IsThrottledMessageSystemReady = function() return true end
    fireAll("AUCTION_HOUSE_SHOW") -- 上面关过拍卖行，重新打开
    button:Click()
    fireAll("AUCTION_HOUSE_THROTTLED_MESSAGE_DROPPED")
    runTimers(100)
    assert(Module.ScanState() == "waiting", "timed out too early")
    runTimers(21)
    assert(Module.ScanState() == "idle", "scan did not time out")
    assert(codes(mark) == "request,dropped,waiting,waiting,waiting,timeout", "timeout log wrong: " .. codes(mark))
    -- 超时没数据也进冷却：服务器收到请求就开始算
    local requestsAfterTimeout = replicateRequests
    button:Click()
    assert(replicateRequests == requestsAfterTimeout and Module.ScanState() == "idle",
        "scan sent right after an unanswered request")
    assert(log[#log][1] >= 120 and log[#log][2] == true and log[#log][3] == 2500, "timeout entry fields wrong")
    assert(Module.LogLine(log[mark]):find(main.L["yes"], 1, true), "request line lacks channel state")
    assert(log[mark][2] == "faction", "request entry lacks the auction house kind")
    -- 诊断：拍卖行打开了多久、请求前的条数、上一次请求（上一次是关拍卖行中止的那次，数据已经到过）
    assert(type(log[mark][4]) == "number" and log[mark][5] == 2500 and type(log[mark][6]) == "number"
        and log[mark][7] == "WowHandbook" and log[mark][8] == true, "request entry lacks diagnostics")
    assert(log[#log][4] == 0 and main.db.auctionLastRequest.answered == nil, "timeout entry lacks empty events")
    runTimers(60)
    -- 迟到的数据只放一条（第 0 条，2600），免得改动上面已经验证过的价格
    local fullRows = C_AuctionHouse.GetNumReplicateItems
    C_AuctionHouse.GetNumReplicateItems = function() return 1 end
    fireAll("REPLICATE_ITEM_LIST_UPDATE")
    assert(log[#log].code == "lateRead" and log[#log][1] >= 180 and log[#log][2] == 1 and Module.ScanState() == "processing",
        "late data not logged and read: " .. tostring(log[#log].code))
    assert(main.db.auctionLastRequest.answered == true, "late data not marked as answered")
    runTimers(1)
    assert(Module.ScanState() == "idle" and main.Prices.Auction(2600) == 10 and log[#log].code == "done",
        "late data not recorded")
    C_AuctionHouse.GetNumReplicateItems = fullRows
    fireAll("REPLICATE_ITEM_LIST_UPDATE") -- 条数变回 2500：记一条 stray
    -- 同一份数据接连触发的事件（别的插件补物品信息）不刷日志；条数变了才记一条
    local before = #log
    for _ = 1, 50 do fireAll("REPLICATE_ITEM_LIST_UPDATE") end
    assert(#log == before, "repeated events on the same data flooded the log")
    local savedRows = C_AuctionHouse.GetNumReplicateItems
    C_AuctionHouse.GetNumReplicateItems = function() return 2600 end
    for _ = 1, 5 do fireAll("REPLICATE_ITEM_LIST_UPDATE") end
    assert(#log == before + 1 and log[#log].code == "stray" and log[#log][1] == 2600, "new stray data not logged once")
    -- 别的插件 100 秒前发过请求（没跟着读）：扫描按钮照样在冷却中
    local savedScans = main.db.auctionScans
    main.db.auctionScans = {}
    main.db.auctionLastRequest = { t = time() - 100, by = "Auctionator" }
    local requestsBeforeOther = replicateRequests
    button:Click()
    assert(replicateRequests == requestsBeforeOther and Module.ScanState() == "idle",
        "scan sent right after another addon's full scan request")
    main.db.auctionLastRequest = { t = time() - 3600, by = "WowHandbook", answered = true }
    main.db.auctionScans = savedScans
    -- 等待中来了事件却没有数据：不算收到，接着等，超时日志里记下次数
    C_AuctionHouse.GetNumReplicateItems = function() return 0 end
    ClearCooldown()
    button:Click()
    for _ = 1, 3 do fireAll("REPLICATE_ITEM_LIST_UPDATE") end
    assert(Module.ScanState() == "waiting", "an empty data event ended the wait")
    runTimers(121)
    assert(log[#log].code == "timeout" and log[#log][4] == 3, "empty data events not counted")
    C_AuctionHouse.GetNumReplicateItems = savedRows
    -- 通道忙时不发请求，也记一条
    ClearCooldown()
    C_AuctionHouse.IsThrottledMessageSystemReady = function() return false end
    button:Click()
    assert(log[#log].code == "busy" and Module.ScanState() == "idle", "busy channel not logged")
    C_AuctionHouse.IsThrottledMessageSystemReady = nil
    -- 冷却不分拍卖行：中立拍卖行 3 分 46 秒前扫过，在阵营拍卖行也不能再发请求
    local neutralKey = main.Prices.MarketKey("neutral")
    local savedNeutral = main.db.auctionScans[neutralKey]
    main.db.auctionScans[neutralKey] = time() - 226
    local requestsBefore = replicateRequests
    fireAll("AUCTION_HOUSE_SHOW")
    assert(main.Prices.AuctionHouseKind() == "faction", "not at the faction auction house")
    button:Click()
    assert(replicateRequests == requestsBefore and Module.ScanState() == "idle", "scan sent during the neutral cooldown")
    assert(status.text == main.L["Not scanned yet"] .. " · " .. main.L["Next full scan in %s"]:format(main.Prices.FormatAge(15 * 60 - 226)),
        "status does not show the shared cooldown: " .. tostring(status.text))
    main.db.auctionScans[neutralKey] = savedNeutral
    -- 别的插件发的请求：从调用栈认出插件名
    local savedStack = debugstack
    debugstack = function() return "[string \"@Interface/AddOns/Auctionator/Source/Scan.lua\"]:10: in function" end
    Module.OnAnyReplicateRequest()
    debugstack = savedStack
    assert(log[#log].code == "external" and log[#log][1] == "Auctionator", "external caller not logged")
    assert(log[#log][6] == "WowHandbook" and log[#log][7] == false, "external entry lacks the previous request")
    -- 等待中别的插件又发一次请求：记下来，不重新开始等待
    Module.OnAnyReplicateRequest()
    assert(log[#log].code == "externalBusy" and Module.ScanState() == "waiting", "second external request not logged")
    fireAll("AUCTION_HOUSE_CLOSED")
    assert(log[#log].code == "closedWaiting", "closing while waiting not logged")
    -- /wh scanlog 列出最近的日志；日志最多留 200 条
    local printed = {}
    local savedAdd = DEFAULT_CHAT_FRAME.AddMessage
    DEFAULT_CHAT_FRAME.AddMessage = function(_, text) tinsert(printed, text) end
    SlashCmdList.WOWHANDBOOK("scanlog")
    DEFAULT_CHAT_FRAME.AddMessage = savedAdd
    assert(#printed >= 2 and printed[#printed]:find(Module.LogLine(log[#log]), 1, true), "scanlog command printed nothing")
    for _ = 1, 250 do Module.Log("combat") end
    assert(#log == 200, "scan log not capped: " .. #log)
    main.db.auctionScanLog = nil

    -- 鼠标提示：有价格的物品加一行拍卖价，同一次提示不重复
    GameTooltip.doubleLines = {}
    GameTooltip.AddDoubleLine = function(self, left, right) tinsert(self.doubleLines, { left, right }) end
    tooltipItemCallback(GameTooltip, { id = 2770, dataInstanceID = 77 })
    tooltipItemCallback(GameTooltip, { id = 2770, dataInstanceID = 77 })
    assert(#GameTooltip.doubleLines == 1 and GameTooltip.doubleLines[1][2] == "120", "tooltip price line missing or repeated")
    main.db.modules.AuctionHouse.tooltip = false
    tooltipItemCallback(GameTooltip, { id = 2770, dataInstanceID = 78 })
    assert(#GameTooltip.doubleLines == 1, "tooltip line with the option off")
    main.db.modules.AuctionHouse.tooltip = true

    -- Auctionator 价格自动补缺：装了就读它的公开接口，自己没有的用它的，两边都有取更新的一份；
    -- “扫描交给 Auctionator”默认不勾，勾上后隐藏自己的扫描按钮
    assert(main.db.modules.AuctionHouse.auctionatorScan == false, "Auctionator scan option on by default")
    local calls = {}
    Auctionator = { API = { v1 = {
        GetAuctionPriceByItemID = function(caller, itemID)
            tinsert(calls, caller)
            return ({ [2589] = 180, [4444] = 900, [2770] = 50 })[itemID]
        end,
        GetAuctionAgeByItemID = function(_, itemID) return ({ [2589] = 3, [4444] = 0, [2770] = 0 })[itemID] end,
    } } }
    local price, days, source = main.Prices.Auction(4444)
    assert(price == 900 and days == 0 and source == "auctionator" and calls[1] == "WowHandbook", "missing price not filled from Auctionator")
    assert(main.Prices.Auction(2589) == 200 and select(3, main.Prices.Auction(2589)) == "own", "older Auctionator price won")
    assert(main.Prices.Auction(2770) == 120, "same-day Auctionator price beat my own")
    local wasShown = AuctionHouseFrame.shown
    AuctionHouseFrame.shown = true
    fireAll("AUCTION_HOUSE_SHOW")
    assert(button.shown, "scan button hidden with the option off")
    Module.SetAuctionatorScan(true)
    assert(not button.shown, "scan button still shown while Auctionator scans")
    -- 没装 Auctionator 时照常显示按钮，也不再有它的价格
    Auctionator = nil
    fireAll("AUCTION_HOUSE_SHOW")
    assert(button.shown, "scan button hidden without Auctionator")
    assert(main.Prices.Auction(4444) == nil, "Auctionator price without Auctionator")
    Module.SetAuctionatorScan(false)
    AuctionHouseFrame.shown = wasShown
    -- 旧设置“使用 Auctionator 价格”迁移成“扫描交给 Auctionator”
    main:DisableModule(Module)
    main.db.modules.AuctionHouse.useAuctionator = true
    main:EnableModule(Module)
    assert(main.db.modules.AuctionHouse.auctionatorScan == true and main.db.modules.AuctionHouse.useAuctionator == nil,
        "old Auctionator setting not migrated")
    Module.SetAuctionatorScan(false)

    -- 关闭模块：按钮隐藏，搜索不再记录
    main:DisableModule(Module)
    assert(not button.shown, "scan button still shown after disabling")
    fireAll("COMMODITY_SEARCH_RESULTS_UPDATED", 2773)
    runTimers(1)
    assert(main.Prices.Auction(2773) == nil, "disabled module still records")
    main:EnableModule(Module)
    GameTooltip.AddDoubleLine = nil
end)

check("auction house: price keys of one realm spelled differently or left blank are merged", function()
    local P = main.Prices
    local fields = { "auctionPrices", "auctionDepth", "auctionScanDays", "auctionScans" }
    local saved = {}
    for _, field in ipairs(fields) do saved[field] = main.db[field] end
    local savedRealm, savedCharRealm = GetRealmName, main.charDB.auctionRealm
    local function reset(db)
        for _, field in ipairs(fields) do main.db[field] = db[field] end
        main.charDB.auctionRealm = db.charRealm
        P.ResetRealm()
    end
    -- 客户端现在报空服务器名；之前报过 "CN5 Realm 1 PvP" 与 "CN5Realm1PvP"
    GetRealmName = function() return "" end
    reset({
        auctionPrices = { __dbversion = 6,
            ["CN5 Realm 1 PvP Horde"] = { ["1"] = { m = 1049, h = { ["2514"] = 1149, ["2515"] = 1049 }, l = {}, a = { ["2515"] = 229 } } },
            ["CN5Realm1PvP Horde"] = { ["1"] = { m = 1900, h = { ["2508"] = 1900 }, l = {}, a = {} },
                ["2"] = { m = 5, h = { ["2508"] = 5 }, l = {}, a = {} } },
            [" Horde"] = { ["1"] = { m = 2500, h = { ["2518"] = 15700, ["2519"] = 2500 }, l = { ["2519"] = 2400 },
                a = { ["2519"] = 422 } } },
            [" Neutral"] = { ["1"] = { m = 1500, h = { ["2518"] = 1500 }, l = {}, a = {} } },
        },
        auctionDepth = { [" Horde"] = { [1] = { 2519, 2500, 68 } }, ["CN5 Realm 1 PvP Horde"] = { [1] = { 2515, 1049, 144 } } },
        auctionScanDays = { [" Horde"] = { ["2518"] = true, ["2519"] = true }, ["CN5 Realm 1 PvP Horde"] = { ["2515"] = true } },
        auctionScans = { ["CN5 Realm 1 PvP Horde"] = 100, ["CN5Realm1PvP Horde"] = 50, [" Horde"] = 200, [" Neutral"] = 150 },
    })
    assert(P.Realm() == "CN5 Realm 1 PvP" and main.charDB.auctionRealm == "CN5 Realm 1 PvP",
        "the only realm in the price database not used for a blank client realm name")
    local prices = main.db.auctionPrices
    assert(prices[" Horde"] == nil and prices["CN5Realm1PvP Horde"] == nil and prices[" Neutral"] == nil,
        "merged keys left behind")
    local entry = prices["CN5 Realm 1 PvP Horde"]["1"]
    assert(entry.m == 2500 and entry.h["2508"] == 1900 and entry.h["2515"] == 1049 and entry.h["2519"] == 2500
        and entry.l["2519"] == 2400 and entry.a["2519"] == 422, "item history not merged")
    assert(prices["CN5 Realm 1 PvP Horde"]["2"].m == 5, "item only under the other spelling lost")
    assert(prices["CN5 Realm 1 PvP Neutral"]["1"].m == 1500, "neutral auction house not moved")
    assert(main.db.auctionDepth["CN5 Realm 1 PvP Horde"][1][1] == 2519, "newer depth record not kept")
    local days = main.db.auctionScanDays["CN5 Realm 1 PvP Horde"]
    assert(days["2515"] and days["2518"] and days["2519"], "scan days not merged")
    assert(main.db.auctionScans["CN5 Realm 1 PvP Horde"] == 200 and main.db.auctionScans["CN5 Realm 1 PvP Neutral"] == 150,
        "last full scan time not merged")
    assert(P.Own(1) == 2500 and P.LastScan("faction") == 200, "reads do not use the merged key")
    -- 几个服务器都出现过、角色又没记过时不猜：空名单独一个键
    reset({ auctionPrices = { __dbversion = 6, ["A Horde"] = {}, ["B Horde"] = {}, [" Horde"] = { ["1"] = { m = 7, h = { ["2519"] = 7 } } } },
        auctionDepth = {}, auctionScanDays = {}, auctionScans = {} })
    assert(P.Realm() == "" and main.db.auctionPrices[" Horde"]["1"].m == 7, "guessed between several realms")
    -- 角色记过自己的服务器：用它，并把空名的键并进去
    reset({ auctionPrices = { __dbversion = 6, ["A Horde"] = {}, ["B Horde"] = {}, [" Horde"] = { ["1"] = { m = 7, h = { ["2519"] = 7 } } } },
        auctionDepth = {}, auctionScanDays = {}, auctionScans = {}, charRealm = "B" })
    assert(P.Realm() == "B" and main.db.auctionPrices["B Horde"]["1"].m == 7 and main.db.auctionPrices[" Horde"] == nil,
        "character's remembered realm not used")
    -- 客户端给出服务器名时记进角色存档
    GetRealmName = function() return "C Realm" end
    reset({ auctionPrices = { __dbversion = 6 }, auctionDepth = {}, auctionScanDays = {}, auctionScans = {} })
    assert(P.Realm() == "C Realm" and main.charDB.auctionRealm == "C Realm", "client realm name not remembered")
    GetRealmName = savedRealm
    for _, field in ipairs(fields) do main.db[field] = saved[field] end
    main.charDB.auctionRealm = savedCharRealm
    P.ResetRealm()
end)

check("auction house: neutral and faction auction houses, bait listings, history retention", function()
    local Module, P, L = main.modules.AuctionHouse, main.Prices, main.L
    GetRealmName = function() return "Test Realm" end
    local today = P.Today()
    local savedExists, savedFaction = UnitExists, UnitFactionGroup
    local savedInstant, savedQuality = C_Item.GetItemInfoInstant, C_Item.GetItemQualityByID
    -- 诱饵低价：从最低档起逐档比较，价差超过 10%（当前 < 下一档 * 0.9）就跳过，否则停止，最多跳 3 次；不限数量
    local trusted, raw, skipped = P.FilterBait({ [100] = 1, [500] = 20, [520] = 10 })
    assert(trusted == 500 and raw == 100 and skipped == 1, "bait listing not skipped")
    -- 1 铜或 ≤10% 价差合理，直接停在最低价
    trusted, raw, skipped = P.FilterBait({ [480] = 3, [500] = 20, [520] = 10 })
    assert(trusted == 480 and skipped == 0, "normal cheapest listing treated as bait")
    trusted, raw, skipped = P.FilterBait({ [9999] = 1, [10000] = 20 })
    assert(trusted == 9999 and skipped == 0, "1 copper undercut should not be filtered")
    -- 50 银 vs 1 金（差 50% > 10%）：跳过；不限数量
    trusted, raw, skipped = P.FilterBait({ [5000] = 30, [10000] = 5 })
    assert(trusted == 10000 and raw == 5000 and skipped == 30, "gap over 10% not skipped")
    -- 最多循环 3 次：连续 4 次断档只跳过前 3 档
    trusted, raw, skipped = P.FilterBait({ [100] = 1, [200] = 1, [400] = 1, [800] = 1, [2000] = 1 })
    assert(trusted == 800 and raw == 100 and skipped == 3, "should stop after 3 bait steps")
    -- 单一价位不跳过
    trusted, raw, skipped = P.FilterBait(nil, 100)
    assert(trusted == 100 and raw == 100 and skipped == 0, "single price should not be filtered")
    -- 仅对白色普通品质的布、皮、矿、烹饪(肉/鱼)、草药等基础高流动性商品生效，背包/装备与绿装以上稀有材料不过滤
    C_Item.GetItemInfoInstant = function(id)
        if id == 3002 then return id, nil, nil, nil, nil, 7, 5 end -- 布料
        if id == 3010 then return id, nil, nil, nil, nil, 1, 0 end -- 容器/背包
        return id, nil, nil, nil, nil, 7, 7 -- 矿石
    end
    C_Item.GetItemQualityByID = function(id)
        return id == 3011 and 2 or 1 -- 3011 模拟绿色稀有矿/草，其余为白色普通
    end
    assert(P.IsBaitTarget(3002) and not P.IsBaitTarget(3010) and not P.IsBaitTarget(3011),
        "bait target classification wrong")
    P.RecordAuction({ [3010] = { 100, 21, { [100] = 1, [500] = 20 } } }, { filter = true })
    assert(P.Own(3010) == 100 and P.BaitPrice(3010) == nil, "non-basic item should not be bait-filtered")

    -- 中立拍卖行：拍卖师没有阵营；记下的价格进“服务器 Neutral”，本阵营价格不受影响
    C_AuctionHouse.GetBrowseResults = function()
        return { { itemKey = { itemID = 3001, battlePetSpeciesID = 0 }, minPrice = 400, totalQuantity = 5 } }
    end
    UnitExists = function(unit) return unit == "npc" or savedExists(unit) end
    UnitFactionGroup = function(unit) if unit == "npc" then return nil end return savedFaction(unit) end
    assert(Module.DetectAuctionHouse() == "neutral", "goblin auctioneer not detected as neutral")
    fireAll("AUCTION_HOUSE_SHOW")
    assert(P.AuctionHouseKind() == "neutral", "neutral auction house not set on show")
    local _, status = Module.Button()
    assert(status.text:find(L["Neutral auction house"], 1, true), "status does not say neutral auction house")
    fireAll("AUCTION_HOUSE_BROWSE_RESULTS_UPDATED")
    runTimers(1)
    assert(P.Neutral(3001) == 400 and P.Auction(3001) == nil, "neutral price leaked into the faction auction house")
    assert(main.db.auctionPrices["Test Realm Neutral"]["3001"].m == 400, "neutral auction house key wrong")
    -- 中立拍卖行全量扫描：一件 1 银的诱饵跳过，最低价记 5 银，原始最低价另存；今天记为扫描日
    local replicate = { [0] = { 3002, 1, 100 }, [1] = { 3002, 20, 10000 }, [2] = { 3002, 10, 5200 } }
    C_AuctionHouse.GetNumReplicateItems = function() return 3 end
    C_AuctionHouse.GetReplicateItemInfo = function(index)
        local r = replicate[index]
        return nil, nil, r[2], 1, true, 1, nil, 0, 0, r[3], 0, nil, nil, nil, nil, 0, r[1], true
    end
    P.SetLastScan(nil)
    if type(main.db.auctionLastRequest) == "table" then main.db.auctionLastRequest.t = time() - 3600 end
    local button = Module.Button()
    button:Click()
    fireAll("REPLICATE_ITEM_LIST_UPDATE")
    runTimers(1)
    assert(P.Neutral(3002) == 500, "bait listing became the neutral price: " .. tostring(P.Neutral(3002)))
    assert(P.BaitPrice(3002, "neutral") == 100, "bait price not kept")
    assert(#P.ScanDays("neutral") == 1 and P.ScanDays("neutral")[1] == today, "scan day not recorded")
    fireAll("AUCTION_HOUSE_CLOSED")
    assert(P.AuctionHouseKind() == "faction", "auction house kind not reset on close")
    UnitExists, UnitFactionGroup = savedExists, savedFaction
    assert(Module.DetectAuctionHouse() == "faction", "no auctioneer should count as the faction auction house")

    -- 鼠标提示：本阵营一行，中立一行；“扫描交给 Auctionator”时只有一行拍卖行
    P.RecordAuction({ [3002] = 700 })
    GameTooltip.doubleLines = {}
    GameTooltip.AddDoubleLine = function(self, left, right) tinsert(self.doubleLines, { left, right }) end
    tooltipItemCallback(GameTooltip, { id = 3002, dataInstanceID = 301 })
    local lines = GameTooltip.doubleLines
    assert(#lines == 2 and lines[1][2] == "700" and lines[2][2] == "500"
        and lines[2][1] == L["Auction, neutral (%s)"]:format(L["today"]), "neutral tooltip line missing")
    Auctionator = { API = { v1 = { GetAuctionPriceByItemID = function() return 650 end,
        GetAuctionAgeByItemID = function() return 0 end } } }
    Module.SetAuctionatorScan(true)
    GameTooltip.doubleLines = {}
    tooltipItemCallback(GameTooltip, { id = 3002, dataInstanceID = 302 })
    assert(#GameTooltip.doubleLines == 1, "Auctionator mode should show a single auction line")
    Module.SetAuctionatorScan(false)
    Auctionator = nil
    GameTooltip.AddDoubleLine = nil

    -- 流通率：两天扫描，在售从 20 变 10，换手一半；两天都在售
    local neutral = main.db.auctionPrices["Test Realm Neutral"]["3002"]
    neutral.h[tostring(today - 1)] = 520
    neutral.a[tostring(today - 1)] = 20
    neutral.a[tostring(today)] = 10
    main.db.auctionScanDays["Test Realm Neutral"][tostring(today - 1)] = true
    local turnover, presence = P.Liquidity(3002, "neutral", 14)
    assert(math.abs(turnover - 0.5) < 1e-6 and presence == 1, "liquidity estimate wrong")
    local history = P.History(3002, "neutral")
    assert(#history == 2 and history[1].day == today - 1 and history[2].price == 500, "history not sorted by day")
    -- 折线图：非当日取每日最低价（low），当日取现价（m）
    neutral.l[tostring(today - 1)] = 460
    neutral.h[tostring(today)] = 580
    neutral.l[tostring(today)] = 490
    neutral.m = 510
    local series = main.modules.AuctionBench.Series(3002, 30)
    local neutralPts = series[2].points
    assert(#neutralPts == 2 and neutralPts[1].y == 460 and neutralPts[2].y == 510,
        "trend chart should use daily low for past days and current price for today")
    neutral.l[tostring(today - 1)] = nil
    neutral.h[tostring(today)] = 500
    neutral.l[tostring(today)] = nil
    neutral.m = 500
    C_Item.GetItemInfoInstant, C_Item.GetItemQualityByID = savedInstant, savedQuality

    -- 保留期：默认 30 天；缩短到 7 天时滚动删掉更早的日子，每件物品留最近一天
    assert(P.HistoryDays() == 30, "default history should be 30 days")
    neutral.h[tostring(today - 20)] = 480
    local lonely = { m = 90, h = { [tostring(today - 40)] = 90 }, l = {}, a = {} }
    main.db.auctionPrices["Test Realm Neutral"]["3003"] = lonely
    P.SetHistoryDays(7)
    runTimers(1)
    assert(P.HistoryDays() == 7 and neutral.h[tostring(today - 20)] == nil and neutral.h[tostring(today - 1)] == 520,
        "old days not rolled off")
    assert(lonely.h[tostring(today - 40)] == 90, "an item's latest day was rolled off")
    P.SetHistoryDays(999)
    assert(P.HistoryDays() == 365, "history days not clamped")
    P.SetHistoryDays(30)

    -- 设置页：预设 7 / 30 / 180 天与自定义（滑条）
    main.MainFrame:SelectTab("settings")
    local page
    for _, f in ipairs(allFrames) do
        if rawget(f, "ShowCategory") then page = f end
    end
    page.ShowCategory("general")
    local block = page.blocks.AuctionHouse
    assert(block and block.historyDropdown and block.historySlider, "history retention row missing")
    assert(block.historyDropdown.value == "30" and not block.historySlider.shown, "retention dropdown wrong")
    block.historyDropdown.onChange("180")
    assert(P.HistoryDays() == 180, "preset retention not saved")
    block.historyDropdown.onChange("custom")
    assert(block.historySlider.shown, "custom retention has no slider")
    block.historySlider.onChange(45)
    assert(P.HistoryDays() == 45, "custom retention not saved")
    block.historyDropdown.onChange("30")
    assert(P.HistoryDays() == 30 and not block.historySlider.shown, "back to a preset")
    main.MainFrame:Hide()

    -- 走势图控件：两点一条线
    local chart = main.UI:TrendChart(UIParent)
    chart.plot.GetWidth, chart.plot.GetHeight = function() return 300 end, function() return 150 end
    chart:SetSeries({ { color = "gold", points = { { x = 1, y = 100 }, { x = 2, y = 200 } } },
        { color = "blue", points = { { x = 2, y = 150 } } } })
    assert(chart.drawnLines == 1 and chart.drawnDots == 3, "trend chart did not draw")
    -- 横轴按整数取刻度，不重复：两天只标两格，跨 30 天约 5 格且首尾都标
    assert(#chart.xTicks == 2 and chart.xTicks[1] == 1 and chart.xTicks[2] == 2, "duplicate day ticks")
    chart:SetSeries({ { color = "gold", points = { { x = 100, y = 1 }, { x = 130, y = 2 } } } })
    local seen = {}
    for _, tick in ipairs(chart.xTicks) do
        assert(not seen[tick], "repeated tick " .. tick)
        seen[tick] = true
    end
    assert(chart.xTicks[1] == 100 and chart.xTicks[#chart.xTicks] == 130 and #chart.xTicks <= 6, "tick spacing wrong")
    chart:SetSeries({})
    assert(chart.drawnLines == 0, "trend chart not cleared")

    -- 表格列表：表头一行，行里各列右对齐，名字列占剩下的宽度
    local table = main.UI:List(UIParent, 22, function() end)
    table.GetHeight = function() return 220 end
    table:SetColumns({ { title = "Name" }, { title = "A", width = 80 }, { title = "B", width = 50 } })
    table:SetData({ { id = 1, text = "Linen", columns = { "1g", "50%" } } })
    assert(table.header and table.header.titles[2].text == "A" and table:VisibleRows() == 9, "list header missing")
    local firstRow = table.rows[1]
    assert(firstRow.cells[2].text == "1g" and firstRow.cells[3].text == "50%", "list columns not filled")

    -- 拍卖行工作台：两边都有近期价格的物品按商机筛选，默认列中立更便宜的
    do
        local Bench = main.modules.AuctionBench
        assert(Bench and main.MainFrame:HasTab("auctionbench"), "auction workbench tab missing")
        P.RecordAuction({ [3004] = 1000, [3005] = 300 })            -- 本阵营
        P.SetAuctionHouse("neutral")
        P.RecordAuction({ [3004] = 600, [3005] = 400, [3006] = 50 }) -- 中立
        P.SetAuctionHouse(nil)
        local function ids(rows)
            local list = {}
            for _, row in ipairs(rows) do list[row.id] = row end
            return list
        end
        local cheaper = ids(Bench.BuildRows("neutral", "profit", ""))
        assert(cheaper[3004] and not cheaper[3005] and not cheaper[3006], "neutral-cheaper lens wrong")
        assert(cheaper[3004].profit == 1000 * 0.95 - 600, "buy-neutral profit wrong")
        assert(math.abs(cheaper[3004].margin - (1000 * 0.95 - 600) / 600) < 1e-9, "buy-neutral margin wrong")
        local reverse = ids(Bench.BuildRows("faction", "profit", ""))
        assert(reverse[3005] and not reverse[3004], "faction-cheaper lens wrong")
        assert(math.abs(reverse[3005].margin - (400 * 0.85 - 300) / 300) < 1e-9, "buy-faction margin should take the 15% neutral cut")
        assert(ids(Bench.BuildRows("all", "margin", ""))[3006], "all-items lens misses one-sided items")
        assert(#Bench.BuildRows("all", "margin", "3004") == 1, "search by ID failed")
        -- 排序：价格从大到小与从小到大
        local byNeutral = Bench.BuildRows("all", "neutral", "", true)
        assert(byNeutral[1].neutral <= byNeutral[2].neutral, "ascending sort wrong")
        byNeutral = Bench.BuildRows("all", "neutral", "", false)
        assert(byNeutral[1].neutral >= byNeutral[2].neutral, "descending sort wrong")
        local series = Bench.Series(3004, 30)
        assert(#series == 2 and #series[1].points == 1 and series[2].color == "blue", "trend series wrong")
        -- 全部物品照选的方向算利润：中立买（默认）与本阵营买
        local all = ids(Bench.BuildRows("all", "profit", "", false, { direction = "neutral" }))
        assert(all[3005].profit == 300 * 0.95 - 400 and all[3004].profit == 1000 * 0.95 - 600,
            "buy-neutral direction should not switch to the better side")
        all = ids(Bench.BuildRows("all", "profit", "", false, { direction = "faction" }))
        assert(all[3004].profit == 600 * 0.85 - 1000 and all[3005].profit == 400 * 0.85 - 300
            and math.abs(all[3005].margin - (400 * 0.85 - 300) / 300) < 1e-9, "buy-faction direction wrong")
        -- 物品大类多选：3004、3005 是商品（7），3006 是材料（5）
        local savedInstant, savedClassInfo = C_Item.GetItemInfoInstant, C_Item.GetItemClassInfo
        C_Item.GetItemInfoInstant = function(id) return id, nil, nil, nil, nil, id == 3006 and 5 or 7 end
        C_Item.GetItemClassInfo = function(classID) return classID == 5 and "Reagent" or classID == 7 and "Trade Goods" or nil end
        local byClass = ids(Bench.BuildRows("all", "profit", "", false, { classes = { [5] = true } }))
        assert(byClass[3006] and not byClass[3004] and not byClass[3005], "single item class filter wrong")
        byClass = ids(Bench.BuildRows("all", "profit", "", false, { classes = { [5] = true, [7] = true } }))
        assert(byClass[3006] and byClass[3004] and byClass[3005], "multi-select item class filter wrong")
        local classCounts = Bench.ClassCounts()
        local countOf = {}
        for _, class in ipairs(classCounts) do countOf[class.id] = class.count end
        assert(countOf[5] and countOf[7] and countOf[7] >= 2, "item class counts wrong")
        -- 价格异常：联盟价之前 7 天在 7–15 铜（中位数 8），今天 21 银 01 铜（截图里的刺鼻的天空切达奶酪）；
        -- 中立只有一天之前的记录，不判断；3008 之前三天 100、今天 30，低于三分之一
        local today = P.Today()
        local function put(kind, id, m, days)
            local market = main.db.auctionPrices[P.MarketKey(kind)]
            local h = {}
            for offset, price in pairs(days) do h[tostring(today - offset)] = price end
            market[tostring(id)] = { m = m, h = h, l = {}, a = {} }
        end
        put("faction", 3007, 2101, { [0] = 2101, [1] = 7, [2] = 100, [3] = 8, [4] = 8, [5] = 8, [6] = 9, [7] = 15 })
        put("neutral", 3007, 100, { [0] = 100, [1] = 100 })
        put("faction", 3008, 30, { [0] = 30, [1] = 100, [2] = 100, [3] = 100 })
        put("neutral", 3008, 20, { [0] = 20, [1] = 20, [2] = 20 })
        local ratio, reference, unusual = P.Deviation(3007, "faction")
        assert(reference == 8 and unusual and math.abs(ratio - 2101 / 8) < 1e-9, "spike not flagged as unusual")
        assert(P.Deviation(3007, "neutral") == nil, "judged a price with only one earlier day")
        assert(select(3, P.Deviation(3008, "faction")) == true and select(3, P.Deviation(3008, "neutral")) == false,
            "drop to under a third not flagged, or a steady price flagged")
        assert(select(3, P.Deviation(3004, "faction")) == nil, "judged a price with no earlier days")
        local unfiltered = ids(Bench.BuildRows("all", "profit", ""))
        assert(unfiltered[3007] and unfiltered[3007].anomaly and unfiltered[3007].factionAnomaly
            and not unfiltered[3007].neutralAnomaly and not unfiltered[3004].anomaly, "row anomaly flags wrong")
        local kept, excluded = Bench.BuildRows("all", "profit", "", false, { anomaly = "exclude" })
        kept = ids(kept)
        assert(not kept[3007] and not kept[3008] and kept[3004] and excluded == 2, "exclude unusual wrong")
        local only = ids(Bench.BuildRows("all", "profit", "", false, { anomaly = "only" }))
        assert(only[3007] and only[3008] and not only[3004] and not only[3006], "unusual only wrong")
        -- 独立窗口：导航里点它不切主窗口的页面，而是关掉主窗口、打开自己的窗口；/wh auction 开关
        main.MainFrame:Open("home")
        main.MainFrame:Open("auctionbench")
        local benchPage = Bench.Page()
        assert(benchPage and benchPage:IsVisible() and #benchPage.list.data >= 1, "auction workbench window empty")
        assert(benchPage:GetName() == "WowHandbookAuctionBenchFrame" and benchPage:GetParent() == UIParent,
            "auction workbench should be its own window")
        assert(not WowHandbookMainFrame:IsShown(), "main window still open behind the auction workbench")
        local escapable = false
        for _, name in ipairs(UISpecialFrames) do escapable = escapable or name == "WowHandbookAuctionBenchFrame" end
        assert(escapable, "auction workbench does not close on Esc")
        benchPage.list.rows[1].scripts.OnClick(benchPage.list.rows[1])
        assert(Bench.State.selected and benchPage.chart.drawnDots ~= nil, "selecting an item did not draw its trend")
        -- 点表头排序：点“利润率”按利润率从大到小，再点一次反过来，表头画箭头
        local marginHeader = benchPage.list.header.cells[5]
        marginHeader.scripts.OnClick(marginHeader)
        assert(Bench.State.sort == "margin" and not Bench.State.ascending and marginHeader.arrow.shown,
            "clicking a column header did not sort by it")
        marginHeader.scripts.OnClick(marginHeader)
        assert(Bench.State.ascending, "clicking the same header again did not reverse the order")
        local nameHeader = benchPage.list.header.cells[1]
        nameHeader.scripts.OnClick(nameHeader)
        assert(Bench.State.sort == "name" and Bench.State.ascending and not marginHeader.arrow.shown, "name sort wrong")
        assert(benchPage.sort == nil, "sort dropdown should be gone")
        benchPage.lens.buttons.faction.scripts.OnClick(benchPage.lens.buttons.faction)
        assert(Bench.State.lens == "faction", "lens switch failed")
        -- 方向只在全部物品视角出现；切换后列表按它算
        assert(not benchPage.direction:IsShown(), "direction shown outside the all-items lens")
        benchPage.lens.buttons.all.scripts.OnClick(benchPage.lens.buttons.all)
        assert(benchPage.direction:IsShown(), "direction missing in the all-items lens")
        benchPage.direction.buttons.faction.scripts.OnClick(benchPage.direction.buttons.faction)
        assert(Bench.State.direction == "faction", "direction switch failed")
        -- 3005 本阵营 300、中立 400：本阵营买、中立卖赚钱（绿色），中立买亏钱
        local function profitCell(id)
            for _, entry in ipairs(benchPage.list.data) do
                if entry.id == id then return entry.columns[3] end
            end
        end
        local green = main.Theme.code.green
        assert(profitCell(3005):sub(1, #green) == green, "buy-faction direction not applied to the list")
        benchPage.direction.buttons.neutral.scripts.OnClick(benchPage.direction.buttons.neutral)
        assert(profitCell(3005):sub(1, #green) ~= green, "buy-neutral direction not applied to the list")
        -- 物品大类菜单：勾一类只列这一类，按钮写它的名字；勾两类写“2 个大类”；“全部物品大类”清空
        benchPage.classButton.scripts.OnClick(benchPage.classButton)
        local entries = Bench.ClassMenuEntries()
        local reagentEntry
        for _, entry in ipairs(entries) do
            if entry.text and entry.text:find("Reagent", 1, true) then reagentEntry = entry end
        end
        assert(entries[1].checked and reagentEntry, "item class menu entries wrong")
        reagentEntry.onClick(true)
        assert(#benchPage.list.data == 1 and benchPage.list.data[1].id == 3006
            and benchPage.classButton.label:GetText() == "Reagent", "picking an item class did not filter the list")
        Bench.State.classes[7] = true
        reagentEntry.onClick(true)
        assert(benchPage.classButton.label:GetText() == L["%d item classes"]:format(2), "two picked classes label wrong")
        Bench.ClassMenuEntries()[1].onClick(true)
        assert(next(Bench.State.classes) == nil and benchPage.classButton.label:GetText() == L["All item classes"],
            "all item classes did not clear the filter")
        Bench.ToggleClassMenu(benchPage.classButton)
        C_Item.GetItemInfoInstant, C_Item.GetItemClassInfo = savedInstant, savedClassInfo
        -- 价格异常筛选：默认不筛选，异常的价格标红；排除异常时列表下方写排除了几件；只看异常只列它们；详情写出几倍
        assert(Bench.State.anomaly == "all" and benchPage.anomaly, "unusual price filter missing or not off by default")
        local function cellOf(id, column)
            for _, entry in ipairs(benchPage.list.data) do
                if entry.id == id then return entry.columns[column] end
            end
        end
        local red = main.Theme.code.red
        assert(cellOf(3007, 2):sub(1, #red) == red and cellOf(3007, 1):sub(1, #red) ~= red, "unusual price not marked red")
        benchPage.anomaly.buttons.exclude.scripts.OnClick(benchPage.anomaly.buttons.exclude)
        assert(Bench.State.anomaly == "exclude" and not cellOf(3007, 1)
            and benchPage.countText.text:find(L["%d with unusual prices hidden"]:format(2), 1, true), "exclude mode not applied")
        benchPage.anomaly.buttons.only.scripts.OnClick(benchPage.anomaly.buttons.only)
        assert(#benchPage.list.data == 2, "unusual-only mode not applied")
        Bench.Select(3007)
        assert(benchPage.detailText.text:find(L["Unusual price: %s times the median of the previous %d days (%s)"]
            :sub(1, 8), 1, true), "detail does not explain the unusual price")
        benchPage.anomaly.buttons.all.scripts.OnClick(benchPage.anomaly.buttons.all)
        for _, kind in ipairs({ "faction", "neutral" }) do
            local market = main.db.auctionPrices[P.MarketKey(kind)]
            market["3007"], market["3008"] = nil, nil
        end
        Bench.Select(nil)
        benchPage.lens.buttons.neutral.scripts.OnClick(benchPage.lens.buttons.neutral)
        SlashCmdList.WOWHANDBOOK("auction")
        assert(not benchPage:IsShown(), "/wh auction did not close the window")
        SlashCmdList.WOWHANDBOOK("auction")
        assert(benchPage:IsShown(), "/wh auction did not open the window")
        -- 物品名：只请求看得见的行，名字到了只换文字；客户端缓存后来又丢了这个名字也不会跳回“物品 N”
        local nameEntry = benchPage.list.data[1]
        assert(nameEntry.nameless and nameEntry.text:find(tostring(nameEntry.id), 1, true), "nameless entry not marked")
        assert(loadedItemRequests[nameEntry.id], "visible item name not requested")
        local requestsBefore = loadedItemRequests[nameEntry.id]
        benchPage.list:Refresh()
        assert(loadedItemRequests[nameEntry.id] == requestsBefore, "item name requested again on every refresh")
        local savedNameByID = C_Item.GetItemNameByID
        C_Item.GetItemNameByID = function(id) return id == nameEntry.id and "Copper Bar" or nil end
        fireAll("GET_ITEM_INFO_RECEIVED", nameEntry.id, true)
        runTimers(1)
        assert(benchPage.list.data[1] == nameEntry and nameEntry.text == "Copper Bar"
            and benchPage.list.rows[1].label.text == "Copper Bar", "arrived item name not shown")
        C_Item.GetItemNameByID = savedNameByID -- 客户端缓存把名字挤掉了
        Bench:Refresh()
        assert(benchPage.list.data[1].text == "Copper Bar" or benchPage.list.data[2].text == "Copper Bar"
            or benchPage.list.data[3].text == "Copper Bar", "item name flipped back after the client cache dropped it")
        -- Shift 点击物品：拍卖行没开时插入聊天链接；开着时没装 Auctionator 用游戏搜索栏，装了先用它的购物页；
        -- 都照常选中这一行
        do
            local savedAH, savedAuctionator, savedShopping = AuctionHouseFrame, Auctionator, AuctionatorShoppingFrame
            local savedItem, savedFocus = C_Item.GetItemInfo, GetCurrentKeyBoardFocus
            local savedModified, savedInsert = IsModifiedClick, ChatEdit_InsertLink
            C_Item.GetItemInfo = function(id) return "Item " .. id, "item:" .. id end
            GetCurrentKeyBoardFocus = function() return nil end
            local linked
            ChatEdit_InsertLink = function(link) linked = link end
            IsModifiedClick = function(action) return action == "CHATLINK" end
            AuctionHouseFrame, Auctionator, AuctionatorShoppingFrame = nil, nil, nil
            Bench.Select(3005)
            assert(linked == "item:3005" and Bench.State.selected == 3005, "shift-click without the auction house did not link")
            local native = {}
            local bar = { IsVisible = function() return true end,
                SetSearchText = function(_, text) native.text = text end,
                StartSearch = function() native.started = (native.started or 0) + 1 end }
            AuctionHouseFrame = { IsShown = function() return true end, SearchBar = bar }
            linked = nil
            Bench.Select(3004)
            assert(native.text == "Item 3004" and native.started == 1 and not linked and Bench.State.selected == 3004,
                "shift-click did not search the native auction house")
            local tipLines = {}
            local savedAddLine = GameTooltip.AddLine
            GameTooltip.AddLine = function(_, text) tinsert(tipLines, text) end
            benchPage.list.onEntryEnter(benchPage.list.rows[1], 3004)
            GameTooltip.AddLine = savedAddLine
            assert(tipLines[1] == L["Shift-click to search the auction house"], "tooltip lacks the shift-click hint")
            local shoppingTerm
            Auctionator = { API = { v1 = {} } }
            AuctionatorShoppingFrame = { IsVisible = function() return true end,
                DoSearch = function(_, terms) shoppingTerm = terms[1] end,
                SearchOptions = { SetSearchTerm = function() end } }
            native.text = nil
            Bench.Select(3004)
            assert(shoppingTerm == "\"Item 3004\"" and not native.text, "shift-click did not prefer Auctionator")
            IsModifiedClick = function() return false end
            shoppingTerm = nil
            Bench.Select(3005)
            assert(not shoppingTerm and Bench.State.selected == 3005, "plain click searched the auction house")
            AuctionHouseFrame, Auctionator, AuctionatorShoppingFrame = savedAH, savedAuctionator, savedShopping
            C_Item.GetItemInfo, GetCurrentKeyBoardFocus = savedItem, savedFocus
            IsModifiedClick, ChatEdit_InsertLink = savedModified, savedInsert
        end
        -- 价格库有新记录时，窗口开着就稍后重算列表（之前只在打开窗口时算，扫描完列表还是旧价格）
        local function factionCell(id)
            for _, entry in ipairs(benchPage.list.data) do
                if entry.id == id then return entry.columns[2] end
            end
        end
        local before = factionCell(3004)
        P.RecordAuction({ [3004] = 900 })
        assert(factionCell(3004) == before, "list recomputed synchronously on every price write")
        runTimers(3)
        assert(factionCell(3004) ~= before, "list not refreshed after new prices were recorded")
        -- 底部写两边最近一次全量扫描的时间；没扫过写“尚未扫描”
        local savedNeutralScan = P.LastScan("neutral")
        P.SetAuctionHouse("neutral")
        P.SetLastScan(nil)
        P.SetAuctionHouse(nil)
        P.SetLastScan(time() - 120)
        Bench:Refresh()
        local scanLine = benchPage.scanText:GetText()
        assert(scanLine:find(L["Last full scan: %s"]:gsub("%%s", ""), 1, true) and scanLine:find(date("%H:%M", time() - 120), 1, true)
            and scanLine:find(L["Not scanned yet"], 1, true), "last full scan time not shown")
        P.SetLastScan(nil)
        P.SetAuctionHouse("neutral")
        P.SetLastScan(savedNeutralScan)
        P.SetAuctionHouse(nil)
        -- 当天早先当成诱饵的价格，后来价格在 10% 范围内认可了它：去掉诱饵记录，不再同时写现价与“跳过诱饵”
        local savedInstantBait, savedQualityBait = C_Item.GetItemInfoInstant, C_Item.GetItemQualityByID
        C_Item.GetItemInfoInstant = function(id) return id, nil, nil, nil, nil, 7, 5 end
        C_Item.GetItemQualityByID = function() return 1 end
        P.RecordAuction({ [3009] = { 100, 101, { [100] = 1, [1000] = 100 } } }, { filter = true })
        assert(P.BaitPrice(3009, "faction") == 100 and P.Own(3009) == 1000, "bait listing not skipped")
        P.RecordAuction({ [3009] = { 100, 200, { [100] = 100, [105] = 100 } } }, { filter = true })
        assert(P.Own(3009) == 100 and P.BaitPrice(3009, "faction") == nil, "confirmed price still reported as bait")
        C_Item.GetItemInfoInstant, C_Item.GetItemQualityByID = savedInstantBait, savedQualityBait
        benchPage.close.scripts.OnClick(benchPage.close)
        assert(not benchPage:IsShown(), "close button did not close the window")

        -- 打开拍卖行时自动打开；拍卖行开着时 × 收成小按钮，下次打开拍卖行只显示小按钮，点它展开；
        -- 关闭拍卖行时小按钮与随拍卖行打开的窗口一起收起；右键菜单可关掉“随拍卖行打开”
        local benchSettings = main:GetModuleSettings(Bench)
        AuctionHouseFrame = AuctionHouseFrame or CreateFrame("Frame", "AuctionHouseFrame", UIParent)
        fireAll("AUCTION_HOUSE_SHOW")
        assert(benchPage:IsShown(), "auction workbench did not open with the auction house")
        benchPage.close.scripts.OnClick(benchPage.close)
        local benchTab = Bench.Tab()
        assert(not benchPage:IsShown() and benchTab and benchTab:IsShown() and benchSettings.collapsed,
            "closing with the auction house open should collapse to a small button")
        fireAll("AUCTION_HOUSE_CLOSED")
        assert(not benchTab:IsShown(), "small button left after closing the auction house")
        fireAll("AUCTION_HOUSE_SHOW")
        assert(benchTab:IsShown() and not benchPage:IsShown(), "collapsed state not remembered")
        benchTab.scripts.OnClick(benchTab, "LeftButton")
        assert(benchPage:IsShown() and not benchTab:IsShown() and not benchSettings.collapsed, "small button did not expand")
        fireAll("AUCTION_HOUSE_CLOSED")
        assert(not benchPage:IsShown() and not benchTab:IsShown(), "workbench opened with the auction house stayed open")
        benchSettings.autoOpen = false
        fireAll("AUCTION_HOUSE_SHOW")
        assert(not benchPage:IsShown() and not benchTab:IsShown(), "opened with auto-open turned off")
        fireAll("AUCTION_HOUSE_CLOSED")
        benchSettings.autoOpen = true
        -- 关掉模块：窗口收起，事件不再注册
        main:DisableModule(Bench)
        fireAll("AUCTION_HOUSE_SHOW")
        assert(not benchPage:IsShown() and not benchTab:IsShown(), "disabled workbench still opens")
        fireAll("AUCTION_HOUSE_CLOSED")
        main:EnableModule(Bench)
    end
end)

check("crafting cost: the professions window shows the profit per craft as a top-down sum", function()
    local Module = main.modules.CraftingCost
    local savedTradeSkill, savedMerchant = C_TradeSkillUI, C_MerchantFrame
    -- 配方：2 个 2589（拍卖 200）+ 1 个 2320（商人 10，拍卖 50）+ 一个可选材料槽；成品 2580 每次 1–3 个
    C_TradeSkillUI = { GetRecipeSchematic = function(recipeID)
        if recipeID == 4000 then -- 没有成品的配方（附魔）
            return { recipeID = 4000, reagentSlotSchematics = {
                { required = true, quantityRequired = 3, reagents = { { itemID = 2589 } } } } }
        end
        if recipeID ~= 3275 then return { reagentSlotSchematics = {} } end
        return { recipeID = 3275, outputItemID = 2580, quantityMin = 1, quantityMax = 3, reagentSlotSchematics = {
            { required = true, quantityRequired = 2, reagents = { { itemID = 2589 } } },
            { required = true, quantityRequired = 1, reagents = { { itemID = 2320 } } },
            { required = false, quantityRequired = 1, reagents = { { itemID = 7777 } } },
        } }
    end }
    main.Prices.RecordAuction({ [2589] = 200, [2320] = 50, [2580] = 1000 })
    -- 商人：不限量、金币购买的记下（5 个一组 50 铜 = 每个 10 铜），限量的不记
    local merchant = { [1] = { id = 2320, price = 50, stackCount = 5, numAvailable = -1 },
        [2] = { id = 2321, price = 100, stackCount = 1, numAvailable = 3 } }
    GetMerchantNumItems = function() return 2 end
    GetMerchantItemID = function(index) return merchant[index].id end
    C_MerchantFrame = { GetItemInfo = function(index) return merchant[index] end,
        SellAllJunkItems = savedMerchant.SellAllJunkItems, IsSellAllJunkEnabled = savedMerchant.IsSellAllJunkEnabled }
    main:DisableModule(Module)
    main:EnableModule(Module)
    fireAll("MERCHANT_SHOW")
    runTimers(1)
    assert(main.Prices.Vendor(2320) == 10 and main.Prices.Vendor(2321) == nil, "vendor prices wrong")
    assert(select(2, main.Prices.BuyCost(2320)) == "vendor", "cheaper vendor price not preferred")

    -- 按需加载的专业窗口：配方表单的 Init 被暴雪按方法名调用
    ProfessionsFrame = CreateFrame("Frame", "ProfessionsFrame", UIParent)
    ProfessionsFrame.CraftingPage = CreateFrame("Frame", nil, ProfessionsFrame)
    local form = CreateFrame("Frame", nil, ProfessionsFrame.CraftingPage)
    ProfessionsFrame.CraftingPage.SchematicForm = form
    function form:Init(recipeInfo) self.recipeInfo = recipeInfo end
    function form:GetRecipeInfo() return self.recipeInfo end
    fireAll("ADDON_LOADED", "Blizzard_Professions")
    local panel = form.children[#form.children]
    assert(panel, "cost panel not created")
    form:Init({ recipeID = 3275 })
    assert(panel.shown, "cost panel hidden for a recipe with reagents")
    local result = Module.Evaluate(3275)
    assert(result.cost == 410 and result.missing == 0 and result.value == 2000, "cost or value wrong")
    local L = main.L
    assert(result.unitValue == 1000, "unit value not kept for the breakdown")
    -- 算式自上而下：成品卖价（平均 2 个）− 手续费 5% − 材料 = 利润，再一句结论
    assert(panel.title.text == L["Profit per craft"], "title wrong: " .. tostring(panel.title.text))
    assert(panel.sells.label.text == L["Sells for (x%s)"]:format("2") and panel.sells.value.text == "2000",
        "sells-for row wrong: " .. tostring(panel.sells.label.text))
    assert(panel.cut.value.shown and panel.cut.value.text == "-100", "auction cut row wrong: " .. panel.cut.value.text)
    assert(panel.materials.value.text == "-410", "materials row wrong: " .. panel.materials.value.text)
    assert(panel.profit.value.text:find("+1490", 1, true), "profit after the 5% cut wrong: " .. panel.profit.value.text)
    -- 1490 / 410 ≈ 363%
    assert(panel.note.shown and panel.note.text:find("363%", 1, true), "verdict wrong: " .. panel.note.text)
    assert(panel:GetHeight() > 60, "panel not sized to its rows")

    -- 卖店比拍卖值钱：成品卖店 1500（拍卖 1000 扣手续费只剩 950），按卖店算、不扣手续费：2 × 1500 − 410 = 2590
    local savedItemInfo = C_Item.GetItemInfo
    C_Item.GetItemInfo = function(id) if id == 2580 then return nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, 1500 end end
    form:Init({ recipeID = 3275 })
    assert(panel.sells.label.text == L["Sells to a vendor for (x%s)"]:format("2") and panel.sells.value.text == "3000"
        and not panel.cut.value.shown, "vendor sale not used: " .. tostring(panel.sells.label.text))
    assert(panel.profit.value.text:find("+2590", 1, true), "vendor profit wrong: " .. panel.profit.value.text)
    -- 卖店不如拍卖时照旧按拍卖
    C_Item.GetItemInfo = function(id) if id == 2580 then return nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, 900 end end
    form:Init({ recipeID = 3275 })
    assert(panel.cut.value.shown and panel.profit.value.text:find("+1490", 1, true), "auction no longer preferred")
    C_Item.GetItemInfo = savedItemInfo

    -- 亏本：成品只卖 100，(200 × 0.95) − 410 = −220
    main.Prices.RecordAuction({ [2580] = 100 })
    form:Init({ recipeID = 3275 })
    assert(panel.profit.value.text:find("-220", 1, true), "loss wrong: " .. panel.profit.value.text)
    assert(panel.note.text:find(L["Crafting to sell loses money at current prices."], 1, true), "loss verdict missing")

    -- 成品没有价格：卖价写暂无价格，手续费不显示，利润为问号并提示去搜成品
    main.db.auctionPrices["Test Realm Horde"]["2580"] = nil
    form:Init({ recipeID = 3275 })
    assert(panel.sells.value.text:find(L["no price yet"], 1, true) and not panel.cut.value.shown, "missing output price not shown")
    assert(panel.profit.value.text:find("?", 1, true)
        and panel.note.text:find(L["Search for this item at the auction house to see the profit."], 1, true),
        "missing output hint wrong")
    main.Prices.RecordAuction({ [2580] = 1000 })

    -- 没有成品的配方：只显示材料花费
    form:Init({ recipeID = 4000 })
    assert(panel.shown and panel.title.text == L["Material cost per craft"] and panel.materials.value.text == "600"
        and not panel.profit.value.shown and not panel.sells.value.shown, "no-output recipe layout wrong")

    -- 能自己做的材料：2589 用本专业已学的配方 2963 做，2 个 2592（拍卖 50）出 1 个 = 每个 100，比买（200）便宜
    local savedSchematic = C_TradeSkillUI.GetRecipeSchematic
    C_TradeSkillUI.GetRecipeSchematic = function(recipeID)
        if recipeID == 2963 then
            return { recipeID = 2963, outputItemID = 2589, quantityMin = 1, quantityMax = 1, reagentSlotSchematics = {
                { required = true, quantityRequired = 2, reagents = { { itemID = 2592 } } } } }
        end
        return savedSchematic(recipeID)
    end
    C_TradeSkillUI.GetAllRecipeIDs = function() return { 3275, 2963 } end
    C_TradeSkillUI.GetRecipeInfo = function(recipeID) return { recipeID = recipeID, learned = true } end
    main.Prices.RecordAuction({ [2592] = 50 })
    fireAll("TRADE_SKILL_LIST_UPDATE")
    form:Init({ recipeID = 3275 })
    result = Module.Evaluate(3275)
    -- 两个方案：自己做 2589（材料 2×100 + 10 = 210，利润 1900 − 210 = 1690）在前，全部买（410，1490）在后
    assert(#result.plans == 2 and result.cost == 210 and result.best.profit == 1690
        and result.plans[2].profit == 1490 and result.best.crafted[1] == 2589, "craft-or-buy plans wrong")
    assert(panel.plan.shown and panel.plan.text:find(L["Most profitable of %d plans: %s"]:format(2, ""), 1, true),
        "best plan line missing: " .. tostring(panel.plan.text))
    assert(panel.materials.value.text == "-210" and panel.profit.value.text:find("+1690", 1, true), "best plan not shown")
    -- 悬停：列出全部方案与所选方案的下一层材料
    GameTooltip.doubleLines = {}
    GameTooltip.AddDoubleLine = function(self, left, right) tinsert(self.doubleLines, { left, right }) end
    panel:GetScript("OnEnter")(panel)
    assert(#GameTooltip.doubleLines >= 5 and GameTooltip.doubleLines[1][2]:find("+1690", 1, true)
        and GameTooltip.doubleLines[2][2]:find("+1490", 1, true), "plans missing from the tooltip")
    GameTooltip.AddDoubleLine = nil
    -- 正在冷却的配方不算自己做
    C_TradeSkillUI.GetRecipeCooldown = function(recipeID) return recipeID == 2963 and 3600 or nil end
    assert(#Module.Evaluate(3275).plans == 1, "recipe on cooldown still offered")
    C_TradeSkillUI.GetRecipeCooldown = nil
    C_TradeSkillUI.GetAllRecipeIDs, C_TradeSkillUI.GetRecipeInfo, C_TradeSkillUI.GetRecipeSchematic = nil, nil, savedSchematic
    fireAll("TRADE_SKILL_LIST_UPDATE")
    form:Init({ recipeID = 3275 })
    assert(not panel.plan.shown, "plan line shown with a single plan")

    -- 缺价格的材料：材料行标出几种没价格，利润不算
    main.Prices.RecordVendor(2320, nil)
    main.db.vendorPrices[2320] = nil
    main.db.auctionPrices["Test Realm Horde"]["2320"] = nil
    form:Init({ recipeID = 3275 })
    assert(panel.materials.value.text:find("1", 1, true) and panel.profit.value.text:find("?", 1, true)
        and panel.note.text:find(L["Some materials have no price yet. Search them at the auction house, or scan it."], 1, true),
        "missing reagent price not shown")
    -- 没有材料的配方不显示面板
    form:Init({ recipeID = 1 })
    assert(not panel.shown, "panel shown for a recipe without reagents")

    main:DisableModule(Module)
    form:Init({ recipeID = 3275 })
    assert(not panel.shown, "disabled module still shows the panel")
    main:EnableModule(Module)
    C_TradeSkillUI, C_MerchantFrame = savedTradeSkill, savedMerchant
end)

check("waylaid crates: the crate tooltip lists each bundle with its cost and marks the cheapest", function()
    local Module = main.modules.MerchantCrates
    assert(Module and Module.enabled, "crate module not enabled by default")
    -- 学徒矿石箱 248683：20 个铜矿石（2770）或 20 个锡矿石（2771）
    assert(main.Data.merchantCrates.crates[248683], "crate data not loaded")
    main.Prices.RecordAuction({ [2770] = 120, [2771] = 90 })
    local options, cheapest = Module.Evaluate(248683)
    assert(#options == 2 and options[1].total == 2400 and options[2].total == 1800 and cheapest == 2,
        "crate costs or cheapest wrong")
    assert(Module.Evaluate(2770) == nil, "non-crate item evaluated")

    GameTooltip.lines, GameTooltip.doubleLines = {}, {}
    GameTooltip.AddDoubleLine = function(self, left, right) tinsert(self.doubleLines, { left, right }) end
    main.db.modules.AuctionHouse.tooltip = false
    tooltipItemCallback(GameTooltip, { id = 248683, dataInstanceID = 501 })
    tooltipItemCallback(GameTooltip, { id = 248683, dataInstanceID = 501 })
    assert(#GameTooltip.doubleLines == 2, "crate lines missing or repeated: " .. #GameTooltip.doubleLines)
    assert(GameTooltip.doubleLines[1][2]:find("2400", 1, true) and GameTooltip.doubleLines[1][2]:find("120", 1, true),
        "bundle total or unit price missing: " .. GameTooltip.doubleLines[1][2])

    -- 关闭模块：不再加内容
    main:DisableModule(Module)
    tooltipItemCallback(GameTooltip, { id = 248683, dataInstanceID = 502 })
    assert(#GameTooltip.doubleLines == 2, "disabled module still adds crate lines")
    main:EnableModule(Module)
    main.db.modules.AuctionHouse.tooltip = true
    GameTooltip.AddDoubleLine = nil
end)

-- 技能 DPS 与 DPM 只在采集插件里（/whc dps 开关）
collectorCheck("spell efficiency (collector): reads damage from the description and shows DPS and DPM", function()
    local Module = collector.SpellEfficiency
    assert(Module and Module.IsOn(), "spell efficiency not on by default")
    assert(main.modules.SpellEfficiency == nil, "spell efficiency should not be in the public addon")
    -- 英文说明
    local direct, dot, duration = Module.Parse("Hurls a fiery ball that causes 14 to 20 Fire damage and an additional 2 Fire damage over 4 sec.", false)
    assert(direct == 17 and dot == 2 and duration == 4, "english direct+dot parse: " .. direct .. " " .. dot .. " " .. duration)
    direct, dot, duration = Module.Parse("Corrupts the target, causing 40 Shadow damage over 12 sec.", false)
    assert(direct == 0 and dot == 40 and duration == 12, "english dot parse")
    direct = Module.Parse("Reduces speed by 30%. Heals for 50 health.", false)
    assert(direct == 0, "non-damage numbers read as damage")
    -- 中文说明
    direct, dot, duration = Module.Parse("发射一枚火球，造成14到20点火焰伤害，并在4秒内造成额外2点火焰伤害。", true)
    assert(direct == 17 and dot == 2 and duration == 4, "chinese direct+dot parse: " .. direct .. " " .. dot .. " " .. duration)
    direct, dot, duration = Module.Parse("每3秒造成5点暗影伤害，持续12秒。", true)
    assert(direct == 0 and dot == 20 and duration == 12, "chinese tick parse: " .. direct .. " " .. dot)
    direct, dot, duration = Module.Parse("向目标发射奥术飞弹，造成100点奥术伤害，持续5秒。", true)
    assert(direct == 0 and dot == 500 and duration == 5, "chinese per-second channel: " .. dot)
    direct, dot, duration = Module.Parse("Launches missiles, causing 24 Arcane damage every 1 sec for 3 sec.", false)
    assert(direct == 0 and dot == 72 and duration == 3, "english every/for channel")
    direct, dot, duration = Module.Parse("Launches Arcane Missiles at the enemy, causing 209 Arcane damage each second for 5 sec.", false)
    assert(direct == 0 and dot == 1045 and duration == 5, "english each-second channel")
    direct, dot, duration = Module.Parse("向目标射出一支寒冰箭，对其造成457至493点冰霜伤害并使其移动速度降低40%，持续9秒。", true)
    assert(direct == 475 and dot == 0 and duration == 0, "chinese 至 range")
    direct, dot, duration = Module.Parse("从内部撕裂目标，在6秒内每1秒造成60点暗影伤害。", true)
    assert(direct == 0 and dot == 360 and duration == 6, "chinese in-sec-every-sec channel")
    direct, dot, duration = Module.Parse("Tears the target apart from within for 6 sec, inflicting 60 Shadow damage every 1 sec.", false)
    assert(direct == 0 and dot == 360 and duration == 6, "english for-sec-every-sec channel")
    direct, dot, duration = Module.Parse("向目标释放圣光能量，立即对一名敌人造成44点神圣伤害，或为一名盟友恢复133点生命值，并在接下来的2秒内每1秒重复一次效果。", true)
    assert(direct == 0 and dot == 132 and duration == 2, "chinese penance ticks")
    direct, dot, duration = Module.Parse("Launches a volley of holy light at the target, causing 44 Holy damage to an enemy, or 133 healing to an ally, instantly and every 1 sec for 2 sec.", false)
    assert(direct == 0 and dot == 132 and duration == 2, "english penance ticks")
    direct, dot, duration = Module.Parse("点燃施法者身边的区域，对他自身造成210点火焰伤害，并对周围的所有敌人每1秒造成210点火焰伤害。持续15秒。", true)
    assert(direct == 0 and dot == 3150 and duration == 15, "chinese hellfire skips self damage")
    direct = Module.Parse("从目标身上吸取746点法力值，每吸取1点法力值，目标就受到0.5点伤害。", true)
    assert(direct == 373, "chinese mana burn")
    direct = Module.Parse("Drains 746 mana from a target. For each mana drained in this way, the target takes 0.5 Shadow damage.", false)
    assert(direct == 373, "english mana burn")
    direct, dot = Module.Parse("吸收920点暗影伤害，持续30秒。", true)
    assert(direct == 0 and dot == 0, "chinese absorb shield ignored")
    direct, dot = Module.Parse("Heals the target of 830 damage over 15 sec.", false)
    assert(direct == 0 and dot == 0, "english heal ignored")
    -- 奥术愤怒：额外获得相当于法力值上限 5% 的法术伤害加成
    local manaPct
    direct, dot, duration, manaPct = Module.Parse("向敌方目标发射一枚由纯粹奥术能量构成的飞弹，造成108到132点奥术伤害。此法术额外获得相当于你法力值上限5%的法术伤害加成。", true)
    assert(direct == 120 and dot == 0 and duration == 0 and manaPct == 5, "chinese arcane wrath parse")
    direct, dot, duration, manaPct = Module.Parse("Launches a projectile of pure Arcane energy at the enemy target, causing 108 to 132 Arcane damage. This spell gains additional Spell Damage equal to 5% of your maximum Mana.", false)
    assert(direct == 120 and dot == 0 and duration == 0 and manaPct == 5, "english arcane wrath parse")
    direct = Module.Parse("使目标的移动速度降低30%，并恢复50点生命值。", true)
    assert(direct == 0, "chinese non-damage read as damage")
    -- 计算：读帧长短、瞬发按公共冷却、引导按持续时间、没有法力消耗或伤害时不适用
    local r = Module.Compute(17, 2, 4, 2.5, 38, false)
    assert(r.total == 19 and r.seconds == 2.5 and r.lasting == 4 and r.dps == 17 / 2.5 + 2 / 4 and r.dpm == 19 / 38
        and not r.instant, "compute direct plus over time")
    r = Module.Compute(0, 40, 12, 0, 35, false)
    assert(r.dps == 40 / 12 and r.seconds == 12 and r.lasting == 12, "pure dot uses the debuff duration")
    r = Module.Compute(1021, 994, 21, 2, 880, false, "heal")
    assert(math.abs(r.hps - (1021 / 2 + 994 / 21)) < 1e-9, "regrowth adds the hot rate to the direct rate")
    r = Module.Compute(30, 0, 0, 0, 30, false)
    assert(r.seconds == 1.5 and r.dps == 20 and r.instant, "instant uses the global cooldown")
    r = Module.Compute(0, 60, 3, 0, 20, true)
    assert(r.seconds == 3 and r.dps == 20 and r.channeled, "channeled uses its duration")
    assert(Module.Compute(0, 0, 0, 2, 20) == nil and Module.Compute(10, 0, 0, 2, 0) == nil, "compute should not apply")

    -- 鼠标提示：伤害技能加 DPS / DPM，治疗与护盾加 HPS / HPM，双效技能两者都加，纯增益不加
    local savedSpell, savedGlobal, savedAddLine = C_Spell, GetSpellPowerCost, GameTooltip.AddLine
    local costs = { { type = 0, cost = 38 } }
    C_Spell = { GetSpellInfo = function() return { castTime = 2500 } end,
        GetSpellDescription = function() return "造成14到20点火焰伤害。" end,
        GetSpellPowerCost = function() return costs end }
    GameTooltip.doubleLines, GameTooltip.lines = {}, {}
    GameTooltip.AddDoubleLine = function(self, left, right) tinsert(self.doubleLines, { left, right }) end
    GameTooltip.AddLine = function(self, text) tinsert(self.lines, text) end
    Module.AddTooltip(GameTooltip, { id = 133, dataInstanceID = 901 })
    Module.AddTooltip(GameTooltip, { id = 133, dataInstanceID = 901 })
    assert(#GameTooltip.doubleLines == 2, "dps/dpm lines missing or repeated: " .. #GameTooltip.doubleLines)
    assert(GameTooltip.doubleLines[1][2] == "6.8" and GameTooltip.doubleLines[2][2] == "0.4", "dps/dpm values: "
        .. GameTooltip.doubleLines[1][2] .. " " .. GameTooltip.doubleLines[2][2])
    costs = {}
    Module.AddTooltip(GameTooltip, { id = 133, dataInstanceID = 902 })
    assert(#GameTooltip.doubleLines == 2, "spell without a cost got dps/dpm")
    costs = { { type = 0, cost = 38 } }
    C_Spell.GetSpellDescription = function() return "使目标的智力提高31点，持续30分钟。" end
    Module.AddTooltip(GameTooltip, { id = 133, dataInstanceID = 903 })
    assert(#GameTooltip.doubleLines == 2, "non-damage/non-heal buff got efficiency lines")
    -- 治疗与护盾解析（中英文）
    local hd, hh, hdur, hkind, hextra = Module.ParseHealing("治疗友方目标，恢复965到1077点生命值，并在21秒内恢复额外的994点生命值。", true)
    assert(hd == 1021 and hh == 994 and hdur == 21 and hkind == "heal", "chinese regrowth parse")
    hd, hh, hdur, hkind = Module.ParseHealing("Heals a friendly target for 965 to 1077 and another 994 over 21 sec.", false)
    assert(hd == 1021 and hh == 994 and hdur == 21 and hkind == "heal", "english regrowth parse")
    hd, hh, hdur, hkind = Module.ParseHealing("Heals the target of 830 damage over 15 sec.", false)
    assert(hd == 0 and hh == 830 and hdur == 15 and hkind == "heal", "english renew parse")
    hd, hh, hdur, hkind = Module.ParseHealing("施法缓慢的法术，可以为单一目标治疗1853到2067点伤害。", true)
    assert(hd == 1960 and hh == 0 and hkind == "heal", "chinese greater heal parse")
    -- 治疗链（3目标衰减 1.75x）与愈合祷言（5跳）
    hd = Module.ParseHealing("为友方目标回复473到539点生命值。治疗链每次跳跃后的治疗效果是上一个目标的50%。总共可治疗3个目标。", true)
    assert(math.abs(hd - 506 * 1.75) < 0.01, "chinese chain heal full jumps: " .. hd)
    hd = Module.ParseHealing("Heals the friendly target for 473 to 539. Each jump is 50% as effective as the previous target. Heals 3 total targets.", false)
    assert(math.abs(hd - 506 * 1.75) < 0.01, "english chain heal full jumps: " .. hd)
    hd = Module.ParseHealing("在该目标下一次受到伤害或获得非周期性治疗时为其恢复172点生命值。最多可以转移5次，每次转移之后持续30秒。", true)
    assert(hd == 860, "chinese prayer of mending 5 jumps")
    hd = Module.ParseHealing("Places a spell on the target that heals them for 172 the next time they take damage. Jumps up to 5 times and lasts 30 sec after each jump.", false)
    assert(hd == 860, "english prayer of mending 5 jumps")
    -- 护盾类：真言术：盾、带法强公式的寒冰护体、法力护盾（计入每点耗蓝）、圣殿骑士壁垒（最大生命值百分比）
    hd, hh, hdur, hkind = Module.ParseHealing("汲取一名队伍成员的灵魂力量，为其施加护盾，吸收928点伤害。持续30秒。", true)
    assert(hd == 928 and hh == 0 and hkind == "absorb", "chinese power word shield")
    hd, _, _, hkind, hextra = Module.ParseHealing("为自己施加护盾，吸收（537 + 法术强度的10%）点伤害，并使你的冰霜伤害提高15%，持续1分钟。", true)
    assert(hd == 537 and hkind == "absorb" and hextra and hextra.spellPowerPct == 10, "chinese ice barrier formula")
    hd, _, _, hkind, hextra = Module.ParseHealing("Absorbs 570 physical damage, draining mana instead. Drains 2 mana per damage absorbed. Lasts 1 min.", false)
    assert(hd == 570 and hkind == "absorb" and hextra and hextra.manaPerPoint == 2, "english mana shield")
    hd, _, _, hkind, hextra = Module.ParseHealing("吸收570点物理伤害，同时消耗法力值。每吸收1点物理伤害，就消耗2点法力值。持续1分钟。", true)
    assert(hd == 570 and hkind == "absorb" and hextra and hextra.manaPerPoint == 2, "chinese mana shield")
    -- 鼠标提示：纯治疗、法力护盾、双效苦修
    C_Spell.GetSpellInfo = function() return { castTime = 1500 } end
    costs = { { type = 0, cost = 150 } }
    C_Spell.GetSpellDescription = function() return "治疗友方目标，恢复300点生命值。" end
    Module.AddTooltip(GameTooltip, { id = 19750, dataInstanceID = 905 })
    assert(#GameTooltip.doubleLines == 4 and GameTooltip.doubleLines[3][1] == "HPS" and GameTooltip.doubleLines[3][2] == "200"
        and GameTooltip.doubleLines[4][1] == "HPM" and GameTooltip.doubleLines[4][2] == "2.0", "heal hps/hpm lines")
    assert(GameTooltip.lines[#GameTooltip.lines]:find("治疗 300", 1, true), "heal summary line")
    C_Spell.GetSpellInfo = function() return { castTime = 0 } end
    costs = { { type = 0, cost = 140 } }
    C_Spell.GetSpellDescription = function() return "吸收570点物理伤害，同时消耗法力值。每吸收1点物理伤害，就消耗2点法力值。持续1分钟。" end
    Module.AddTooltip(GameTooltip, { id = 10193, dataInstanceID = 906 })
    assert(#GameTooltip.doubleLines == 6 and GameTooltip.doubleLines[5][2] == "380" and GameTooltip.doubleLines[6][2] == "0.4",
        "mana shield hps/hpm with total mana cost")
    assert(GameTooltip.lines[#GameTooltip.lines]:find("吸收 570", 1, true)
        and GameTooltip.lines[#GameTooltip.lines]:find("1280", 1, true), "mana shield summary line")
    costs = { { type = 0, cost = 150 } }
    C_Spell.GetSpellDescription = function() return "向目标释放圣光能量，立即对一名敌人造成44点神圣伤害，或为一名盟友恢复133点生命值，并在接下来的2秒内每1秒重复一次效果。" end
    Module.AddTooltip(GameTooltip, { id = 402174, dataInstanceID = 907 })
    assert(#GameTooltip.doubleLines == 10 and GameTooltip.doubleLines[7][1] == "DPS" and GameTooltip.doubleLines[9][1] == "HPS",
        "dual damage+heal spell shows both DPS/DPM and HPS/HPM")
    -- 圣殿骑士壁垒（最大生命值）与防护冰霜结界（法伤加成）
    local savedHealthMax, savedBonusDmg = UnitHealthMax, GetSpellBonusDamage
    UnitHealthMax = function() return 5000 end
    GetSpellBonusDamage = function(school) return school == 5 and 370 or 200 end
    C_Spell.GetSpellDescription = function() return "激活后，获得相当于你最大生命值100%的吸收护盾，持续8秒。" end
    costs = { { type = 0, cost = 110 } }
    local _, bulwark = Module.Evaluate(1311015, false)
    assert(bulwark and bulwark.kind == "absorb" and bulwark.total == 5000, "templar bulwark uses max health")
    C_Spell.GetSpellDescription = function() return "吸收（913 + 法术强度的10%）点冰霜伤害。持续30秒。" end
    costs = { { type = 0, cost = 320 } }
    local _, frostWard = Module.Evaluate(28609, false)
    assert(frostWard and frostWard.kind == "absorb" and frostWard.total == 950, "frost ward adds frost spell power")
    UnitHealthMax, GetSpellBonusDamage = savedHealthMax, savedBonusDmg

    -- 动作条宏（TooltipDataType.Macro，如 #showtooltips /cast [noharm]恢复）与 GetSpellDescription 返回空串时从提示行回退
    Enum.TooltipDataType.Macro = 10
    C_Spell.GetSpellDescription = function() return "" end
    C_Spell.GetSpellPowerCost = function() return nil end
    C_Spell.GetSpellInfo = function() return nil end
    local macroData = {
        type = 10,
        dataInstanceID = 909,
        lines = {
            { leftText = "恢复", rightText = "等级 3", tooltipID = 6075, tooltipType = 1 },
            { leftText = "105法力值", rightText = "40码距离" },
            { leftText = "瞬发" },
            { leftText = "治疗目标，在15秒内恢复总计291点生命值。" },
        },
    }
    Module.AddTooltip(GameTooltip, macroData)
    assert(#GameTooltip.doubleLines == 12 and GameTooltip.doubleLines[11][1] == "HPS" and GameTooltip.doubleLines[11][2] == "19.4"
        and GameTooltip.doubleLines[12][1] == "HPM" and GameTooltip.doubleLines[12][2] == "2.8",
        "macro heal tooltip fallback failed")
    assert(GameTooltip.lines[#GameTooltip.lines]:find("持续 15.0 秒", 1, true)
        or GameTooltip.lines[#GameTooltip.lines]:find("持续 15 秒", 1, true), "hot summary shows its duration")
    -- 指向物品的宏不误当法术算效率
    Module.AddTooltip(GameTooltip, {
        type = 10,
        dataInstanceID = 910,
        lines = { { leftText = "治疗石", tooltipID = 5512, tooltipType = 0 }, { leftText = "恢复291点生命值。" } },
    })
    assert(#GameTooltip.doubleLines == 12, "item macro should not add spell efficiency")
    Enum.TooltipDataType.Macro = nil
    C_Spell.GetSpellPowerCost = function() return costs end

    C_Spell.GetSpellDescription = function() return "向敌方目标发射一枚由纯粹奥术能量构成的飞弹，造成108到132点奥术伤害。此法术额外获得相当于你法力值上限5%的法术伤害加成。" end
    C_Spell.GetSpellInfo = function() return { castTime = 3500 } end
    costs = { { type = 0, cost = 140 } }
    local savedPowerMax = UnitPowerMax
    UnitPowerMax = function(_, powerType) return powerType == 0 and 4000 or 0 end
    local wrath = Module.Evaluate(1326079, false)
    UnitPowerMax = savedPowerMax
    assert(wrath and wrath.total == 320 and wrath.seconds == 3.5, "arcane wrath adds max mana scaling")
    C_Spell.GetSpellInfo = function() return { castTime = 2500 } end
    costs = { { type = 0, cost = 38 } }
    C_Spell.GetSpellDescription = function() return "造成14到20点火焰伤害。" end
    SlashCmdList.WOWHANDBOOKCOLLECTOR("dps")
    assert(not Module.IsOn(), "/whc dps did not turn it off")
    Module.AddTooltip(GameTooltip, { id = 133, dataInstanceID = 911 })
    assert(#GameTooltip.doubleLines == 12, "turned-off spell efficiency still adds lines")
    SlashCmdList.WOWHANDBOOKCOLLECTOR("hps")
    assert(Module.IsOn(), "/whc hps did not turn it back on")
    C_Spell, GetSpellPowerCost = savedSpell, savedGlobal
    GameTooltip.AddDoubleLine, GameTooltip.AddLine = nil, savedAddLine
end)

-- 物理技能：按当前武器、攻速与攻击强度换算，每点怒气 / 能量伤害，战斗中用战斗外的读数
collectorCheck("spell efficiency (collector): converts weapon, attack power and combo point abilities", function()
    local Module, Physical = collector.SpellEfficiency, collector.PhysicalDamage
    local names = { "C_Spell", "UnitDamage", "UnitAttackSpeed", "UnitRangedDamage", "UnitAttackPower", "UnitRangedAttackPower",
        "GetInventoryItemID", "GetShapeshiftForm", "GetSpellBaseCooldown", "issecretvalue" }
    local saved, savedInstant, savedAddLine = {}, C_Item.GetItemInfoInstant, GameTooltip.AddLine
    for _, name in ipairs(names) do saved[name] = _G[name] end
    local text, castTime, costs, gcd = "", 0, {}, 1500
    local mainID, subclass, damage, secret = 1001, 7, { 150, 250, 60, 100 }, false
    C_Spell = { GetSpellInfo = function() return { castTime = castTime } end,
        GetSpellDescription = function() return text end, GetSpellPowerCost = function() return costs end }
    UnitDamage = function() return damage[1], damage[2], damage[3], damage[4], 0, 0, 1 end
    UnitAttackSpeed = function() return 2.5, 1.8 end
    UnitRangedDamage = function() return 3, 250, 350, 0, 0, 1 end
    UnitAttackPower = function() return 900, 150, -50 end
    UnitRangedAttackPower = function() return 1200, 0, 0 end
    GetInventoryItemID = function(_, slot) return slot == 16 and mainID or nil end
    GetShapeshiftForm = function() return 0 end
    GetSpellBaseCooldown = function() return 0, gcd end
    C_Item.GetItemInfoInstant = function() return nil, nil, nil, nil, nil, 2, subclass end
    issecretvalue = function(value) return secret and (value == damage[1] or value == damage[2]) end
    local function Use(description, powerType, amount)
        text, costs = description, powerType and { { type = powerType, cost = amount } } or {}
        return (Module.Evaluate(1, false))
    end

    local r = Use("一次邪恶的攻击，对目标造成150%的武器伤害外加85点伤害，并使任何形式的治疗对其产生的效果降低50%，持续10秒。", 1, 30)
    assert(r.total == 385 and r.seconds == 1.5 and r.dpm == 385 / 30, "mortal strike")
    damage[1], damage[2] = 250, 350
    r = Use("一次邪恶的攻击，对目标造成150%的武器伤害外加85点伤害。", 1, 30)
    assert(r.total == 535, "a stronger weapon should raise the damage")
    damage[1], damage[2] = 150, 250
    -- 下次挥击：客户端给的公共冷却为 0 时按武器速度，否则按公共冷却
    gcd = 0
    local heroic = "强力的攻击，使近战攻击所造成的伤害提高157点，并造成大量的威胁。"
    r = Use(heroic, 1, 15)
    assert(r.total == 357 and r.swing and r.seconds == 2.5, "heroic strike uses the weapon speed")
    gcd = 1500
    r = Use(heroic, 1, 15)
    assert(not r.swing and r.seconds == 1.5, "a global cooldown means it is not a next-swing attack")
    -- 能量技能公共冷却 1 秒；按武器类型取匕首的百分比；副手与双持
    gcd = 1000
    local hemo = "发动瞬发打击，造成145%武器伤害（装备匕首时为210%），并使目标受到来自潜行者的割裂和绞喉伤害提高40%，持续15秒。"
    r = Use(hemo, 3, 35)
    assert(r.total == 290 and r.seconds == 1, "hemorrhage without a dagger")
    mainID, subclass = 1002, 15
    assert(Use(hemo, 3, 35).total == 420, "hemorrhage with a dagger")
    mainID, subclass = 1001, 7
    r = Use("立即用两把武器攻击，每把武器造成100%武器伤害，外加44点伤害。对中毒目标造成的伤害提高50%。", 3, 60)
    assert(r.total == 368, "mutilate uses both hands")
    r = Use("立即用副手武器攻击，造成50%武器伤害，并产生25点能量。", 3, 5)
    assert(r.total == 40, "shank uses the off hand")
    r = Use("终结技，造成持续伤害。1点：186点伤害，持续8秒 5点：551点伤害，持续16秒", 3, 25)
    assert(r.dps == 551 / 16 and r.total == 551, "rupture at five points")
    r = Use("终结技：1点：249-369点伤害 5点：1005-1125点伤害", 3, 35)
    assert(r.dps == 1065, "eviscerate at five points")
    r = Use("割伤敌方目标并使其流血，在15秒内受到20点伤害，目标身上的每层割伤额外附加20%的武器伤害。", 1, 15)
    assert(r.total == 20 and r.lasting == 15, "lacerate counts the bleed only")
    -- 攻击强度；没有消耗的只给每秒伤害；斩杀只算基础伤害
    gcd = 1500
    r = Use("立即攻击目标，造成相当于攻击强度45%外加30点的伤害，并使移动速度提高10%，持续10秒。", 1, 30)
    assert(r.total == 480, "bloodthirst")
    r = Use("立即攻击目标，造成（1 + 攻击强度的15%）点伤害，并为你恢复最大生命值的10%。")
    assert(r.total == 151 and r.dpm == nil, "victory rush has no cost")
    r = Use("对其造成600点基础伤害，并将每一个额外的怒气点数转化为15点额外伤害。", 1, 15)
    assert(r.total == 600, "execute base damage")
    -- 猎人：耗法力的武器技能，远程武器
    castTime = 2000
    r = Use("瞄准射击，使远程伤害提高350点。瞄准射击与多重射击共享冷却时间。", 0, 310)
    assert(r.total == 650 and r.dps == 325 and r.dpm == 650 / 310, "aimed shot")
    castTime = 0
    assert(Use("战士发出怒吼，使近战攻击强度提高139点，持续3分钟。", 1, 10) == nil, "battle shout has no damage")
    assert(Use("对其造成100到120点火焰伤害。") == nil, "free non-physical spells stay out")

    -- 战斗中读不到数值：同一把武器用战斗外的读数，换成没读过的武器就不显示
    secret = true
    local slam = "猛击敌人，对其造成武器伤害再加上87点伤害。"
    assert(Use(slam, 1, 15).total == 287, "combat falls back to the last reading")
    mainID = 1003
    assert(Use(slam, 1, 15) == nil, "unknown weapon in combat should show nothing")
    mainID, secret = 1001, false

    GameTooltip.doubleLines, GameTooltip.lines = {}, {}
    GameTooltip.AddDoubleLine = function(self, left, right) tinsert(self.doubleLines, { left, right }) end
    GameTooltip.AddLine = function(self, line) tinsert(self.lines, line) end
    text, costs = slam, {}
    Module.AddTooltip(GameTooltip, { id = 11605, dataInstanceID = 950, lines = {
        { leftText = "猛击" }, { leftText = "15点怒气", rightText = "近战范围" }, { leftText = "瞬发" }, { leftText = slam } } })
    assert(#GameTooltip.doubleLines == 2 and GameTooltip.doubleLines[1][2] == "191"
        and GameTooltip.doubleLines[2][1] == "每点怒气伤害" and GameTooltip.doubleLines[2][2] == "19.1", "rage tooltip lines")
    assert(GameTooltip.lines[#GameTooltip.lines] == "按当前武器：主手 200 × 100% + 87", GameTooltip.lines[#GameTooltip.lines])
    assert(GameTooltip.lines[#GameTooltip.lines - 1]:find("怒气 15", 1, true), "rage summary line")

    for _, name in ipairs(names) do _G[name] = saved[name] end
    C_Item.GetItemInfoInstant = savedInstant
    GameTooltip.AddDoubleLine, GameTooltip.AddLine = nil, savedAddLine
end)

check("enchant all: native button and count on the crafting page, one enchant per click, confirms replacing", function()
    local Module = main.modules.Enchanting
    local savedTradeSkill, savedReplace = C_TradeSkillUI, C_Item.ReplaceEnchant
    local casts, craftable = {}, 3
    C_TradeSkillUI = {
        CraftEnchant = function(recipeID, count, _, location) tinsert(casts, { recipeID, count, location }) end,
        GetCraftableCount = function() return craftable end,
        GetRemainingRecasts = function() return 0 end,
    }
    local replaced = 0
    C_Item.ReplaceEnchant = function() replaced = replaced + 1 end
    ProfessionsFrame = CreateFrame("Frame", "ProfessionsFrame", UIParent)
    local page = CreateFrame("Frame", nil, ProfessionsFrame)
    ProfessionsFrame.CraftingPage = page
    page.CreateAllButton = CreateFrame("Button", nil, page)
    page.CreateAllButton:Hide() -- 附魔到装备时暴雪不显示全部制造
    function page:ValidateControls() end
    local form = CreateFrame("Frame", nil, page)
    page.SchematicForm = form
    local target = { GetItemLocation = function() return "chest" end }
    local transaction = { GetEnchantAllocation = function() return target end, GetCraftingReagentInfos = function() return {} end }
    function form:Init(recipeInfo) self.recipeInfo = recipeInfo end
    function form:GetRecipeInfo() return self.recipeInfo end
    function form:GetTransaction() return transaction end
    form.recipeInfo = { recipeID = 7857, learned = true, isEnchantingRecipe = true }
    main:DisableModule(Module)
    main:EnableModule(Module)
    local button, count
    for _, child in ipairs(page.children) do
        if child.template == "SharedButtonSmallTemplate" then button = child end
        if child.template == "NumericInputSpinnerTemplate" then count = child end
    end
    assert(button and count, "enchant all controls missing")
    -- 数量框的暴雪方法（NumericInputSpinnerMixin）
    function count:SetMinMaxValues(_, max) self.max = max end
    function count:SetValue(value) self.value = value end
    function count:GetValue() return rawget(self, "value") or 0 end
    page:ValidateControls()
    assert(button.shown and count.shown and count.value == 3, "enchant all not shown with the craftable count")

    -- 每点一下附魔一次（每次只交给客户端 1 次），插件不自己接着发
    count:SetValue(2)
    button:Click()
    assert(#casts == 1 and casts[1][2] == 1 and casts[1][3] == "chest", "first cast wrong")
    button:Click() -- 施法中多点的不算
    assert(#casts == 1, "cast again while casting")
    form:Init(form.recipeInfo) -- 暴雪附魔后刷新同一配方，不应停
    assert(Module.IsRunning() == 2, "same-recipe refresh stopped the run")
    fireAll("REPLACE_ENCHANT", "old", "new")
    assert(replaced == 1, "replace enchant not confirmed")
    fireAll("UNIT_SPELLCAST_SUCCEEDED", "player", "cast-1", 7857)
    runTimers(1)
    assert(#casts == 1 and Module.IsRunning() == 1, "addon cast on its own after a success")
    -- 打断不结束：接着点还能附魔
    button:Click()
    fireAll("UNIT_SPELLCAST_INTERRUPTED", "player", "cast-2", 7857)
    assert(Module.IsRunning() == 1, "interrupt ended the run")
    button.scripts.OnMouseWheel(button, -1) -- 滚轮也附魔一次
    assert(#casts == 3, "mouse wheel did not cast")
    fireAll("UNIT_SPELLCAST_SUCCEEDED", "player", "cast-3", 7857)
    assert(not Module.IsRunning(), "did not finish after the last enchant")
    -- 右键停止
    count:SetValue(3)
    button:Click()
    fireAll("UNIT_SPELLCAST_SUCCEEDED", "player", "cast-4", 7857)
    button.scripts.OnClick(button, "RightButton")
    assert(not Module.IsRunning(), "right-click did not stop")

    -- 关掉自动确认：不点“是”
    main.db.modules.Enchanting.autoReplace = false
    fireAll("REPLACE_ENCHANT", "old", "new")
    assert(replaced == 1, "confirmed with the option off")
    main.db.modules.Enchanting.autoReplace = true

    -- 非附魔配方、暴雪自己显示全部制造时隐藏
    form:Init({ recipeID = 2329, learned = true })
    page:ValidateControls()
    assert(not button.shown, "shown for a non-enchant recipe")
    form:Init({ recipeID = 7857, learned = true, isEnchantingRecipe = true })
    page.CreateAllButton:Show()
    page:ValidateControls()
    assert(not button.shown, "shown next to Blizzard's own Create All")
    fireAll("REPLACE_ENCHANT", "old", "new")
    assert(replaced == 2, "replace not confirmed for an enchant recipe")

    main:DisableModule(Module)
    assert(not button.shown, "controls shown after disabling")
    main:EnableModule(Module)
    C_TradeSkillUI, C_Item.ReplaceEnchant = savedTradeSkill, savedReplace
end)

check("secrets helper: window follows quests, items and manual steps", function()
    local M, L = main.modules.Secrets, main.L
    local settings = main.db.modules.Secrets
    assert(settings.shown == false, "secrets window should be off by default")
    assert(not WowHandbookSecretsFrame, "secrets window created while off")
    local counts, equipped = {}, {}
    local savedCount, savedEquipped = C_Item.GetItemCount, C_Item.IsEquippedItem
    C_Item.GetItemCount = function(id) return counts[id] or 0 end
    C_Item.IsEquippedItem = function(id) return equipped[id] == true end
    local messages = {}
    local savedChat = DEFAULT_CHAT_FRAME.AddMessage
    DEFAULT_CHAT_FRAME.AddMessage = function(_, text) tinsert(messages, text) end

    SlashCmdList.WOWHANDBOOK("secrets")
    local f = WowHandbookSecretsFrame
    assert(f and f.shown and settings.shown, "/wh secrets did not open the window")
    M.SelectChain("sleepingBag")
    -- 部落：第一步在贫瘠之地接，提示与两处地点
    assert(f.focusTitle:GetText() == L["...and that note you found"], "first step title: " .. tostring(f.focusTitle:GetText()))
    assert(f.hint:GetText() == L["Click the Burned-Out Remains at the burned tower south of Camp Taurajo, the Barrens."],
        "horde start hint missing")
    assert(f.spotButtons[1].shown and f.spotButtons[2].shown, "spots not listed")
    f.spotButtons[1].scripts.OnClick(f.spotButtons[1])
    assert(waypoint and waypoint.map == 1436, "spot click did not set a waypoint")
    assert(f.progressText:GetText() == L["%d of %d steps"]:format(0, 6), "progress: " .. tostring(f.progressText:GetText()))

    -- 接到任务：进行中提示与目标进度
    activeQuests[79007] = true
    questObjectives[79007] = { { text = "Remains found: 1/2", finished = false } }
    fireAll("QUEST_LOG_UPDATE")
    runTimers(1)
    assert(f.hint:GetText() == L["Fly to Westfall and click the second Burned-Out Remains at Alexston Farm."], "active hint missing")
    assert(f.objectives.shown and f.objectives:GetText():find("1/2", 1, true), "objectives not shown")

    -- 交了任务：进度推进、聊天提示下一步
    activeQuests[79007], completedQuests[79007] = nil, true
    fireAll("QUEST_TURNED_IN", 79007)
    runTimers(1)
    assert(f.focusTitle:GetText() == L["Stepping Stones"], "did not move on to the next step")
    assert(f.progressText:GetText() == L["%d of %d steps"]:format(1, 6), "progress did not advance")
    local announced = false
    for _, text in ipairs(messages) do
        if text:find(L["Stepping Stones"], 1, true) then announced = true end
    end
    assert(announced, "no chat message about the next step")

    -- 黎明唤醒者：戒指在包里没戴提示戴上；戴上后完成，同阶段的火炬是下一步
    f.chain.onChange("dawnWaker")
    counts[264908] = 1
    fireAll("BAG_UPDATE_DELAYED")
    runTimers(1)
    local result = M.Evaluate(main.SecretChains[2])
    assert(result.byID.ring.done and result.next.torch, "ring not detected or torch not next")
    assert(not result.next.hilt, "hilt should wait for the parallel stage")
    -- 点一行看那一步：戒指没戴的提醒
    local ringRow
    for _, row in ipairs(f.listRows) do
        if row.shown and rawget(row, "row") and row.row.step.id == "ring" then ringRow = row end
    end
    ringRow.scripts.OnClick(ringRow, "LeftButton")
    assert(f.hint:GetText() == L["Equip the ring and keep it on: the hidden spirit, vault and switches only show while you wear it."],
        "unequipped ring hint missing")
    assert(f.back.shown, "no way back to the next step")
    f.back.scripts.OnClick(f.back)

    -- 火炬拿到、剑柄在包里：下一步是手动的“换回剑”，缺剑柄会标红
    counts[280612] = 1
    fireAll("BAG_UPDATE_DELAYED")
    runTimers(1)
    assert(f.focusTitle:GetText() == L["Reveal the Ancient Hilt"], "hilt should be next: " .. tostring(f.focusTitle:GetText()))
    counts[272313] = 1
    fireAll("BAG_UPDATE_DELAYED")
    runTimers(1)
    assert(f.focusTitle:GetText() == L["Claim Eluvi'ana"] and f.manual.shown, "manual step has no done button")
    -- 剑柄合成用掉了：手动勾上“换回剑”后剑柄步骤也算完成
    counts[272313] = nil
    f.manual.scripts.OnClick(f.manual)
    result = M.Evaluate(main.SecretChains[2])
    assert(result.byID.blade.done and result.byID.hilt.done, "after-implication failed")
    -- 部落只列部落的地点
    assert(f.focusTitle:GetText() == L["Get the Befouled Water Globe"], "globe should be next")
    for _, button in ipairs(f.spotButtons) do
        if button.shown then assert(button.spot[5] ~= "A", "alliance spot shown to horde") end
    end
    -- 右键列表里的手动步骤：弹出菜单，选“标记为未完成”取消勾选
    for _, row in ipairs(f.listRows) do
        if row.shown and rawget(row, "row") and row.row.step.id == "blade" then row.scripts.OnClick(row, "RightButton") end
    end
    assert(M.Evaluate(main.SecretChains[2]).byID.blade.done, "right-click alone must not change the step")
    contextClick(L["Mark as not done"])
    assert(not M.Evaluate(main.SecretChains[2]).byID.blade.done, "menu did not unmark the step")

    -- 复制攻略链接
    local savedCopy, copied = main.Links.ShowCopyDialog, nil
    main.Links.ShowCopyDialog = function(_, url) copied = url end
    f.link.scripts.OnClick(f.link)
    main.Links.ShowCopyDialog = savedCopy
    assert(copied == "https://wowhandbook.com/zh/news/dawn-waker-secret/", "walkthrough link: " .. tostring(copied))

    -- 收起只留下一步；关闭记入设置、取消事件
    f.collapse.scripts.OnClick(f.collapse)
    assert(not f.listScroll.shown and not f.link.shown, "collapsed window still shows the list")
    f.collapse.scripts.OnClick(f.collapse)
    f.close.scripts.OnClick(f.close)
    assert(not f.shown and settings.shown == false, "close did not hide the window")
    counts[16408] = 1
    fireAll("BAG_UPDATE_DELAYED")
    runTimers(1)
    SlashCmdList.WOWHANDBOOK("secrets")
    assert(f.shown and M.Evaluate(main.SecretChains[2]).byID.globe.done, "reopened window is stale")
    SlashCmdList.WOWHANDBOOK("secrets")
    assert(not f.shown, "/wh secrets did not hide the window")

    C_Item.GetItemCount, C_Item.IsEquippedItem = savedCount, savedEquipped
    DEFAULT_CHAT_FRAME.AddMessage = savedChat
    completedQuests[79007] = nil
end)

check("secrets helper: epic quest lines follow quests, parallel stages and merged steps", function()
    local M, L = main.modules.Secrets, main.L
    local byID = {}
    for _, chain in ipairs(main.SecretChains) do byID[chain.id] = chain end
    -- 五条史诗线：奥妮克希亚、爱与家庭、达隆郡、林克；联盟线不在部落角色里
    for _, id in ipairs({ "onyxia", "inDreams", "darrowshire", "linken" }) do
        assert(byID[id] and byID[id].site and L[byID[id].title] ~= nil, "epic chain missing: " .. id)
    end
    assert(not byID.diplomat, "the Alliance-only chain must not show for a Horde character")
    for _, id in ipairs({ "princess", "skull", "bloodmaster" }) do
        assert(byID[id] and byID[id].site and L[byID[id].title] ~= nil, "epic chain missing: " .. id)
    end
    for _, id in ipairs({ "dartol", "stalvan", "morladim", "sven", "embalmer" }) do
        assert(not byID[id], "Alliance-only chain shown to a Horde character: " .. id)
    end
    assert(byID.princess.steps[1].quest == 3906, "Horde princess line should start with Disharmony of Flame")
    -- 每一步都有任务 ID，阶段都存在，after 只指向本链的步骤
    for _, chain in pairs(byID) do
        local ids, groups = {}, {}
        for _, group in ipairs(chain.groups) do groups[group.id] = true end
        for _, step in ipairs(chain.steps) do ids[step.id] = true end
        for _, step in ipairs(chain.steps) do
            assert(groups[step.group], chain.id .. ": unknown stage " .. step.group)
            for _, target in ipairs(step.after or {}) do
                assert(ids[target], chain.id .. ": after points nowhere: " .. target)
            end
        end
    end
    local savedCompleted, savedActive = completedQuests, activeQuests
    local horde = byID.onyxia
    completedQuests, activeQuests = {}, {}
    local result = M.Evaluate(horde)
    assert(result.done == 0 and result.next.q4903, "horde line should start with Warlord's Command")
    -- 做完后面的任务，前面的也算完成
    completedQuests = { [4974] = true }
    result = M.Evaluate(horde)
    assert(result.byID.q4903.done and result.byID.q4941.done and result.byID.q4974.done and result.next.q6566,
        "later quest did not imply the earlier ones")
    -- 四头巨龙可以按任意顺序：只做了一头，另外三头仍是下一步，之后的“飞升”还不算
    completedQuests = { [6583] = true, [6570] = true }
    result = M.Evaluate(horde)
    assert(result.byID.q6583.done and result.next.q6584 and result.next.q6585 and result.next.q6582
        and not result.next.q6601 and not result.byID.q6601.done, "parallel dragons stage wrong")
    -- 一串同名任务合成的一步：中间任务在日志里算进行中
    local darrow = byID.darrowshire
    completedQuests, activeQuests = {}, { [5142] = true }
    result = M.Evaluate(darrow)
    assert(result.byID.q5149.state == "active", "Little Pamela in the log should mark the doll step active")
    -- 可选步骤不计入进度，也不挡后面的步骤
    completedQuests = { [5149] = true, [5152] = true, [5153] = true, [5154] = true }
    activeQuests = {}
    result = M.Evaluate(darrow)
    assert(result.next.q5210 and result.next.q5241 and result.total == 11, "optional spirits step blocks or counts: " .. result.total)
    -- 全部完成
    completedQuests = { [5942] = true }
    result = M.Evaluate(darrow)
    assert(result.complete, "last quest should complete the chain")
    completedQuests, activeQuests = savedCompleted, savedActive
end)

check("secrets helper: riddle trails (Stone Key, Highway Robbery, Bloody Map) follow items and quests", function()
    local M, L = main.modules.Secrets, main.L
    local byID = {}
    for _, chain in ipairs(main.SecretChains) do byID[chain.id] = chain end
    for _, id in ipairs({ "stoneKey", "highwayRobbery", "bloodyMap" }) do
        assert(byID[id] and byID[id].site and L[byID[id].title] ~= nil, "riddle chain missing: " .. id)
    end
    local savedCount = C_Item.GetItemCount
    local savedCompleted, savedActive = completedQuests, activeQuests
    completedQuests, activeQuests = {}, {}
    -- 石刻钥匙在包里：书页、碎片都算完成，两条待解线索同时是下一步
    C_Item.GetItemCount = function(itemID) return itemID == 281358 and 1 or 0 end
    local result = M.Evaluate(byID.stoneKey)
    assert(result.byID.page.done and result.byID.fragment.done and result.byID.key.done
        and result.next.blasted and result.next.stash and result.total == 5, "stone key progress wrong")
    C_Item.GetItemCount = savedCount
    -- 交了最后一环，前三环都算完成
    completedQuests = { [79242] = true }
    result = M.Evaluate(byID.highwayRobbery)
    assert(result.complete and result.done == 4, "highway robbery not complete")
    completedQuests, activeQuests = {}, { [95682] = true }
    result = M.Evaluate(byID.bloodyMap)
    assert(not result.byID.maw.done and result.byID.maw.state == "active", "open the maw should be active")
    completedQuests, activeQuests = savedCompleted, savedActive
end)

check("quest rewards: chain quests have reward data and steps send quest links to chat", function()
    local M = main.modules.Secrets
    -- 补充数据：末日颅骨最后一环给末日颅骨；副本任务数据自带的奖励优先
    local rewards = main.QuestRewards(737)
    assert(rewards and rewards.items and rewards.items[1].id == 4984, "skull reward missing")
    assert(main.QuestRewards(6564) == main.Data.quests[6564].rewards, "dungeon quest rewards should win")
    local savedItem, savedOpen, savedActive, savedModified = C_Item.GetItemInfo, ChatFrame_OpenChat,
        ChatEdit_GetActiveWindow, IsModifiedClick
    local opened
    ChatFrame_OpenChat = function(text) opened = text end
    ChatEdit_GetActiveWindow = function() return nil end
    -- 物品没缓存时不把占位文字发出去，只发任务链接
    C_Item.GetItemInfo = function() return nil end
    main.InsertChat(main.QuestChatText(737))
    assert(opened and opened:find("|Hquest:737:", 1, true) and not opened:find("item", 1, true), "quest link wrong: " .. tostring(opened))
    C_Item.GetItemInfo = function(id) return "Item" .. id, ("|cff1eff00|Hitem:%d|h[Item%d]|h|r"):format(id, id) end
    main.InsertChat(main.QuestChatText(737))
    assert(opened:find("|Hitem:4984|h", 1, true), "reward link missing: " .. opened)
    assert(main.RewardSummary(rewards):find("[Item4984]", 1, true), "reward summary missing item")
    -- 解谜小窗：Shift 点击步骤行发到聊天
    IsModifiedClick = function(action) return action == "CHATLINK" end
    opened = nil
    local frame = _G.WowHandbookSecretsFrame
    local clicked = false
    for _, row in ipairs(frame and frame.listRows or {}) do
        if row.row then
            row:GetScript("OnClick")(row, "LeftButton")
            clicked = true
            break
        end
    end
    assert(not clicked or opened, "shift-click on a step should open chat")
    C_Item.GetItemInfo, ChatFrame_OpenChat, ChatEdit_GetActiveWindow, IsModifiedClick = savedItem, savedOpen,
        savedActive, savedModified
end)

check("secrets helper: Alliance characters get the Alliance attunement and the Missing Diplomat", function()
    local savedFaction = UnitFactionGroup
    UnitFactionGroup = function() return "Alliance" end
    local saved = {}
    for index, chain in ipairs(main.SecretChains) do saved[index] = chain end
    for index = #main.SecretChains, 3, -1 do main.SecretChains[index] = nil end
    local chunk = assert(loadfile("WowHandbook/Modules/EpicChains.lua"))
    chunk("WowHandbook", main)
    local byID = {}
    for _, chain in ipairs(main.SecretChains) do byID[chain.id] = chain end
    assert(byID.diplomat and byID.onyxia.steps[1].quest == 4182, "Alliance lines missing")
    assert(byID.princess.steps[1].quest == 3702 and not byID.bloodmaster, "Alliance princess line wrong")
    for _, id in ipairs({ "dartol", "stalvan", "morladim", "sven", "embalmer" }) do
        assert(byID[id], "Alliance chain missing: " .. id)
    end
    local M = main.modules.Secrets
    local savedCompleted, savedActive = completedQuests, activeQuests
    completedQuests, activeQuests = { [1264] = true }, {}
    local result = M.Evaluate(byID.diplomat)
    assert(result.byID.q1243.done and result.byID.q1250.done and result.next.q1266, "diplomat legs not implied")
    completedQuests, activeQuests = {}, { [1244] = true }
    assert(M.Evaluate(byID.diplomat).byID.q1245.state == "active", "middle quest not active")
    -- 末日颅骨按阵营取任务：联盟交铁炉堡的 735，做完即三件遗物这一步完成，前两步也算完成
    completedQuests, activeQuests = { [735] = true }, {}
    local skull = M.Evaluate(byID.skull)
    assert(skull.byID.relics.done and skull.byID.digest.done and skull.byID.q709.done and skull.next.q737, "skull legs wrong")
    completedQuests, activeQuests = { [1046] = true }, {}
    assert(M.Evaluate(byID.dartol).complete, "Raene's Cleansing not complete")
    completedQuests, activeQuests = savedCompleted, savedActive
    for index = #main.SecretChains, 1, -1 do main.SecretChains[index] = nil end
    for index, chain in ipairs(saved) do main.SecretChains[index] = chain end
    UnitFactionGroup = savedFaction
end)

check("secrets helper: main window page lists every step and shares progress with the small window", function()
    local M, L = main.modules.Secrets, main.L
    local counts = {}
    local savedCount, savedEquipped = C_Item.GetItemCount, C_Item.IsEquippedItem
    C_Item.GetItemCount = function(id) return counts[id] or 0 end
    C_Item.IsEquippedItem = function() return false end
    assert(main.MainFrame:HasTab("secrets"), "secrets tab not registered")
    main.MainFrame:Open("secrets")
    local p = M.page
    assert(p and p:IsVisible(), "secrets page not shown")
    M.SelectChain("dawnWaker")
    assert(p.title:GetText() == L["Dawn Waker"], "page title: " .. tostring(p.title:GetText()))
    local function texts()
        local all = {}
        for _, fs in ipairs(p.stack.pools.text) do
            if fs.shown then tinsert(all, fs:GetText() or "") end
        end
        return table.concat(all, "\n")
    end
    local function button(label)
        for _, b in ipairs(p.stack.pools.button) do
            if b.shown and b.label:GetText() == label then return b end
        end
    end
    -- 每一步都列出；没完成的带提示与地点
    local body = texts()
    assert(body:find(L["Get the Night Watchman's Torch"], 1, true) and body:find(L["Speak to Prince Tortheldrin"], 1, true),
        "page does not list every step")
    assert(body:find(L["Raven Hill"], 1, true), "spots missing on the page")
    assert(button(L["Map"]), "no map button for spots")
    -- 物品到手后页面跟着变（页面显示时订阅了事件）
    counts[280612] = 1
    fireAll("BAG_UPDATE_DELAYED")
    runTimers(1)
    assert(M.Evaluate(main.SecretChains[2]).byID.torch.done and not texts():find(L["Raven Hill"], 1, true),
        "page did not follow the torch")
    -- 页面上勾手动步骤，小窗看到同一份进度
    local mark = button(L["Mark as done"])
    assert(mark, "no mark-done button for manual steps")
    mark.scripts.OnClick(mark)
    local result = M.Evaluate(main.SecretChains[2])
    local marked = 0
    for _, row in ipairs(result.rows) do
        if row.step.manual and row.done then marked = marked + 1 end
    end
    assert(marked >= 1, "mark-done on the page did nothing")
    -- 打开 / 关闭小窗
    assert(p.windowButton.label:GetText() == L["Show the small window"], "window button label")
    p.windowButton.scripts.OnClick(p.windowButton)
    assert(WowHandbookSecretsFrame.shown and main.db.modules.Secrets.shown, "page did not open the small window")
    assert(p.windowButton.label:GetText() == L["Hide the small window"], "window button label after opening")
    p.windowButton.scripts.OnClick(p.windowButton)
    assert(not WowHandbookSecretsFrame.shown, "page did not hide the small window")

    -- 图书馆藏书：左侧列表多一项；已捐（任务完成）、在包里、没拿到分开列；没拿到的书带“追踪”按钮
    local data = main.Data.libraryBooks
    assert(data and #data.books == 40, "library data missing")
    local first, second = data.books[1], data.books[2]
    local savedDone = C_QuestLog.IsQuestFlaggedCompleted
    C_QuestLog.IsQuestFlaggedCompleted = function(id) return id == first.quest end
    counts[second.id] = 1
    M.SelectLibrary()
    assert(p.title:GetText() == L["Library books"], "library title: " .. tostring(p.title:GetText()))
    local library = M.EvaluateLibrary()
    assert(library.donated == 1 and library.bags == 1 and library.total == 40, "library states wrong")
    assert(library.books[1].state == "donated" and library.books[2].state == "bags", "book states wrong")
    body = texts()
    assert(body:find(L["Still to find"], 1, true) and body:find(L["In your bags"], 1, true), "library sections missing")
    assert(p.summary:GetText():find(L["%d of %d donated"]:format(1, 40), 1, true), "library summary")
    local track = button(L["Track"])
    assert(track, "no track button for book spots")
    local waypoint
    local savedSet = main.Waypoints.Set
    main.Waypoints.Set = function(_, map, x, y) waypoint = { map, x, y } return true end
    track.scripts.OnClick(track)
    assert(waypoint and waypoint[1] and waypoint[2], "track did not set a waypoint")
    main.Waypoints.Set = savedSet
    -- 选回一条链：页面换回链的步骤
    M.SelectChain("dawnWaker")
    assert(p.title:GetText() == L["Dawn Waker"], "selecting a chain did not leave the library view")
    C_QuestLog.IsQuestFlaggedCompleted = savedDone
    counts[second.id] = nil
    main.MainFrame:Hide()
    C_Item.GetItemCount, C_Item.IsEquippedItem = savedCount, savedEquipped
end)

check("quick menu: frequent options on top, the rest folded by category, one group open at a time", function()
    local module = main.modules.MinimapButton
    local L = main.L
    local function groups(entries)
        local list, open = {}, {}
        for _, entry in ipairs(entries) do
            if entry.kind == "group" then
                list[entry.text] = entry
                if entry.expanded then tinsert(open, entry.text) end
            end
        end
        return list, open
    end
    local entries = module.MenuEntries()
    local list, open = groups(entries)
    assert(list[L["Map"]] and list[L["Quests"]] and #open == 0, "categories should start folded")
    assert(#entries <= 22, ("folded menu is too long: %d rows"):format(#entries))
    for _, entry in ipairs(entries) do
        assert(not entry.indent, "grouped options listed while folded")
    end
    list[L["Map"]].onClick()
    entries = module.MenuEntries()
    list, open = groups(entries)
    local flight = false
    for _, entry in ipairs(entries) do
        flight = flight or (entry.indent and entry.text:find(L["Flight paths"], 1, true) ~= nil)
    end
    assert(#open == 1 and open[1] == L["Map"] and flight, "map group did not unfold")
    list[L["Quests"]].onClick()
    list, open = groups(module.MenuEntries())
    assert(#open == 1 and open[1] == L["Quests"], "only one group should be open")
    list[L["Quests"]].onClick()
    list, open = groups(module.MenuEntries())
    assert(#open == 0, "clicking an open group should fold it")
end)
check("context menu: shared, closes on an outside click and Esc; dropdowns close the same way", function()
    local clicked
    local entries = { { kind = "title", text = "Title" }, { kind = "action", text = "Do", onClick = function() clicked = true end } }
    local menu = main.UI:ContextMenu(entries)
    assert(menu == WowHandbookContextMenu and menu.shown, "context menu did not open")
    menu.rows[1].scripts.OnClick(menu.rows[1])
    assert(menu.shown and not clicked, "a plain title should not be clickable")
    fireAll("GLOBAL_MOUSE_DOWN", "LeftButton")
    assert(not menu.shown, "outside click did not close the context menu")
    main.UI:ContextMenu(entries)
    contextClick("Do")
    assert(clicked and not menu.shown, "action did not run or the menu stayed open")
    local escape = false
    for _, name in ipairs(UISpecialFrames) do escape = escape or name == "WowHandbookContextMenu" end
    assert(escape, "context menu does not close with Esc")
    local dropdown = main.UI:Dropdown(UIParent, { { id = 1, label = "x" } }, function() end)
    dropdown.scripts.OnClick(dropdown)
    assert(dropdown.menu.shown, "dropdown did not open")
    fireAll("GLOBAL_MOUSE_DOWN", "LeftButton")
    assert(not dropdown.menu.shown, "outside click did not close the dropdown")
end)
check("small windows: right-click menu locks the position and changes the size", function()
    local L = main.L
    for _, name in ipairs({ "InstanceTracker", "Secrets" }) do
        local module, settings = main.modules[name], main.db.modules[name]
        module.WindowMenu()
        contextClick(L["Lock position"])
        assert(settings.locked == true and WowHandbookContextMenu.shown, name .. ": lock not saved or menu closed")
        local size
        for _, row in ipairs(WowHandbookContextMenu.rows) do
            if row.shown and row.entry.kind == "choice" then size = row end
        end
        assert(size, name .. ": no size choice")
        for _, option in ipairs(size.options) do
            if option.shown and option.id == 1.15 then option.scripts.OnClick(option) end
        end
        assert(settings.scale == 1.15, name .. ": size not saved")
        for _, option in ipairs(size.options) do
            if option.shown and option.id == 1 then option.scripts.OnClick(option) end
        end
        assert(settings.scale == nil, name .. ": default size should not be stored")
        contextClick(L["Lock position"])
        assert(settings.locked == nil, name .. ": unlock not saved")
        WowHandbookContextMenu:Hide()
    end
    -- 锁定后拖不动
    local f, moved = WowHandbookInstanceFrame, false
    f.StartMoving = function() moved = true end
    main.db.modules.InstanceTracker.locked = true
    f.scripts.OnDragStart(f)
    assert(not moved, "locked window still moves")
    main.db.modules.InstanceTracker.locked = nil
    f.scripts.OnDragStart(f)
    assert(moved, "unlocked window does not move")
    f.StartMoving = nil
end)
check("main window: remembers position and size, settings pinned to the bottom, page commands", function()
    main.MainFrame:Open("home")
    local f = WowHandbookMainFrame
    local header
    for _, child in ipairs(f.children) do
        if child.scripts.OnDragStop then header = child end
    end
    f.GetPoint = function() return "TOPLEFT", UIParent, "TOPLEFT", 120, -80 end
    header.scripts.OnDragStop(header)
    local position = main.db.appearance.position
    assert(position and position[1] == "TOPLEFT" and position[3] == 120 and position[4] == -80, "position not remembered")
    f.GetPoint = nil
    SlashCmdList.WOWHANDBOOK("reset")
    assert(main.db.appearance.position == nil and f.point == "CENTER", "/wh reset did not center the window")
    -- 导航：设置固定在底部，其余自上而下并有分组线
    for _, button in ipairs(f.navButtons) do
        if button.shown then
            assert(button.point == (button.tabID == "settings" and "BOTTOMLEFT" or "TOPLEFT"), "nav anchor wrong: " .. button.tabID)
        end
    end
    assert(f.navLines[1] and f.navLines[1].shown, "no divider between nav groups")
    -- 命令直接打开页面
    main.MainFrame:Hide()
    SlashCmdList.WOWHANDBOOK("settings")
    assert(f.shown and f.pages.settings:IsVisible(), "/wh settings did not open the settings page")
    SlashCmdList.WOWHANDBOOK("dungeons")
    assert(f.pages.dungeons:IsVisible(), "/wh dungeons did not open the dungeon guide")
    -- 窗口大小
    main.MainFrame:Open("settings")
    local page
    for _, frame in ipairs(allFrames) do
        if rawget(frame, "ShowCategory") then page = frame end
    end
    page.ShowCategory("general")
    assert(main.db.appearance.scale == 100 and page.list.sizeDropdown, "window size setting missing")
    page.list.sizeDropdown.onChange(120)
    assert(main.db.appearance.scale == 120, "window size not saved")
    page.list.sizeDropdown.onChange(100)
    main.MainFrame:Hide()
end)
check("settings: feature list with a reload mark, dimmed options, grouped world map options", function()
    main.MainFrame:Open("settings")
    local page
    for _, frame in ipairs(allFrames) do
        if rawget(frame, "ShowCategory") then page = frame end
    end
    page.ShowCategory("general")
    local row, settings = page.featureRows.Vendor, main.db.modules.Vendor
    assert(row and row.check.checked and not row.pending.shown, "vendor feature row wrong")
    row.check.scripts.OnClick(row.check)
    assert(settings.enabled == false and row.pending.shown, "turning a feature off should ask for a reload")
    assert(page.blocks.Vendor.alpha == 0.45, "options of a disabled feature are not dimmed")
    row.check.scripts.OnClick(row.check)
    assert(settings.enabled == true and not row.pending.shown and page.blocks.Vendor.alpha == 1, "turning it back on")
    -- 没有选项的功能只在功能列表里
    page.ShowCategory("professions")
    assert(page.featureRows.CraftingCost and not page.blocks.CraftingCost, "option-less feature should have no block")
    -- 大地图：三个小标题，缩放用滑条
    local groups = 0
    for _, section in ipairs(main.SettingsSections) do
        if section.module == "WorldMap" then
            for _, option in ipairs(section.options) do
                if option.group then groups = groups + 1 end
            end
        end
        assert(section.note and main.L[section.note], "feature has no description: " .. section.module)
    end
    assert(groups == 3, "world map options should be in three groups")
    page.ShowCategory("map")
    local slider = page.blocks.WorldMap.mapScaleSlider
    assert(slider and slider.value == 10, "map scale slider missing")
    slider.onChange(12)
    assert(main.db.modules.WorldMap.mapScale == 1.2, "map scale not saved")
    slider.onChange(10)
    main.db.modules.WorldMap.mapScale = nil
    main.MainFrame:Hide()
end)
check("home: trainer button, map button and shortcuts to the other pages", function()
    main.MainFrame:Open("home")
    local Home, f = main.Home, WowHandbookMainFrame
    local p = Home.page
    local trainer = Home.NearestClassTrainer()
    assert(trainer and trainer.map and not trainer.kind, "no class trainer found")
    local extra = p.cards.spells.extra
    assert(extra.shown and extra.label:GetText() == main.L["Find a trainer"], "no trainer button on the training card")
    local shownOn
    local saved = main.Waypoints.ShowOnMap
    main.Waypoints.ShowOnMap = function(_, map) shownOn = map return true end
    extra.scripts.OnClick(extra)
    main.Waypoints.ShowOnMap = saved
    assert(shownOn == trainer.map, "trainer button did not mark the trainer")
    assert(p.cards.zones.open.shown, "zone card has no map button")
    local count, first = 0, nil
    for _, button in ipairs(p.shortcuts) do
        if button.shown then
            count = count + 1
            first = first or button
            assert(main.MainFrame:HasTab(button.tab), "shortcut to a missing page: " .. tostring(button.tab))
        end
    end
    assert(count >= 2, "home shortcuts missing")
    first.scripts.OnClick(first)
    assert(f.pages[first.tab] and f.pages[first.tab]:IsVisible(), "shortcut did not open its page")
    main.MainFrame:Hide()
end)
check("flight timer estimates shortest path, prefers measured times, and prompts mini-game", function()
    local ft = main.modules.FlightTimer
    assert(ft and ft.enabled, "FlightTimer module not enabled")
    main.db.flightTimes = {}
    -- 暴风城(2) -> 铁炉堡(6) 未飞过：按航段长度估时，measured 为 false
    local est, measured = ft.EstimateDuration(2, 6, "Stormwind, Elwynn", "Ironforge, Dun Morogh", 1, { [2] = true, [6] = true })
    assert(est and est > 30 and not measured, "expected estimated flight time > 30s")
    -- 写入实测耗时后，优先采用实测且 measured 为 true
    main.db.flightTimes["2|6"] = 185
    local exact, isExact = ft.EstimateDuration(2, 6, nil, nil, 1, { [2] = true, [6] = true })
    assert(exact == 185 and isExact, "expected measured flight time 185s")
    -- UTF-8 中文不能按单字节字符类截断（“行”的尾字节为 0x8C，与中文逗号尾字节相同）
    assert(ft.ShortNodeName("飞行中") == "飞行中", "ShortNodeName must not split UTF-8 characters")
    assert(ft.ShortNodeName("暴风城，艾尔文森林") == "暴风城", "ShortNodeName should split on Chinese comma")
    assert(ft.ShortNodeName("Stormwind, Elwynn") == "Stormwind", "ShortNodeName should split on ASCII comma")
    -- 预览超过 30 秒的飞行，计时条和底部小游戏轻提示都应显示
    ft.StartPreview("Ironforge", 95)
    local bar = _G.WowHandbookFlightTimerFrame
    assert(bar and bar:IsShown(), "flight timer bar did not show")
    assert(bar.promptBox and bar.promptBox:IsShown(), "mini-game prompt should show for 95s flight")
    ft.FinishFlight(false)
    assert(not bar:IsShown(), "flight timer bar did not hide on finish")
    -- 正常落地记下实测耗时；中途提前降落的不记
    local savedOnTaxi, savedGetTime = _G.UnitOnTaxi, _G.GetTime
    local onTaxi, clock = true, 1000
    _G.UnitOnTaxi = function() return onTaxi end
    _G.GetTime = function() return clock end
    local function Fly(early)
        main.db.flightTimes = {}
        onTaxi = true
        ft.OnTakeTaxi(1)
        ft.OnTick()
        clock = clock + 40
        if early then
            ft.OnEarlyLanding()
        end
        onTaxi = false
        ft.OnTick()
        return next(main.db.flightTimes)
    end
    local savedTaxiName = _G.TaxiNodeName
    _G.TaxiNodeName = function() return "Ironforge, Dun Morogh" end
    local scanType, scanNum = _G.TaxiNodeGetType, _G.NumTaxiNodes
    _G.NumTaxiNodes = function() return 2 end
    _G.TaxiNodeGetType = function(idx) return idx == 2 and "CURRENT" or "REACHABLE" end
    ft.ScanTaxiMap()
    assert(Fly(false), "completed flight should be recorded")
    assert(not Fly(true), "early landing must not be recorded as a measured time")
    _G.TaxiNodeName, _G.TaxiNodeGetType, _G.NumTaxiNodes = savedTaxiName, scanType, scanNum
    _G.UnitOnTaxi, _G.GetTime = savedOnTaxi, savedGetTime
    main.db.flightTimes = { ["2|6"] = 185 }
    -- 悬停飞行地图上的可飞达站点，应在鼠标提示末尾展示预计/实测飞行时间
    local savedType, savedName, savedNum = _G.TaxiNodeGetType, _G.TaxiNodeName, _G.NumTaxiNodes
    _G.NumTaxiNodes = function() return 2 end
    _G.TaxiNodeGetType = function(idx) return idx == 1 and "CURRENT" or "REACHABLE" end
    _G.TaxiNodeName = function(idx) return idx == 1 and "Stormwind, Elwynn" or "Ironforge, Dun Morogh" end
    ft.ScanTaxiMap()
    local addedLines = {}
    local savedAddLine = _G.GameTooltip.AddLine
    _G.GameTooltip.AddLine = function(_, text) tinsert(addedLines, text) end
    ft.OnTaxiButtonEnter({ GetID = function() return 2 end })
    _G.GameTooltip.AddLine = savedAddLine
    local expectedLine = main.L["Flight time: %s"]:format(main.L["%dm %ds"]:format(3, 5))
    assert(#addedLines == 1 and addedLines[1] == expectedLine, "taxi button hover should append flight time line")
    _G.TaxiNodeGetType, _G.TaxiNodeName, _G.NumTaxiNodes = savedType, savedName, savedNum
end)
check("azeroth connections gameplay, hints, stars, and level map", function()
    local game = main.modules.Connections
    assert(game and game.enabled, "Connections module not enabled")
    local board = main.Data.connections.chapters[1].levels[1]
    assert(board and #board.groups == 4, "connections level 1 data missing")
    local st = game.NewGameState(board)
    assert(#st.order == 16 and st.status == "playing", "new game should have 16 cards")
    -- 3 张同组 + 1 张异组 -> one-away 且扣 1 次机会
    st.selected = {
        board.groups[1].terms[1].id,
        board.groups[1].terms[2].id,
        board.groups[1].terms[3].id,
        board.groups[2].terms[1].id,
    }
    assert(game.SubmitSelection(st) == "one-away" and st.mistakes == 1, "expected one-away")
    -- 重复提交同一组不扣机会
    st.selected = {
        board.groups[1].terms[1].id,
        board.groups[1].terms[2].id,
        board.groups[1].terms[3].id,
        board.groups[2].terms[1].id,
    }
    assert(game.SubmitSelection(st) == "repeat" and st.mistakes == 1, "repeat guess should not cost a mistake")
    -- 使用提示
    assert(game.RevealHint(st) and st.hintGroup == 1, "hint should reveal first unsolved group")
    -- 依次解出 4 组 -> 通关并记录 2 星（失误 1 次且用过提示上限 2 星）
    for gIdx = 1, 4 do
        st.selected = {}
        for _, term in ipairs(board.groups[gIdx].terms) do
            tinsert(st.selected, term.id)
        end
        assert(game.SubmitSelection(st) == "correct", "group " .. gIdx .. " should solve")
    end
    assert(st.status == "won" and st.earnedStars == 2, "expected win with 2 stars")
    assert(main.db.connections.stars[board.id] == 2, "stars should be saved")
    -- 打开界面并切换选关视图
    game:Open()
    local win = _G.WowHandbookConnectionsFrame
    assert(win and win:IsShown(), "connections window did not open")
    win.modeBtn.scripts.OnClick(win.modeBtn)
    assert(win.levelsView:IsShown(), "levels view should show")
    win.modeBtn.scripts.OnClick(win.modeBtn)
    assert(win.boardView:IsShown(), "board view should show")
    game:Toggle()
    assert(not win:IsShown(), "connections window did not close on toggle")
end)
check("auction bench merchant's favor tab: crates and craftsman's writs", function()
    local Bench = main.modules.AuctionBench
    local Favor = main.AuctionFavor
    assert(Bench and Favor, "AuctionBench or AuctionFavor missing")
    local P = main.Prices
    -- 写入板条箱本体与捆绑包材料价格（248683 初级矿石箱：5 青睐，2770 铜矿石 x20 / 2771 锡矿石 x20）
    -- 以及工匠文书价格（264037 精制实心弹丸：75 声望，8069 x200）
    P.RecordAuction({ [248683] = 1000, [2770] = 50, [2771] = 80, [264037] = 5000, [8069] = 10 }, { kind = "faction" })
    local withSelf = Favor.EvaluateCrate(248683, true)
    assert(withSelf and withSelf.favor == 5, "expected Apprentice raw crate favor = 5")
    assert(withSelf.best and withSelf.best.itemID == 2770 and withSelf.fillCost == 1000, "cheapest bundle should be 2770")
    assert(withSelf.total == 2000 and withSelf.perFavor == 400, "expected total 2000, perFavor 400")
    assert(withSelf.per100Rep == 12000, "expected per100Rep 12000 (30 favor)")
    local fillOnly = Favor.EvaluateCrate(248683, false)
    assert(fillOnly.total == 1000 and fillOnly.perFavor == 200, "fill-only total should be 1000, perFavor 200")
    local writRows = Favor.BuildWritRows("264037", "175", true, "perRep", true)
    assert(#writRows == 1 and writRows[1].count == 200, "expected Crafted Solid Shot writ with count 200")
    assert(writRows[1].total == 7000 and math.abs(writRows[1].per100Rep - 7000 * 100 / 175) < 0.01, "writ cost mismatch")
    -- 打开窗口并切换到商人青睐标签页
    Bench:Toggle(true)
    Bench:SetMode("favor")
    local page = Bench.Page()
    assert(page and page:IsShown() and page.favorPane:IsShown() and not page.arbitragePane:IsShown(), "favor pane should show")
    assert(page.favorPane.list.data and #page.favorPane.list.data == 30, "expected 30 crates in list")
    -- 切到工匠文书子视图
    page.favorPane.viewSeg.buttons.writs.scripts.OnClick(page.favorPane.viewSeg.buttons.writs)
    assert(#page.favorPane.list.data == 150, "expected 150 writs in list")
    -- 切回跨行套利并关闭
    Bench:SetMode("arbitrage")
    assert(page.arbitragePane:IsShown() and not page.favorPane:IsShown(), "arbitrage pane should show")
    Bench:Toggle()
end)
check("mail helper: native dropdown, full two-part names, unlimited templates, subject-as-name, equipped items", function()
    local Mail = main.modules.Mail
    assert(Mail and Mail.enabled, "Mail module should be enabled")

    -- 模拟原生邮箱框架与收发 API
    local oldUnitName, oldUnitFullName = UnitName, UnitFullName
    local oldRealm, oldNormRealm = GetRealmName, GetNormalizedRealmName
    local oldBags, oldBagInfo = C_Container.GetContainerNumSlots, C_Container.GetContainerItemInfo
    local oldPickup, oldSplit = C_Container.PickupContainerItem, C_Container.SplitContainerItem
    local oldClearCursor = ClearCursor
    local oldInvID, oldInvLocked, oldPickupInv = GetInventoryItemID, IsInventoryItemLocked, PickupInventoryItem
    local oldIsBound, oldItemLocation = C_Item.IsBound, ItemLocation

    -- 无限版双名角色：UnitFullName("player") 返回 (名, 姓)
    UnitName = function(u) return u == "player" and "影" or nil end
    UnitFullName = function(u) return u == "player" and "影", "无双" or nil end
    GetRealmName = function() return "CN5 Realm 1 PvP" end
    GetNormalizedRealmName = function() return "CN5Realm1PvP" end

    MailFrame = CreateFrame("Frame", "MailFrame", UIParent)
    SendMailFrame = CreateFrame("Frame", "SendMailFrame", MailFrame)
    SendMailNameEditBox = CreateFrame("EditBox", "SendMailNameEditBox", SendMailFrame)
    SendMailSubjectEditBox = CreateFrame("EditBox", "SendMailSubjectEditBox", SendMailFrame)
    SendMailMoney = CreateFrame("Frame", "SendMailMoney", SendMailFrame)
    local sendMoney = 0
    MoneyInputFrame_SetCopper = function(_, c) sendMoney = c end
    MoneyInputFrame_GetCopper = function() return sendMoney end

    local attachments = {}
    local picked
    ATTACHMENTS_MAX_SEND = 12
    NUM_BAG_SLOTS = 4
    GetSendMailItem = function(i)
        local a = attachments[i]
        if a then return "Item" .. a.itemID, a.itemID, 134400, a.count, 1 end
        return nil
    end
    ClickSendMailItemButton = function(i, clearItem)
        if clearItem then
            attachments[i] = nil
        elseif picked then
            attachments[i] = { itemID = picked.itemID, count = picked.count }
            picked = nil
        end
    end
    ClearCursor = function() picked = nil end

    -- 模拟背包：2770 铜矿石两堆（5 + 20）、2771 锡矿石（10 未绑定 + 3 已绑定）
    local bags = {
        [0] = {
            { itemID = 2770, stackCount = 5, isLocked = false, isBound = false },
            { itemID = 2770, stackCount = 20, isLocked = false, isBound = false },
            { itemID = 2771, stackCount = 10, isLocked = false, isBound = false },
            { itemID = 2771, stackCount = 3, isLocked = false, isBound = true },
        },
    }
    C_Container.GetContainerNumSlots = function(b) return bags[b] and #bags[b] or 0 end
    C_Container.GetContainerItemInfo = function(b, s) return bags[b] and bags[b][s] end
    C_Container.PickupContainerItem = function(b, s)
        local info = bags[b] and bags[b][s]
        if info then
            picked = { itemID = info.itemID, count = info.stackCount }
            bags[b][s] = nil
        end
    end
    C_Container.SplitContainerItem = function(b, s, amount)
        local info = bags[b] and bags[b][s]
        if info and info.stackCount > amount then
            info.stackCount = info.stackCount - amount
            picked = { itemID = info.itemID, count = amount }
        end
    end

    -- 模拟玩家身上穿戴的装备：槽位 5 为未绑定可邮寄装备 9001，槽位 6 为已绑定装备 9002
    local equipped = { [5] = { itemID = 9001, bound = false }, [6] = { itemID = 9002, bound = true } }
    GetInventoryItemID = function(unit, slot)
        return unit == "player" and equipped[slot] and equipped[slot].itemID or nil
    end
    IsInventoryItemLocked = function() return false end
    ItemLocation = { CreateFromEquipmentSlot = function(_, slot) return { slot = slot } end }
    C_Item.IsBound = function(loc) return equipped[loc.slot] and equipped[loc.slot].bound == true end
    PickupInventoryItem = function(slot)
        local eq = equipped[slot]
        if eq then
            picked = { itemID = eq.itemID, count = 1 }
            equipped[slot] = nil
        end
    end

    -- 模拟账号已有旧版残缺单名 "影" 与同服小号 "云 无双" + 游戏好友 + 战网好友
    main.db.mailChars = {
        ["CN5Realm1PvP|H"] = {
            ["影"] = { class = "PRIEST", level = 17, lastSeen = 50 },
            ["云 无双"] = { class = "PALADIN", level = 3, lastSeen = 100 },
        },
    }
    local showedFriends = 0
    C_FriendList = {
        ShowFriends = function() showedFriends = showedFriends + 1 end,
        GetNumFriends = function() return 2 end,
        GetFriendInfoByIndex = function(i)
            if i == 1 then return { name = "仓-无双-CN5Realm1PvP", level = 45, connected = true, notes = "Herb" } end
            return { name = "冥-无双", level = 30, connected = false }
        end,
    }
    C_BattleNet = {
        GetNumFriends = function() return 1 end,
        GetFriendAccountInfo = function()
            return {
                accountName = "BNetPal",
                gameAccountInfo = {
                    isOnline = true,
                    clientProgram = "WoW",
                    characterName = "剑 无双",
                    realmName = "CN5 Realm 1 PvP",
                    factionName = "Horde",
                    characterLevel = 60,
                },
            }
        end,
    }

    -- 打开邮箱：自动记入完整双名 "影 无双" 并清理旧单名 "影"
    MailFrame:Show()
    SendMailFrame:Show()
    fireAll("MAIL_SHOW")
    assert(showedFriends >= 1, "ShowFriends should be called automatically on MAIL_SHOW")
    assert(main.db.mailChars["CN5Realm1PvP|H"]["影 无双"] ~= nil, "full two-part name should be recorded")
    assert(main.db.mailChars["CN5Realm1PvP|H"]["影"] == nil, "legacy partial single-word name should be cleaned")

    local alts, friends, bnet = Mail.CollectRecipients()
    assert(#alts == 1 and alts[1].name == "云 无双", "should list own alt with two-part name excluding self")
    assert(#friends == 2 and friends[1].name == "仓 无双" and friends[2].name == "冥 无双", "friend names should convert hyphen to space and strip realm")
    assert(#bnet == 1 and bnet[1].name == "剑 无双", "bnet friend two-part name should be preserved")

    -- 验证暴雪原生下拉按钮模板与菜单构建
    local btn = Mail.GetRecipientButton()
    assert(btn and btn:IsShown() and btn.template == "WowStyle1DropdownTemplate" and btn.generator,
        "recipient picker should use Blizzard native WowStyle1DropdownTemplate")
    local menuButtons = {}
    local fakeRoot = {
        CreateTitle = function() end,
        CreateDivider = function() end,
        CreateButton = function(_, label, onClick)
            local item = { label = label, onClick = onClick, sub = {}, SetEnabled = function() end, SetTooltip = function() end }
            item.AddInitializer = function(_, initializer) item.initializer = initializer end
            item.CreateButton = function(_, subLabel, subClick)
                local sub = { label = subLabel, onClick = subClick }
                tinsert(item.sub, sub)
                return sub
            end
            tinsert(menuButtons, item)
            return item
        end,
    }
    btn.generator(btn, fakeRoot)
    local clickedAlt, clearedRec = false, false
    for _, item in ipairs(menuButtons) do
        if item.label and item.label:find("云 无双", 1, true) then
            item.onClick()
            clickedAlt = true
            assert(#item.sub == 0 and not item.initializer, "own characters must not be removable")
        elseif item.label and item.label:find("清空收件人", 1, true) then
            clearedRec = true
        end
    end
    assert(clickedAlt and SendMailNameEditBox:GetText() == "云 无双", "clicking native dropdown alt should fill recipient")
    assert(clearedRec, "menu should include clear recipient button")
    -- 测试清空收件人
    menuButtons[#menuButtons].onClick()
    assert(SendMailNameEditBox:GetText() == "", "clear recipient should empty SendMailNameEditBox")
    -- 近期收件人：寄信成功才记；自己的角色、好友不重复；写法不同视为同一人
    local function mailTo(name, event)
        SendMail(name, "Hi", "")
        fireAll(event or "MAIL_SEND_SUCCESS")
    end
    local function recentNames()
        local names = {}
        for _, entry in ipairs((select(4, Mail.CollectRecipients()))) do tinsert(names, entry.name) end
        return table.concat(names, ",")
    end
    mailTo("风 无痕", "MAIL_FAILED")
    fireAll("MAIL_SEND_SUCCESS")
    assert(recentNames() == "", "failed mail must not be remembered")
    mailTo("风 无痕")
    mailTo("Bob  Smith")
    mailTo("风-无痕-CN5Realm1PvP")
    mailTo("bob smith")
    mailTo("云 无双")
    mailTo("影 无双")
    assert(#main.db.mailRecent["CN5Realm1PvP|H"] == 2, "own characters must not be stored as recent")
    mailTo("仓 无双")
    assert(recentNames() == "bob smith,风 无痕", "recent list wrong: " .. recentNames())
    -- 先寄过信、后来登录过的自己角色只算自己的角色
    main.db.mailChars["CN5Realm1PvP|H"]["风 无痕"] = { class = "MAGE", level = 5 }
    assert(recentNames() == "bob smith", "own character must be hidden from recent")
    main.db.mailChars["CN5Realm1PvP|H"]["风 无痕"] = nil
    -- 自己的角色同时是好友时只列一次
    main.db.mailChars["CN5Realm1PvP|H"]["冥 无双"] = { class = "MAGE", level = 30 }
    assert(#select(2, Mail.CollectRecipients()) == 1, "own character must not repeat under friends")
    main.db.mailChars["CN5Realm1PvP|H"]["冥 无双"] = nil
    -- 行尾叉号：点击移除并就地刷新菜单，再寄一次重新加入
    local crossClick
    local savedTemplates, savedVariants = MenuTemplates, MenuVariants
    MenuVariants = { CancelButtonTexture = "cross" }
    MenuTemplates = {
        AttachBasicButton = function()
            local cross = CreateFrame("Button")
            cross.AttachTexture = function(self) return self:CreateTexture() end
            return cross
        end,
        SetUtilityButtonTooltipText = function() end,
        SetUtilityButtonClickHandler = function(_, handler) crossClick = handler end,
    }
    wipe(menuButtons)
    btn.generator(btn, fakeRoot)
    local crossRows = 0
    for _, item in ipairs(menuButtons) do
        if item.initializer then
            crossRows = crossRows + 1
            if item.label == "风 无痕" then
                local rowWidth = item.initializer({ fontString = {
                    GetWidth = function() return 60 end, GetHeight = function() return 20 end } })
                assert(rowWidth > 76, "row must leave room for the cross")
            end
        end
    end
    assert(crossRows == 2 and crossClick, "only recent recipients should have a cross")
    local regenerated = 0
    local savedGenerate = btn.GenerateMenu
    btn.GenerateMenu = function() regenerated = regenerated + 1 end
    crossClick()
    btn.GenerateMenu = savedGenerate
    assert(regenerated == 1 and recentNames() == "bob smith", "cross should remove the recipient and refresh the menu")
    mailTo("风 无痕")
    assert(recentNames() == "风 无痕,bob smith", "mailing again should add the recipient back")
    for i = 1, 25 do mailTo("Pal" .. i) end
    assert(#main.db.mailRecent["CN5Realm1PvP|H"] == 20, "recent list should be capped")
    MenuTemplates, MenuVariants = savedTemplates, savedVariants
    -- 恢复测试数据供后续捕获使用
    SendMailNameEditBox:SetText("云 无双")

    -- 从当前寄信栏捕获（以邮件标题作为模板名）
    SendMailSubjectEditBox:SetText("Daily Ore")
    MoneyInputFrame_SetCopper(SendMailMoney, 12345)
    attachments[1] = { itemID = 2770, count = 12 }
    local snap = Mail.CaptureCurrentMail()
    assert(snap.recipient == "云 无双" and snap.subject == "Daily Ore" and snap.money == 12345, "capture mismatch")
    assert(#snap.items == 1 and snap.items[1].itemID == 2770 and snap.items[1].count == 12, "captured item mismatch")

    -- 模板不设上限：保存 6 个模板（3 共享 + 3 独立）全部成功
    main.db.mailTemplates = {}
    main.charDB.mailTemplates = {}
    assert(Mail.SaveTemplate({ recipient = "云 无双", subject = "OreAndGear", money = 5000,
        items = { { itemID = 2770, count = 12 }, { itemID = 2771, count = 0 }, { itemID = 9001, count = 1 }, { itemID = 9002, count = 1 } } }, true))
    assert(Mail.SaveTemplate({ subject = "NoRec", money = 0, items = {} }, true))
    assert(Mail.SaveTemplate({ subject = "T3", money = 0, items = {} }, true))
    assert(Mail.SaveTemplate({ subject = "Char1", money = 0, items = {} }, false))
    assert(Mail.SaveTemplate({ subject = "Char2", money = 0, items = {} }, false))
    assert(Mail.SaveTemplate({ subject = "Char3", money = 0, items = {} }, false), "templates should have no cap")
    assert(#Mail.ListTemplates() == 6, "should have 6 templates total")

    -- 切换作用域（把第 1 个共享模板改成仅本角色）
    local first = Mail.ListTemplates()[1]
    assert(Mail.SaveTemplate(first.data, false, first.shared, first.index))
    assert(#main.db.mailTemplates == 2 and #main.charDB.mailTemplates == 4, "scope migration failed")

    -- 一键应用模板：背包 12 个 2770（整组 5 + 拆堆 7）+ 全部 2771（10 未绑定）+ 身上未绑定装备 9001（脱下寄出）；已绑定装备 9002 跳过并报缺少
    SendMailNameEditBox:SetText("SomeoneElse")
    local applied, attachedSlots, missing = Mail.ApplyTemplate(first.data)
    assert(applied and attachedSlots == 4 and #missing == 1, "expected 4 attached slots (3 bag + 1 equipped) and 1 missing bound item")
    assert(SendMailNameEditBox:GetText() == "云 无双", "recipient should be filled")
    assert(SendMailSubjectEditBox:GetText() == "OreAndGear" and sendMoney == 5000, "subject/money should be filled")
    assert(attachments[1].itemID == 2770 and attachments[1].count == 5, "slot 1 should be 5 copper ore")
    assert(attachments[2].itemID == 2770 and attachments[2].count == 7, "slot 2 should be split 7 copper ore")
    assert(attachments[3].itemID == 2771 and attachments[3].count == 10, "slot 3 should be 10 unbound tin ore")
    assert(attachments[4].itemID == 9001 and attachments[4].count == 1 and equipped[5] == nil, "slot 4 should attach unbound equipped item 9001")
    assert(equipped[6] ~= nil, "bound equipped item 9002 must not be unequipped")

    -- 留空收件人的模板不覆盖已有收件人
    local noRec = Mail.ListTemplates()[1].data
    assert(Mail.ApplyTemplate(noRec))
    assert(SendMailNameEditBox:GetText() == "云 无双", "empty recipient should keep current recipient")
    assert(SendMailSubjectEditBox:GetText() == "NoRec" and sendMoney == 0, "subject/money should update")

    -- 战斗中拒绝应用
    inCombat = true
    assert(not Mail.ApplyTemplate(first.data), "must not apply template in combat")
    inCombat = false

    -- 删除模板
    local listBefore = Mail.ListTemplates()
    assert(Mail.DeleteTemplate(listBefore[1].shared, listBefore[1].index))
    assert(#Mail.ListTemplates() == 5, "delete should leave 5 templates")

    -- 编辑中拖入物品或物品信息到达会刷新面板：没保存的文字要留着
    SendMailFrame:Show()
    Mail.UpdateVisibility()
    Mail.BeginEdit(nil, { subject = "Old", items = { { itemID = 1, count = 1 }, { itemID = 2, count = 2 },
        { itemID = 3, count = 3 } } })
    local ed = Mail.GetPanel().editor
    ed.subjectBox:SetText("Typed")
    Mail.OnItemLoaded()
    assert(ed.subjectBox:GetText() == "Typed", "item load must not discard typed subject")
    local savedCursor = GetCursorInfo
    GetCursorInfo = function() return "item", 4 end
    ed.recipientBox:SetText("Someone")
    assert(Mail.AcceptCursorItem() and ed.recipientBox:GetText() == "Someone", "dropping an item must keep typed recipient")
    GetCursorInfo = savedCursor
    -- 删掉第一件后行会复用：填数量触发的回调不能改到别的物品
    local firstRow
    for _, row in ipairs(ed.scroll.child.children or {}) do
        if row.countBox and not firstRow then
            firstRow = row
        end
    end
    local savedSetText = frameMethods.SetText
    frameMethods.SetText = function(self, text)
        savedSetText(self, text)
        if self.scripts and self.scripts.OnTextChanged then
            self.scripts.OnTextChanged(self)
        end
    end
    assert(firstRow, "item row missing")
    firstRow.removeBtn.scripts.OnClick(firstRow.removeBtn)
    frameMethods.SetText = savedSetText
    local items = Mail.GetDraft().items
    assert(#items == 3 and items[1].count == 2 and items[2].count == 3 and items[3].count == 0, "row reuse corrupted counts")

    -- 禁用模块后隐藏按钮与面板
    main:DisableModule(Mail)
    assert(not btn:IsShown() and not Mail.GetPanel():IsShown(), "disabling Mail should hide UI")
    main:EnableModule(Mail)

    -- 还原全局桩
    UnitName, UnitFullName = oldUnitName, oldUnitFullName
    GetRealmName, GetNormalizedRealmName = oldRealm, oldNormRealm
    C_Container.GetContainerNumSlots, C_Container.GetContainerItemInfo = oldBags, oldBagInfo
    C_Container.PickupContainerItem, C_Container.SplitContainerItem = oldPickup, oldSplit
    ClearCursor = oldClearCursor
    GetInventoryItemID, IsInventoryItemLocked, PickupInventoryItem = oldInvID, oldInvLocked, oldPickupInv
    C_Item.IsBound, ItemLocation = oldIsBound, oldItemLocation
    C_FriendList, C_BattleNet = nil, nil
    MailFrame:Hide()
end)
check("loot: rolls show who rolled what and who has not rolled; loot popups", function()
    local Module = main.modules.Loot
    local View, Rolls, Feed = Module.View, Module.Rolls, Module.Feed
    local names = { "C_LootHistory", "UnitFullName", "UnitClass", "GetNumSubgroupMembers", "GetLootRollItemLink",
        "PanelTemplates_SetNumTabs", "PanelTemplates_SetTab", "ScrollUtil", "SOUNDKIT", "PlaySound", "ColorManager",
        "C_TradeSkillUI" }
    local saved = {}
    for _, name in ipairs(names) do saved[name] = _G[name] end
    -- 推进时间会带出前面测试排的专业窗口定时器，给它一个空接口
    C_TradeSkillUI = C_TradeSkillUI or { GetProfessionChildSkillLineID = function() end,
        GetChildProfessionInfo = function() end, GetBaseProfessionInfo = function() end }
    local savedCount, savedDraw = C_Item.GetItemCount, Enum.EncounterLootDropRollState
    C_Item.GetItemCount = function() return 9 end
    PanelTemplates_SetNumTabs, PanelTemplates_SetTab, PlaySound = function() end, function() end, function() end
    ScrollUtil = { InitScrollFrameWithScrollBar = function() end }
    SOUNDKIT = SOUNDKIT or {}
    ColorManager = { GetAtlasDataForLootBorderItemQuality = function(q) return q >= 2 and "border" .. q or nil end }
    Enum.EncounterLootDropRollState = { NeedMainSpec = 0, NeedOffSpec = 1, Transmog = 2, Greed = 3, NoRoll = 4, Pass = 5 }
    -- 队伍：自己、双名队友、另一人
    local party = { player = { "Me", "MAGE" }, party1 = { "影", "ROGUE", "无双" }, party2 = { "Bob", "PRIEST" } }
    UnitFullName = function(unit) return party[unit][1], party[unit][3] end
    UnitClass = function(unit) return party[unit][2], party[unit][2] end
    GetNumSubgroupMembers = function() return 2 end
    local function Link(id, name) return "|cff0070dd|Hitem:" .. id .. "::::|h[" .. name .. "]|h|r" end

    -- 一、小怪掉落：没有掷骰记录，靠聊天信息
    local barb = Link(5191, "Cruel x2 Barb")
    GetLootRollItemLink = function() return barb end
    fireAll("START_LOOT_ROLL", 7, 60000)
    local drop = Rolls.list[#Rolls.list]
    assert(drop.source == "chat" and #drop.infos == 3 and View.frame.shown, "roll did not open the window")
    assert(select(1, Rolls.Progress(drop)) == 0, "nobody rolled yet")
    fireAll("CHAT_MSG_LOOT", "影 无双 has selected Need for: " .. barb)
    fireAll("CHAT_MSG_LOOT", "Bob passed on: " .. barb)
    assert(select(1, Rolls.Progress(drop)) == 2 and #drop.infos == 3, "choices not matched to members")
    local waiting = View.NameList(drop, "waiting")
    assert(waiting:find("Me", 1, true) and not waiting:find("Bob", 1, true), "waiting list wrong: " .. waiting)
    fireAll("CHAT_MSG_LOOT", "|HlootHistory:3|h[Loot]|h: You have selected Greed for: " .. barb)
    fireAll("CHAT_MSG_LOOT", "Need Roll - 87 for " .. barb .. " by 影 无双")
    fireAll("CHAT_MSG_LOOT", "影 无双 won: " .. barb)
    assert(drop.done and drop.winner.roll == 87 and drop.infos[1] == drop.winner and drop.infos[3].state == "pass",
        "winner or order wrong")
    runTimers(0)

    -- 二、首领掉落：掷骰记录为准，替换按聊天拼的那条
    local before = #Rolls.list
    local clock = 100
    local function Roll(name, state, roll, winner)
        return { playerName = name, playerGUID = name, playerClass = "MAGE", isSelf = false, state = state,
            isWinner = winner or false, roll = roll }
    end
    local info = { lootListKey = 1, itemHyperlink = Link(100, "Blade"), playerRollState = 4, isTied = false,
        allPassed = false, startTime = 90, duration = 60, rollInfos = { Roll("A", 0, 55), Roll("B", 4) } }
    C_LootHistory = { GetLootHistoryTime = function() return clock end, GetAllEncounterInfos = function() return {} end,
        GetSortedDropsForEncounter = function() return { info } end, GetSortedInfoForDrop = function() return info end }
    GetLootRollItemLink = function() return info.itemHyperlink end
    fireAll("START_LOOT_ROLL", 8, 60000)
    assert(Rolls.list[#Rolls.list].source == "chat")
    fireAll("LOOT_HISTORY_UPDATE_DROP", 5, 1)
    drop = Rolls.list[#Rolls.list]
    assert(drop.source == "history" and #Rolls.list == before + 1, "history should replace the chat record")
    fireAll("START_LOOT_ROLL", 8, 60000) -- 切换地图后会重读进行中的掷骰
    assert(#Rolls.list == before + 1, "the same roll was added twice")
    assert(drop.infos[2].state == "waiting" and Rolls.Leader(drop).name == "A", "history states wrong")
    assert(math.abs(Rolls.TimeLeft(drop) - 5 / 6) < 0.001, "time left wrong")
    -- 秘密值名字不报错
    info.rollInfos[3] = Roll(SECRET, 4)
    fireAll("LOOT_HISTORY_UPDATE_ENCOUNTER", 5)
    runTimers(0)
    assert(View.NameList(drop, "waiting"):find("(2)", 1, true), "secret name not counted")
    -- 团队人数：没掷的并成名单
    for index = 4, 20 do info.rollInfos[index] = Roll("R" .. index, index % 2 == 0 and 4 or 5) end
    fireAll("LOOT_HISTORY_UPDATE_DROP", 5, 1)
    runTimers(0)
    info.rollInfos[1].isWinner, info.winner = true, info.rollInfos[1]
    fireAll("LOOT_HISTORY_UPDATE_DROP", 5, 1)
    runTimers(0)
    assert(drop.done and drop.winner.name == "A" and #Rolls.list == before + 1, "history winner missing")
    -- 全部有结果后窗口自动收起；玩家打开的不收
    View.Tick()
    assert(View.frame.shown, "closed too early")
    runTimers(11)
    View.Tick()
    assert(not View.frame.shown, "window did not close by itself")
    View.Toggle()
    View.Tick()
    assert(View.frame.shown, "a window the player opened must stay")

    -- 三、获得的物品：件数、合并、队友、钱
    View.HideAll()
    local cloth = Link(2589, "Linen Cloth")
    fireAll("CHAT_MSG_LOOT", "You receive loot: " .. cloth .. "x3.")
    fireAll("CHAT_MSG_LOOT", "You receive loot: " .. cloth .. ".")
    assert(#View.toasts == 1 and View.toasts[1].item.count == 4 and Feed.log[#Feed.log].count == 1, "counts not merged")
    runTimers(1)
    assert(View.toasts[1].item.total == 9, "bag total missing")
    fireAll("CHAT_MSG_LOOT", "Bob receives loot: " .. barb .. ".")
    assert(#View.toasts == 2 and View.toasts[2].item.owner == "Bob" and View.toasts[2].item.class == "PRIEST")
    fireAll("CHAT_MSG_MONEY", "You loot 2 Silver, 35 Copper")
    assert(View.toasts[3].item.money == 235, "money wrong")
    fireAll("CHAT_MSG_LOOT", SECRET)
    View.SelectTab(2)
    Module.Demo()
    runTimers(12)
    drop = Rolls.list[#Rolls.list]
    assert(drop.source == "demo" and drop.done and drop.winner.class == "WARRIOR", "demo did not finish")
    -- 预览两个标签都有地区分组，假记录不进真实记录
    local function visible(pool)
        local n = 0
        for _, widget in ipairs(pool) do if widget.shown then n = n + 1 end end
        return n
    end
    local realLog = #Feed.log
    Module.Demo()
    local rollGroups, lootGroups = Rolls.Groups(), Feed.Groups()
    assert(rollGroups[1].key == "rolls:demo:1" and rollGroups[2].key == "rolls:demo:2", "preview rolls not grouped")
    assert(#lootGroups == 3 and lootGroups[1].key == "demo:1" and lootGroups[1].count == 4, "preview loot not grouped")
    assert(#Feed.log == realLog, "preview written to the real records")
    View.SelectTab(1)
    assert(visible(View.heads) == #rollGroups and visible(View.cards) >= 1, "roll area headers missing")
    local before1 = visible(View.cards)
    View.heads[1]:Click()
    assert(visible(View.cards) == before1 - 1, "folding a roll area should hide its cards")
    View.SelectTab(2)
    assert(visible(View.heads) == 3 and visible(View.logRows) == 3, "preview loot headers missing")
    runTimers(22)
    assert(#Feed.demo == 0 and Feed.Groups()[1].key ~= "demo:1", "preview loot kept after it finished")
    -- 预览数据不留下来：真的掷骰一来、窗口一关、放完之后都清掉，也不与真获得的物品合并
    local function HasDemo()
        for _, other in ipairs(Rolls.list) do if other.source == "demo" then return true end end
        return false
    end
    GetLootRollItemLink = function() return Link(200, "Real") end
    fireAll("START_LOOT_ROLL", 9, 60000)
    assert(not HasDemo() and Rolls.list[#Rolls.list].itemID == 200, "demo mixed with a real roll")
    Module.Demo()
    View.frame:Hide()
    assert(not HasDemo(), "demo kept after closing the window")
    -- 小地图按钮右键菜单里的“战利品窗口”：勾选状态跟着窗口走，点一下打开或关闭
    local function menuEntry()
        for _, entry in ipairs(main.modules.MinimapButton.MenuEntries()) do
            if entry.kind == "check" and entry.text:find(main.L["Loot window"], 1, true) then return entry end
        end
    end
    assert(menuEntry() and not menuEntry().checked, "loot window missing from the quick menu")
    menuEntry().onClick(true)
    assert(View.frame.shown and menuEntry().checked, "quick menu did not open the loot window")
    menuEntry().onClick(false)
    assert(not View.frame.shown and not menuEntry().checked, "quick menu did not close the loot window")
    View.Toggle()
    Module.Demo()
    runTimers(22)
    assert(not HasDemo(), "demo kept after it finished")
    View.HideAll()
    Module.Demo()
    local count, logged = #View.toasts, #Feed.log
    fireAll("CHAT_MSG_LOOT", "You receive loot: " .. cloth .. ".")
    assert(#View.toasts == count + 1 and View.toasts[#View.toasts].item.count == 1 and #Feed.log == logged + 1,
        "real loot merged into the preview")
    assert(#Feed.demo == 0, "preview loot kept after real loot")
    -- 清空记录：有结果的与已获得清掉，还在掷的留着；清过的客户端记录重新读到时不再出现
    Module.ClearRecords()
    for index = #Rolls.list, 1, -1 do table.remove(Rolls.list, index) end
    local function HistoryInfo(startTime, winner)
        return { lootListKey = 77, itemHyperlink = Link(300, "Old"), startTime = startTime, duration = 60000,
            rollInfos = {}, winner = winner }
    end
    local historyInfo = HistoryInfo(1, {})
    local savedInfo = C_LootHistory.GetSortedInfoForDrop
    C_LootHistory.GetSortedInfoForDrop = function() return historyInfo end
    fireAll("LOOT_HISTORY_UPDATE_DROP", 5, 77)
    fireAll("START_LOOT_ROLL", 10, 60000)
    fireAll("CHAT_MSG_LOOT", "You receive loot: " .. cloth .. ".")
    assert(#Rolls.list == 2 and #Feed.log == 1 and Module.HasRecords(), "clear test setup")
    View.Toggle()
    View.frame.clear.scripts.OnClick(View.frame.clear)
    assert(#Feed.log == 0 and #Rolls.list == 1 and not Rolls.list[1].done, "clear should keep only ongoing rolls")
    assert(not Module.HasRecords(), "nothing left to clear")
    fireAll("LOOT_HISTORY_UPDATE_DROP", 5, 77)
    assert(#Rolls.list == 1, "a cleared roll came back from the client history")
    historyInfo = HistoryInfo(2, {})
    fireAll("LOOT_HISTORY_UPDATE_DROP", 5, 77)
    assert(#Rolls.list == 2, "a later roll with the same key was hidden")
    C_LootHistory.GetSortedInfoForDrop = savedInfo
    -- 已获得按地区分组：副本与大地图各一组，再回到同一处并进原来的组；只展开最近的一组，点标题切换
    Module.ClearRecords()
    local savedInstance, savedZone = GetInstanceInfo, GetRealZoneText
    local zone = "Durotar"
    GetRealZoneText = function() return zone end
    local function Outside() return "Kalimdor", "none", 0, "", 0, 0, false, 1 end
    GetInstanceInfo = Outside
    fireAll("CHAT_MSG_LOOT", "You receive loot: " .. cloth .. "x3.")
    GetInstanceInfo = function() return "Ragefire Chasm", "party", 1, "", 5, 0, false, 389 end
    fireAll("CHAT_MSG_LOOT", "You receive loot: " .. cloth .. "x2.")
    fireAll("CHAT_MSG_LOOT", "Bob receives loot: " .. barb .. ".")
    fireAll("CHAT_MSG_MONEY", "You loot 2 Silver, 35 Copper")
    local groups = Feed.Groups()
    assert(#groups == 2 and groups[1].name == "Ragefire Chasm" and groups[2].name == "Durotar", "areas wrong")
    assert(#groups[1].entries == 3 and groups[1].count == 2 and groups[1].money == 235, "area totals wrong")
    View.frame:Show()
    View.SelectTab(2)
    local function shown(pool)
        local n = 0
        for _, widget in ipairs(pool) do if widget.shown then n = n + 1 end end
        return n
    end
    assert(shown(View.heads) == 2 and shown(View.logRows) == 3, "only the latest area should be open")
    View.heads[2]:Click()
    assert(shown(View.logRows) == 4, "clicking a folded area should open it")
    View.heads[1]:Click()
    assert(shown(View.logRows) == 1, "clicking an open area should fold it")
    GetInstanceInfo = Outside
    fireAll("CHAT_MSG_LOOT", "You receive loot: " .. cloth .. ".")
    groups = Feed.Groups()
    assert(#groups == 2 and groups[1].name == "Durotar" and groups[1].count == 4, "revisited area not merged")
    zone = ""
    fireAll("CHAT_MSG_LOOT", "You receive loot: " .. cloth .. ".")
    assert(Feed.Groups()[1].name == main.L["Unknown zone"], "missing zone name")
    Module.ClearRecords()
    assert(next(Feed.folded) == nil, "folded areas not reset")
    GetInstanceInfo, GetRealZoneText = savedInstance, savedZone
    -- 中文带次序的格式串
    local compiled = Module.Compile("%2$s获得了%1$sx%3$d。")
    assert(("甲获得了" .. cloth .. "x5。"):match(compiled.pattern) and #compiled.kinds == 3, "ordered format")

    main:DisableModule(Module)
    assert(#View.toasts == 0 and not View.frame.shown, "disabling should clear the screen")
    main:EnableModule(Module)
    for _, name in ipairs(names) do _G[name] = saved[name] end
    C_Item.GetItemCount, Enum.EncounterLootDropRollState = savedCount, savedDraw
end)
check("loot: currency gains by area and hour; records are kept for 24 hours", function()
    local Module = main.modules.Loot
    local View, Rolls, Feed, Wallet = Module.View, Module.Rolls, Module.Feed, Module.Wallet
    local names = { "GetMoney", "C_CurrencyInfo", "PanelTemplates_SetTab", "PanelTemplates_SetNumTabs", "ScrollUtil",
        "GetInstanceInfo", "GetRealZoneText", "time", "C_LootHistory" }
    local saved = {}
    for _, name in ipairs(names) do saved[name] = _G[name] end
    PanelTemplates_SetTab, PanelTemplates_SetNumTabs = function() end, function() end
    ScrollUtil = { InitScrollFrameWithScrollBar = function() end }
    local savedCount = C_Item.GetItemCount
    C_Item.GetItemCount = function() return 1 end
    local clock = os.time({ year = 2026, month = 12, day = 29, hour = 14, min = 10 })
    time = function() return clock end
    local copper, zone = 10000, "Durotar"
    GetMoney = function() return copper end
    GetInstanceInfo = function() return "Kalimdor", "none", 0, "", 0, 0, false, 1 end
    GetRealZoneText = function() return zone end
    local infos = { [1792] = { name = "Honor", iconFileID = 0 }, [3468] = { name = "Rank", iconFileID = 5 },
        [50] = { name = "Hidden counter", iconFileID = 0 } }
    C_CurrencyInfo = { GetCurrencyInfo = function(id) return infos[id] end }
    main:DisableModule(Module)
    main:EnableModule(Module)
    Module.ClearRecords()
    local function Money(change) copper = copper + change fireAll("PLAYER_MONEY") end

    Money(300) Money(-200) Money(50) -- 只记获得
    fireAll("CURRENCY_DISPLAY_UPDATE", 1792, 160, 60)
    fireAll("CURRENCY_DISPLAY_UPDATE", 1792, 100, 60) -- 花费：数量变少，变化量的正负不论
    fireAll("CURRENCY_DISPLAY_UPDATE", 1792, 90, -10)
    fireAll("CURRENCY_DISPLAY_UPDATE", 1792, 90, 0)
    fireAll("CURRENCY_DISPLAY_UPDATE", 50, 1, 1)
    fireAll("CURRENCY_DISPLAY_UPDATE")
    clock = clock + 3600
    fireAll("CURRENCY_DISPLAY_UPDATE", 1792, 110, 20)
    zone = "Ashenvale"
    Money(1000)
    fireAll("CURRENCY_DISPLAY_UPDATE", 3468, 5, 5)
    local groups = Wallet.Groups()
    assert(#groups == 2, "expected two areas")
    local durotar = groups[1].name == "Durotar" and groups[1] or groups[2]
    assert(durotar.money == 350 and durotar.honor == 80 and #durotar.entries == 3, "area totals wrong")
    assert(durotar.entries[1].amount == 20 and durotar.entries[2].amount == 350 and durotar.entries[3].amount == 60,
        "hours should be newest first, gold before honor")
    clock = clock + 60
    Money(1)
    assert(Wallet.Groups()[1].name == "Ashenvale" and Wallet.Groups()[1].money == 1001, "latest area first")

    View.SetShown(true)
    View.SelectTab(3)
    local function shown(pool)
        local n = 0
        for _, widget in ipairs(pool) do if widget.shown then n = n + 1 end end
        return n
    end
    assert(shown(View.heads) == 2 and shown(View.logRows) == 2, "only the latest area should be open")
    assert(View.logRows[1].name.text == "+1001" and View.logRows[1].detail.text == "15:00–16:00", "gold row wrong")
    assert(View.logRows[2].name.text == "Rank +5", "currency row wrong")
    View.logRows[2].icon.scripts.OnEnter(View.logRows[2].icon)
    View.heads[2]:Click()
    assert(shown(View.logRows) == 5, "clicking an area should open it")

    -- 重载：三种记录都在，掷骰带着结果
    fireAll("CHAT_MSG_LOOT", "You receive loot: |cffffffff|Hitem:2589::::|h[Linen Cloth]|h|r.")
    Rolls.Add({ source = "history", itemID = 7, link = "x", encounterID = 1, lootListKey = 2, startTime = 3, done = true,
        infos = { { name = SECRET, state = "pass" }, { name = "Bob", state = "need", roll = 9, isWinner = true } } })
    fireAll("PLAYER_LOGOUT")
    local records = main.charDB.lootRecords
    assert(#records.log == 1 and #records.gains == 5 and #records.rolls == 1, "records not saved")
    assert(records.rolls[1].infos[1].name == "?", "secret names cannot be saved")
    Module.LoadRecords()
    assert(#Rolls.list == 1 and Rolls.list[1].winner.name == "Bob" and #Feed.log == 1 and #Wallet.log == 5,
        "records not restored")
    View.SelectTab(1)
    -- 客户端重新给出同一次掷骰时不重复
    C_LootHistory = { GetAllEncounterInfos = function() return {} end, GetLootHistoryTime = function() return 0 end,
        GetSortedInfoForDrop = function() return { lootListKey = 2, itemHyperlink = "|Hitem:7|h[x]|h", startTime = 3,
            rollInfos = {}, winner = {} } end }
    fireAll("LOOT_HISTORY_UPDATE_DROP", 1, 2)
    assert(#Rolls.list == 1, "restored roll was duplicated")

    -- 第二天：不是今天的写明昨天；满 24 小时自动清除
    clock = clock + 12 * 3600
    View.SelectTab(3)
    assert(View.logRows[1].detail.text:find(main.L["Yesterday"], 1, true), "yesterday not labelled")
    clock = clock + 11 * 3600
    Money(7)
    runTimers(61)
    View.Tick()
    assert(#Wallet.log == 4, "gains older than 24 hours should be removed, newer ones kept: " .. #Wallet.log)
    clock = clock + 2 * 3600
    runTimers(61)
    View.Tick()
    assert(#Wallet.log == 1 and #Feed.log == 0 and #Rolls.list == 0, "expired records should be removed")
    fireAll("LOOT_HISTORY_UPDATE_DROP", 1, 2)
    assert(#Rolls.list == 0, "an expired roll came back from the client history")

    -- 大量记录只画看得到的行
    for index = 1, 500 do Feed.Add({ itemID = 2589, quality = 1, count = 1, name = "n" .. index }) end
    View.SelectTab(2)
    assert(shown(View.logRows) < 40, "off-screen rows should not be created")
    -- 预览有自己的货币记录，不进真实记录
    local real = #Wallet.log
    Module.Demo()
    assert(#Wallet.Groups() == 3 and Wallet.Groups()[1].honor == 165 and #Wallet.log == real, "preview wrong")
    Rolls.ClearDemo()
    assert(#Wallet.demo == 0 and Module.HasRecords(), "preview not cleared")
    Module.ClearRecords()
    assert(not Module.HasRecords() and #main.charDB.lootRecords.gains == 0, "clearing should empty the saved records")
    runTimers(22)
    C_Item.GetItemCount = savedCount
    View.HideAll()
    for _, name in ipairs(names) do _G[name] = saved[name] end
    main:DisableModule(Module)
    main:EnableModule(Module)
end)
check("no hardcoded inline colors in pages: they come from the theme", function()
    local Theme = main.Theme
    assert(Theme.code.muted == "|cff8a8374" and Theme.code.gold == "|c" .. Theme.hex.gold, "theme color codes wrong")
    for _, file in ipairs({ "UI/Home.lua", "Modules/Dungeons.lua", "Modules/Secrets.lua", "Modules/Spellbook.lua",
        "Modules/InstanceTracker.lua", "Modules/Settings.lua", "Modules/HunterPets.lua",
        "Modules/FlightTimer.lua", "Modules/Connections.lua", "Modules/AuctionFavor.lua", "Modules/Mail.lua",
        "Modules/Loot.lua", "Modules/LootView.lua" }) do
        local text = assert(io.open("WowHandbook/" .. file)):read("a")
        assert(not text:find("|cff%x%x%x%x%x%x"), "hardcoded color in " .. file)
    end
end)

local unknown = {}
for name in pairs(unknownMethods) do tinsert(unknown, name) end
table.sort(unknown)
print("NOTE 桩未实现、按空函数处理的方法（需对照客户端 API 核对）: " .. table.concat(unknown, ", "))

if failures > 0 then
    print(failures .. " check(s) failed")
    os.exit(1)
end
print("all ui checks passed")
