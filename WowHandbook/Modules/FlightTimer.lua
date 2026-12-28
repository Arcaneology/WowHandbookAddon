local ADDON_NAME, ns = ...
local L = ns.L

-- 飞行计时器：坐上狮鹫/双足飞龙后显示目的地与剩余飞行时间；
-- 未飞过的航段按飞行网络（Data/FlightPaths.lua）最短路径长度除以约 30 码/秒估算（带 ≈），
-- 飞过的航段自动记录实测耗时（存账号存档 ns.db.flightTimes），下次起飞直接以实测为准。
-- 预计飞行时间超过阈值且已开启连连看小游戏模块时，在计时条下方展开一行轻提示询问是否开玩；
-- 落地时计时条自动收起，不会打断正在进行的小游戏。
local Module = ns:NewModule("FlightTimer", {
    promptGame = true,
    promptMinSeconds = 30,
    locked = false,
    scale = 1,
})

local Theme = ns.Theme
local DEFAULT_SPEED = 30
local BOARD_WINDOW = 10
local MIN_RECORD_SECS = 5
local MAX_RECORD_SECS = 3600
local BAR_WIDTH = 356
local BAR_HEIGHT = 60
local PROMPT_BASE_HEIGHT = 38
local TICK_INTERVAL = 0.25

local frame, ticker, hooked, tooltipHooked, landingHooked
local edgesByNode -- [fromID] = { { toID, length }, ... }
local nameToNodes -- [lowerEnglishName] = { nodeID, ... }
local taxiState = {
    known = {},      -- [nodeID] = true
    slotToNode = {}, -- [slotIndex] = nodeID
    slotToName = {}, -- [slotIndex] = localizedName
    currentID = nil,
    currentName = nil,
}
local activeFlight -- { fromID, toID, fromName, toName, direct, askedAt, startTime, duration, measured, lastShown, promptDismissed }
local listeners = {} -- 外部界面（如连连看小窗）订阅剩余时间变化

--------------------------------------------------------------------------------
-- 飞行网络与耗时估算
--------------------------------------------------------------------------------

local function FlightData()
    return ns.Data and ns.Data.flightPaths
end

local function EnsureGraph()
    if edgesByNode then
        return
    end
    edgesByNode, nameToNodes = {}, {}
    local data = FlightData()
    if not data then
        return
    end
    for id, info in pairs(data.nodes or {}) do
        local key = type(info[1]) == "string" and info[1]:lower() or ""
        if key ~= "" then
            nameToNodes[key] = nameToNodes[key] or {}
            tinsert(nameToNodes[key], id)
        end
    end
    for src, list in pairs(data.edges or {}) do
        edgesByNode[src] = list
    end
end

local function PlayerFactionBit()
    local faction = UnitFactionGroup and UnitFactionGroup("player")
    if faction == "Horde" then
        return 2
    end
    if faction == "Alliance" then
        return 1
    end
    return 3
end

local function NodeUsable(nodeID, factionBit)
    local data = FlightData()
    local node = data and data.nodes and data.nodes[nodeID]
    if not node then
        return false
    end
    local mask = node[3] or 3
    if factionBit == 1 then
        return mask == 1 or mask == 3
    end
    if factionBit == 2 then
        return mask == 2 or mask == 3
    end
    return true
end

local function MatchNodeByName(name, factionBit)
    if type(name) ~= "string" or name == "" then
        return nil
    end
    EnsureGraph()
    local list = nameToNodes and nameToNodes[name:lower()]
    if not list then
        return nil
    end
    for _, id in ipairs(list) do
        if NodeUsable(id, factionBit) then
            return id
        end
    end
    return list[1]
end

local function SavedTimes()
    ns.db.flightTimes = ns.db.flightTimes or {}
    return ns.db.flightTimes
end

local function LegKey(fromID, toID)
    return tostring(fromID) .. "|" .. tostring(toID)
end

local function RouteKey(fromID, toID)
    return tostring(fromID) .. ">" .. tostring(toID)
end

local function NameRouteKey(fromName, toName)
    return "n:" .. tostring(fromName) .. ">" .. tostring(toName)
end

-- 参考 OpenMap 的最短航线算法：Dijkstra 按航段长度求最短路；优先只走已解锁飞行点
local function ShortestPath(fromID, toID, factionBit, knownMap, knownOnly)
    EnsureGraph()
    if not (fromID and toID and edgesByNode) then
        return nil
    end
    if fromID == toID then
        return {}
    end
    local dist = { [fromID] = 0 }
    local prev, viaLen, done = {}, {}, {}
    while true do
        local best, bestDist
        for id, d in pairs(dist) do
            if not done[id] and (not bestDist or d < bestDist) then
                best, bestDist = id, d
            end
        end
        if not best then
            return nil
        end
        if best == toID then
            break
        end
        done[best] = true
        for _, edge in ipairs(edgesByNode[best] or {}) do
            local nxt, length = edge[1], edge[2]
            local allowed = NodeUsable(nxt, factionBit)
                and (not knownOnly or (knownMap and knownMap[nxt]) or nxt == toID)
            if allowed then
                local nd = bestDist + length
                if not dist[nxt] or nd < dist[nxt] then
                    dist[nxt], prev[nxt], viaLen[nxt] = nd, best, length
                end
            end
        end
    end
    local legs = {}
    local cur = toID
    while cur ~= fromID do
        local p = prev[cur]
        if not p then
            return nil
        end
        tinsert(legs, 1, { p, cur, viaLen[cur] })
        cur = p
    end
    return legs
end

-- 估算飞行秒数：返回 seconds, isMeasured（nil 表示无法估算）
function Module.EstimateDuration(fromID, toID, fromName, toName, factionBit, knownMap)
    local times = ns.db and ns.db.flightTimes or {}
    factionBit = factionBit or PlayerFactionBit()
    fromID = fromID or MatchNodeByName(fromName, factionBit)
    toID = toID or MatchNodeByName(toName, factionBit)

    if fromID and toID then
        local directSaved = times[LegKey(fromID, toID)]
        if directSaved and directSaved > 0 then
            return directSaved, true
        end
        local routeSaved = times[RouteKey(fromID, toID)]
        if routeSaved and routeSaved > 0 then
            return routeSaved, true
        end
        local legs = ShortestPath(fromID, toID, factionBit, knownMap, true)
            or ShortestPath(fromID, toID, factionBit, knownMap, false)
        if legs and #legs > 0 then
            local data = FlightData()
            local speed = (data and data.speed) or DEFAULT_SPEED
            local total, allMeasured = 0, true
            for _, leg in ipairs(legs) do
                local saved = times[LegKey(leg[1], leg[2])]
                if saved and saved > 0 then
                    total = total + saved
                else
                    total = total + leg[3] / speed
                    allMeasured = false
                end
            end
            return math.max(1, math.floor(total + 0.5)), allMeasured
        end
    end

    if fromName and toName then
        local byName = times[NameRouteKey(fromName, toName)]
        if byName and byName > 0 then
            return byName, true
        end
    end
    return nil, false
end

-- 注意：Lua 的 [...] 按单字节匹配，绝不能把中文逗号放进字符集（否则会劈断含 0xEF/0xBC/0x8C 字节的汉字，如“行”）
local function ShortNodeName(name)
    if type(name) ~= "string" or name == "" then
        return L["In flight"]
    end
    local pos = name:find(",", 1, true)
    local cnPos = name:find("，", 1, true)
    if cnPos and (not pos or cnPos < pos) then
        pos = cnPos
    end
    if pos then
        return strtrim(name:sub(1, pos - 1))
    end
    return strtrim(name)
end
Module.ShortNodeName = ShortNodeName

local function FormatClock(seconds)
    seconds = math.max(0, math.floor(seconds + 0.5))
    return ("%d:%02d"):format(math.floor(seconds / 60), seconds % 60)
end

local function FormatDurationPhrase(seconds)
    seconds = math.max(0, math.floor(seconds + 0.5))
    local mins = math.floor(seconds / 60)
    local secs = seconds % 60
    if mins > 0 and secs > 0 then
        return L["%dm %ds"]:format(mins, secs)
    elseif mins > 0 then
        return L["%dm"]:format(mins)
    end
    return L["%ds"]:format(secs)
end

--------------------------------------------------------------------------------
-- 外部监听（供连连看小窗同步显示剩余飞行时间）
--------------------------------------------------------------------------------

function Module:OnFlightUpdate(listener)
    tinsert(listeners, listener)
end

function Module:GetRemaining()
    if not (activeFlight and activeFlight.startTime) then
        return nil
    end
    local elapsed = math.max(0, GetTime() - activeFlight.startTime)
    local duration = activeFlight.duration
    local remaining = duration and math.max(0, duration - elapsed) or nil
    return {
        destination = ShortNodeName(activeFlight.toName),
        elapsed = elapsed,
        duration = duration,
        remaining = remaining,
        measured = activeFlight.measured,
    }
end

local function NotifyListeners()
    local status = Module:GetRemaining()
    for _, listener in ipairs(listeners) do
        listener(status)
    end
end

--------------------------------------------------------------------------------
-- 飞行计时条界面
--------------------------------------------------------------------------------

local function Settings()
    return ns:GetModuleSettings(Module)
end

local function CanPlayConnections()
    local game = ns.modules and ns.modules.Connections
    return game and game.enabled and type(game.Open) == "function"
end

local function IsConnectionsOpen()
    local game = ns.modules and ns.modules.Connections
    return game and game.IsOpen and game:IsOpen()
end

local function SavePosition()
    local point, _, relativePoint, x, y = frame:GetPoint()
    Settings().position = { point, relativePoint, x, y }
end

local function RestorePosition()
    local pos = Settings().position
    frame:ClearAllPoints()
    if pos then
        frame:SetPoint(pos[1], UIParent, pos[2], pos[3], pos[4])
    else
        frame:SetPoint("TOP", UIParent, "TOP", 0, -110)
    end
end

local function ApplyScale()
    if frame then
        frame:SetScale(Settings().scale or 1)
    end
end

local function LayoutFrame(showPrompt)
    if not frame then
        return
    end
    local wantPrompt = showPrompt and CanPlayConnections() and not IsConnectionsOpen()
    frame.promptBox:SetShown(wantPrompt)
    if wantPrompt then
        local textH = frame.promptBox.text:GetStringHeight() or 14
        if textH < 14 then
            textH = 14
        end
        local promptH = math.max(54, math.ceil(textH) + PROMPT_BASE_HEIGHT)
        frame:SetHeight(BAR_HEIGHT + promptH)
    else
        frame:SetHeight(BAR_HEIGHT)
    end
end

local function CreateBar()
    local UI = ns.UI
    local bar = CreateFrame("Frame", "WowHandbookFlightTimerFrame", UIParent, "BackdropTemplate")
    bar:SetSize(BAR_WIDTH, BAR_HEIGHT)
    bar:SetFrameStrata("MEDIUM")
    bar:SetClampedToScreen(true)
    bar:EnableMouse(true)
    bar:SetMovable(true)
    bar:RegisterForDrag("LeftButton")
    Theme:Skin(bar, "glass", "glassLine")
    bar:Hide()

    local topLine = bar:CreateTexture(nil, "OVERLAY")
    topLine:SetPoint("TOPLEFT", 1, -1)
    topLine:SetPoint("TOPRIGHT", -1, -1)
    topLine:SetHeight(2)
    Theme:Paint(topLine, "gold")

    bar:SetScript("OnDragStart", function(self)
        if not Settings().locked then
            self:StartMoving()
        end
    end)
    bar:SetScript("OnDragStop", function(self)
        self:StopMovingOrSizing()
        SavePosition()
    end)
    bar:SetScript("OnMouseUp", function(_, button)
        if button == "RightButton" then
            UI:ContextMenu(UI:WindowMenuEntries(Settings(), ApplyScale, function()
                Settings().position = nil
                RestorePosition()
            end))
        end
    end)

    local close = UI:CloseButton(bar, function()
        bar:Hide()
    end, 18)
    close:SetPoint("TOPRIGHT", -6, -7)

    local playBtn = UI:Button(bar, L["Mini-game"], 64, 20, "primary")
    playBtn:SetPoint("RIGHT", close, "LEFT", -4, 0)
    playBtn:SetScript("OnClick", function()
        if activeFlight then
            activeFlight.promptDismissed = true
        end
        LayoutFrame(false)
        if CanPlayConnections() then
            ns.modules.Connections:Open()
        end
    end)
    bar.playBtn = playBtn

    local dest = UI:Text(bar, "Body", "")
    dest:SetPoint("TOPLEFT", 12, -9)
    dest:SetPoint("RIGHT", playBtn, "LEFT", -8, 0)
    dest:SetWordWrap(false)
    bar.dest = dest

    local timeText = UI:Text(bar, "Small", "")
    timeText:SetPoint("TOPRIGHT", -12, -31)
    timeText:SetJustifyH("RIGHT")
    bar.timeText = timeText

    local track = CreateFrame("Frame", nil, bar)
    track:SetHeight(8)
    track:SetPoint("TOPLEFT", 12, -35)
    track:SetPoint("RIGHT", timeText, "LEFT", -8, 0)
    local trackBg = track:CreateTexture(nil, "BACKGROUND")
    trackBg:SetAllPoints()
    Theme:Paint(trackBg, "track")
    local fill = track:CreateTexture(nil, "ARTWORK")
    fill:SetPoint("TOPLEFT", 0, 0)
    fill:SetPoint("BOTTOMLEFT", 0, 0)
    fill:SetWidth(1)
    Theme:Paint(fill, "gold")
    bar.track = track
    bar.fill = fill

    -- 飞行超过阈值时展开的轻提示区
    local promptBox = CreateFrame("Frame", nil, bar)
    promptBox:SetPoint("TOPLEFT", 0, -BAR_HEIGHT)
    promptBox:SetPoint("BOTTOMRIGHT", 0, 0)
    promptBox:Hide()

    local divider = promptBox:CreateTexture(nil, "ARTWORK")
    divider:SetPoint("TOPLEFT", 10, 0)
    divider:SetPoint("TOPRIGHT", -10, 0)
    divider:SetHeight(1)
    Theme:Paint(divider, "lineSoft")

    local promptText = UI:Text(promptBox, "Small", "")
    promptText:SetPoint("TOPLEFT", 12, -7)
    promptText:SetPoint("TOPRIGHT", -12, -7)
    promptText:SetWordWrap(true)
    promptBox.text = promptText

    local startBtn = UI:Button(promptBox, L["Play now"], 78, 20, "primary")
    startBtn:SetPoint("BOTTOMLEFT", 12, 8)
    startBtn:SetScript("OnClick", function()
        if activeFlight then
            activeFlight.promptDismissed = true
        end
        LayoutFrame(false)
        if CanPlayConnections() then
            ns.modules.Connections:Open()
        end
    end)

    local dismissBtn = UI:Button(promptBox, L["Not now"], 64, 20, "ghost")
    dismissBtn:SetPoint("LEFT", startBtn, "RIGHT", 6, 0)
    dismissBtn:SetScript("OnClick", function()
        if activeFlight then
            activeFlight.promptDismissed = true
        end
        LayoutFrame(false)
    end)

    bar.promptBox = promptBox
    frame = bar
    RestorePosition()
    ApplyScale()
    return bar
end

local function ShouldShowPrompt(flight)
    if not flight or flight.promptDismissed then
        return false
    end
    local cfg = Settings()
    if cfg.promptGame == false then
        return false
    end
    if not CanPlayConnections() or IsConnectionsOpen() then
        return false
    end
    local minSecs = tonumber(cfg.promptMinSeconds) or 30
    return flight.duration ~= nil and flight.duration >= minSecs
end

local function UpdateBarDisplay()
    if not (frame and activeFlight and activeFlight.startTime) then
        return
    end
    local elapsed = math.max(0, GetTime() - activeFlight.startTime)
    local duration = activeFlight.duration
    local shownSec = duration and math.max(0, math.floor(duration - elapsed + 0.5)) or math.floor(elapsed)
    if activeFlight.lastShown ~= shownSec then
        activeFlight.lastShown = shownSec
        if duration then
            local clock = FormatClock(shownSec)
            frame.timeText:SetText(activeFlight.measured and clock or ("~ " .. clock))
        else
            frame.timeText:SetText(FormatClock(elapsed))
        end
        NotifyListeners()
    end
    local trackWidth = frame.track:GetWidth() or 200
    if trackWidth < 1 then
        trackWidth = 200
    end
    local ratio = duration and duration > 0 and math.min(1, elapsed / duration) or 0
    frame.fill:SetWidth(math.max(1, trackWidth * ratio))
    if ShouldShowPrompt(activeFlight) then
        LayoutFrame(true)
    elseif frame.promptBox:IsShown() then
        LayoutFrame(false)
    end
end

local function ShowFlightBar()
    local bar = frame or CreateBar()
    bar.playBtn:SetShown(CanPlayConnections())
    bar.dest:SetText(ShortNodeName(activeFlight.toName))
    if activeFlight.duration then
        bar.promptBox.text:SetText(L["Flight takes %s. Play Azeroth Connections?"]:format(
            FormatDurationPhrase(activeFlight.duration)))
    else
        bar.promptBox.text:SetText(L["Play Azeroth Connections while flying?"])
    end
    LayoutFrame(ShouldShowPrompt(activeFlight))
    bar:Show()
    UpdateBarDisplay()
end

--------------------------------------------------------------------------------
-- 飞行监控与实测记录
--------------------------------------------------------------------------------

local function StopTicker()
    if ticker then
        ticker:Cancel()
        ticker = nil
    end
end

local function RecordFlight(flight, elapsed)
    if elapsed < MIN_RECORD_SECS or elapsed > MAX_RECORD_SECS then
        return
    end
    local rounded = math.floor(elapsed + 0.5)
    local times = SavedTimes()
    if flight.fromID and flight.toID then
        if flight.direct then
            times[LegKey(flight.fromID, flight.toID)] = rounded
        else
            times[RouteKey(flight.fromID, flight.toID)] = rounded
        end
    elseif flight.fromName and flight.toName then
        times[NameRouteKey(flight.fromName, flight.toName)] = rounded
    end
end

local function FinishFlight(record)
    local finished = activeFlight
    activeFlight = nil
    StopTicker()
    -- 中途要求提前降落的航程不完整，不能当成实测耗时
    if finished and record and finished.startTime and not finished.endedEarly then
        RecordFlight(finished, GetTime() - finished.startTime)
    end
    if frame then
        frame:Hide()
    end
    NotifyListeners()
end

local function OnTick()
    if not activeFlight then
        StopTicker()
        return
    end
    local onTaxi = UnitOnTaxi and UnitOnTaxi("player")
    if onTaxi then
        if not activeFlight.startTime then
            activeFlight.startTime = GetTime()
            activeFlight.lastShown = nil
            ShowFlightBar()
        else
            UpdateBarDisplay()
        end
    elseif activeFlight.startTime then
        FinishFlight(true)
    elseif GetTime() - activeFlight.askedAt > BOARD_WINDOW then
        FinishFlight(false)
    end
end

local function StartWatching()
    StopTicker()
    ticker = C_Timer.NewTicker(TICK_INTERVAL, OnTick)
end

local function ScanTaxiMap()
    wipe(taxiState.slotToNode)
    wipe(taxiState.slotToName)
    taxiState.currentID = nil
    taxiState.currentName = nil

    if C_TaxiMap and GetTaxiMapID then
        local mapID = GetTaxiMapID()
        local list = mapID and (
            (C_TaxiMap.GetAllTaxiNodes and C_TaxiMap.GetAllTaxiNodes(mapID))
            or (C_TaxiMap.GetTaxiNodesForMap and C_TaxiMap.GetTaxiNodesForMap(mapID))
        )
        if type(list) == "table" then
            local unreachable = Enum and Enum.FlightPathState and Enum.FlightPathState.Unreachable
            local currentState = Enum and Enum.FlightPathState and Enum.FlightPathState.Current
            for _, info in ipairs(list) do
                if type(info) == "table" and info.nodeID then
                    if info.slotIndex then
                        taxiState.slotToNode[info.slotIndex] = info.nodeID
                        if info.name then
                            taxiState.slotToName[info.slotIndex] = info.name
                        end
                    end
                    local known = (info.isUndiscovered == false)
                        or (info.state ~= nil and info.state ~= unreachable)
                    if known then
                        taxiState.known[info.nodeID] = true
                    end
                    if currentState ~= nil and info.state == currentState then
                        taxiState.currentID = info.nodeID
                        taxiState.currentName = info.name
                    end
                end
            end
        end
    end

    if NumTaxiNodes and TaxiNodeName and TaxiNodeGetType then
        local count = NumTaxiNodes() or 0
        for i = 1, count do
            local kind = TaxiNodeGetType(i)
            local name = TaxiNodeName(i)
            if name and not taxiState.slotToName[i] then
                taxiState.slotToName[i] = name
            end
            local nodeID = taxiState.slotToNode[i]
            if kind and kind ~= "NONE" and nodeID then
                taxiState.known[nodeID] = true
            end
            if kind == "CURRENT" then
                taxiState.currentName = name or taxiState.currentName
                taxiState.currentID = nodeID or taxiState.currentID
            end
        end
    end
end

local function OnTakeTaxi(index)
    if not Module.enabled then
        return
    end
    local toName = taxiState.slotToName[index] or (TaxiNodeName and TaxiNodeName(index))
    local toID = taxiState.slotToNode[index]
    local fromID = taxiState.currentID
    local fromName = taxiState.currentName
    local hops = GetNumRoutes and GetNumRoutes(index)
    local duration, measured = Module.EstimateDuration(
        fromID, toID, fromName, toName, PlayerFactionBit(), taxiState.known)
    activeFlight = {
        fromID = fromID,
        toID = toID,
        fromName = fromName,
        toName = toName,
        direct = hops == 1,
        askedAt = GetTime(),
        startTime = nil,
        duration = duration,
        measured = measured,
        lastShown = nil,
        promptDismissed = false,
    }
    StartWatching()
end

local function OnEarlyLanding()
    if activeFlight then
        activeFlight.endedEarly = true
    end
end

-- 供测试或玩家 /wh flight 预览计时条使用
function Module.StartPreview(destination, seconds)
    activeFlight = {
        fromName = nil,
        toName = destination or L["Ironforge"],
        direct = false,
        askedAt = GetTime(),
        startTime = GetTime(),
        duration = seconds or 95,
        measured = false,
        lastShown = nil,
        promptDismissed = false,
    }
    ShowFlightBar()
end

-- 在飞行地图上悬停可飞达的飞行点时，在鼠标提示末尾显示预计（或实测）飞行时间
local function OnTaxiButtonEnter(button)
    if not Module.enabled or not button or not GameTooltip then
        return
    end
    local index = button.GetID and button:GetID()
    if not index or index <= 0 then
        return
    end
    local kind = TaxiNodeGetType and TaxiNodeGetType(index)
    if kind ~= "REACHABLE" then
        return
    end
    local toName = taxiState.slotToName[index] or (TaxiNodeName and TaxiNodeName(index))
    local toID = taxiState.slotToNode[index]
    local duration, measured = Module.EstimateDuration(
        taxiState.currentID, toID, taxiState.currentName, toName, PlayerFactionBit(), taxiState.known)
    if not duration then
        return
    end
    local phrase = FormatDurationPhrase(duration)
    local label = measured
        and L["Flight time: %s"]:format(phrase)
        or L["Estimated flight time: ~ %s"]:format(phrase)
    local r, g, b = unpack(Theme.colors.gold)
    GameTooltip:AddLine(label, r, g, b)
    GameTooltip:Show()
end

Module.OnTakeTaxi = OnTakeTaxi
Module.OnEarlyLanding = OnEarlyLanding
Module.OnTick = OnTick
Module.OnTaxiButtonEnter = OnTaxiButtonEnter
Module.ScanTaxiMap = ScanTaxiMap
Module.FinishFlight = FinishFlight

--------------------------------------------------------------------------------
-- 生命周期
--------------------------------------------------------------------------------

local function OnTaxiMapOpened()
    ScanTaxiMap()
end

local function OnPlayerEnteringWorld()
    if UnitOnTaxi and UnitOnTaxi("player") and not activeFlight then
        activeFlight = {
            toName = L["In flight"],
            askedAt = GetTime(),
            startTime = GetTime(),
            duration = nil,
            measured = false,
            lastShown = nil,
            promptDismissed = false,
        }
        ShowFlightBar()
        StartWatching()
    end
end

function Module:OnEnable()
    ns:RegisterEvent("TAXIMAP_OPENED", OnTaxiMapOpened)
    ns:RegisterEvent("PLAYER_ENTERING_WORLD", OnPlayerEnteringWorld)
    if TakeTaxiNode and not hooked then
        hooked = true
        hooksecurefunc("TakeTaxiNode", OnTakeTaxi)
    end
    if TaxiRequestEarlyLanding and not landingHooked then
        landingHooked = true
        hooksecurefunc("TaxiRequestEarlyLanding", OnEarlyLanding)
    end
    if TaxiNodeOnButtonEnter and not tooltipHooked then
        tooltipHooked = true
        hooksecurefunc("TaxiNodeOnButtonEnter", OnTaxiButtonEnter)
    end
    ns:AddCommand("flight", L["preview or hide the flight timer"], function()
        if frame and frame:IsShown() then
            FinishFlight(false)
        else
            Module.StartPreview(L["Ironforge"], 95)
        end
    end)
end

function Module:OnDisable()
    ns:UnregisterEvent("TAXIMAP_OPENED", OnTaxiMapOpened)
    ns:UnregisterEvent("PLAYER_ENTERING_WORLD", OnPlayerEnteringWorld)
    FinishFlight(false)
end
