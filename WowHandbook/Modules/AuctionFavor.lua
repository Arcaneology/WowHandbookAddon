local ADDON_NAME, ns = ...
local L = ns.L

-- 拍卖行工作台 → 商人青睐页：
-- 根据拍卖行与商人价格，测算「遭劫的板条箱（30 种，换商人青睐）」与「工匠文书（150 种，冲贸易局/后勤部声望）」的性价比。
-- 遭劫的板条箱可选多种捆绑包，自动选出最低采购方案，并在右侧列出全部可选捆绑包与价格走势；
-- 支持勾选“含本体价格”（把箱子或文书本身在拍卖行的购入价计入总成本，取消勾选则仅算装填材料/提交物品成本）。
local Favor = {}
ns.AuctionFavor = Favor

local UI, Theme, Prices, AuctionSearch = ns.UI, ns.Theme, ns.Prices, ns.AuctionSearch

local CHART_MARGIN = 78
local CHART_SHARE = 0.44
local RECEIPT_FAVOR = 15   -- 友善后 15 点商人青睐买 1 张伪造的送货收据
local RECEIPT_REP = 50     -- 每张伪造收据 +50 声望（即每 100 声望需 30 点商人青睐）

local TIER_ORDER = { Apprentice = 1, Journeyman = 2, Expert = 3, Artisan = 4 }

local state = {
    view = "crates",        -- "crates" 遭劫的板条箱 / "writs" 工匠文书
    tier = "all",           -- 板条箱：all / Apprentice / Journeyman / Expert / Artisan；文书：all / 75 / 125 / 200
    includeSelf = true,     -- 是否把箱子/文书本体的拍卖行价格计入总成本
    search = "",
    sortCrate = "perFavor",
    ascCrate = true,
    sortWrit = "perRep",
    ascWrit = true,
    selected = nil,         -- 当前选中的板条箱 ID 或工匠文书 ID
    chartItem = nil,        -- 下方走势图正在展示的物品 ID（本体或点击的材料）
    range = 30,
}

local pane
local nameCache = {}

local function C(name)
    return Theme.code[name]
end

local DASH = function()
    return C("muted") .. "—|r"
end

local function Money(copper)
    copper = floor((copper or 0) + 0.5)
    local sign = copper < 0 and "-" or ""
    copper = math.abs(copper)
    if GetMoneyString then
        return sign .. GetMoneyString(copper, true)
    end
    local gold, silver, rest = floor(copper / 10000), floor(copper / 100) % 100, copper % 100
    if gold > 0 then
        return ("%s%dg %ds %dc"):format(sign, gold, silver, rest)
    elseif silver > 0 then
        return ("%s%ds %dc"):format(sign, silver, rest)
    end
    return ("%s%dc"):format(sign, rest)
end

local function ShortMoney(copper)
    copper = floor((copper or 0) + 0.5)
    local sign = copper < 0 and "-" or ""
    copper = math.abs(copper)
    local g = _G["GOLD_AMOUNT_SYMBOL"] or "g"
    local si = _G["SILVER_AMOUNT_SYMBOL"] or "s"
    local c = _G["COPPER_AMOUNT_SYMBOL"] or "c"
    local gold, silver, rest = floor(copper / 10000), floor(copper / 100) % 100, copper % 100
    if gold >= 100 then
        return ("%s%d%s"):format(sign, gold, g)
    elseif gold > 0 then
        return ("%s%d%s %02d%s"):format(sign, gold, g, silver, si)
    elseif silver > 0 then
        return ("%s%d%s %02d%s"):format(sign, silver, si, rest, c)
    end
    return ("%s%d%s"):format(sign, rest, c)
end

local function ItemName(itemID)
    local name = nameCache[itemID]
    if name then
        return name
    end
    name = Prices and Prices.ItemName and Prices.ItemName(itemID)
    if not name and C_Item and C_Item.GetItemNameByID then
        name = C_Item.GetItemNameByID(itemID)
    end
    if name and name ~= "" then
        nameCache[itemID] = name
        return name
    end
end

local function Data()
    return ns.Data and ns.Data.merchantCrates or {}
end

local function BuyCost(itemID)
    if not (Prices and Prices.BuyCost) then
        return nil, nil
    end
    return Prices.BuyCost(itemID)
end

local function ShiftClick(itemID)
    if AuctionSearch and AuctionSearch.Ready() then
        AuctionSearch.SearchItem(itemID, L["Merchant's Favor"])
        return
    end
    if C_Item and C_Item.GetItemInfo then
        local _, link = C_Item.GetItemInfo(itemID)
        if link and ChatEdit_InsertLink then
            ChatEdit_InsertLink(link)
        end
    end
end

local function FactionName()
    local group = UnitFactionGroup and UnitFactionGroup("player")
    if group == "Alliance" then
        return L["Alliance"]
    elseif group == "Horde" then
        return L["Horde"]
    end
    return L["Faction"]
end

--------------------------------------------------------------------------------
-- 核心计算：纯函数，与界面无关，便于测试
--------------------------------------------------------------------------------

-- 评估单个遭劫的板条箱：返回本体价、所有可选捆绑包、最便宜捆绑包、总成本、每点青睐成本、折算每 100 声望成本
function Favor.EvaluateCrate(crateID, includeSelf)
    local d = Data()
    local bundles = d.crates and d.crates[crateID]
    if not bundles then
        return nil
    end
    local meta = d.crateMeta and d.crateMeta[crateID] or {}
    local favor = meta.favor or 5
    local selfPrice, selfSource = BuyCost(crateID)
    local options = {}
    local best = nil
    for _, bundle in ipairs(bundles) do
        local itemID, count = bundle[1], bundle[2]
        local unit, source = BuyCost(itemID)
        local total = unit and floor(unit * count + 0.5) or nil
        local opt = { itemID = itemID, count = count, unit = unit, source = source, total = total }
        tinsert(options, opt)
        if total and (not best or total < best.total) then
            best = opt
        end
    end
    -- 按总价升序排，缺价的放最后
    table.sort(options, function(a, b)
        if (a.total == nil) ~= (b.total == nil) then
            return b.total == nil
        end
        if a.total and b.total and a.total ~= b.total then
            return a.total < b.total
        end
        return a.itemID < b.itemID
    end)
    local fillCost = best and best.total or nil
    local totalCost
    if includeSelf then
        if selfPrice and fillCost then
            totalCost = floor(selfPrice + fillCost + 0.5)
        end
    else
        totalCost = fillCost
    end
    local perFavor = totalCost and (totalCost / favor) or nil
    local per100Rep = perFavor and (perFavor * (100 * RECEIPT_FAVOR / RECEIPT_REP)) or nil
    return {
        id = crateID,
        tier = meta.tier or "Apprentice",
        crafted = meta.crafted and true or false,
        level = meta.level or 10,
        favor = favor,
        selfPrice = selfPrice,
        selfSource = selfSource,
        fillCost = fillCost,
        best = best,
        options = options,
        total = totalCost,
        perFavor = perFavor,
        per100Rep = per100Rep,
    }
end

-- 评估单个工匠文书：返回本体价、目标物品价、总成本、每 100 声望成本
function Favor.EvaluateWrit(writ, includeSelf)
    if not writ then
        return nil
    end
    local selfPrice, selfSource = BuyCost(writ.id)
    local unit, source = BuyCost(writ.item)
    local fillCost = unit and floor(unit * (writ.count or 1) + 0.5) or nil
    local totalCost
    if includeSelf then
        if selfPrice and fillCost then
            totalCost = floor(selfPrice + fillCost + 0.5)
        end
    else
        totalCost = fillCost
    end
    local per100Rep = totalCost and (totalCost * 100 / writ.rep) or nil
    return {
        id = writ.id,
        itemID = writ.item,
        count = writ.count or 1,
        rep = writ.rep,
        tier = writ.tier or "Journeyman",
        profession = writ.profession or "other",
        selfPrice = selfPrice,
        selfSource = selfSource,
        unit = unit,
        itemSource = source,
        fillCost = fillCost,
        total = totalCost,
        per100Rep = per100Rep,
    }
end

local function MatchesText(text, search)
    return text and text:lower():find(search, 1, true) ~= nil
end

local function MatchesCrate(row, search)
    if search == "" then
        return true
    end
    if tostring(row.id):find(search, 1, true) or MatchesText(ItemName(row.id), search) then
        return true
    end
    for _, opt in ipairs(row.options) do
        if tostring(opt.itemID):find(search, 1, true) or MatchesText(ItemName(opt.itemID), search) then
            return true
        end
    end
    return false
end

local function MatchesWrit(row, search)
    if search == "" then
        return true
    end
    if tostring(row.id):find(search, 1, true) or MatchesText(ItemName(row.id), search) then
        return true
    end
    return tostring(row.itemID):find(search, 1, true) or MatchesText(ItemName(row.itemID), search)
end

local function SortRows(rows, key, ascending, getter)
    table.sort(rows, function(a, b)
        local va, vb = getter(a, key), getter(b, key)
        if va == nil or vb == nil or va == vb then
            if (va == nil) ~= (vb == nil) then
                return vb == nil
            end
            return a.id < b.id
        end
        if ascending then
            return va < vb
        end
        return va > vb
    end)
end

function Favor.BuildCrateRows(search, tier, includeSelf, sort, ascending)
    local d = Data()
    local rows = {}
    search = (search or ""):lower()
    for crateID in pairs(d.crates or {}) do
        local row = Favor.EvaluateCrate(crateID, includeSelf)
        if row and (tier == "all" or not tier or row.tier == tier) and MatchesCrate(row, search) then
            tinsert(rows, row)
        end
    end
    SortRows(rows, sort or "perFavor", ascending ~= false, function(r, k)
        if k == "name" then
            return (ItemName(r.id) or ""):lower()
        elseif k == "favor" then
            return r.favor
        elseif k == "selfPrice" then
            return r.selfPrice
        elseif k == "fillCost" then
            return r.fillCost
        elseif k == "total" then
            return r.total
        elseif k == "tier" then
            return TIER_ORDER[r.tier] or 9
        end
        return r.perFavor
    end)
    return rows
end

function Favor.BuildWritRows(search, tier, includeSelf, sort, ascending)
    local d = Data()
    local rows = {}
    search = (search or ""):lower()
    local repFilter = tonumber(tier)
    for _, writ in ipairs(d.writs or {}) do
        local row = Favor.EvaluateWrit(writ, includeSelf)
        if row and (not repFilter or row.rep == repFilter) and MatchesWrit(row, search) then
            tinsert(rows, row)
        end
    end
    SortRows(rows, sort or "perRep", ascending ~= false, function(r, k)
        if k == "name" then
            return (ItemName(r.id) or ""):lower()
        elseif k == "rep" then
            return r.rep
        elseif k == "selfPrice" then
            return r.selfPrice
        elseif k == "fillCost" then
            return r.fillCost
        elseif k == "total" then
            return r.total
        end
        return r.per100Rep
    end)
    return rows
end

--------------------------------------------------------------------------------
-- 界面
--------------------------------------------------------------------------------

local RefreshList, RefreshDetail

local function CrateColumns(row)
    local bestName = row.best and (ItemName(row.best.itemID) or (L["Item %d"]):format(row.best.itemID))
    local fillText = row.fillCost and (C("text") .. ShortMoney(row.fillCost) .. "|r") or DASH()
    if bestName and row.best and row.fillCost then
        fillText = C("green") .. ShortMoney(row.fillCost) .. "|r"
    end
    return {
        C("gold") .. tostring(row.favor) .. "|r",
        row.selfPrice and (C("text") .. ShortMoney(row.selfPrice) .. "|r") or DASH(),
        fillText,
        row.total and (C("text") .. ShortMoney(row.total) .. "|r") or DASH(),
        row.perFavor and (C("green") .. ShortMoney(row.perFavor) .. "|r") or DASH(),
    }
end

local function WritColumns(row)
    return {
        C("gold") .. ("+%d"):format(row.rep) .. "|r",
        row.selfPrice and (C("text") .. ShortMoney(row.selfPrice) .. "|r") or DASH(),
        row.fillCost and (C("text") .. ShortMoney(row.fillCost) .. "|r") or DASH(),
        row.total and (C("text") .. ShortMoney(row.total) .. "|r") or DASH(),
        row.per100Rep and (C("green") .. ShortMoney(row.per100Rep) .. "|r") or DASH(),
    }
end

local function UpdateChart()
    if not (pane and pane.chart) then
        return
    end
    local Bench = ns.modules and ns.modules.AuctionBench
    local itemID = state.chartItem
    if not (itemID and Bench and Bench.Series and Prices) then
        pane.chart:SetSeries({})
        pane.chartLabel:SetText("")
        return
    end
    local itemName = ItemName(itemID) or (L["Item %d"]):format(itemID)
    pane.chartLabel:SetText(C("gold") .. FactionName() .. "|r / " .. C("blue") .. L["Neutral"] .. "|r  " .. itemName)
    pane.chart:SetSeries(Bench.Series(itemID, state.range), {
        x = function(day)
            return date("%m-%d", Prices.DayTime(day))
        end,
        y = function(value)
            return ShortMoney(value)
        end,
    })
end

local function FindSelectedRow()
    if not state.selected then
        return nil
    end
    if state.view == "crates" then
        return Favor.EvaluateCrate(state.selected, state.includeSelf)
    end
    for _, writ in ipairs(Data().writs or {}) do
        if writ.id == state.selected then
            return Favor.EvaluateWrit(writ, state.includeSelf)
        end
    end
end

RefreshDetail = function()
    if not pane then
        return
    end
    local row = FindSelectedRow()
    if not row then
        pane.detailText:SetText(C("muted") .. L["Pick a crate or writ on the left to compare bundle prices and trends."] .. "|r")
        pane.subList:SetData({})
        pane.searchSelfBtn:Hide()
        pane.searchBestBtn:Hide()
        state.chartItem = nil
        UpdateChart()
        return
    end

    local title = ItemName(row.id) or (L["Item %d"]):format(row.id)
    local lines = { ("%s|Hitem:%d|h[%s]|h|r"):format(C("text"), row.id, title) }
    local entries = {}

    if state.view == "crates" then
        local kindLabel = row.crafted and L["Crafted goods"] or L["Raw materials"]
        tinsert(lines, (L["Tier: %s · %s · Reward: %s Merchant's Favor"]):format(
            L[row.tier] or row.tier, kindLabel, C("gold") .. tostring(row.favor) .. "|r"))
        local selfStr = row.selfPrice and Money(row.selfPrice) or (C("muted") .. L["no price yet"] .. "|r")
        local bestStr = row.best and (("%s x%d = %s"):format(
            ItemName(row.best.itemID) or (L["Item %d"]):format(row.best.itemID),
            row.best.count, C("green") .. Money(row.best.total) .. "|r"))
            or (C("muted") .. L["no price yet"] .. "|r")
        tinsert(lines, (L["Crate price: %s  ·  Cheapest fill: %s"]):format(selfStr, bestStr))
        if row.total then
            tinsert(lines, (L["Total: %s  ·  Per favor: %s  ·  Est. per 100 rep (Forged Receipt): %s"]):format(
                C("text") .. Money(row.total) .. "|r",
                C("green") .. Money(row.perFavor) .. "|r",
                C("blue") .. Money(row.per100Rep) .. "|r"))
        elseif state.includeSelf and not row.selfPrice then
            local msg = L["Missing crate price on the auction house; uncheck 'Include item price' to compare fill cost only."]
            tinsert(lines, C("muted") .. msg .. "|r")
        else
            tinsert(lines, C("muted") .. L["Scan the auction house to fill in missing bundle prices."] .. "|r")
        end

        for index, opt in ipairs(row.options) do
            local name = ItemName(opt.itemID) or (L["Item %d"]):format(opt.itemID)
            local isBest = index == 1 and opt.total ~= nil
            local label = ("%s x%d"):format(name, opt.count)
            if opt.source == "vendor" then
                label = label .. " " .. C("muted") .. "(" .. L["vendor"] .. ")|r"
            end
            if isBest then
                label = C("green") .. label .. "|r"
            end
            tinsert(entries, {
                id = opt.itemID,
                text = label,
                columns = {
                    opt.unit and ShortMoney(opt.unit) or DASH(),
                    opt.total and ((isBest and C("green") or C("text")) .. ShortMoney(opt.total) .. "|r") or DASH(),
                },
            })
        end
        pane.searchSelfBtn:SetLabel(L["Search crate"])
        pane.searchSelfBtn:Show()
        pane.searchBestBtn:SetLabel(L["Search cheapest fill"])
        pane.searchBestBtn:SetShown(row.best ~= nil)
        pane.searchBestBtn.itemID = row.best and row.best.itemID or nil
        if not state.chartItem then
            state.chartItem = row.best and row.best.itemID or row.id
        end
    else
        tinsert(lines, (L["Tier: %s · Reward: %s reputation"]):format(
            L[row.tier] or row.tier, C("gold") .. ("+%d"):format(row.rep) .. "|r"))
        local selfStr = row.selfPrice and Money(row.selfPrice) or (C("muted") .. L["no price yet"] .. "|r")
        local targetName = ItemName(row.itemID) or (L["Item %d"]):format(row.itemID)
        local itemStr = row.fillCost and (("%s x%d = %s"):format(targetName, row.count, Money(row.fillCost)))
            or (C("muted") .. L["no price yet"] .. "|r")
        tinsert(lines, (L["Writ price: %s  ·  Required item: %s"]):format(selfStr, itemStr))
        if row.total then
            tinsert(lines, (L["Total: %s  ·  Per 100 rep: %s"]):format(
                C("text") .. Money(row.total) .. "|r",
                C("green") .. Money(row.per100Rep) .. "|r"))
        elseif state.includeSelf and not row.selfPrice then
            local msg = L["Missing writ price on the auction house; uncheck 'Include item price' to compare item cost only."]
            tinsert(lines, C("muted") .. msg .. "|r")
        else
            tinsert(lines, C("muted") .. L["Scan the auction house to fill in missing item prices."] .. "|r")
        end

        tinsert(entries, {
            id = row.id,
            text = (L["Writ: %s"]):format(title),
            columns = {
                row.selfPrice and ShortMoney(row.selfPrice) or DASH(),
                row.selfPrice and ShortMoney(row.selfPrice) or DASH(),
            },
        })
        local reqLabel = ("%s x%d"):format(targetName, row.count)
        if row.itemSource == "vendor" then
            reqLabel = reqLabel .. " " .. C("muted") .. "(" .. L["vendor"] .. ")|r"
        end
        tinsert(entries, {
            id = row.itemID,
            text = reqLabel,
            columns = {
                row.unit and ShortMoney(row.unit) or DASH(),
                row.fillCost and ShortMoney(row.fillCost) or DASH(),
            },
        })
        pane.searchSelfBtn:SetLabel(L["Search writ"])
        pane.searchSelfBtn:Show()
        pane.searchBestBtn:SetLabel(L["Search required item"])
        pane.searchBestBtn:Show()
        pane.searchBestBtn.itemID = row.itemID
        if not state.chartItem then
            state.chartItem = row.itemID
        end
    end

    pane.searchSelfBtn.itemID = row.id
    pane.detailText:SetText(table.concat(lines, "\n"))
    pane.subList:SetData(entries, state.chartItem)
    UpdateChart()
end

local function ApplyColumns()
    if state.view == "crates" then
        pane.list:SetColumns({
            { title = L["Waylaid Crate"], sort = "name" },
            { title = L["Favor"], width = 46, sort = "favor" },
            { title = L["Item price"], width = 76, sort = "selfPrice" },
            { title = L["Best fill"], width = 76, sort = "fillCost" },
            { title = L["Total"], width = 76, sort = "total" },
            { title = L["Per favor"], width = 76, sort = "perFavor" },
        })
        pane.list:SetSortIndicator(state.sortCrate, state.ascCrate)
    else
        pane.list:SetColumns({
            { title = L["Craftsman's Writ"], sort = "name" },
            { title = L["Rep"], width = 46, sort = "rep" },
            { title = L["Item price"], width = 76, sort = "selfPrice" },
            { title = L["Target item"], width = 76, sort = "fillCost" },
            { title = L["Total"], width = 76, sort = "total" },
            { title = L["Per 100 rep"], width = 76, sort = "perRep" },
        })
        pane.list:SetSortIndicator(state.sortWrit, state.ascWrit)
    end
end

local function RequestVisibleNames(list)
    if not (C_Item and C_Item.RequestLoadItemDataByID) then
        return
    end
    local last = math.min(#list.data, list.offset + list:VisibleRows() + 20)
    for index = list.offset + 1, last do
        local entry = list.data[index]
        if entry.nameless and not ItemName(entry.id) then
            C_Item.RequestLoadItemDataByID(entry.id)
        end
    end
end

RefreshList = function()
    if not (pane and pane:IsVisible()) then
        return
    end
    local rows
    local entries = {}
    local priced = 0
    if state.view == "crates" then
        rows = Favor.BuildCrateRows(state.search, state.tier, state.includeSelf, state.sortCrate, state.ascCrate)
        for _, row in ipairs(rows) do
            if row.total then
                priced = priced + 1
            end
            local name = ItemName(row.id)
            tinsert(entries, {
                id = row.id,
                text = name or (L["Item %d"]):format(row.id),
                nameless = not name,
                columns = CrateColumns(row),
            })
        end
    else
        rows = Favor.BuildWritRows(state.search, state.tier, state.includeSelf, state.sortWrit, state.ascWrit)
        for _, row in ipairs(rows) do
            if row.total then
                priced = priced + 1
            end
            local name = ItemName(row.id)
            tinsert(entries, {
                id = row.id,
                text = name or (L["Item %d"]):format(row.id),
                nameless = not name,
                columns = WritColumns(row),
            })
        end
    end
    if not state.selected and entries[1] then
        state.selected = entries[1].id
        state.chartItem = nil
    end
    pane.list:SetData(entries, state.selected)
    pane.countText:SetText((L["%d entries (%d priced)"]):format(#entries, priced))
    RefreshDetail()
end

function Favor.Refresh()
    RefreshList()
end

function Favor.OnItemInfo(itemID)
    if itemID then
        ItemName(itemID)
    end
    if pane and pane:IsVisible() then
        RefreshList()
    end
end

function Favor.CreatePane(parent, headerHeight, pad, listWidth)
    local p = CreateFrame("Frame", nil, parent)
    p:SetPoint("TOPLEFT", 0, -headerHeight)
    p:SetPoint("BOTTOMRIGHT", 0, 0)
    p:Hide()
    pane = p

    local top = -14
    -- 工具行：板条箱 / 工匠文书切换、搜索框、档位筛选、含本体价格勾选
    p.viewSeg = UI:Segmented(p, {
        { id = "crates", label = L["Waylaid Crates"] },
        { id = "writs", label = L["Craftsman's Writs"] },
    }, function(view)
        if state.view == view then
            return
        end
        state.view = view
        state.tier = "all"
        state.selected = nil
        state.chartItem = nil
        p.crateTierSeg:SetShown(view == "crates")
        p.writTierSeg:SetShown(view == "writs")
        p.crateTierSeg:Select("all")
        p.writTierSeg:Select("all")
        ApplyColumns()
        p.list:ResetScroll()
        RefreshList()
    end, 118)
    p.viewSeg:SetPoint("TOPLEFT", pad, top - 12)
    p.viewSeg:Select(state.view)

    p.searchBox = UI:SearchBox(p, 170, L["Search name or ID"], function(text)
        state.search = text
        p.list:ResetScroll()
        RefreshList()
    end)
    p.searchBox:SetPoint("LEFT", p.viewSeg, "RIGHT", 10, 0)

    p.crateTierSeg = UI:Segmented(p, {
        { id = "all", label = L["All"] },
        { id = "Apprentice", label = L["Apprentice"] },
        { id = "Journeyman", label = L["Journeyman"] },
        { id = "Expert", label = L["Expert"] },
        { id = "Artisan", label = L["Artisan"] },
    }, function(tier)
        state.tier = tier
        p.list:ResetScroll()
        RefreshList()
    end, 64)
    p.crateTierSeg:SetPoint("LEFT", p.searchBox, "RIGHT", 10, 0)
    p.crateTierSeg:Select("all")

    p.writTierSeg = UI:Segmented(p, {
        { id = "all", label = L["All"] },
        { id = "75", label = "+75" },
        { id = "125", label = "+125" },
        { id = "200", label = "+200" },
    }, function(tier)
        state.tier = tier
        p.list:ResetScroll()
        RefreshList()
    end, 64)
    p.writTierSeg:SetPoint("LEFT", p.searchBox, "RIGHT", 10, 0)
    p.writTierSeg:Select("all")
    p.writTierSeg:Hide()

    p.includeSelf = UI:Checkbox(p, L["Include item price"], state.includeSelf, function(checked)
        state.includeSelf = checked
        RefreshList()
    end)
    p.includeSelf:SetPoint("LEFT", p.crateTierSeg, "RIGHT", 14, 0)

    local listPanel = UI:Panel(p, "panel", "lineSoft")
    listPanel:SetPoint("TOPLEFT", pad, top - 40)
    listPanel:SetPoint("BOTTOMLEFT", pad, 36)
    listPanel:SetWidth(listWidth)

    p.list = UI:List(listPanel, 22, function(id)
        if IsModifiedClick and IsModifiedClick("CHATLINK") then
            ShiftClick(id)
        end
        state.selected = id
        state.chartItem = nil
        RefreshDetail()
    end)
    p.list:SetPoint("TOPLEFT", 1, -1)
    p.list:SetPoint("BOTTOMRIGHT", -1, 1)
    p.list.onRefresh = RequestVisibleNames
    p.list.onSort = function(key)
        local ascDefault = key == "name" or key == "perFavor" or key == "perRep"
            or key == "total" or key == "fillCost" or key == "selfPrice"
        if state.view == "crates" then
            if state.sortCrate == key then
                state.ascCrate = not state.ascCrate
            else
                state.sortCrate, state.ascCrate = key, ascDefault
            end
            p.list:SetSortIndicator(state.sortCrate, state.ascCrate)
        else
            if state.sortWrit == key then
                state.ascWrit = not state.ascWrit
            else
                state.sortWrit, state.ascWrit = key, ascDefault
            end
            p.list:SetSortIndicator(state.sortWrit, state.ascWrit)
        end
        p.list:ResetScroll()
        RefreshList()
    end
    p.list.onEntryEnter = function(rowFrame, itemID)
        GameTooltip:SetOwner(rowFrame, "ANCHOR_RIGHT")
        GameTooltip:SetItemByID(itemID)
        if AuctionSearch and AuctionSearch.IsOpen() then
            GameTooltip:AddLine(L["Shift-click to search the auction house"], 0.27, 0.75, 0.45)
        end
        GameTooltip:Show()
    end
    ApplyColumns()

    p.countText = UI:Text(p, "Muted")
    p.countText:SetPoint("TOPLEFT", listPanel, "BOTTOMLEFT", 2, -8)

    local detailPanel = UI:Panel(p, "panel", "lineSoft")
    detailPanel:SetPoint("TOPLEFT", listPanel, "TOPRIGHT", 12, 0)
    detailPanel:SetPoint("BOTTOMRIGHT", -pad, 36)

    p.detailText = UI:Text(detailPanel, "Small")
    p.detailText:SetPoint("TOPLEFT", 14, -12)
    p.detailText:SetPoint("RIGHT", -14, 0)
    p.detailText:SetJustifyH("LEFT")
    p.detailText:SetJustifyV("TOP")
    p.detailText:SetSpacing(3)

    p.searchSelfBtn = UI:Button(detailPanel, L["Search crate"], 120, 22)
    p.searchSelfBtn:SetPoint("TOPLEFT", 14, -84)
    p.searchSelfBtn:SetScript("OnClick", function(self)
        if self.itemID then
            ShiftClick(self.itemID)
        end
    end)

    p.searchBestBtn = UI:Button(detailPanel, L["Search cheapest fill"], 140, 22, "primary")
    p.searchBestBtn:SetPoint("LEFT", p.searchSelfBtn, "RIGHT", 8, 0)
    p.searchBestBtn:SetScript("OnClick", function(self)
        if self.itemID then
            ShiftClick(self.itemID)
        end
    end)

    -- 走势图（底部）
    p.chart = UI:TrendChart(detailPanel, CHART_MARGIN)
    p.chart:SetPoint("BOTTOMLEFT", 10, 10)
    p.chart:SetPoint("BOTTOMRIGHT", -10, 10)
    p.chart:SetHeight(190)
    p.chart:SetEmptyText(L["No history yet: scan the auction house on different days to build a trend."])

    p.range = UI:Segmented(detailPanel, {
        { id = 7, label = (L["%d days"]):format(7) },
        { id = 30, label = (L["%d days"]):format(30) },
        { id = 180, label = (L["%d days"]):format(180) },
        { id = 0, label = L["All"] },
    }, function(range)
        state.range = range > 0 and range or nil
        UpdateChart()
    end, 60)
    p.range:SetPoint("BOTTOMLEFT", p.chart, "TOPLEFT", 4, 8)
    p.range:Select(state.range or 0)

    p.chartLabel = UI:Text(detailPanel, "Muted")
    p.chartLabel:SetPoint("LEFT", p.range, "RIGHT", 10, 0)
    p.chartLabel:SetPoint("RIGHT", detailPanel, "RIGHT", -12, 0)
    p.chartLabel:SetJustifyH("LEFT")
    p.chartLabel:SetWordWrap(false)

    -- 中间：可选捆绑包 / 文书与提交物品明细列表
    local subPanel = UI:Panel(detailPanel, "window", "lineSoft")
    subPanel:SetPoint("TOPLEFT", 12, -114)
    subPanel:SetPoint("TOPRIGHT", -12, -114)
    subPanel:SetPoint("BOTTOM", p.range, "TOP", 0, 10)

    p.subList = UI:List(subPanel, 22, function(itemID)
        if IsModifiedClick and IsModifiedClick("CHATLINK") then
            ShiftClick(itemID)
        end
        state.chartItem = itemID
        UpdateChart()
    end)
    p.subList:SetPoint("TOPLEFT", 1, -1)
    p.subList:SetPoint("BOTTOMRIGHT", -1, 1)
    p.subList:SetColumns({
        { title = L["Bundle / Item"] },
        { title = L["Unit price"], width = 84 },
        { title = L["Total"], width = 88 },
    })
    p.subList.onEntryEnter = function(rowFrame, itemID)
        GameTooltip:SetOwner(rowFrame, "ANCHOR_RIGHT")
        GameTooltip:SetItemByID(itemID)
        if AuctionSearch and AuctionSearch.IsOpen() then
            GameTooltip:AddLine(L["Shift-click to search the auction house"], 0.27, 0.75, 0.45)
        end
        GameTooltip:Show()
    end

    detailPanel:SetScript("OnSizeChanged", function(_, _, height)
        p.chart:SetHeight(math.max(150, floor((height or 0) * CHART_SHARE)))
    end)

    return p
end

Favor.State = state
Favor.Pane = function()
    return pane
end
