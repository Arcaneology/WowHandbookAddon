local ADDON_NAME, ns = ...
local L = ns.L

-- 战利品模块的界面（数据在 Loot.lua）。按用户要求用暴雪原生外观：面板、标签、滚动条、掷骰图标与物品卡片
-- 都取客户端自带的模板和贴图（与暴雪的掷骰记录窗口 GroupLootHistoryFrame 同一套），框架是插件自己的。
--   掷骰窗口：有人开始掷骰时弹出。每件物品一张卡片（进度、领先者、剩余时间），下面逐人列出选了什么、
--     掷了多少；没掷的带黄色问号。团队人多，没掷的与放弃的各并成一段名单。全部有结果后自动收起。
--   已获得：窗口的第二个标签，最近 24 小时获得的物品与钱，与掷骰一样按副本或大地图分组，
--     点组名收起或展开。
--   货币：窗口的第三个标签，最近 24 小时获得的金币、荣誉与其他货币，按地区分组、按小时汇总。
--   获得提示：获得物品时在屏幕上叠放的小卡片，过几秒淡出；短时间内获得同一种物品合并计数。
local Module = ns.modules.Loot
local Rolls, Feed, Wallet = Module.Rolls, Module.Feed, Module.Wallet

local View = {}
Module.View = View

local WIDTH, MAX_CONTENT, MIN_CONTENT = 300, 420, 70
local CONTENT_WIDTH = WIDTH - 36       -- 左右边框与滚动条之外的宽度
local CARD_HEIGHT, ROW_HEIGHT, LOG_HEIGHT = 48, 18, 24
local GROUP_ROWS = 5                   -- 不超过一个小队时每人一行，再多就把没掷的、放弃的并成名单
local AUTO_HIDE = 10                   -- 秒：自动弹出的窗口在全部有结果后停留多久
local TOAST_WIDTH, TOAST_HEIGHT, MAX_TOASTS = 230, 46, 6
local TOAST_HOLD, TOAST_HOLD_RARE = 4, 8 -- 秒：普通物品与精良以上物品的停留时间
local BAG_DELAY = 0.3                  -- 秒：拾取信息先于背包更新，稍等再数背包里的总数

local STATES = {
    need = { atlas = "lootroll-icon-need", label = "Need" },
    offspec = { atlas = "lootroll-icon-need", label = "Need (off spec)" },
    transmog = { atlas = "lootroll-icon-transmog", label = "Transmog" },
    greed = { atlas = "lootroll-icon-greed", label = "Greed" },
    pass = { atlas = "lootroll-icon-pass", label = "Passed" },
    waiting = { texture = "Interface\\RaidFrame\\ReadyCheck-Waiting", label = "Not rolled yet" },
}
local MONEY_ICON = "Interface\\Icons\\INV_Misc_Coin_01"

local frame, scroll, content, ticker
local tab = 1         -- 1 掷骰，2 已获得，3 货币
local openedByRoll    -- 窗口是掷骰时自动弹出的（会自动收起），不是玩家打开的
local cards, rows, notes, logRows, heads = {}, {}, {}, {}, {}

local function Settings()
    local settings = ns:GetModuleSettings(Module)
    settings.window = settings.window or {}
    return settings
end

--------------------------------------------------------------------------------
-- 物品与名字的显示
--------------------------------------------------------------------------------

local function ItemName(item)
    local name = item.name or (item.link and item.link:match("%[(.-)%]")) or C_Item.GetItemNameByID(item.itemID)
    if not name then
        ns.RequestItem(item.itemID)
    end
    return name or RETRIEVING_ITEM_INFO or "..."
end

local function ItemQuality(item)
    return item.quality or C_Item.GetItemQualityByID(item.link or item.itemID) or 1
end

-- 名字带职业颜色；客户端加密的名字不能拼接，只能原样显示
local function ClassName(name, class)
    local color = class and RAID_CLASS_COLORS[class]
    if ns.IsSecret(name) or not color then
        return name
    end
    return "|c" .. color.colorStr .. name .. "|r"
end

-- 物品图标按钮：品质边框、鼠标提示、Shift 点击发链接
local function CreateIcon(parent, size)
    local icon = CreateFrame("Button", nil, parent)
    icon:SetSize(size, size)
    icon.texture = icon:CreateTexture(nil, "ARTWORK")
    icon.texture:SetAllPoints()
    icon.border = icon:CreateTexture(nil, "OVERLAY")
    icon.border:SetPoint("CENTER")
    icon.border:SetSize(size * 1.24, size * 1.24) -- 与暴雪掷骰框的图标、边框比例（34:42）一致
    icon:SetScript("OnEnter", function(self)
        if self.item and self.item.itemID then
            GameTooltip:SetOwner(self, "ANCHOR_LEFT")
            if self.item.link then
                GameTooltip:SetHyperlink(self.item.link)
            else
                GameTooltip:SetItemByID(self.item.itemID)
            end
            GameTooltip:Show()
        elseif self.item and self.item.currencyID then
            GameTooltip:SetOwner(self, "ANCHOR_LEFT")
            GameTooltip:SetCurrencyByID(self.item.currencyID)
            GameTooltip:Show()
        end
    end)
    icon:SetScript("OnLeave", GameTooltip_Hide)
    icon:SetScript("OnClick", function(self)
        if self.item and self.item.link and IsModifiedClick() then
            HandleModifiedItemClick(self.item.link)
        end
    end)
    return icon
end

local function SetIcon(icon, item)
    icon.item = item
    icon.texture:SetTexture(item.money and MONEY_ICON or item.icon or C_Item.GetItemIconByID(item.itemID))
    local atlas = item.itemID and ColorManager and ColorManager.GetAtlasDataForLootBorderItemQuality
        and ColorManager.GetAtlasDataForLootBorderItemQuality(ItemQuality(item))
    icon.border:SetShown(atlas ~= nil and atlas ~= false)
    if atlas then
        icon.border:SetAtlas(atlas)
    end
end

-- 物品名（带件数）写进文字控件，用品质颜色；钱直接写金额
local function SetItemText(text, item)
    if item.money then
        text:SetText(GetMoneyString(item.money, true))
        text:SetTextColor(1, 1, 1)
        return
    end
    local count = (item.count or 1) > 1 and (" x" .. item.count) or ""
    text:SetText(ItemName(item) .. count)
    local r, g, b = C_Item.GetItemQualityColor(ItemQuality(item))
    text:SetTextColor(r, g, b)
end

local function Text(parent, font, justify)
    local text = parent:CreateFontString(nil, "ARTWORK", font)
    text:SetJustifyH(justify or "LEFT")
    text:SetWordWrap(false)
    return text
end

--------------------------------------------------------------------------------
-- 掷骰卡片与队员行
--------------------------------------------------------------------------------

local function CreateCard()
    local card = CreateFrame("Button", nil, content)
    card:SetSize(CONTENT_WIDTH, CARD_HEIGHT)
    local background = card:CreateTexture(nil, "BACKGROUND")
    background:SetAllPoints()
    background:SetAtlas("looting_itemcard_bg")
    card.icon = CreateIcon(card, 34)
    card.icon:SetPoint("LEFT", 8, 1)
    card.name = Text(card, "GameFontNormal")
    card.name:SetPoint("TOPLEFT", 52, -8)
    card.name:SetPoint("RIGHT", -8, 0)
    card.check = card:CreateTexture(nil, "ARTWORK")
    card.check:SetAtlas("lootroll-icon-checkmark")
    card.check:SetSize(14, 12)
    card.check:SetPoint("TOPLEFT", card.name, "BOTTOMLEFT", 0, -4)
    card.status = Text(card, "GameFontHighlightSmall")
    card.status:SetPoint("RIGHT", -8, 0)
    -- 剩余时间：贴图与颜色同暴雪掷骰框的计时条
    card.timer = CreateFrame("StatusBar", nil, card)
    card.timer:SetPoint("BOTTOMLEFT", 52, 5)
    card.timer:SetPoint("BOTTOMRIGHT", -8, 5)
    card.timer:SetHeight(4)
    card.timer:SetStatusBarTexture("Interface\\PaperDollInfoFrame\\UI-Character-Skills-Bar")
    card.timer:SetStatusBarColor(1, 1, 0)
    card.timer:SetMinMaxValues(0, 1)
    card:SetScript("OnClick", function(self)
        self.drop.expanded = not View.IsExpanded(self.drop)
        View.Refresh()
    end)
    return card
end

local function CreateRow()
    local row = CreateFrame("Frame", nil, content)
    row:SetSize(CONTENT_WIDTH, ROW_HEIGHT)
    row.icon = row:CreateTexture(nil, "ARTWORK")
    row.icon:SetSize(14, 14)
    row.icon:SetPoint("LEFT", 14, 0)
    row.value = Text(row, "GameFontNormal", "RIGHT")
    row.value:SetPoint("RIGHT", -10, 0)
    row.check = row:CreateTexture(nil, "ARTWORK")
    row.check:SetAtlas("lootroll-icon-checkmark")
    row.check:SetSize(14, 12)
    row.check:SetPoint("RIGHT", row.value, "LEFT", -4, 0)
    row.name = Text(row, "GameFontHighlight")
    row.name:SetPoint("LEFT", row.icon, "RIGHT", 6, 0)
    row.name:SetPoint("RIGHT", row.check, "LEFT", -4, 0)
    return row
end

-- 最新一批的物品默认展开名单，更早的只留卡片；点卡片切换
function View.IsExpanded(drop)
    if drop.expanded ~= nil then
        return drop.expanded
    end
    local latest = Rolls.list[#Rolls.list]
    return drop.batch == latest.batch
end

local function StatusText(drop)
    if drop.winner then
        local text = ClassName(drop.winner.name, drop.winner.class)
        if ns.IsSecret(text) or not drop.winner.roll or ns.IsSecret(drop.winner.roll) then
            return text
        end
        return text .. " (" .. drop.winner.roll .. ")"
    elseif drop.allPassed then
        return L["Everyone passed"]
    end
    local answered, total = Rolls.Progress(drop)
    local text = (L["%d of %d answered"]):format(answered, total)
    if drop.done then
        return L["Roll ended"] .. " · " .. text
    end
    local leader, tied = Rolls.Leader(drop)
    if tied then
        text = text .. " · " .. (L["Tied at %d"]):format(leader.roll)
    elseif leader and not ns.IsSecret(leader.name) then
        text = text .. " · " .. (L["Leading: %s %d"]):format(ClassName(leader.name, leader.class), leader.roll)
    end
    return text
end

local function UpdateTimer(card)
    local left = Rolls.TimeLeft(card.drop)
    card.timer:SetShown(left ~= nil)
    if left then
        card.timer:SetValue(left)
    end
end

local function SetCard(card, drop)
    card.drop = drop
    SetIcon(card.icon, drop)
    SetItemText(card.name, drop)
    local finished = drop.winner ~= nil or drop.allPassed == true
    card.check:SetShown(finished)
    card.status:ClearAllPoints()
    card.status:SetPoint("TOPLEFT", card.name, "BOTTOMLEFT", finished and 18 or 0, -3)
    card.status:SetPoint("RIGHT", -8, 0)
    card.status:SetText((drop.source == "demo" and L["Preview"] .. " · " or "") .. StatusText(drop))
    UpdateTimer(card)
end

local function SetRow(row, info, leader)
    local state = STATES[info.state]
    if state.atlas then
        row.icon:SetAtlas(state.atlas)
    else
        row.icon:SetTexture(state.texture)
        row.icon:SetTexCoord(0, 1, 0, 1)
    end
    row.name:SetText(ClassName(info.name, info.class))
    row.check:SetShown(info.isWinner == true)
    if info.roll then
        row.value:SetFontObject((info.isWinner or info == leader) and "GameFontGreen" or "GameFontHighlight")
        row.value:SetText(info.roll)
    else
        row.value:SetFontObject(info.state == "waiting" and "GameFontNormalSmall" or "GameFontDisableSmall")
        row.value:SetText(L[state.label])
    end
end

-- 团队用的名单：“还没掷（3）：甲、乙、丙”
local function NameList(drop, wanted)
    local names = {}
    local count = 0
    for _, info in ipairs(drop.infos) do
        if info.state == wanted then
            count = count + 1
            if not ns.IsSecret(info.name) then
                tinsert(names, ClassName(info.name, info.class))
            end
        end
    end
    if count == 0 then
        return nil
    end
    return ("%s (%d): %s"):format(L[STATES[wanted].label], count, table.concat(names, L[", "]))
end
View.NameList = NameList

--------------------------------------------------------------------------------
-- 排版：自上而下
--------------------------------------------------------------------------------

local function Acquire(pool, used, create)
    local widget = pool[used + 1]
    if not widget then
        widget = create()
        pool[used + 1] = widget
    end
    widget:Show()
    return widget, used + 1
end

local function HideRest(pool, used)
    for index = used + 1, #pool do
        pool[index]:Hide()
    end
end

local function Place(widget, x, y)
    widget:ClearAllPoints()
    widget:SetPoint("TOPLEFT", content, "TOPLEFT", x, -y)
end

local function CreateNote()
    local note = Text(content, "GameFontHighlightSmall")
    note:SetWidth(CONTENT_WIDTH - 24)
    note:SetWordWrap(true)
    return note
end

local usedCards, usedRows, usedNotes, usedLog, usedHeads

local function Note(text, y)
    local note
    note, usedNotes = Acquire(notes, usedNotes, CreateNote)
    note:SetText(text)
    Place(note, 14, y + 3)
    return y + math.ceil(note:GetStringHeight()) + 8
end

local function DrawInfos(drop, y)
    local leader = not drop.done and Rolls.Leader(drop) or nil
    local compact = #drop.infos > GROUP_ROWS
    for _, info in ipairs(drop.infos) do
        if not compact or (info.state ~= "waiting" and info.state ~= "pass") then
            local row
            row, usedRows = Acquire(rows, usedRows, CreateRow)
            SetRow(row, info, leader)
            Place(row, 0, y)
            y = y + ROW_HEIGHT
        end
    end
    if compact then
        for _, state in ipairs({ "waiting", "pass" }) do
            local text = NameList(drop, state)
            if text then
                y = Note(text, y)
            end
        end
    end
    return y
end

-- 地区分组的标题行：加减号、地区名，右边是件数与钱（“已获得”只算自己的）
local function CreateHead()
    local head = CreateFrame("Button", nil, content)
    head:SetSize(CONTENT_WIDTH, LOG_HEIGHT)
    head.mark = head:CreateTexture(nil, "ARTWORK")
    head.mark:SetSize(14, 14)
    head.mark:SetPoint("LEFT", 4, 0)
    head.total = Text(head, "GameFontHighlightSmall", "RIGHT")
    head.total:SetPoint("RIGHT", -6, 0)
    head.name = Text(head, "GameFontNormal")
    head.name:SetPoint("LEFT", head.mark, "RIGHT", 6, 0)
    head.name:SetPoint("RIGHT", head.total, "LEFT", -6, 0)
    head:SetScript("OnClick", function(self)
        openedByRoll = nil -- 玩家在操作，窗口不自动收起
        Feed.folded[self.key] = not self.isFolded
        View.Refresh()
    end)
    return head
end

local function SetHead(head, group, folded)
    head.key, head.isFolded = group.key, folded
    head.mark:SetTexture(folded and "Interface\\Buttons\\UI-PlusButton-Up" or "Interface\\Buttons\\UI-MinusButton-Up")
    head.name:SetText(group.name)
    local parts = {}
    if group.count > 0 then
        tinsert(parts, L["%d items"]:format(group.count))
    end
    if group.money > 0 then
        tinsert(parts, GetMoneyString(group.money, true))
    end
    if (group.honor or 0) > 0 then
        local _, icon = Wallet.Describe(Wallet.HONOR_ID)
        tinsert(parts, ("|T%s:12|t %s"):format(icon, BreakUpLargeNumbers(group.honor)))
    end
    head.total:SetText(table.concat(parts, "  "))
end

-- 画一组的标题行，返回下一行的纵坐标与是否收起。没点过的只展开最近的一组，还有正在掷的组也展开
local function DrawHead(group, index, y)
    local folded = Feed.folded[group.key]
    if folded == nil then
        folded = index > 1 and not group.pending
    end
    local head
    head, usedHeads = Acquire(heads, usedHeads, CreateHead)
    SetHead(head, group, folded)
    Place(head, 0, y)
    return y + LOG_HEIGHT, folded
end

local function DrawRolls()
    local y = 0
    for index, group in ipairs(Rolls.Groups()) do
        local folded
        y, folded = DrawHead(group, index, y)
        for _, drop in ipairs(folded and {} or group.entries) do
            local card
            card, usedCards = Acquire(cards, usedCards, CreateCard)
            SetCard(card, drop)
            Place(card, 0, y)
            y = y + CARD_HEIGHT + 2
            if View.IsExpanded(drop) then
                y = DrawInfos(drop, y) + 6
            end
        end
    end
    if y == 0 then
        y = Note(L["No rolls yet. When your group rolls for an item, everyone's roll shows up here."], y)
    end
    return y
end

-- 24 小时的记录可能有上千行：只给滚动窗口里看得到的行（上下各留几行）建控件，滚动时重画
local function InView(y)
    local offset = scroll:GetVerticalScroll() or 0
    return y >= offset - LOG_HEIGHT * 4 and y <= offset + MAX_CONTENT + LOG_HEIGHT * 4
end

-- 时刻；不是今天的写明昨天（记录只留 24 小时，不会更早）
local function TimeText(when)
    local text = date("%H:%M", when)
    if date("%Y%m%d", when) ~= date("%Y%m%d", time()) then
        return L["Yesterday"] .. " " .. text
    end
    return text
end

local function CreateLogRow()
    local row = CreateFrame("Frame", nil, content)
    row:SetSize(CONTENT_WIDTH, LOG_HEIGHT)
    row.icon = CreateIcon(row, 18)
    row.icon:SetPoint("LEFT", 6, 0)
    row.detail = Text(row, "GameFontDisableSmall", "RIGHT")
    row.detail:SetPoint("RIGHT", -6, 0)
    row.name = Text(row, "GameFontHighlight")
    row.name:SetPoint("LEFT", row.icon, "RIGHT", 8, 0)
    row.name:SetPoint("RIGHT", row.detail, "LEFT", -6, 0)
    return row
end

local function DrawLog()
    local y = 0
    if #Feed.demo > 0 then
        y = Note(L["Preview"], y)
    end
    for index, group in ipairs(Feed.Groups()) do
        local folded
        y, folded = DrawHead(group, index, y)
        for _, entry in ipairs(folded and {} or group.entries) do
            if InView(y) then
                local row
                row, usedLog = Acquire(logRows, usedLog, CreateLogRow)
                SetIcon(row.icon, entry)
                SetItemText(row.name, entry)
                local when = TimeText(entry.time)
                row.detail:SetText(entry.owner and (ClassName(entry.owner, entry.class) .. "  " .. when) or when)
                Place(row, 0, y)
            end
            y = y + LOG_HEIGHT
        end
    end
    if y == 0 then
        y = Note(L["Nothing looted in the last 24 hours."], y)
    end
    return y
end

-- 货币：每个地区一组，组内每小时每种货币一行
local function DrawWallet()
    local y = 0
    if #Wallet.demo > 0 then
        y = Note(L["Preview"], y)
    end
    for index, group in ipairs(Wallet.Groups()) do
        local folded
        y, folded = DrawHead(group, index, y)
        for _, entry in ipairs(folded and {} or group.entries) do
            if InView(y) then
                local row
                row, usedLog = Acquire(logRows, usedLog, CreateLogRow)
                local name, icon = "", nil
                if entry.currencyID then
                    name, icon = Wallet.Describe(entry.currencyID)
                end
                SetIcon(row.icon, { money = not entry.currencyID and entry.amount or nil,
                    currencyID = entry.currencyID, icon = icon })
                row.name:SetText(entry.currencyID and name .. " +" .. BreakUpLargeNumbers(entry.amount)
                    or "+" .. GetMoneyString(entry.amount, true))
                row.name:SetTextColor(1, 1, 1)
                row.detail:SetText(TimeText(entry.hour) .. "–" .. date("%H:%M", entry.hour + 3600))
                Place(row, 0, y)
            end
            y = y + LOG_HEIGHT
        end
    end
    if y == 0 then
        y = Note(L["No gold, honor or other currency gained in the last 24 hours."], y)
    end
    return y
end

local DRAW = { DrawRolls, DrawLog, DrawWallet }

local drawing = false -- 重画时会改内容高度与滚动位置，不再触发重画
function View.Refresh()
    if not (frame and frame:IsShown()) then
        return
    end
    drawing = true
    usedCards, usedRows, usedNotes, usedLog, usedHeads = 0, 0, 0, 0, 0
    local height = DRAW[tab]()
    local limit = math.max(0, height - MAX_CONTENT)
    if (scroll:GetVerticalScroll() or 0) > limit then -- 内容变短（收起、清空、过期）后滚动位置超出，拉回来再画
        scroll:SetVerticalScroll(limit)
        usedCards, usedRows, usedNotes, usedLog, usedHeads = 0, 0, 0, 0, 0
        height = DRAW[tab]()
    end
    HideRest(cards, usedCards)
    HideRest(rows, usedRows)
    HideRest(notes, usedNotes)
    HideRest(logRows, usedLog)
    HideRest(heads, usedHeads)
    content:SetHeight(height)
    frame:SetHeight(math.max(MIN_CONTENT, math.min(MAX_CONTENT, height)) + 68)
    frame.clear:SetEnabled(Module.HasRecords())
    drawing = false
end

--------------------------------------------------------------------------------
-- 窗口
--------------------------------------------------------------------------------

local function ApplyScale()
    frame:SetScale(Settings().window.scale or 1)
end

local function WindowMenu()
    ns.UI:ContextMenu(function()
        local entries = ns.UI:WindowMenuEntries(Settings().window, ApplyScale)
        tinsert(entries, { kind = "separator" })
        tinsert(entries, { kind = "action", text = L["Preview"], onClick = Module.Demo })
        tinsert(entries, { kind = "action", text = L["Move loot popups"], onClick = View.ToggleAnchor })
        tinsert(entries, { kind = "action", text = L["Settings"], onClick = function()
            ns.MainFrame:Open("settings")
        end })
        return entries
    end)
end

-- 每 0.1 秒走一次计时条，只在窗口显示时运行；顺带收起自动弹出、已经全部有结果的窗口
local nextPrune = 0
local function Tick()
    local expired = false
    if GetTime() >= nextPrune then -- 窗口一直开着时，每分钟清一次过期记录
        nextPrune = GetTime() + 60
        expired = Module.Prune()
    end
    if Rolls.Expire() or expired then
        View.Refresh()
    end
    if tab == 1 then
        for index = 1, usedCards or 0 do
            UpdateTimer(cards[index])
        end
    end
    if not openedByRoll or Rolls.AnyPending() or frame:IsMouseOver() then
        return
    end
    local last = 0
    for _, drop in ipairs(Rolls.list) do
        last = math.max(last, drop.finishedAt or 0)
    end
    if GetTime() - last >= AUTO_HIDE then
        frame:Hide()
    end
end
View.Tick = Tick

local function SelectTab(id)
    tab = id
    PanelTemplates_SetTab(frame, id)
    scroll:SetVerticalScroll(0)
    View.Refresh()
end
View.SelectTab = SelectTab
View.heads, View.logRows, View.cards = heads, logRows, cards -- 供测试使用

local function Create()
    frame = CreateFrame("Frame", "WowHandbookLootFrame", UIParent, "DefaultPanelFlatTemplate")
    View.frame = frame
    frame:Hide()
    frame:SetWidth(WIDTH)
    frame:SetFrameStrata("MEDIUM")
    frame:SetToplevel(true)
    frame:SetClampedToScreen(true)
    frame:EnableMouse(true)
    frame:SetMovable(true)
    frame:RegisterForDrag("LeftButton")
    frame.TitleContainer.TitleText:SetText(L["Loot and rolls"])
    CreateFrame("Button", nil, frame, "UIPanelCloseButtonDefaultAnchors")

    local window = Settings().window
    if window.left and window.top then
        frame:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", window.left, window.top)
    else
        frame:SetPoint("TOPRIGHT", UIParent, "RIGHT", -260, 200)
    end
    ApplyScale()
    frame:SetScript("OnDragStart", function(self)
        if not Settings().window.locked then
            self:StartMoving()
        end
    end)
    frame:SetScript("OnDragStop", function(self)
        self:StopMovingOrSizing()
        window.left, window.top = self:GetLeft(), self:GetTop()
        if window.left and window.top then -- 重新固定左上角：内容变多时窗口向下长
            self:ClearAllPoints()
            self:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", window.left, window.top)
        end
    end)
    frame:SetScript("OnMouseUp", function(_, button)
        if button == "RightButton" then
            WindowMenu()
        end
    end)

    scroll = CreateFrame("ScrollFrame", nil, frame)
    scroll:SetPoint("TOPLEFT", 12, -30)
    scroll:SetPoint("BOTTOMRIGHT", -24, 38)
    content = CreateFrame("Frame", nil, scroll)
    content:SetSize(CONTENT_WIDTH, 1)
    scroll:SetScrollChild(content)
    local bar = CreateFrame("EventFrame", nil, frame, "MinimalScrollBar")
    bar:SetPoint("TOPLEFT", scroll, "TOPRIGHT", 4, -2)
    bar:SetPoint("BOTTOMLEFT", scroll, "BOTTOMRIGHT", 4, 2)
    bar:SetHideIfUnscrollable(true)
    ScrollUtil.InitScrollFrameWithScrollBar(scroll, bar)
    scroll:HookScript("OnVerticalScroll", function()
        if tab ~= 1 and not drawing then
            View.Refresh()
        end
    end)

    -- 清空记录：掷骰结果、已获得与货币记录一起清，还在掷的留着；没有可清的时候按钮变灰
    local clear = CreateFrame("Button", nil, frame, "UIPanelButtonTemplate")
    clear:SetSize(110, 22)
    clear:SetPoint("BOTTOMRIGHT", -10, 10)
    clear:SetText(L["Clear records"])
    clear:SetScript("OnClick", function()
        openedByRoll = nil -- 玩家在操作，窗口不自动收起
        Module.ClearRecords()
    end)
    frame.clear = clear

    -- 模板的 parentArray 会把标签放进 frame.Tabs，暴雪的标签函数按它找标签
    for id, label in ipairs({ L["Rolls"], L["Received"], L["Currency"] }) do
        local button = CreateFrame("Button", "WowHandbookLootFrameTab" .. id, frame, "PanelTabButtonTemplate")
        button:SetText(label)
        button:SetScript("OnClick", function()
            PlaySound(SOUNDKIT.IG_CHARACTER_INFO_TAB)
            SelectTab(id)
        end)
        if id == 1 then
            button:SetPoint("TOPLEFT", frame, "BOTTOMLEFT", 12, 2)
        end
    end
    PanelTemplates_SetNumTabs(frame, 3)

    frame:SetScript("OnShow", function()
        Module.Prune()
        ticker = ticker or C_Timer.NewTicker(0.1, Tick)
        View.Refresh()
    end)
    frame:SetScript("OnHide", function()
        if ticker then
            ticker:Cancel()
            ticker = nil
        end
        openedByRoll = nil
        Rolls.ClearDemo()
    end)
    tinsert(UISpecialFrames, "WowHandbookLootFrame") -- 按 Esc 关闭
end

local function Open(id)
    if not frame then
        Create()
    end
    frame:Show()
    SelectTab(id)
end

-- 出现新的掷骰：弹出窗口。玩家关掉后，到下一件新物品开始掷骰前不再弹出
-- force：玩家要求预览，关了自动弹出也照样打开
function View.OnNewRoll(force)
    if Settings().rollWindow == false and not force then
        return
    end
    local wasShown = frame and frame:IsShown()
    Open(1)
    if not wasShown then
        openedByRoll = true
    end
end

function View.IsShown()
    return frame ~= nil and frame:IsShown()
end

-- /wh loot 与小地图按钮的右键菜单：没有掷骰记录时直接看“已获得”
function View.SetShown(shown)
    if not shown then
        if frame then
            frame:Hide()
        end
    elseif not View.IsShown() then
        Open((#Rolls.list == 0 and #Feed.log > 0) and 2 or 1)
    end
end

function View.Toggle()
    View.SetShown(not View.IsShown())
end

--------------------------------------------------------------------------------
-- 获得提示
--------------------------------------------------------------------------------

local anchor
local toasts, idle = {}, {} -- 显示中的（新的在后）与可复用的
View.toasts = toasts

local function LayoutToasts()
    for index, toast in ipairs(toasts) do
        toast:ClearAllPoints()
        toast:SetPoint("BOTTOMLEFT", anchor, "BOTTOMLEFT", 0, (#toasts - index) * (TOAST_HEIGHT + 4))
    end
end

local function ReleaseToast(toast)
    for index, other in ipairs(toasts) do
        if other == toast then
            table.remove(toasts, index)
            tinsert(idle, toast)
            break
        end
    end
    toast:Hide()
    LayoutToasts()
end

local function CreateAnchor()
    anchor = CreateFrame("Frame", "WowHandbookLootAnchor", UIParent)
    anchor:SetSize(TOAST_WIDTH, TOAST_HEIGHT)
    anchor:SetFrameStrata("MEDIUM")
    anchor:SetClampedToScreen(true)
    anchor:SetMovable(true)
    local position = Settings().toastPosition
    if position then
        anchor:SetPoint("BOTTOMLEFT", UIParent, "BOTTOMLEFT", position.left, position.bottom)
    else
        anchor:SetPoint("BOTTOMRIGHT", UIParent, "BOTTOMRIGHT", -320, 260)
    end

    -- 移动用的把手，平时隐藏
    local handle = CreateFrame("Frame", nil, anchor)
    anchor.handle = handle
    handle:Hide()
    handle:SetAllPoints()
    handle:SetFrameStrata("DIALOG")
    handle:EnableMouse(true)
    handle:RegisterForDrag("LeftButton")
    local background = handle:CreateTexture(nil, "BACKGROUND")
    background:SetAllPoints()
    background:SetAtlas("looting_itemcard_bg")
    local label = Text(handle, "GameFontNormalSmall", "CENTER")
    label:SetPoint("LEFT", 6, 0)
    label:SetPoint("RIGHT", -6, 0)
    label:SetWordWrap(true)
    label:SetText(L["Loot popups: drag to move, right-click when done"])
    handle:SetScript("OnDragStart", function() anchor:StartMoving() end)
    handle:SetScript("OnDragStop", function()
        anchor:StopMovingOrSizing()
        Settings().toastPosition = { left = anchor:GetLeft(), bottom = anchor:GetBottom() }
    end)
    handle:SetScript("OnMouseUp", function(self, button)
        if button == "RightButton" then
            self:Hide()
        end
    end)
end

function View.ToggleAnchor()
    if not anchor then
        CreateAnchor()
    end
    anchor.handle:SetShown(not anchor.handle:IsShown())
end

local function CreateToast()
    local toast = CreateFrame("Frame", nil, anchor)
    toast:SetSize(TOAST_WIDTH, TOAST_HEIGHT)
    local background = toast:CreateTexture(nil, "BACKGROUND")
    background:SetAllPoints()
    background:SetAtlas("looting_itemcard_bg")
    toast.icon = CreateIcon(toast, 32)
    toast.icon:SetPoint("LEFT", 8, 0)
    toast.name = Text(toast, "GameFontNormal")
    toast.detail = Text(toast, "GameFontHighlightSmall")
    toast.detail:SetPoint("TOPLEFT", toast.name, "BOTTOMLEFT", 0, -3)
    toast.detail:SetPoint("RIGHT", -8, 0)

    toast.fadeIn = toast:CreateAnimationGroup()
    local appear = toast.fadeIn:CreateAnimation("Alpha")
    appear:SetFromAlpha(0)
    appear:SetToAlpha(1)
    appear:SetDuration(0.2)
    toast.fadeOut = toast:CreateAnimationGroup()
    toast.vanish = toast.fadeOut:CreateAnimation("Alpha")
    toast.vanish:SetFromAlpha(1)
    toast.vanish:SetToAlpha(0)
    toast.vanish:SetDuration(1)
    toast.fadeOut:SetScript("OnFinished", function() ReleaseToast(toast) end)
    -- 鼠标停在图标上看属性时不消失
    toast.icon:HookScript("OnEnter", function() toast.fadeOut:Stop() end)
    toast.icon:HookScript("OnLeave", function()
        if toast:IsShown() then
            toast.fadeOut:Play()
        end
    end)
    return toast
end

local function SetToast(toast)
    local item = toast.item
    SetIcon(toast.icon, item)
    SetItemText(toast.name, item)
    local detail
    if item.demo then
        detail = L["Preview"]
    elseif item.owner then
        detail = (L["%s received"]):format(ClassName(item.owner, item.class))
    elseif item.total and item.total > item.count then
        detail = (L["Now carrying %d"]):format(item.total)
    end
    toast.detail:SetText(detail or "")
    toast.name:ClearAllPoints()
    toast.name:SetPoint("RIGHT", -8, 0)
    if detail then
        toast.name:SetPoint("TOPLEFT", 50, -9)
    else
        toast.name:SetPoint("LEFT", 50, 0)
    end
end

local function SameLoot(a, b)
    if a.demo ~= b.demo then
        return false
    end
    if a.money or b.money then
        return a.money ~= nil and b.money ~= nil
    end
    return a.itemID == b.itemID and a.owner == b.owner
end

function View.Toast(entry)
    if not anchor then
        CreateAnchor()
    end
    local toast
    for _, other in ipairs(toasts) do
        if SameLoot(other.item, entry) then
            toast = other
        end
    end
    if toast then
        local item = toast.item
        if entry.money then
            item.money = item.money + entry.money
        else
            item.count = item.count + entry.count
        end
        toast.fadeOut:Stop()
    else
        if #toasts >= MAX_TOASTS then
            toasts[1].fadeOut:Stop()
            ReleaseToast(toasts[1])
        end
        toast = table.remove(idle) or CreateToast()
        -- 合并计数会改件数，用副本，不动“已获得”里的记录
        toast.item = { itemID = entry.itemID, link = entry.link, name = entry.name, quality = entry.quality,
            count = entry.count, owner = entry.owner, class = entry.class, money = entry.money,
            demo = entry.demo }
        toast.vanish:SetStartDelay((entry.quality or 0) >= 3 and TOAST_HOLD_RARE or TOAST_HOLD)
        tinsert(toasts, toast)
        toast.fadeOut:Stop()
        toast:Show()
        toast.fadeIn:Play()
        LayoutToasts()
    end
    SetToast(toast)
    toast.fadeOut:Play()
    local item = toast.item
    if item.itemID and not item.owner and not item.demo then
        C_Timer.After(BAG_DELAY, function()
            if toast.item == item and toast:IsShown() then
                item.total = C_Item.GetItemCount(item.itemID)
                SetToast(toast)
            end
        end)
    end
end

function View.HideAll()
    if frame then
        frame:Hide()
    end
    if anchor then
        anchor.handle:Hide()
    end
    for index = #toasts, 1, -1 do
        toasts[index].fadeOut:Stop()
        ReleaseToast(toasts[index])
    end
end

-- 物品名、品质到达后补上
ns.OnItemLoaded(function(_, itemID)
    for _, toast in ipairs(toasts) do
        if toast.item.itemID == itemID then
            SetToast(toast)
        end
    end
    if Module.enabled then
        Module.Changed()
    end
end)
