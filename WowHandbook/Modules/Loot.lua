local ADDON_NAME, ns = ...
local L = ns.L

-- 战利品模块（数据部分，界面在 LootView.lua）：
--   掷骰：每件正在掷骰的物品一条记录，列出每个队员选了什么、掷了多少、谁还没掷。
--     首选客户端的掷骰记录 C_LootHistory（首领掉落，状态 NoRoll 就是还没掷）；
--     记录里没有的（小怪掉落等）从 START_LOOT_ROLL 开始，名单取当前队伍，再按聊天里的掷骰信息逐个更新。
--   获得：从拾取聊天信息认出自己与队友得到的物品、自己得到的钱。
--   货币：获得金币、荣誉与其他货币的记录，按地区与整点小时汇总。
-- 三种记录都按角色存档，保留最近 24 小时，超过的自动清除。
-- 聊天格式一律取客户端自己的格式串（LOOT_ITEM_SELF 等），不按语言写死；客户端没有的格式串跳过。
-- 不替换、不改动暴雪的需求 / 贪婪 / 放弃按钮。
local Module = ns:NewModule("Loot", {
    rollWindow = true,
    toasts = true,
    toastQuality = "all",
    groupLoot = true,
})

local MATCH_WINDOW = 15  -- 秒：同一件物品的 START_LOOT_ROLL 与掷骰记录在这么久之内出现，算同一次掷骰
local EXPIRE_GRACE = 5   -- 秒：时间到了仍没有结果，再等这么久就当作结束
local KEEP_SECONDS = 24 * 3600 -- 秒：记录保留最近 24 小时
local MAX_DROPS, MAX_LOG = 300, 3000 -- 24 小时之内的条数上限，防止存档无限增大
local LINK_RETRIES = 10  -- 物品链接还没取到时每半秒再问一次，最多问这么多次

local Rolls, Feed, Wallet = {}, {}, {}
Module.Rolls, Module.Feed, Module.Wallet = Rolls, Feed, Wallet

--------------------------------------------------------------------------------
-- 聊天格式串 → 匹配
--------------------------------------------------------------------------------

-- 把 "%s 获得了 %sx%d" 或 "%2$s ... %1$s" 这样的格式串变成匹配式；kinds 是每个捕获的种类（s / d）。
-- anchored 为 false 时可以匹配句子中间的一段（钱数）
local function Compile(format, anchored)
    if type(format) ~= "string" or format == "" then
        return nil
    end
    local kinds = {}
    local text = format:gsub("%%%d*%$?([sd])", function(kind)
        tinsert(kinds, kind)
        return kind == "d" and "\1" or "\2"
    end)
    text = text:gsub("[%^%$%(%)%%%.%[%]%*%+%-%?]", "%%%0")
    text = text:gsub("\1", "(%%d+)"):gsub("\2", "(.-)")
    return { pattern = anchored == false and text or "^" .. text .. "$", kinds = kinds }
end
Module.Compile = Compile

-- 文字里的物品：链接、物品 ID、名字
local function ParseItem(text)
    local link = text:match("(|c[^|]*|Hitem:.-|h%[.-%]|h|r)") or text:match("(|Hitem:.-|h%[.-%]|h)")
    if not link then
        return nil
    end
    return link, tonumber(link:match("item:(%d+)")), link:match("%[(.-)%]")
end
Module.ParseItem = ParseItem

-- 按格式匹配：返回 { link, itemID, name（玩家名）, number（最后一个数字） }。
-- 捕获按内容认，不按次序：带物品链接的是物品，数字是件数或点数，剩下的是玩家名。
-- 新版掷骰信息开头带记录编号（|HlootHistory:%d|h），所以数字取最后一个
local function Match(compiled, text)
    local captures = { text:match(compiled.pattern) }
    if #captures == 0 then
        return nil
    end
    local result = {}
    for index, value in ipairs(captures) do
        if compiled.kinds[index] == "d" then
            result.number = tonumber(value)
        else
            local link, itemID = ParseItem(value)
            if link then
                result.link, result.itemID = link, itemID
            elseif value ~= "" then
                result.name = value
            end
        end
    end
    return result.itemID and result or nil
end

-- { 全局格式串名, 附加信息 }；带件数的排在不带件数的前面（不带件数的格式也能匹配到带件数的句子）
local ITEM_FORMATS = {
    { "LOOT_ITEM_SELF_MULTIPLE", self = true }, { "LOOT_ITEM_SELF", self = true },
    { "LOOT_ITEM_PUSHED_SELF_MULTIPLE", self = true }, { "LOOT_ITEM_PUSHED_SELF", self = true },
    { "LOOT_ITEM_BONUS_ROLL_SELF_MULTIPLE", self = true }, { "LOOT_ITEM_BONUS_ROLL_SELF", self = true },
    { "LOOT_ITEM_MULTIPLE" }, { "LOOT_ITEM" },
    { "LOOT_ITEM_PUSHED_MULTIPLE" }, { "LOOT_ITEM_PUSHED" },
}
local ROLL_FORMATS = {
    { "LOOT_ROLL_ROLLED_NEED", state = "need", rolled = true },
    { "LOOT_ROLL_ROLLED_GREED", state = "greed", rolled = true },
    { "LOOT_ROLL_ROLLED_DE", state = "greed", rolled = true },
    { "LOOT_ROLL_NEED_SELF", state = "need", self = true }, { "LOOT_ROLL_NEED", state = "need" },
    { "LOOT_ROLL_GREED_SELF", state = "greed", self = true }, { "LOOT_ROLL_GREED", state = "greed" },
    { "LOOT_ROLL_DISENCHANT_SELF", state = "greed", self = true }, { "LOOT_ROLL_DISENCHANT", state = "greed" },
    { "LOOT_ROLL_ALL_PASSED", allPassed = true },
    { "LOOT_ROLL_PASSED_SELF_AUTO", state = "pass", self = true },
    { "LOOT_ROLL_PASSED_SELF", state = "pass", self = true },
    { "LOOT_ROLL_PASSED_AUTO", state = "pass" }, { "LOOT_ROLL_PASSED_AUTO_FEMALE", state = "pass" },
    { "LOOT_ROLL_PASSED", state = "pass" },
    { "LOOT_ROLL_YOU_WON_NO_SPAM_NEED", won = true, state = "need", rolled = true, self = true },
    { "LOOT_ROLL_YOU_WON_NO_SPAM_GREED", won = true, state = "greed", rolled = true, self = true },
    { "LOOT_ROLL_YOU_WON_NO_SPAM_DE", won = true, state = "greed", rolled = true, self = true },
    { "LOOT_ROLL_WON_NO_SPAM_NEED", won = true, state = "need", rolled = true },
    { "LOOT_ROLL_WON_NO_SPAM_GREED", won = true, state = "greed", rolled = true },
    { "LOOT_ROLL_WON_NO_SPAM_DE", won = true, state = "greed", rolled = true },
    { "LOOT_ROLL_YOU_WON", won = true, self = true }, { "LOOT_ROLL_WON", won = true },
}
local MONEY_FORMATS = { { "GOLD_AMOUNT", 10000 }, { "SILVER_AMOUNT", 100 }, { "COPPER_AMOUNT", 1 } }

local compiledFormats
local function Formats()
    if not compiledFormats then
        compiledFormats = { items = {}, rolls = {}, money = {} }
        local function Add(target, source, anchored)
            for _, entry in ipairs(source) do
                local compiled = Compile(_G[entry[1]], anchored)
                if compiled then
                    compiled.entry = entry
                    tinsert(target, compiled)
                end
            end
        end
        Add(compiledFormats.items, ITEM_FORMATS)
        Add(compiledFormats.rolls, ROLL_FORMATS)
        Add(compiledFormats.money, MONEY_FORMATS, false)
    end
    return compiledFormats
end

local function FindFormat(list, text)
    for _, compiled in ipairs(list) do
        local result = Match(compiled, text)
        if result then
            return result, compiled.entry
        end
    end
end

--------------------------------------------------------------------------------
-- 队员
--------------------------------------------------------------------------------

-- 名字比较时去掉空格与连字符：Forever 有双名角色，聊天里与单位接口的写法可能不同（“影 无双”与“影-无双”）
local function NameKey(name)
    return (name:gsub("[%s%-]", ""))
end

-- 当前队伍（含自己）：{ name, class, isSelf, keys }；名字是秘密值的跳过
local function Members()
    local members = {}
    local function Add(unit)
        local name, second = (UnitFullName or UnitName)(unit)
        if type(name) ~= "string" or ns.IsSecret(name) or name == "" then
            return
        end
        local _, class = UnitClass(unit)
        local member = { name = name, class = class, isSelf = unit == "player", keys = { [NameKey(name)] = true } }
        if type(second) == "string" and not ns.IsSecret(second) and second ~= "" then
            member.keys[NameKey(name .. second)] = true
        end
        tinsert(members, member)
    end
    if IsInRaid and IsInRaid() then
        for index = 1, GetNumGroupMembers() do
            local unit = "raid" .. index
            Add(UnitIsUnit(unit, "player") and "player" or unit)
        end
    else
        Add("player")
        for index = 1, (GetNumSubgroupMembers and GetNumSubgroupMembers() or 0) do
            Add("party" .. index)
        end
    end
    return members
end
Module.Members = Members

-- 在一组队员里按名字找；name 为 nil 时找自己
local function FindMember(list, name)
    local key = name and NameKey(name)
    for _, member in ipairs(list) do
        if (key and member.keys and member.keys[key]) or (not key and member.isSelf) then
            return member
        end
    end
end

--------------------------------------------------------------------------------
-- 地区：两个标签都按副本或大地图分组
--------------------------------------------------------------------------------

Feed.folded = {} -- 玩家点过的分组：组的 key → 是否收起；没点过的只展开最近的一组

-- 现在所在的地区：副本按副本 ID（多层的副本算一处），野外按大地图的地区名；名称都取客户端的
local function CurrentArea()
    local name, instanceType, _, _, _, _, _, instanceID = GetInstanceInfo()
    if instanceType and instanceType ~= "none" and instanceID then
        return "instance:" .. instanceID, name
    end
    local zone = GetRealZoneText()
    if not zone or zone == "" then
        return "unknown", L["Unknown zone"]
    end
    return "zone:" .. zone, zone
end

--------------------------------------------------------------------------------
-- 掷骰记录
-- drop = { source = "history" / "chat" / "demo", itemID, link, infos, seen, batch, rollID,
--          winner, allPassed, done, startTime, duration（历史时钟）或 endsAt, length（GetTime 时钟）,
--          area, areaName }
-- infos 每项 = { name, class, isSelf, state, roll, isWinner }，state：need / offspec / transmog / greed / pass / waiting
--------------------------------------------------------------------------------

local drops = {}
Rolls.list = drops
local batch = 0 -- 同一批：前一批都有结果之后再出现的物品算新的一批；界面只展开最新一批

local STATE_ORDER = { need = 1, offspec = 2, transmog = 3, greed = 4, waiting = 5, pass = 6 }
local HISTORY_STATES -- C_LootHistory 的状态编号 → 上面的状态名

local function HistoryState(value)
    if not HISTORY_STATES then
        local states = Enum.EncounterLootDropRollState
        HISTORY_STATES = {
            [states.NeedMainSpec] = "need", [states.NeedOffSpec] = "offspec", [states.Transmog] = "transmog",
            [states.Greed] = "greed", [states.NoRoll] = "waiting", [states.Pass] = "pass",
        }
    end
    return HISTORY_STATES[value] or "waiting"
end

-- 界面刷新合并到下一帧：一次掷骰会连着来好几个事件
local refreshPending = false
local function Changed(isNew)
    if isNew and Module.View then
        Module.View.OnNewRoll()
    end
    if refreshPending then
        return
    end
    refreshPending = true
    C_Timer.After(0, function()
        refreshPending = false
        if Module.enabled and Module.View then
            Module.View.Refresh()
        end
    end)
end
Module.Changed = Changed

function Rolls.AnyPending()
    for _, drop in ipairs(drops) do
        if not drop.done then
            return true
        end
    end
    return false
end

local function Finish(drop)
    if not drop.done then
        drop.done = true
        drop.finishedAt = GetTime()
    end
end

-- 预览用的假记录：真的掷骰一来、窗口一关或预览放完就清掉，不与真实记录混在一起
function Rolls.ClearDemo()
    for index = #drops, 1, -1 do
        if drops[index].source == "demo" then
            table.remove(drops, index)
        end
    end
    wipe(Feed.demo)
    wipe(Wallet.demo)
end

local function AddDrop(drop)
    if drop.source ~= "demo" then
        Rolls.ClearDemo()
    end
    if not drop.area then
        drop.area, drop.areaName = CurrentArea()
    end
    if not Rolls.AnyPending() then
        batch = batch + 1
    end
    drop.batch, drop.seen, drop.time = batch, GetTime(), time()
    tinsert(drops, drop)
    while #drops > MAX_DROPS do
        table.remove(drops, 1)
    end
    return drop
end
Rolls.Add = AddDrop

local function RemoveDrop(drop)
    for index, other in ipairs(drops) do
        if other == drop then
            table.remove(drops, index)
            return
        end
    end
end

-- 掷骰按地区归组：最新一批所在的地区在前；同一地区里新的一批在上，同一批按出现先后（掷骰过程中位置不变）。
-- 每组 { key, name, entries, count, money, pending = 还有正在掷的 }
function Rolls.Groups()
    local order = {}
    for index, drop in ipairs(drops) do
        order[index] = { drop = drop, index = index }
    end
    table.sort(order, function(a, b)
        if a.drop.batch ~= b.drop.batch then
            return a.drop.batch > b.drop.batch
        end
        return a.index < b.index
    end)
    local groups, byArea = {}, {}
    for _, item in ipairs(order) do
        local drop = item.drop
        local group = byArea[drop.area]
        if not group then
            group = { key = "rolls:" .. drop.area, name = drop.areaName, entries = {}, count = 0, money = 0 }
            byArea[drop.area] = group
            tinsert(groups, group)
        end
        tinsert(group.entries, drop)
        group.count = group.count + 1
        group.pending = group.pending or not drop.done
    end
    return groups
end

-- 已掷、总人数；没掷的名单由界面从 infos 取
function Rolls.Progress(drop)
    local answered = 0
    for _, info in ipairs(drop.infos) do
        if info.state ~= "waiting" then
            answered = answered + 1
        end
    end
    return answered, #drop.infos
end

-- 目前领先的一人；最高点数相同时第二个返回值为 true
function Rolls.Leader(drop)
    local leader, tied
    for _, info in ipairs(drop.infos) do
        if info.roll and not ns.IsSecret(info.roll) then
            local order = leader and STATE_ORDER[info.state] - STATE_ORDER[leader.state]
            if not leader or order < 0 or (order == 0 and info.roll > leader.roll) then
                leader, tied = info, false
            elseif order == 0 and info.roll == leader.roll then
                tied = true
            end
        end
    end
    return leader, tied
end

-- 剩余时间占比（0–1）；没有计时信息时返回 nil
function Rolls.TimeLeft(drop)
    if drop.done then
        return nil
    end
    local left
    if drop.source == "history" then
        if not drop.duration or drop.duration <= 0 then
            return nil
        end
        left = 1 - (C_LootHistory.GetLootHistoryTime() - drop.startTime) / drop.duration
    elseif drop.endsAt and drop.length > 0 then
        left = (drop.endsAt - GetTime()) / drop.length
    end
    return left and math.max(0, math.min(1, left))
end

-- 时间到了却一直没有结果的（客户端没发结果信息）当作结束；有变化时返回 true
function Rolls.Expire()
    local changed = false
    for _, drop in ipairs(drops) do
        if not drop.done and Rolls.TimeLeft(drop) == 0 then
            drop.expiredAt = drop.expiredAt or GetTime()
            if GetTime() - drop.expiredAt >= EXPIRE_GRACE then
                Finish(drop)
                changed = true
            end
        end
    end
    return changed
end

-- 按掷骰结果排序：需求在前、点数高的在前，没掷的在放弃的前面（掷骰记录由客户端排好，不经过这里）
local function SortInfos(infos)
    for index, info in ipairs(infos) do
        info.index = index
    end
    table.sort(infos, function(a, b)
        if a.state ~= b.state then
            return STATE_ORDER[a.state] < STATE_ORDER[b.state]
        end
        if (a.roll or 0) ~= (b.roll or 0) then
            return (a.roll or 0) > (b.roll or 0)
        end
        return a.index < b.index
    end)
end
Rolls.Sort = SortInfos

-- 同一件物品、差不多同时出现、还没配上对的另一来源的记录
local function FindCounterpart(source, itemID)
    for _, drop in ipairs(drops) do
        if drop.source == source and drop.itemID == itemID and not drop.paired
            and GetTime() - drop.seen <= MATCH_WINDOW then
            return drop
        end
    end
end

-- 玩家清空过的掷骰记录：客户端自己还留着，过图时会重新读到，按“首领、物品、开始时间”认出来跳过
-- （HistoryKey → 清掉的时间，随存档保留）
local cleared = {}
local function HistoryKey(encounterID, lootListKey, startTime)
    return ("%s:%s:%s"):format(tostring(encounterID), tostring(lootListKey), tostring(startTime))
end

-- 来源一：客户端的掷骰记录
local restoring = false -- 正在补读登录或重载之前的记录
local function UpdateFromHistory(encounterID, info)
    if not info or type(info.itemHyperlink) ~= "string" or ns.IsSecret(info.itemHyperlink)
        or cleared[HistoryKey(encounterID, info.lootListKey, info.startTime)] then
        return
    end
    local drop
    for _, other in ipairs(drops) do
        if other.source == "history" and other.encounterID == encounterID and other.lootListKey == info.lootListKey
            and (not other.done or other.startTime == info.startTime) then
            drop = other
        end
    end
    local isNew = not drop
    if isNew then
        local itemID = tonumber(info.itemHyperlink:match("item:(%d+)"))
        local chatDrop = FindCounterpart("chat", itemID)
        if chatDrop then
            RemoveDrop(chatDrop) -- 掷骰记录更完整，换掉按聊天拼的那条
        end
        local area, areaName
        if chatDrop then
            area, areaName = chatDrop.area, chatDrop.areaName
        elseif restoring and (info.winner or info.allPassed) then
            area, areaName = "unknown", L["Unknown zone"] -- 早就掷完的，不知道是在哪里掉的
        end
        drop = AddDrop({ source = "history", encounterID = encounterID, lootListKey = info.lootListKey,
            itemID = itemID, paired = chatDrop ~= nil, rollID = chatDrop and chatDrop.rollID,
            area = area, areaName = areaName })
    end
    drop.link, drop.startTime, drop.duration = info.itemHyperlink, info.startTime, info.duration
    drop.infos = {}
    for _, roll in ipairs(info.rollInfos or {}) do
        local entry = { name = roll.playerName, class = roll.playerClass, isSelf = roll.isSelf,
            state = HistoryState(roll.state), roll = roll.roll, isWinner = roll.isWinner }
        tinsert(drop.infos, entry)
        if roll.isWinner then
            drop.winner = entry
        end
    end
    drop.allPassed = info.allPassed
    if info.winner or info.allPassed then
        Finish(drop)
    end
    -- 已经有结果的（登录或重载后补读的旧记录）不弹出窗口
    Changed(isNew and not drop.done)
end

local function OnHistoryDrop(_, encounterID, lootListKey)
    UpdateFromHistory(encounterID, C_LootHistory.GetSortedInfoForDrop(encounterID, lootListKey))
end

local function OnHistoryEncounter(_, encounterID)
    for _, info in ipairs(C_LootHistory.GetSortedDropsForEncounter(encounterID) or {}) do
        UpdateFromHistory(encounterID, info)
    end
end

-- 客户端清空记录后，没结束的不会再更新，去掉；已经有结果的留着供查看
local function OnHistoryCleared()
    for index = #drops, 1, -1 do
        if drops[index].source == "history" and not drops[index].done then
            table.remove(drops, index)
        end
    end
    Changed()
end

-- 来源二：START_LOOT_ROLL 与聊天信息。rollTime 为毫秒
local function StartRoll(rollID, rollTime, attempt)
    if not Module.enabled then
        return
    end
    local link = GetLootRollItemLink(rollID)
    if type(link) ~= "string" or ns.IsSecret(link) then
        if attempt < LINK_RETRIES then
            C_Timer.After(0.5, function() StartRoll(rollID, rollTime - 500, attempt + 1) end)
        end
        return
    end
    for _, drop in ipairs(drops) do
        if drop.rollID == rollID and not drop.done then
            return
        end
    end
    local itemID = tonumber(link:match("item:(%d+)"))
    local history = FindCounterpart("history", itemID)
    if history then
        history.paired, history.rollID = true, rollID
        return
    end
    local infos = Members()
    for _, info in ipairs(infos) do
        info.state = "waiting"
    end
    local length = math.max(0, (rollTime or 0) / 1000)
    AddDrop({ source = "chat", itemID = itemID, link = link, rollID = rollID, infos = infos,
        length = length, endsAt = GetTime() + length })
    Changed(true)
end

local function OnStartRoll(_, rollID, rollTime)
    StartRoll(rollID, rollTime, 0)
end

-- 聊天信息说的是哪一条：同一件物品可能同时掉两件，取这个队员还能对得上的第一条
local function FindChatDrop(itemID, name, entry)
    local fallback
    for _, drop in ipairs(drops) do
        if drop.source == "chat" and drop.itemID == itemID and not drop.done then
            fallback = fallback or drop
            if entry.allPassed or entry.won then
                return drop
            end
            local info = FindMember(drop.infos, name)
            if info and (info.state == "waiting" or (entry.rolled and not info.roll)) then
                return drop
            end
        end
    end
    return fallback
end

local function UpdateFromChat(result, entry)
    local name = not entry.self and result.name or nil
    local drop = FindChatDrop(result.itemID, name, entry)
    if not drop then
        return
    end
    if entry.allPassed then
        for _, info in ipairs(drop.infos) do
            info.state = "pass"
        end
        drop.allPassed = true
        Finish(drop)
    elseif name or entry.self then
        local info = FindMember(drop.infos, name)
        if not info then -- 名单外的人（刚离队等）
            info = { name = name, state = "waiting", keys = { [NameKey(name or "")] = true } }
            tinsert(drop.infos, info)
        end
        info.state = entry.state or info.state
        if entry.rolled then
            info.roll = result.number
        end
        if entry.won then
            info.isWinner, drop.winner = true, info
            Finish(drop)
        end
    end
    SortInfos(drop.infos)
    Changed()
end

--------------------------------------------------------------------------------
-- 获得的物品与钱
-- entry = { itemID, link, name, quality, count, owner（nil 为自己）, class, money, time, area, areaName }
--------------------------------------------------------------------------------

local log = {} -- 最近 24 小时获得的战利品，新的在后；启用时换成存档里的表
Feed.log = log
-- 预览用的假记录：与真实记录分开存，预览时“已获得”与“货币”只列这些
Feed.demo, Wallet.demo = {}, {}
local QUALITY_LIMITS = { all = 0, uncommon = 2, rare = 3 }
local GROUP_QUALITY = 2 -- 队友获得的物品至少优秀才提示

-- 已获得按地区归组：最近有收获的地区在前，组内新的在前。
-- 每组 { key, name, entries, count = 自己获得的件数, money = 自己获得的钱 }
function Feed.Groups()
    local list = #Feed.demo > 0 and Feed.demo or log
    local groups, byArea = {}, {}
    for index = #list, 1, -1 do
        local entry = list[index]
        local group = byArea[entry.area]
        if not group then
            group = { key = entry.area, name = entry.areaName, entries = {}, count = 0, money = 0 }
            byArea[entry.area] = group
            tinsert(groups, group)
        end
        tinsert(group.entries, entry)
        if entry.money then
            group.money = group.money + entry.money
        elseif not entry.owner then
            group.count = group.count + entry.count
        end
    end
    return groups
end

local function AddEntry(entry)
    entry.time = time()
    entry.area, entry.areaName = CurrentArea()
    wipe(Feed.demo) -- 真的有收获，预览让位
    wipe(Wallet.demo)
    tinsert(log, entry)
    if #log > MAX_LOG then
        table.remove(log, 1)
    end
    if ns:GetModuleSettings(Module).toasts ~= false and Module.View then
        local limit = QUALITY_LIMITS[ns:GetModuleSettings(Module).toastQuality] or 0
        if entry.money or entry.quality >= limit then
            Module.View.Toast(entry)
        end
    end
    Changed()
end
Feed.Add = AddEntry

local function OnLootMessage(_, text)
    if type(text) ~= "string" or ns.IsSecret(text) then
        return
    end
    local formats = Formats()
    local result, entry = FindFormat(formats.rolls, text)
    if result then
        UpdateFromChat(result, entry)
        return
    end
    result, entry = FindFormat(formats.items, text)
    if not result then
        return
    end
    local quality = C_Item.GetItemQualityByID(result.link) or 1
    local class
    if not entry.self then
        if ns:GetModuleSettings(Module).groupLoot == false or quality < GROUP_QUALITY or not result.name then
            return
        end
        local member = FindMember(Members(), result.name)
        class = member and member.class
    end
    local _, _, name = ParseItem(result.link)
    AddEntry({ itemID = result.itemID, link = result.link, name = name, quality = quality,
        count = result.number or 1, owner = not entry.self and result.name or nil, class = class })
end

--------------------------------------------------------------------------------
-- 货币：获得金币、荣誉与其他货币的记录
-- entry = { currencyID（nil 为金币）, amount, hour（整点时间）, time（最近一次）, area, areaName }
-- 同一地区、同一小时、同一种货币合成一条；只记获得，不记花费
--------------------------------------------------------------------------------

local HONOR_ID = Constants and Constants.CurrencyConsts and Constants.CurrencyConsts.HONOR_CURRENCY_ID or 1792

local gains = {} -- 新的在后；启用时换成存档里的表
Wallet.log = gains
local balance    -- 上次看到的钱数（铜）
local known = {} -- 货币 ID → 上次看到的数量

local function CurrencyInfo(currencyID)
    return C_CurrencyInfo and C_CurrencyInfo.GetCurrencyInfo(currencyID)
end

-- 名称与图标在显示时向客户端取；客户端数据里荣誉没有图标，用阵营的荣誉图标
function Wallet.Describe(currencyID)
    local info = CurrencyInfo(currencyID)
    local icon = info and info.iconFileID
    if currencyID == HONOR_ID and (not icon or icon == 0) then
        icon = UnitFactionGroup("player") == "Horde" and 463451 or 463450
    end
    return info and info.name or "", icon
end

-- 对一遍现有的数量，不产生记录：没在统计的时候（登录前、模块关着）的变化不算获得
local function SyncWallet()
    balance = GetMoney()
    wipe(known)
end

-- 按本地时间取整点（有的时区与标准时间差半小时，不能直接按 3600 取整）
local function HourStart(when)
    return when - tonumber(date("%M", when)) * 60 - tonumber(date("%S", when))
end

local function AddGain(currencyID, amount)
    local now = time()
    local hour = HourStart(now)
    local area, areaName = CurrentArea()
    wipe(Feed.demo) -- 真的有收获，预览让位
    wipe(Wallet.demo)
    for index = #gains, 1, -1 do
        local entry = gains[index]
        if entry.hour ~= hour then
            break
        elseif entry.area == area and entry.currencyID == currencyID then
            entry.amount, entry.time = entry.amount + amount, now
            Changed()
            return
        end
    end
    tinsert(gains, { currencyID = currencyID, amount = amount, hour = hour, time = now, area = area, areaName = areaName })
    Changed()
end

local function OnMoneyChanged()
    local before = balance
    balance = GetMoney()
    if before and balance > before then
        AddGain(nil, balance - before)
    end
end

-- 用事件自带的变化量，不用前后数量之差：登录时数量可能还没到，差值会把原有的全算成获得。
-- 花费时变化量的正负不确定，所以数量没有增加的不记。没有名称或图标的是客户端内部计数，不记
local function OnCurrencyChanged(_, currencyID, quantity, change)
    if not currencyID or not quantity then
        return
    end
    local before = known[currencyID]
    known[currencyID] = quantity
    if not change or change <= 0 or (before and quantity <= before) then
        return
    end
    local name, icon = Wallet.Describe(currencyID)
    if name ~= "" and icon and icon ~= 0 then
        AddGain(currencyID, change)
    end
end

-- 按地区归组：最近有收获的地区在前；组内新的小时在前，同一小时金币在前。
-- 每组 { key, name, entries, count, money = 金币合计, honor = 荣誉合计 }
function Wallet.Groups()
    local list = {}
    for index, entry in ipairs(#Wallet.demo > 0 and Wallet.demo or gains) do
        list[index] = entry
    end
    table.sort(list, function(a, b)
        if a.hour ~= b.hour then
            return a.hour > b.hour
        end
        return (a.currencyID or 0) < (b.currencyID or 0)
    end)
    local groups, byArea = {}, {}
    for _, entry in ipairs(list) do
        local group = byArea[entry.area]
        if not group then
            group = { key = "wallet:" .. entry.area, name = entry.areaName, entries = {}, count = 0, money = 0,
                honor = 0, latest = 0 }
            byArea[entry.area] = group
            tinsert(groups, group)
        end
        tinsert(group.entries, entry)
        group.latest = math.max(group.latest, entry.time)
        if not entry.currencyID then
            group.money = group.money + entry.amount
        elseif entry.currencyID == HONOR_ID then
            group.honor = group.honor + entry.amount
        end
    end
    table.sort(groups, function(a, b)
        if a.latest ~= b.latest then
            return a.latest > b.latest
        end
        return a.key < b.key
    end)
    return groups
end
Wallet.HONOR_ID = HONOR_ID

--------------------------------------------------------------------------------
-- 存档：ns.charDB.lootRecords = { log, gains, rolls, cleared }
--------------------------------------------------------------------------------

-- 去掉过期的，保持次序；canRemove 返回 false 的留着
local function RemoveExpired(list, cutoff, canRemove)
    local kept, total = 0, #list
    for index = 1, total do
        local entry = list[index]
        if entry.time >= cutoff or (canRemove and not canRemove(entry)) then
            kept = kept + 1
            list[kept] = entry
        end
    end
    for index = kept + 1, total do
        list[index] = nil
    end
    return total - kept
end

-- 清除 24 小时以前的记录；清掉了东西时返回 true
function Module.Prune()
    local cutoff = time() - KEEP_SECONDS
    local removed = RemoveExpired(log, cutoff) + RemoveExpired(gains, cutoff)
        + RemoveExpired(drops, cutoff, function(drop)
            if not drop.done or drop.source == "demo" then
                return false
            end
            if drop.source == "history" then -- 客户端可能还留着，别再读回来
                cleared[HistoryKey(drop.encounterID, drop.lootListKey, drop.startTime)] = time()
            end
            return true
        end)
    for key, when in pairs(cleared) do
        if when < cutoff then
            cleared[key] = nil
        end
    end
    return removed > 0
end

-- 加密的名字与点数不能写进存档
local function Plain(value, fallback)
    if ns.IsSecret(value) then
        return fallback
    end
    return value
end

-- 已获得与货币的表就在存档里；掷骰记录带着运行时才有意义的字段，退出时把有结果的抄一份
function Module.SaveRecords()
    Module.Prune()
    local saved = {}
    for _, drop in ipairs(drops) do
        if drop.done and drop.source ~= "demo" then
            local copy = { source = drop.source, itemID = drop.itemID, link = drop.link, time = drop.time,
                batch = drop.batch, area = drop.area, areaName = drop.areaName, allPassed = drop.allPassed,
                encounterID = drop.encounterID, lootListKey = drop.lootListKey, startTime = drop.startTime, infos = {} }
            for index, info in ipairs(drop.infos) do
                copy.infos[index] = { name = Plain(info.name, "?"), class = Plain(info.class), state = info.state,
                    roll = Plain(info.roll), isSelf = Plain(info.isSelf), isWinner = Plain(info.isWinner) }
            end
            tinsert(saved, copy)
        end
    end
    ns.charDB.lootRecords.rolls = saved
end

local recordsLoaded = false
function Module.LoadRecords()
    recordsLoaded = true
    local records = ns.charDB.lootRecords or {}
    ns.charDB.lootRecords = records
    for _, key in ipairs({ "log", "gains", "rolls", "cleared" }) do
        records[key] = records[key] or {}
    end
    log, gains, cleared = records.log, records.gains, records.cleared
    Feed.log, Wallet.log = log, gains
    wipe(drops)
    for _, drop in ipairs(records.rolls) do
        drop.done, drop.paired, drop.seen = true, true, 0 -- 不再与新的掷骰配对
        for _, info in ipairs(drop.infos) do
            if info.isWinner then
                drop.winner = info
            end
        end
        batch = math.max(batch, drop.batch)
        tinsert(drops, drop)
    end
    records.rolls = {}
    Module.Prune()
end

-- 有没有可以清空的记录（还在掷的不算）
function Module.HasRecords()
    if #log > 0 or #gains > 0 then
        return true
    end
    for _, drop in ipairs(drops) do
        if drop.done then
            return true
        end
    end
    return false
end

-- 清空掷骰结果、已获得列表与货币记录；还在掷的留着，等有了结果再清
function Module.ClearRecords()
    Rolls.ClearDemo()
    for index = #drops, 1, -1 do
        local drop = drops[index]
        if drop.done then
            if drop.source == "history" then
                cleared[HistoryKey(drop.encounterID, drop.lootListKey, drop.startTime)] = time()
            end
            table.remove(drops, index)
        end
    end
    wipe(log)
    wipe(Feed.folded)
    wipe(gains)
    Changed()
end

-- 钱数：把“1 金 20 银 3 铜”里各段加起来（铜）
function Feed.ParseMoney(text)
    local total = 0
    for _, compiled in ipairs(Formats().money) do
        local amount = tonumber((text:match(compiled.pattern)))
        if amount then
            total = total + amount * compiled.entry[2]
        end
    end
    return total
end

local function OnMoneyMessage(_, text)
    if type(text) ~= "string" or ns.IsSecret(text) then
        return
    end
    local money = Feed.ParseMoney(text)
    if money > 0 then
        AddEntry({ money = money })
    end
end

--------------------------------------------------------------------------------
-- 演示：没有队伍也能看到界面的样子（/wh loot test）
--------------------------------------------------------------------------------

local DEMO_ITEMS = { 5191, 2589 } -- 残忍倒钩、亚麻布
local DEMO_ROLLS = { -- 几秒后、谁、选了什么、点数
    { 2, "ROGUE", "need", 41 }, { 4, "PRIEST", "pass" }, { 6, "WARRIOR", "need", 87 }, { 9, "MAGE", "greed", 95 },
}

-- 预览用的地区：一个副本、两张大地图，新的在前；分组的 key 与真实地区分开
local function DemoAreas()
    local dungeon = ns.Data.dungeons[1]
    return {
        { area = "demo:1", areaName = ns.Name(dungeon.name) },
        { area = "demo:2", areaName = ns.MapName(1411) },
        { area = "demo:3", areaName = ns.MapName(1412) },
    }
end

-- “已获得”的预览记录，旧的在前：第几个地区、几分钟前、内容
local DEMO_LOG = {
    { 3, 42, { itemID = 2589, quality = 1, count = 2 } }, { 3, 40, { money = 385 } },
    { 2, 25, { itemID = 2589, quality = 1, count = 4 } }, { 2, 24, { money = 612 } },
    { 1, 3, { itemID = 2589, quality = 1, count = 3 } }, { 1, 2, { money = 1234 } },
    { 1, 1, { itemID = 5191, quality = 3, count = 1 } },
}

-- “货币”的预览记录：第几个地区、几小时前、货币 ID（nil 为金币）、数量
local DEMO_GAINS = { { 3, 2, nil, 385 }, { 2, 1, nil, 612 }, { 1, 1, HONOR_ID, 45 }, { 1, 0, nil, 1234 }, { 1, 0, HONOR_ID, 120 } }

function Module.Demo()
    Rolls.ClearDemo()
    for key in pairs(Feed.folded) do
        if key:find("demo:", 1, true) then
            Feed.folded[key] = nil
        end
    end
    local areas = DemoAreas()
    for _, sample in ipairs(DEMO_LOG) do
        local entry = { demo = true, time = time() - sample[2] * 60,
            area = areas[sample[1]].area, areaName = areas[sample[1]].areaName }
        for key, value in pairs(sample[3]) do
            entry[key] = value
        end
        tinsert(Feed.demo, entry)
    end
    for _, sample in ipairs(DEMO_GAINS) do
        local when = time() - sample[2] * 3600
        tinsert(Wallet.demo, { time = when, hour = HourStart(when), currencyID = sample[3], amount = sample[4],
            area = areas[sample[1]].area, areaName = areas[sample[1]].areaName })
    end
    for _, itemID in ipairs(DEMO_ITEMS) do
        ns.RequestItem(itemID)
    end
    local infos = {}
    for _, class in ipairs({ "WARRIOR", "PRIEST", "ROGUE", "MAGE" }) do
        tinsert(infos, { name = LOCALIZED_CLASS_NAMES_MALE and LOCALIZED_CLASS_NAMES_MALE[class] or class,
            class = class, state = "waiting" })
    end
    -- 先放一件在另一个地区掷完的，再放正在掷的，两组都看得到
    local winner = { name = infos[4].name, class = "MAGE", state = "greed", roll = 64, isWinner = true }
    Finish(AddDrop({ source = "demo", itemID = DEMO_ITEMS[2], winner = winner,
        infos = { winner, { name = infos[2].name, class = "PRIEST", state = "pass" } },
        area = areas[2].area, areaName = areas[2].areaName }))
    local drop = AddDrop({ source = "demo", itemID = DEMO_ITEMS[1], infos = infos, length = 20,
        endsAt = GetTime() + 20, area = areas[1].area, areaName = areas[1].areaName })
    Module.View.OnNewRoll(true)
    Changed()
    for _, step in ipairs(DEMO_ROLLS) do
        C_Timer.After(step[1], function()
            for _, info in ipairs(infos) do
                if info.class == step[2] then
                    info.state, info.roll = step[3], step[4]
                end
            end
            SortInfos(infos)
            Changed()
        end)
    end
    C_Timer.After(11, function()
        infos[1].isWinner, drop.winner = true, infos[1]
        Finish(drop)
        Changed()
    end)
    C_Timer.After(21, function() -- 窗口是玩家自己打开的不会自动收起，这里也清掉
        for _, other in ipairs(drops) do
            if other == drop then -- 又开始了新的预览时，不清新的
                Rolls.ClearDemo()
                break
            end
        end
        Changed()
    end)
    -- 演示的物品不写进真实记录，也不与真获得的合并计数
    Module.View.Toast({ demo = true, itemID = DEMO_ITEMS[2], quality = 1, count = 3 })
    Module.View.Toast({ demo = true, itemID = DEMO_ITEMS[1], quality = 3, count = 1, owner = infos[1].name,
        class = "WARRIOR" })
    Module.View.Toast({ demo = true, money = 1234 })
end

--------------------------------------------------------------------------------
-- 开关
--------------------------------------------------------------------------------

-- 登录或重载界面后补上仍在进行的掷骰
local function OnEnterWorld()
    SyncWallet()
    restoring = true
    for _, encounter in ipairs(C_LootHistory and C_LootHistory.GetAllEncounterInfos() or {}) do
        OnHistoryEncounter(nil, encounter.encounterID)
    end
    restoring = false
    for _, rollID in ipairs(GetActiveLootRollIDs and GetActiveLootRollIDs() or {}) do
        StartRoll(rollID, GetLootRollTimeLeft(rollID), 0)
    end
end

local EVENTS = {
    PLAYER_ENTERING_WORLD = OnEnterWorld,
    START_LOOT_ROLL = OnStartRoll,
    CHAT_MSG_LOOT = OnLootMessage,
    CHAT_MSG_MONEY = OnMoneyMessage,
    PLAYER_MONEY = OnMoneyChanged,
    CURRENCY_DISPLAY_UPDATE = OnCurrencyChanged,
    PLAYER_LOGOUT = function() Module.SaveRecords() end, -- 退出与重载界面时都会触发
}
if C_LootHistory then
    EVENTS.LOOT_HISTORY_UPDATE_DROP = OnHistoryDrop
    EVENTS.LOOT_HISTORY_UPDATE_ENCOUNTER = OnHistoryEncounter
    EVENTS.LOOT_HISTORY_CLEAR_HISTORY = OnHistoryCleared
end

local function WhenEnabled(run)
    return function()
        if Module.enabled then
            run()
        else
            ns:Print(L["%s is turned off in Settings."], L["Loot and rolls"])
        end
    end
end

function Module:OnEnable()
    if not recordsLoaded then
        Module.LoadRecords()
    end
    SyncWallet()
    for event, handler in pairs(EVENTS) do
        ns:RegisterEvent(event, handler)
    end
    ns:AddCommand("loot", L["show or hide the loot window"], WhenEnabled(function() Module.View.Toggle() end))
    ns:AddCommand("loot test", L["preview the roll window and loot popups"], WhenEnabled(Module.Demo))
    ns:AddCommand("loot clear", L["clear the loot and roll records"], WhenEnabled(function()
        Module.ClearRecords()
        ns:Print(L["Loot and roll records cleared."])
    end))
    ns:AddCommand("loot move", L["move the loot popups"], WhenEnabled(function() Module.View.ToggleAnchor() end))
end

function Module:OnDisable()
    for event, handler in pairs(EVENTS) do
        ns:UnregisterEvent(event, handler)
    end
    Module.SaveRecords()
    Module.View.HideAll()
end

function Module:Refresh()
    Module.View.Refresh()
end
