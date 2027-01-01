local ADDON_NAME, ns = ...
local L = ns.L

-- 邮件助手：
-- 1. 在原生寄信界面的收件人输入框右侧增加暴雪原生风格下拉按钮（WowStyle1DropdownTemplate），
--    可选择同服同阵营的自己角色、近期寄过信的人、游戏好友与同服同阵营在线战网好友，支持无限版双名（如“影 无双”）。
--    近期收件人在寄信成功后自动记下，点行尾叉号移除，再寄一次又会记回来。
-- 2. 在邮箱右侧停靠模板面板（不设上限，支持滚动；每个模板可单独设为账号共享或仅本角色独立），
--    支持一键填入收件人（可选）、邮件标题、金额与背包里的物品附件（支持指定数量或全部），
--    也支持直接从当前寄信栏一键保存为模板或拖放背包物品编辑模板。
local Module = ns:NewModule("Mail", {})

local Theme = ns.Theme
local UI = ns.UI

local DROPDOWN_TEMPLATE = "WowStyle1DropdownTemplate"
local PANEL_WIDTH = 276
local PANEL_HEIGHT = 424
local MAX_ATTACHMENTS = 12
local MAX_RECENT = 20
local CROSS_SIZE = 16

local recipientButton
local panel
local hooked = false
local sendHooked = false
local pendingRecipient -- 已点寄出、还没收到结果的收件人
local editing -- 当前编辑状态：{ isNew, origShared, origIndex, draft = { ... } }
local itemRowPool = {}
local cardPool = {}

--------------------------------------------------------------------------------
-- 服务器与同账号角色记录
--------------------------------------------------------------------------------

local function Trim(text)
    if type(text) ~= "string" then
        return ""
    end
    return strtrim(text)
end

local function NormalizeRealm(name)
    if type(name) ~= "string" or name == "" or ns.IsSecret(name) then
        return ""
    end
    return (name:gsub("%s+", ""))
end

local function RealmName()
    local raw = (GetNormalizedRealmName and GetNormalizedRealmName())
        or (GetRealmName and GetRealmName()) or ""
    local realm = NormalizeRealm(raw)
    if realm ~= "" then
        if ns.charDB then
            ns.charDB.mailRealm = realm
        end
        return realm
    end
    local saved = ns.charDB and (ns.charDB.mailRealm or ns.charDB.auctionRealm)
    realm = NormalizeRealm(saved)
    if realm ~= "" then
        return realm
    end
    -- 客户端报空名且未记录过：如果账号下同阵营只有一个服务器记录，直接复用
    local faction = ns.PlayerFaction() or "N"
    local suffix = "|" .. faction
    local matched
    for key in pairs((ns.db and ns.db.mailChars) or {}) do
        if key:sub(-#suffix) == suffix and key ~= suffix then
            if matched then
                return ""
            end
            matched = key:sub(1, #key - #suffix)
        end
    end
    return matched or ""
end

local function RealmFactionKey()
    local faction = ns.PlayerFaction() or "N"
    return RealmName() .. "|" .. faction
end

local function RequestFriendList()
    if C_FriendList and C_FriendList.ShowFriends then
        C_FriendList.ShowFriends()
    elseif ShowFriends then
        ShowFriends()
    end
end

local function EscapePattern(text)
    return (text:gsub("([%(%)%.%%%+%-%*%?%[%]%^%$])", "%%%1"))
end

-- 无限版角色名为双名（名 + 姓，中间空格，例如“影 无双”）。
-- UnitFullName("player") 返回 (名, 姓)，拼接为空格分隔；若无第二段则回退 UnitName("player")。
local function PlayerFullName()
    if UnitFullName then
        local ok, first, last = pcall(UnitFullName, "player")
        if ok and type(first) == "string" and first ~= "" and not ns.IsSecret(first) then
            first = Trim(first)
            if type(last) == "string" and not ns.IsSecret(last) then
                last = Trim(last)
            else
                last = ""
            end
            if last ~= "" then
                return first .. " " .. last
            end
            if first ~= "" then
                return first
            end
        end
    end
    if UnitName then
        local name = UnitName("player")
        if type(name) == "string" and name ~= "" and not ns.IsSecret(name) then
            return Trim(name)
        end
    end
    return ""
end

local function RecordSelf()
    if not ns.db then
        return
    end
    local name = PlayerFullName()
    if name == "" then
        return
    end
    local _, classFile = UnitClass("player")
    local level = ns.PlayerLevel()
    ns.db.mailChars = ns.db.mailChars or {}
    local key = RealmFactionKey()
    ns.db.mailChars[key] = ns.db.mailChars[key] or {}
    -- 若旧版本存档里只记下了前半段单名（如“影”），补全为完整双名后清理旧键
    local firstPart = name:match("^(%S+)%s+%S+")
    if firstPart and ns.db.mailChars[key][firstPart] then
        ns.db.mailChars[key][firstPart] = nil
    end
    ns.db.mailChars[key][name] = {
        class = classFile,
        level = level,
        lastSeen = time(),
    }
end

local function ClassColoredName(name, classFile)
    local color = classFile and RAID_CLASS_COLORS and RAID_CLASS_COLORS[classFile]
    if color and color.colorStr then
        return "|c" .. color.colorStr .. name .. "|r"
    end
    return name
end

-- 规范化好友/角色名：先去掉尾部本服后缀，再将“名-姓”连字符格式转成邮寄所需的空格格式“名 姓”。
local function NormalizeCharacterName(fullName)
    if type(fullName) ~= "string" or ns.IsSecret(fullName) then
        return ""
    end
    local name = Trim(fullName)
    if name == "" then
        return ""
    end
    local rawRealm = (GetRealmName and GetRealmName()) or ""
    if ns.IsSecret(rawRealm) then
        rawRealm = ""
    end
    local normRealm = RealmName()
    for _, suffix in ipairs({ normRealm, Trim(rawRealm) }) do
        if suffix ~= "" then
            local stripped = name:match("^(.+)%-" .. EscapePattern(suffix) .. "$")
            if stripped then
                name = Trim(stripped)
                break
            end
        end
    end
    if not name:find(" ", 1, true) then
        local first, last = name:match("^([^%-]+)%-([^%-]+)$")
        if first and last then
            return Trim(first) .. " " .. Trim(last)
        end
    end
    return name
end

-- 比较名字用的键：连字符与空格写法、多余空格、英文大小写都视为同一人
local function NameKey(name)
    return (NormalizeCharacterName(name):gsub("%s+", " "):lower())
end

-- 近期收件人：账号共享，按服务器与阵营分开，最近寄过的在前
local function RecentStore()
    local all = ns.db.mailRecent or {}
    ns.db.mailRecent = all
    local key = RealmFactionKey()
    all[key] = all[key] or {}
    return all[key]
end

local function ForgetRecipient(name)
    local list, nameKey = RecentStore(), NameKey(name)
    for index = #list, 1, -1 do
        if NameKey(list[index].name) == nameKey then
            tremove(list, index)
        end
    end
end

local function IsOwnCharacter(name)
    local nameKey = NameKey(name)
    if nameKey == NameKey(PlayerFullName()) then
        return true
    end
    local chars = ns.db.mailChars and ns.db.mailChars[RealmFactionKey()]
    for own in pairs(chars or {}) do
        if NameKey(own) == nameKey then
            return true
        end
    end
    return false
end

local function RememberRecipient(name)
    local clean = NormalizeCharacterName(name):gsub("%s+", " ")
    if clean == "" or IsOwnCharacter(clean) then
        return
    end
    ForgetRecipient(clean)
    local list = RecentStore()
    tinsert(list, 1, { name = clean, lastSent = time() })
    for index = #list, MAX_RECENT + 1, -1 do
        tremove(list, index)
    end
end

-- 返回自己的角色、游戏好友、战网好友、近期收件人；同一个人只出现在最靠前的一类里
local function CollectRecipients()
    local alts, friends, bnet, recent = {}, {}, {}, {}
    local selfName = PlayerFullName()
    local key = RealmFactionKey()
    local seen = { [NameKey(selfName)] = true }

    -- 同服同阵营的其他自己角色
    local chars = ns.db and ns.db.mailChars and ns.db.mailChars[key]
    if type(chars) == "table" then
        for name, info in pairs(chars) do
            if name ~= selfName then
                tinsert(alts, {
                    name = name,
                    class = info.class,
                    level = info.level,
                })
                seen[NameKey(name)] = true
            end
        end
        table.sort(alts, function(a, b) return a.name < b.name end)
    end

    -- 游戏好友
    if C_FriendList and C_FriendList.GetNumFriends and C_FriendList.GetFriendInfoByIndex then
        local total = C_FriendList.GetNumFriends() or 0
        for i = 1, total do
            local info = C_FriendList.GetFriendInfoByIndex(i)
            if info and type(info.name) == "string" and info.name ~= "" and not ns.IsSecret(info.name) then
                local short = NormalizeCharacterName(info.name)
                if short ~= "" and not seen[NameKey(short)] then
                    tinsert(friends, {
                        name = short,
                        level = info.level,
                        connected = info.connected == true,
                        notes = info.notes,
                    })
                    seen[NameKey(short)] = true
                end
            end
        end
    elseif GetNumFriends and GetFriendInfo then
        local total = GetNumFriends() or 0
        for i = 1, total do
            local name, level, _, _, connected, _, notes = GetFriendInfo(i)
            if type(name) == "string" and name ~= "" and not ns.IsSecret(name) then
                local short = NormalizeCharacterName(name)
                if short ~= "" and not seen[NameKey(short)] then
                    tinsert(friends, {
                        name = short,
                        level = level,
                        connected = connected == true,
                        notes = notes,
                    })
                    seen[NameKey(short)] = true
                end
            end
        end
    end
    table.sort(friends, function(a, b)
        if a.connected ~= b.connected then
            return a.connected
        end
        return a.name < b.name
    end)

    -- 战网实名好友（仅同游戏、同服、同阵营且在线的角色）
    if C_BattleNet and C_BattleNet.GetNumFriends and C_BattleNet.GetFriendAccountInfo then
        local myRealm = RealmName()
        local myFaction = UnitFactionGroup and UnitFactionGroup("player")
        local numBNet = C_BattleNet.GetNumFriends() or 0
        for i = 1, numBNet do
            local acc = C_BattleNet.GetFriendAccountInfo(i)
            local game = acc and acc.gameAccountInfo
            local gameRealm = game and game.realmName and NormalizeRealm(game.realmName) or ""
            if game and game.isOnline and game.clientProgram == "WoW"
                and type(game.characterName) == "string" and game.characterName ~= ""
                and (myRealm == "" or gameRealm == "" or gameRealm == myRealm)
                and (not myFaction or not game.factionName or game.factionName == myFaction) then
                local charName = NormalizeCharacterName(game.characterName)
                if charName ~= "" and not seen[NameKey(charName)] then
                    tinsert(bnet, {
                        name = charName,
                        accountName = acc.accountName,
                        level = game.characterLevel,
                    })
                    seen[NameKey(charName)] = true
                end
            end
        end
        table.sort(bnet, function(a, b) return a.name < b.name end)
    end

    for _, entry in ipairs(ns.db and RecentStore() or {}) do
        local nameKey = NameKey(entry.name)
        if not seen[nameKey] then
            tinsert(recent, { name = entry.name })
            seen[nameKey] = true
        end
    end

    return alts, friends, bnet, recent
end

--------------------------------------------------------------------------------
-- 模板数据读写（共享存 WowHandbookDB，独立存 WowHandbookCharDB，不设上限）
--------------------------------------------------------------------------------

local function SharedStore()
    ns.db.mailTemplates = ns.db.mailTemplates or {}
    return ns.db.mailTemplates
end

local function CharStore()
    ns.charDB.mailTemplates = ns.charDB.mailTemplates or {}
    return ns.charDB.mailTemplates
end

local function CopyItems(items)
    local out = {}
    for _, item in ipairs(items or {}) do
        if type(item.itemID) == "number" and item.itemID > 0 then
            local count = math.max(0, math.floor(tonumber(item.count) or 0))
            tinsert(out, { itemID = item.itemID, count = count })
        end
    end
    return out
end

local function TemplateTitle(tpl)
    local subject = Trim(tpl and tpl.subject or "")
    if subject ~= "" then
        return subject
    end
    local legacy = Trim(tpl and tpl.name or "")
    if legacy ~= "" then
        return legacy
    end
    return L["Untitled"]
end

local function CloneTemplate(tpl)
    local subject = Trim(tpl and tpl.subject or "")
    if subject == "" then
        subject = Trim(tpl and tpl.name or "")
    end
    return {
        recipient = Trim(tpl and tpl.recipient or ""),
        subject = subject,
        money = math.max(0, math.floor(tonumber(tpl and tpl.money) or 0)),
        items = CopyItems(tpl and tpl.items),
    }
end

local function ListTemplates()
    local list = {}
    for idx, tpl in ipairs(SharedStore()) do
        tinsert(list, { shared = true, index = idx, data = tpl })
    end
    for idx, tpl in ipairs(CharStore()) do
        tinsert(list, { shared = false, index = idx, data = tpl })
    end
    return list
end

local function TemplateCount()
    return #SharedStore() + #CharStore()
end

local function SaveTemplate(draft, shared, origShared, origIndex)
    local clean = CloneTemplate(draft)
    if clean.subject == "" then
        clean.subject = (L["Template %d"]):format(TemplateCount() + 1)
    end

    if origIndex then
        if origShared == shared then
            local store = shared and SharedStore() or CharStore()
            store[origIndex] = clean
            return true
        end
        local oldStore = origShared and SharedStore() or CharStore()
        local newStore = shared and SharedStore() or CharStore()
        tremove(oldStore, origIndex)
        tinsert(newStore, clean)
        return true
    end

    local store = shared and SharedStore() or CharStore()
    tinsert(store, clean)
    return true
end

local function DeleteTemplate(shared, index)
    local store = shared and SharedStore() or CharStore()
    if store[index] then
        tremove(store, index)
        return true
    end
    return false
end

--------------------------------------------------------------------------------
-- 原生发件箱读写与一键应用模板
--------------------------------------------------------------------------------

local function MaxAttachments()
    return ATTACHMENTS_MAX_SEND or MAX_ATTACHMENTS
end

local function SetSendMoney(copper)
    copper = math.max(0, math.floor(tonumber(copper) or 0))
    if SendMailMoney and MoneyInputFrame_SetCopper then
        MoneyInputFrame_SetCopper(SendMailMoney, copper)
    elseif SendMailMoneyGold and SendMailMoneySilver and SendMailMoneyCopper then
        local g = floor(copper / 10000)
        local s = floor((copper % 10000) / 100)
        local c = copper % 100
        SendMailMoneyGold:SetText(g > 0 and tostring(g) or "")
        SendMailMoneySilver:SetText((g > 0 or s > 0) and tostring(s) or "")
        SendMailMoneyCopper:SetText((g > 0 or s > 0 or c > 0) and tostring(c) or "")
    elseif SetSendMailMoney then
        SetSendMailMoney(copper)
    end
end

local function GetSendMoney()
    if SendMailMoney and MoneyInputFrame_GetCopper then
        return MoneyInputFrame_GetCopper(SendMailMoney) or 0
    end
    if SendMailMoneyGold and SendMailMoneySilver and SendMailMoneyCopper then
        local g = tonumber(SendMailMoneyGold:GetText()) or 0
        local s = tonumber(SendMailMoneySilver:GetText()) or 0
        local c = tonumber(SendMailMoneyCopper:GetText()) or 0
        return g * 10000 + s * 100 + c
    end
    if GetSendMailMoney then
        return GetSendMailMoney() or 0
    end
    return 0
end

local function SendMailItemID(index)
    if GetSendMailItem then
        local name, itemID, _, count = GetSendMailItem(index)
        if type(itemID) == "number" and itemID > 0 then
            return itemID, count or 1
        end
        if name and GetSendMailItemLink then
            local link = GetSendMailItemLink(index)
            local parsed = link and tonumber(link:match("item:(%d+)"))
            if parsed then
                return parsed, count or 1
            end
        end
    end
    return nil, 0
end

local function CaptureCurrentMail()
    local recipient = SendMailNameEditBox and Trim(SendMailNameEditBox:GetText()) or ""
    local subject = SendMailSubjectEditBox and Trim(SendMailSubjectEditBox:GetText()) or ""
    local money = GetSendMoney()
    local items, byID = {}, {}
    for i = 1, MaxAttachments() do
        local itemID, count = SendMailItemID(i)
        if itemID then
            local existing = byID[itemID]
            if existing then
                existing.count = existing.count + (count or 1)
            else
                local entry = { itemID = itemID, count = count or 1 }
                byID[itemID] = entry
                tinsert(items, entry)
            end
        end
    end
    return {
        recipient = recipient,
        subject = subject,
        money = money,
        items = items,
    }
end

local function ClearCurrentAttachments()
    if not (GetSendMailItem and ClickSendMailItemButton) then
        return
    end
    for i = 1, MaxAttachments() do
        local name, itemID = GetSendMailItem(i)
        if name or itemID then
            ClickSendMailItemButton(i, true)
        end
    end
end

local function NextEmptyAttachmentSlot(startAt)
    local limit = MaxAttachments()
    for i = startAt or 1, limit do
        if not GetSendMailItem or not GetSendMailItem(i) then
            return i
        end
    end
    return nil
end

local function CollectBagSlots(itemID)
    local slots = {}
    if not (C_Container and C_Container.GetContainerNumSlots and C_Container.GetContainerItemInfo) then
        return slots
    end
    local maxBag = NUM_BAG_SLOTS or 4
    for bag = 0, maxBag do
        local numSlots = C_Container.GetContainerNumSlots(bag) or 0
        for slot = 1, numSlots do
            local info = C_Container.GetContainerItemInfo(bag, slot)
            if info and info.itemID == itemID and not info.isLocked and not info.isBound then
                tinsert(slots, { bag = bag, slot = slot, count = info.stackCount or 1 })
            end
        end
    end
    return slots
end

local function IsEquippedSlotBound(invSlot)
    if C_Item and C_Item.IsBound and ItemLocation and ItemLocation.CreateFromEquipmentSlot then
        local loc = ItemLocation:CreateFromEquipmentSlot(invSlot)
        if loc then
            local ok, bound = pcall(C_Item.IsBound, loc)
            if ok then
                return bound == true
            end
        end
    end
    return false
end

local function CollectEquippedSlots(itemID)
    local slots = {}
    if not GetInventoryItemID then
        return slots
    end
    for invSlot = 1, 19 do
        if GetInventoryItemID("player", invSlot) == itemID then
            local locked = IsInventoryItemLocked and IsInventoryItemLocked("player", invSlot)
            if not locked and not IsEquippedSlotBound(invSlot) then
                tinsert(slots, invSlot)
            end
        end
    end
    return slots
end

local function AttachSlot(bag, slot, targetSlot, splitAmount)
    if splitAmount then
        if not (C_Container and C_Container.SplitContainerItem) then
            return false
        end
        C_Container.SplitContainerItem(bag, slot, splitAmount)
    else
        if not (C_Container and C_Container.PickupContainerItem) then
            return false
        end
        C_Container.PickupContainerItem(bag, slot)
    end
    if ClickSendMailItemButton then
        ClickSendMailItemButton(targetSlot)
    end
    if ClearCursor then
        ClearCursor()
    end
    return true
end

local function AttachEquippedSlot(invSlot, targetSlot)
    if not PickupInventoryItem then
        return false
    end
    PickupInventoryItem(invSlot)
    if ClickSendMailItemButton then
        ClickSendMailItemButton(targetSlot)
    end
    if ClearCursor then
        ClearCursor()
    end
    return true
end

local function ItemDisplayName(itemID)
    local name = C_Item and C_Item.GetItemNameByID and C_Item.GetItemNameByID(itemID)
    if not name and C_Item and C_Item.GetItemInfo then
        name = C_Item.GetItemInfo(itemID)
    end
    if name then
        return name
    end
    if ns.RequestItem then
        ns.RequestItem(itemID)
    end
    return ("#%d"):format(itemID)
end

local function ApplyTemplate(tpl)
    if not tpl then
        return false
    end
    if InCombatLockdown and InCombatLockdown() then
        ns:Print(L["Cannot apply a mail template in combat."])
        return false
    end
    if ClearCursor then
        ClearCursor()
    end

    if tpl.recipient and tpl.recipient ~= "" and SendMailNameEditBox then
        SendMailNameEditBox:SetText(tpl.recipient)
        SendMailNameEditBox:ClearFocus()
    end
    if SendMailSubjectEditBox then
        SendMailSubjectEditBox:SetText(tpl.subject or "")
        SendMailSubjectEditBox:ClearFocus()
    end
    SetSendMoney(tpl.money or 0)

    ClearCurrentAttachments()

    local missing = {}
    local full = false
    local attachedSlots = 0
    local nextSlot = 1

    for _, entry in ipairs(tpl.items or {}) do
        local slots = CollectBagSlots(entry.itemID)
        local equipped = CollectEquippedSlots(entry.itemID)
        if entry.count == 0 then
            -- 放入背包和身上所有未绑定的该物品
            if #slots == 0 and #equipped == 0 then
                tinsert(missing, ItemDisplayName(entry.itemID))
            else
                for _, loc in ipairs(slots) do
                    local target = NextEmptyAttachmentSlot(nextSlot)
                    if not target then
                        full = true
                        break
                    end
                    if AttachSlot(loc.bag, loc.slot, target, nil) then
                        attachedSlots = attachedSlots + 1
                        nextSlot = target + 1
                    end
                end
                if not full then
                    for _, invSlot in ipairs(equipped) do
                        local target = NextEmptyAttachmentSlot(nextSlot)
                        if not target then
                            full = true
                            break
                        end
                        if AttachEquippedSlot(invSlot, target) then
                            attachedSlots = attachedSlots + 1
                            nextSlot = target + 1
                        end
                    end
                end
            end
        else
            -- 放入指定数量：优先从背包整组消耗（小堆优先），再拆堆，不够时再取身上穿戴的未绑定装备
            table.sort(slots, function(a, b) return a.count < b.count end)
            local need = entry.count
            for _, loc in ipairs(slots) do
                if need <= 0 then
                    break
                end
                local target = NextEmptyAttachmentSlot(nextSlot)
                if not target then
                    full = true
                    break
                end
                if loc.count <= need then
                    if AttachSlot(loc.bag, loc.slot, target, nil) then
                        need = need - loc.count
                        attachedSlots = attachedSlots + 1
                        nextSlot = target + 1
                    end
                else
                    if AttachSlot(loc.bag, loc.slot, target, need) then
                        need = 0
                        attachedSlots = attachedSlots + 1
                        nextSlot = target + 1
                    end
                end
            end
            if need > 0 and not full then
                for _, invSlot in ipairs(equipped) do
                    if need <= 0 then
                        break
                    end
                    local target = NextEmptyAttachmentSlot(nextSlot)
                    if not target then
                        full = true
                        break
                    end
                    if AttachEquippedSlot(invSlot, target) then
                        need = need - 1
                        attachedSlots = attachedSlots + 1
                        nextSlot = target + 1
                    end
                end
            end
            if need > 0 then
                tinsert(missing, ("%s x%d"):format(ItemDisplayName(entry.itemID), need))
            end
        end
    end

    if #missing > 0 then
        ns:Print(L["Template applied, missing items: %s"], table.concat(missing, ", "))
    elseif full then
        ns:Print(L["Template applied; attachments are full (12 max)."])
    else
        ns:Print(L["Applied mail template: %s"], TemplateTitle(tpl))
    end
    return true, attachedSlots, missing
end

--------------------------------------------------------------------------------
-- 金额格式化与小输入框辅助
--------------------------------------------------------------------------------

local function FormatMoneyText(copper)
    copper = math.max(0, math.floor(tonumber(copper) or 0))
    if copper == 0 then
        return ""
    end
    if GetMoneyString then
        return GetMoneyString(copper, true)
    end
    return tostring(copper)
end

local function CreateInput(parent, width, height, numeric, maxLetters)
    local box = CreateFrame("EditBox", nil, parent, "BackdropTemplate")
    box:SetSize(width or 120, height or 22)
    Theme:Skin(box, "panel", "line")
    box:SetFontObject(Theme.fonts.Small)
    box:SetTextInsets(6, 6, 0, 0)
    box:SetAutoFocus(false)
    if numeric then
        box:SetNumeric(true)
    end
    if maxLetters then
        box:SetMaxLetters(maxLetters)
    end
    box:SetScript("OnEscapePressed", box.ClearFocus)
    box:SetScript("OnEnterPressed", box.ClearFocus)
    box:SetScript("OnEditFocusGained", function(self)
        self:SetBackdropBorderColor(unpack(Theme.colors.goldDim))
    end)
    box:SetScript("OnEditFocusLost", function(self)
        self:SetBackdropBorderColor(unpack(Theme.colors.line))
    end)
    return box
end

--------------------------------------------------------------------------------
-- 收件人原生下拉菜单（WowStyle1DropdownTemplate）
--------------------------------------------------------------------------------

local function SelectRecipient(name)
    if SendMailNameEditBox then
        SendMailNameEditBox:SetText(name)
        SendMailNameEditBox:ClearFocus()
    end
end

-- 在菜单行右侧放一个一直显示的叉号，点它移除这一行（不会触发选中收件人）
local function AttachRemoveCross(description, onRemove)
    description:AddInitializer(function(row)
        local cross = MenuTemplates.AttachBasicButton(row, CROSS_SIZE, CROSS_SIZE)
        cross:SetPoint("RIGHT")
        local icon = cross:AttachTexture()
        icon:SetAllPoints()
        icon:SetTexture(MenuVariants.CancelButtonTexture)
        MenuTemplates.SetUtilityButtonTooltipText(cross, L["Remove"])
        MenuTemplates.SetUtilityButtonClickHandler(cross, onRemove)
        -- 行宽加上叉号的位置，名字不会被盖住
        local text = row.fontString
        return text:GetWidth() + CROSS_SIZE + 12, math.max(text:GetHeight(), CROSS_SIZE)
    end)
end

local function PopulateRecipientMenu(dropdown, root, onPick)
    RequestFriendList()
    local pick = onPick or SelectRecipient
    local alts, friends, bnet, recent = CollectRecipients()

    root:CreateTitle(L["My characters"])
    if #alts == 0 then
        local empty = root:CreateButton(Theme:Color(L["No other characters recorded yet"], "muted"), function() end)
        if empty and empty.SetEnabled then
            empty:SetEnabled(false)
        end
    else
        for _, alt in ipairs(alts) do
            local label = ClassColoredName(alt.name, alt.class)
            if alt.level and alt.level > 0 then
                label = label .. " " .. Theme:Color(("Lv.%d"):format(alt.level), "muted")
            end
            root:CreateButton(label, function()
                pick(alt.name)
            end)
        end
    end

    if #recent > 0 then
        root:CreateDivider()
        root:CreateTitle(L["Recent recipients"])
        for _, entry in ipairs(recent) do
            local row = root:CreateButton(entry.name, function()
                pick(entry.name)
            end)
            AttachRemoveCross(row, function()
                ForgetRecipient(entry.name)
                dropdown:GenerateMenu() -- 菜单开着时会就地刷新，不关闭
            end)
        end
    end

    root:CreateDivider()
    root:CreateTitle(L["Friends"])
    if #friends == 0 and #bnet == 0 then
        local empty = root:CreateButton(Theme:Color(L["No friends found"], "muted"), function() end)
        if empty and empty.SetEnabled then
            empty:SetEnabled(false)
        end
    else
        for _, friend in ipairs(friends) do
            local label = friend.name
            if friend.connected then
                label = Theme:Color(label, "green")
            end
            if friend.level and friend.level > 0 then
                label = label .. " " .. Theme:Color(("Lv.%d"):format(friend.level), "muted")
            end
            local btn = root:CreateButton(label, function()
                pick(friend.name)
            end)
            if btn and btn.SetTooltip and friend.notes and friend.notes ~= "" then
                btn:SetTooltip(function(tooltip)
                    tooltip:AddLine(friend.notes, 1, 1, 1, true)
                end)
            end
        end
        for _, bn in ipairs(bnet) do
            local label = Theme:Color(bn.name, "blue")
            if bn.accountName and bn.accountName ~= "" then
                label = label .. " " .. Theme:Color("(" .. bn.accountName .. ")", "muted")
            end
            root:CreateButton(label, function()
                pick(bn.name)
            end)
        end
    end

    root:CreateDivider()
    root:CreateButton(Theme:Color(L["Clear recipient"], "muted"), function()
        pick("")
    end)
end

local function CreateNativeRecipientDropdown(parent, onPick)
    local dropdown = CreateFrame("DropdownButton", nil, parent, DROPDOWN_TEMPLATE)
    dropdown:SetSize(22, 18)
    if dropdown.SetDefaultText then
        dropdown:SetDefaultText("")
    end
    if dropdown.OverrideText then
        dropdown:OverrideText("")
    end
    dropdown:SetupMenu(function(_, root)
        PopulateRecipientMenu(dropdown, root, function(name)
            (onPick or SelectRecipient)(name)
            if dropdown.OverrideText then
                dropdown:OverrideText("")
            end
        end)
    end)
    dropdown:HookScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:SetText(L["Pick recipient"], 1, 0.82, 0)
        GameTooltip:AddLine(L["Choose one of your characters, a recent recipient or a friend"], 1, 1, 1, true)
        GameTooltip:Show()
    end)
    dropdown:HookScript("OnLeave", GameTooltip_Hide)
    return dropdown
end

local function EnsureRecipientButton()
    if recipientButton or not SendMailNameEditBox then
        return recipientButton
    end
    local dropdown = CreateNativeRecipientDropdown(SendMailFrame or SendMailNameEditBox:GetParent(), SelectRecipient)
    -- 贴在收件人输入框右内侧，不占右侧邮资区域
    dropdown:SetPoint("RIGHT", SendMailNameEditBox, "RIGHT", -1, 0)
    dropdown:SetFrameLevel((SendMailNameEditBox:GetFrameLevel() or 1) + 5)
    recipientButton = dropdown
    return recipientButton
end

--------------------------------------------------------------------------------
-- 右侧停靠模板面板（列表视图 + 编辑视图）
--------------------------------------------------------------------------------

local RefreshPanel

local function SummarizeTemplate(tpl)
    local parts = {}
    if tpl.recipient and tpl.recipient ~= "" then
        tinsert(parts, L["To: "] .. tpl.recipient)
    end
    if tpl.money and tpl.money > 0 then
        tinsert(parts, FormatMoneyText(tpl.money))
    end
    local itemCount = #(tpl.items or {})
    if itemCount > 0 then
        tinsert(parts, (L["%d item(s)"]):format(itemCount))
    end
    if #parts == 0 then
        return L["Empty template"]
    end
    return table.concat(parts, " · ")
end

local function BeginEdit(entry, prefill)
    if entry then
        editing = {
            isNew = false,
            origShared = entry.shared,
            origIndex = entry.index,
            shared = entry.shared,
            draft = CloneTemplate(entry.data),
        }
    else
        editing = {
            isNew = true,
            shared = true,
            draft = CloneTemplate(prefill),
        }
    end
    RefreshPanel()
end

local SyncDraftFromInputs

local function AcceptCursorItem()
    if not (editing and GetCursorInfo) then
        return false
    end
    local kind, itemID = GetCursorInfo()
    if kind ~= "item" or type(itemID) ~= "number" or itemID <= 0 then
        return false
    end
    if ClearCursor then
        ClearCursor()
    end
    SyncDraftFromInputs() -- 刷新会用草稿重填输入框，先收下还没保存的文字
    for _, item in ipairs(editing.draft.items) do
        if item.itemID == itemID then
            RefreshPanel()
            return true
        end
    end
    if #editing.draft.items >= MAX_ATTACHMENTS then
        ns:Print(L["A template can hold at most 12 item types."])
        return false
    end
    tinsert(editing.draft.items, { itemID = itemID, count = 0 })
    RefreshPanel()
    return true
end

SyncDraftFromInputs = function()
    if not (editing and panel and panel.editor) then
        return
    end
    local ed = panel.editor
    editing.draft.recipient = Trim(ed.recipientBox:GetText())
    editing.draft.subject = Trim(ed.subjectBox:GetText())
    local g = tonumber(ed.goldBox:GetText()) or 0
    local s = tonumber(ed.silverBox:GetText()) or 0
    local c = tonumber(ed.copperBox:GetText()) or 0
    editing.draft.money = math.max(0, g * 10000 + s * 100 + c)
end

local function EnsurePanel()
    if panel then
        return panel
    end
    local frame = UI:Panel(SendMailFrame or UIParent, "window", "line")
    frame:SetSize(PANEL_WIDTH, PANEL_HEIGHT)
    frame.dockHeight = PANEL_HEIGHT
    frame:SetFrameStrata("HIGH")
    UI:Dockable(frame, ns:GetModuleSettings(Module), 4)

    -- 顶栏
    local header = CreateFrame("Frame", nil, frame)
    header:SetPoint("TOPLEFT", 10, -8)
    header:SetPoint("TOPRIGHT", -10, -8)
    header:SetHeight(24)
    frame.title = UI:Text(header, "Heading", L["Mail templates"])
    frame.title:SetPoint("LEFT", 0, 0)
    frame.countText = UI:Text(header, "Muted", "")
    frame.countText:SetPoint("LEFT", frame.title, "RIGHT", 6, 0)

    local divider = frame:CreateTexture(nil, "ARTWORK")
    divider:SetPoint("TOPLEFT", 10, -36)
    divider:SetPoint("TOPRIGHT", -10, -36)
    divider:SetHeight(1)
    Theme:Paint(divider, "lineSoft")

    -- 列表视图容器（可滚动，不设模板上限）
    local listView = CreateFrame("Frame", nil, frame)
    listView:SetPoint("TOPLEFT", 10, -44)
    listView:SetPoint("BOTTOMRIGHT", -10, 10)
    frame.listView = listView

    local listScroll = UI:ScrollArea(listView)
    listScroll:SetPoint("TOPLEFT", 0, 0)
    listScroll:SetPoint("BOTTOMRIGHT", -10, 32)
    frame.listScroll = listScroll

    frame.emptyHint = UI:Text(listScroll.child, "Muted",
        L["No templates yet. Fill out the mail form or click New to save one."])
    frame.emptyHint:SetPoint("TOPLEFT", 4, -8)
    frame.emptyHint:SetPoint("TOPRIGHT", -4, -8)
    frame.emptyHint:SetWordWrap(true)

    local btnSaveCurrent = UI:Button(listView, L["Save current mail"], 124, 24, "primary")
    btnSaveCurrent:SetPoint("BOTTOMLEFT", 0, 0)
    btnSaveCurrent:SetScript("OnClick", function()
        BeginEdit(nil, CaptureCurrentMail())
    end)
    frame.btnSaveCurrent = btnSaveCurrent

    local btnNew = UI:Button(listView, L["New template"], 124, 24)
    btnNew:SetPoint("BOTTOMRIGHT", 0, 0)
    btnNew:SetScript("OnClick", function()
        BeginEdit(nil, nil)
    end)
    frame.btnNew = btnNew

    -- 编辑视图容器（邮件标题即模板名称）
    local editor = CreateFrame("Frame", nil, frame)
    editor:SetPoint("TOPLEFT", 10, -42)
    editor:SetPoint("BOTTOMRIGHT", -10, 10)
    editor:Hide()
    frame.editor = editor

    local y = 0
    local subLabel = UI:Text(editor, "Small", L["Subject"])
    subLabel:SetPoint("TOPLEFT", 0, y)
    editor.subjectBox = CreateInput(editor, PANEL_WIDTH - 20, 22, false, 64)
    editor.subjectBox:SetPoint("TOPLEFT", 0, y - 15)
    y = y - 42

    local scopeLabel = UI:Text(editor, "Small", L["Scope"])
    scopeLabel:SetPoint("TOPLEFT", 0, y)
    editor.scope = UI:Segmented(editor, {
        { id = "shared", label = L["Account shared"] },
        { id = "char", label = L["This character"] },
    }, function(id)
        if editing then
            editing.shared = (id == "shared")
        end
    end, 126)
    editor.scope:SetPoint("TOPLEFT", 0, y - 15)
    y = y - 44

    local recLabel = UI:Text(editor, "Small", L["Recipient (optional)"])
    recLabel:SetPoint("TOPLEFT", 0, y)
    editor.recipientBox = CreateInput(editor, PANEL_WIDTH - 20, 22, false, 64)
    editor.recipientBox:SetTextInsets(6, 26, 0, 0)
    editor.recipientBox:SetPoint("TOPLEFT", 0, y - 15)
    local recPick = CreateNativeRecipientDropdown(editor, function(name)
        editor.recipientBox:SetText(name)
        editor.recipientBox:ClearFocus()
    end)
    recPick:SetPoint("RIGHT", editor.recipientBox, "RIGHT", -2, 0)
    recPick:SetFrameLevel((editor.recipientBox:GetFrameLevel() or 1) + 5)
    y = y - 42

    local moneyLabel = UI:Text(editor, "Small", L["Money"])
    moneyLabel:SetPoint("TOPLEFT", 0, y)
    editor.goldBox = CreateInput(editor, 66, 22, true, 6)
    editor.goldBox:SetPoint("TOPLEFT", 0, y - 15)
    local gText = UI:Text(editor, "Muted", L["g"])
    gText:SetPoint("LEFT", editor.goldBox, "RIGHT", 3, 0)

    editor.silverBox = CreateInput(editor, 40, 22, true, 2)
    editor.silverBox:SetPoint("LEFT", gText, "RIGHT", 8, 0)
    local sText = UI:Text(editor, "Muted", L["s"])
    sText:SetPoint("LEFT", editor.silverBox, "RIGHT", 3, 0)

    editor.copperBox = CreateInput(editor, 40, 22, true, 2)
    editor.copperBox:SetPoint("LEFT", sText, "RIGHT", 8, 0)
    local cText = UI:Text(editor, "Muted", L["c"])
    cText:SetPoint("LEFT", editor.copperBox, "RIGHT", 3, 0)
    y = y - 42

    local itemsHeader = UI:Text(editor, "Small", L["Items (0 = all)"])
    itemsHeader:SetPoint("TOPLEFT", 0, y)
    local grabBtn = UI:Button(editor, L["Read attachments"], 92, 18)
    grabBtn:SetPoint("TOPRIGHT", 0, y + 2)
    grabBtn:SetScript("OnClick", function()
        if not editing then
            return
        end
        SyncDraftFromInputs()
        local snap = CaptureCurrentMail()
        editing.draft.items = snap.items
        RefreshPanel()
    end)
    y = y - 20

    -- 物品拖放与滚动区
    local dropBox = UI:Panel(editor, "panel", "lineSoft")
    dropBox:SetPoint("TOPLEFT", 0, y)
    dropBox:SetPoint("BOTTOMRIGHT", 0, 32)
    dropBox:EnableMouse(true)
    dropBox:SetScript("OnReceiveDrag", AcceptCursorItem)
    dropBox:SetScript("OnMouseUp", function() AcceptCursorItem() end)
    editor.dropBox = dropBox

    local scroll = UI:ScrollArea(dropBox)
    scroll:SetPoint("TOPLEFT", 4, -4)
    scroll:SetPoint("BOTTOMRIGHT", -14, 4)
    editor.scroll = scroll
    editor.dropHint = UI:Text(scroll.child, "Muted", L["Drag bag items here, or click Read attachments."])
    editor.dropHint:SetPoint("TOPLEFT", 4, -6)
    editor.dropHint:SetPoint("TOPRIGHT", -4, -6)
    editor.dropHint:SetWordWrap(true)

    local saveBtn = UI:Button(editor, L["Save"], 124, 24, "primary")
    saveBtn:SetPoint("BOTTOMLEFT", 0, 0)
    saveBtn:SetScript("OnClick", function()
        if not editing then
            return
        end
        SyncDraftFromInputs()
        local ok, err = SaveTemplate(editing.draft, editing.shared, editing.origShared, editing.origIndex)
        if not ok then
            ns:Print(err)
            return
        end
        editing = nil
        RefreshPanel()
    end)
    editor.saveBtn = saveBtn

    local cancelBtn = UI:Button(editor, L["Cancel"], 124, 24)
    cancelBtn:SetPoint("BOTTOMRIGHT", 0, 0)
    cancelBtn:SetScript("OnClick", function()
        editing = nil
        RefreshPanel()
    end)
    editor.cancelBtn = cancelBtn

    panel = frame
    return panel
end

local function CardAt(index)
    local card = cardPool[index]
    if card then
        return card
    end
    card = UI:Panel(panel.listScroll.child, "panel", "lineSoft")
    card:SetHeight(58)
    card:EnableMouse(true)

    card.nameText = UI:Text(card, "Body", "")
    card.nameText:SetPoint("TOPLEFT", 8, -7)
    card.nameText:SetPoint("RIGHT", -96, 0)
    card.nameText:SetWordWrap(false)

    card.scopeText = UI:Text(card, "Muted", "")
    card.scopeText:SetPoint("TOPLEFT", 8, -25)

    card.summaryText = UI:Text(card, "Small", "")
    card.summaryText:SetPoint("TOPLEFT", 8, -40)
    card.summaryText:SetPoint("RIGHT", -8, 0)
    card.summaryText:SetWordWrap(false)

    card.applyBtn = UI:Button(card, L["Apply"], 46, 20, "primary")
    card.applyBtn:SetPoint("TOPRIGHT", -50, -6)

    card.editBtn = UI:Button(card, L["Edit"], 42, 20)
    card.editBtn:SetPoint("TOPRIGHT", -6, -6)

    card.delBtn = UI:CloseButton(card, nil, 16)
    card.delBtn:SetPoint("BOTTOMRIGHT", -4, 4)

    card:SetScript("OnEnter", function(self)
        self:SetBackdropBorderColor(unpack(Theme.colors.goldDim))
    end)
    card:SetScript("OnLeave", function(self)
        self:SetBackdropBorderColor(unpack(Theme.colors.lineSoft))
    end)

    cardPool[index] = card
    return card
end

local function ItemRowAt(index)
    local row = itemRowPool[index]
    if row then
        return row
    end
    row = CreateFrame("Frame", nil, panel.editor.scroll.child)
    row:SetHeight(24)

    row.icon = row:CreateTexture(nil, "ARTWORK")
    row.icon:SetSize(18, 18)
    row.icon:SetPoint("LEFT", 2, 0)
    row.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)

    row.name = UI:Text(row, "Small", "")
    row.name:SetPoint("LEFT", row.icon, "RIGHT", 6, 0)
    row.name:SetPoint("RIGHT", -86, 0)
    row.name:SetWordWrap(false)

    row.countBox = CreateInput(row, 40, 20, true, 4)
    row.countBox:SetPoint("RIGHT", -44, 0)

    row.allBtn = UI:Button(row, L["All"], 24, 20)
    row.allBtn:SetPoint("RIGHT", -18, 0)

    row.removeBtn = UI:CloseButton(row, nil, 16)
    row.removeBtn:SetPoint("RIGHT", 0, 0)

    itemRowPool[index] = row
    return row
end

RefreshPanel = function()
    if not panel then
        return
    end
    local count = TemplateCount()
    panel.countText:SetText(count > 0 and ("(%d)"):format(count) or "")

    if editing then
        panel.title:SetText(editing.isNew and L["New template"] or L["Edit template"])
        panel.listView:Hide()
        panel.editor:Show()

        local ed = panel.editor
        local draft = editing.draft
        ed.subjectBox:SetText(draft.subject or "")
        ed.scope:Select(editing.shared and "shared" or "char")
        ed.recipientBox:SetText(draft.recipient or "")

        local copper = draft.money or 0
        local g = floor(copper / 10000)
        local s = floor((copper % 10000) / 100)
        local c = copper % 100
        ed.goldBox:SetText(g > 0 and tostring(g) or "")
        ed.silverBox:SetText(s > 0 and tostring(s) or "")
        ed.copperBox:SetText(c > 0 and tostring(c) or "")

        local items = draft.items or {}
        ed.dropHint:SetShown(#items == 0)
        local y = 2
        for idx, item in ipairs(items) do
            local row = ItemRowAt(idx)
            row:ClearAllPoints()
            row:SetPoint("TOPLEFT", 2, -y)
            row:SetPoint("RIGHT", -2, 0)
            local tex = C_Item and C_Item.GetItemIconByID and C_Item.GetItemIconByID(item.itemID)
            row.icon:SetTexture(tex or "Interface\\Icons\\INV_Misc_QuestionMark")
            row.name:SetText(ItemDisplayName(item.itemID))
            -- 行是复用的：先摘掉上一次的回调，否则填数量时会写进原来那件物品
            row.countBox:SetScript("OnTextChanged", nil)
            row.countBox:SetText(item.count > 0 and tostring(item.count) or "")
            row.countBox:SetScript("OnTextChanged", function(self)
                item.count = math.max(0, math.floor(tonumber(self:GetText()) or 0))
            end)
            row.allBtn:SetSelected(item.count == 0)
            row.allBtn:SetScript("OnClick", function()
                item.count = 0
                row.countBox:SetText("")
                row.allBtn:SetSelected(true)
            end)
            row.removeBtn:SetScript("OnClick", function()
                SyncDraftFromInputs()
                tremove(draft.items, idx)
                RefreshPanel()
            end)
            row:Show()
            y = y + 26
        end
        for idx = #items + 1, #itemRowPool do
            itemRowPool[idx]:Hide()
        end
        ed.scroll:SetContentHeight(math.max(y + 8, 60))
        return
    end

    panel.title:SetText(L["Mail templates"])
    panel.editor:Hide()
    panel.listView:Show()

    local list = ListTemplates()
    panel.emptyHint:SetShown(#list == 0)
    local y = 0
    for idx, entry in ipairs(list) do
        local card = CardAt(idx)
        local title = TemplateTitle(entry.data)
        card:ClearAllPoints()
        card:SetPoint("TOPLEFT", 0, -y)
        card:SetPoint("TOPRIGHT", 0, -y)
        card.nameText:SetText(title)
        card.scopeText:SetText(entry.shared
            and Theme:Color(L["Account shared"], "gold")
            or Theme:Color(L["This character"], "muted"))
        card.summaryText:SetText(SummarizeTemplate(entry.data))
        card.applyBtn:SetScript("OnClick", function()
            ApplyTemplate(entry.data)
        end)
        card.editBtn:SetScript("OnClick", function()
            BeginEdit(entry)
        end)
        card.delBtn:SetScript("OnClick", function()
            UI:Confirm(
                (L["Delete mail template \"%s\"?"]):format(title),
                L["Delete"], L["Cancel"],
                function()
                    DeleteTemplate(entry.shared, entry.index)
                    RefreshPanel()
                end
            )
        end)
        card:Show()
        y = y + 64
    end
    for idx = #list + 1, #cardPool do
        cardPool[idx]:Hide()
    end
    panel.listScroll:SetContentHeight(math.max(y, 60))
end

local function UpdateVisibility()
    local show = Module.enabled and SendMailFrame and SendMailFrame:IsVisible()
    if show then
        EnsureRecipientButton()
        EnsurePanel()
        if recipientButton then
            recipientButton:Show()
        end
        if panel then
            if MailFrame then
                panel:Dock(MailFrame)
            end
            RefreshPanel()
            panel:Show()
        end
    else
        if recipientButton then
            recipientButton:Hide()
        end
        if panel then
            editing = nil
            panel:Hide()
        end
    end
end

local function HookSendMail()
    if hooked or not SendMailFrame then
        return
    end
    hooked = true
    SendMailFrame:HookScript("OnShow", UpdateVisibility)
    SendMailFrame:HookScript("OnHide", UpdateVisibility)
end

-- 寄信成功时暴雪会先清空输入框，所以在寄出那一刻记下名字，收到成功事件再存
local function HookSendAction()
    if sendHooked or not SendMail then
        return
    end
    sendHooked = true
    hooksecurefunc("SendMail", function(recipient)
        pendingRecipient = Module.enabled and recipient or nil
    end)
end

local function OnMailSent()
    local name = pendingRecipient
    pendingRecipient = nil
    if name then
        RememberRecipient(name)
    end
end

local function OnMailFailed()
    pendingRecipient = nil
end

local function OnMailShow()
    RecordSelf()
    RequestFriendList()
    HookSendMail()
    UpdateVisibility()
end

local function OnMailClosed()
    UpdateVisibility()
end

local function OnFriendListUpdate()
    if recipientButton and recipientButton.GenerateMenu and recipientButton:IsVisible() then
        recipientButton:GenerateMenu()
    end
end

local function OnPlayerLevelUp()
    RecordSelf()
end

local function OnItemLoaded()
    if panel and panel:IsVisible() and editing then
        SyncDraftFromInputs()
        RefreshPanel()
    end
end

--------------------------------------------------------------------------------
-- 生命周期与导出（供测试调用）
--------------------------------------------------------------------------------

function Module:OnEnable()
    RecordSelf()
    HookSendMail()
    HookSendAction()
    ns:RegisterEvent("MAIL_SHOW", OnMailShow)
    ns:RegisterEvent("MAIL_SEND_SUCCESS", OnMailSent)
    ns:RegisterEvent("MAIL_FAILED", OnMailFailed)
    ns:RegisterEvent("MAIL_CLOSED", OnMailClosed)
    ns:RegisterEvent("FRIENDLIST_UPDATE", OnFriendListUpdate)
    ns:RegisterEvent("PLAYER_LEVEL_UP", OnPlayerLevelUp)
    if ns.OnItemLoaded then
        ns.OnItemLoaded(OnItemLoaded)
    end
    UpdateVisibility()
end

function Module:OnDisable()
    pendingRecipient = nil
    ns:UnregisterEvent("MAIL_SHOW", OnMailShow)
    ns:UnregisterEvent("MAIL_SEND_SUCCESS", OnMailSent)
    ns:UnregisterEvent("MAIL_FAILED", OnMailFailed)
    ns:UnregisterEvent("MAIL_CLOSED", OnMailClosed)
    ns:UnregisterEvent("FRIENDLIST_UPDATE", OnFriendListUpdate)
    ns:UnregisterEvent("PLAYER_LEVEL_UP", OnPlayerLevelUp)
    UpdateVisibility()
end

Module.PlayerFullName = PlayerFullName
Module.NormalizeCharacterName = NormalizeCharacterName
Module.RecordSelf = RecordSelf
Module.CollectRecipients = CollectRecipients
Module.ListTemplates = ListTemplates
Module.SaveTemplate = SaveTemplate
Module.DeleteTemplate = DeleteTemplate
Module.CaptureCurrentMail = CaptureCurrentMail
Module.ApplyTemplate = ApplyTemplate
Module.UpdateVisibility = UpdateVisibility
Module.GetPanel = function() return panel end
Module.GetRecipientButton = function() return recipientButton end
Module.BeginEdit = BeginEdit
Module.AcceptCursorItem = AcceptCursorItem
Module.OnItemLoaded = OnItemLoaded
Module.GetDraft = function() return editing and editing.draft end
