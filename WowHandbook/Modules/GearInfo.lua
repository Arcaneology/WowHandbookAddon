local ADDON_NAME, ns = ...

-- 装备信息：在角色面板身上每件装备的图标上标出装等（右上）与耐久度百分比（底部，满耐久不显示）。
-- 按住 Alt 弹出的备选装备栏里，每件备选装备也标装等。
-- 只在角色面板打开时刷新；耐久度按剩余比例分绿、黄、红。
local Module = ns:NewModule("GearInfo", {})

local Theme = ns.Theme

-- 衬衣与战袍没有装等意义，不标
local SLOTS = {
    "Head", "Neck", "Shoulder", "Back", "Chest", "Wrist", "Hands", "Waist", "Legs", "Feet",
    "Finger0", "Finger1", "Trinket0", "Trinket1", "MainHand", "SecondaryHand", "Ranged",
}

local overlays = {} -- [槽位按钮] = 覆盖层
local hooked = false
local flyoutHooked = false

local function DurabilityColor(percent)
    if percent > 50 then
        return "green"
    elseif percent > 20 then
        return "gold"
    end
    return "red"
end
Module.DurabilityColor = DurabilityColor -- 供测试使用

local function LevelOf(link)
    if not link then
        return nil
    end
    local getLevel = (C_Item and C_Item.GetDetailedItemLevelInfo) or GetDetailedItemLevelInfo
    return getLevel and getLevel(link)
end

local function ItemLevel(slotID)
    return LevelOf(GetInventoryItemLink("player", slotID))
end

-- 弹出栏按钮的 location 是打包过的数字：身上、背包或银行里的一格
local function LocationLink(location)
    local bags, player, bag, slot
    if EquipmentManager_GetLocationData then
        local data = EquipmentManager_GetLocationData(location)
        bags, player, bag, slot = data.isBags, data.isPlayer or data.isBank, data.bag, data.slot
    elseif EquipmentManager_UnpackLocation then
        local isPlayer, isBank, isBags, unpackedSlot, unpackedBag = EquipmentManager_UnpackLocation(location)
        bags, player, bag, slot = isBags, isPlayer or isBank, unpackedBag, unpackedSlot
    end
    if bags then
        return C_Container.GetContainerItemLink(bag, slot)
    elseif player then
        return GetInventoryItemLink("player", slot)
    end
end

local function Overlay(button)
    local overlay = overlays[button]
    if not overlay then
        overlay = CreateFrame("Frame", nil, button)
        overlay:SetAllPoints()
        overlay:SetFrameLevel(button:GetFrameLevel() + 5)
        overlay.level = overlay:CreateFontString(nil, "OVERLAY", Theme.fonts.IconValue:GetName())
        overlay.level:SetPoint("TOPRIGHT", -2, -2)
        overlay.durability = overlay:CreateFontString(nil, "OVERLAY", Theme.fonts.IconValue:GetName())
        overlay.durability:SetPoint("BOTTOM", 0, 2)
        overlays[button] = overlay
    end
    return overlay
end

local function OnFlyoutButton(button)
    local location = button.location
    local level
    -- “放回背包”等特殊按钮没有物品
    if Module.enabled and location
        and not (EQUIPMENTFLYOUT_FIRST_SPECIAL_LOCATION and location >= EQUIPMENTFLYOUT_FIRST_SPECIAL_LOCATION) then
        level = LevelOf(LocationLink(location))
    end
    local overlay = overlays[button]
    if level then
        overlay = Overlay(button)
        overlay.level:SetText(tostring(level))
        overlay.durability:SetText("")
        overlay:Show()
    elseif overlay then
        overlay:Hide()
    end
end

local function Refresh()
    if not (Module.enabled and CharacterFrame and CharacterFrame:IsShown()) then
        return
    end
    for _, slot in ipairs(SLOTS) do
        local button = _G["Character" .. slot .. "Slot"]
        if button then
            local slotID = button:GetID()
            local overlay = Overlay(button)
            local level = ItemLevel(slotID)
            overlay.level:SetText(level and tostring(level) or "")
            local current, maximum = GetInventoryItemDurability(slotID)
            if level and current and maximum and maximum > 0 and current < maximum then
                local percent = math.floor(current / maximum * 100)
                overlay.durability:SetText(percent .. "%")
                overlay.durability:SetTextColor(unpack(Theme.colors[DurabilityColor(percent)]))
            else
                overlay.durability:SetText("")
            end
            overlay:Show()
        end
    end
end
Module.Refresh = Refresh

local EVENTS = { "PLAYER_EQUIPMENT_CHANGED", "UPDATE_INVENTORY_DURABILITY", "GET_ITEM_INFO_RECEIVED" }

function Module:OnEnable()
    if CharacterFrame and not hooked then
        hooked = true
        CharacterFrame:HookScript("OnShow", Refresh)
    end
    if EquipmentFlyout_DisplayButton and not flyoutHooked then
        flyoutHooked = true
        hooksecurefunc("EquipmentFlyout_DisplayButton", OnFlyoutButton)
    end
    for _, event in ipairs(EVENTS) do
        ns:RegisterEvent(event, Refresh)
    end
    Refresh()
end

function Module:OnDisable()
    for _, event in ipairs(EVENTS) do
        ns:UnregisterEvent(event, Refresh)
    end
    for _, overlay in pairs(overlays) do
        overlay:Hide()
    end
end
