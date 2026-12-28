local ADDON_NAME, ns = ...
local L = ns.L

-- 艾泽拉斯连连看（Azeroth Connections）：与网站同源的 4×4 词条分组解谜小游戏。
-- 题库来自 Data/Connections.lua（4 章 × 10 关 + 4 个挑战关，中英文双语），
-- 进度按账号存在 ns.db.connections.stars，跨角色共享。
-- 可由飞行计时条一键打开，也可随时通过 /wh game（或 /wh connections）打开或关闭。
local Module = ns:NewModule("Connections", {
    locked = false,
    scale = 1,
})

local Theme = ns.Theme
local MAX_MISTAKES = 4
local CHALLENGE_STARS = 30
local WIN_WIDTH = 540
local WIN_HEIGHT = 496
local CARD_W, CARD_H, CARD_GAP = 120, 54, 8
local BANNER_H = 54
local GROUP_STYLES = {
    { bg = "connGroup1Bg", border = "connGroup1Border" },
    { bg = "connGroup2Bg", border = "connGroup2Border" },
    { bg = "connGroup3Bg", border = "connGroup3Border" },
    { bg = "connGroup4Bg", border = "connGroup4Border" },
}

local frame
local viewMode = "board" -- "board" | "levels"
local selectedChapter = 1
local currentBoardRef    -- { chapterIndex, levelIndex (nil = challenge), board }
local state              -- 当前对局状态

--------------------------------------------------------------------------------
-- 题库与存档
--------------------------------------------------------------------------------

local function Data()
    return ns.Data and ns.Data.connections
end

local function Save()
    ns.db.connections = ns.db.connections or {}
    ns.db.connections.stars = ns.db.connections.stars or {}
    return ns.db.connections
end

local function Settings()
    return ns:GetModuleSettings(Module)
end

local function LocalText(entry)
    if type(entry) == "string" then
        return entry
    end
    if type(entry) ~= "table" then
        return ""
    end
    if ns:IsLocale("zhCN", "zhTW") then
        return entry.zhCN or entry.enUS or ""
    end
    return entry.enUS or entry.zhCN or ""
end

local function ChapterStars(chapter)
    local stars = Save().stars
    local total = 0
    for _, level in ipairs(chapter.levels or {}) do
        total = total + (stars[level.id] or 0)
    end
    return total
end

local function IsChapterUnlocked(chapterIndex)
    if chapterIndex <= 1 then
        return true
    end
    local data = Data()
    local prev = data and data.chapters and data.chapters[chapterIndex - 1]
    if not prev or not prev.levels or #prev.levels == 0 then
        return true
    end
    local lastLevel = prev.levels[#prev.levels]
    return (Save().stars[lastLevel.id] or 0) > 0
end

local function IsChallengeUnlocked(chapter)
    return ChapterStars(chapter) >= CHALLENGE_STARS
end

local function FirstUnsolvedBoard()
    local data = Data()
    local chapters = data and data.chapters or {}
    local stars = Save().stars
    for cIdx, chapter in ipairs(chapters) do
        if IsChapterUnlocked(cIdx) then
            for lIdx, level in ipairs(chapter.levels or {}) do
                if (stars[level.id] or 0) == 0 then
                    return cIdx, lIdx, level
                end
            end
        end
    end
    if chapters[1] and chapters[1].levels and chapters[1].levels[1] then
        return 1, 1, chapters[1].levels[1]
    end
    return nil
end

local function NextBoardRef(ref)
    local data = Data()
    local chapters = data and data.chapters or {}
    if not ref then
        return nil
    end
    local chapter = chapters[ref.chapterIndex]
    if not chapter then
        return nil
    end
    if ref.levelIndex and ref.levelIndex < #chapter.levels then
        return {
            chapterIndex = ref.chapterIndex,
            levelIndex = ref.levelIndex + 1,
            board = chapter.levels[ref.levelIndex + 1],
        }
    end
    if ref.levelIndex and chapter.challenge and IsChallengeUnlocked(chapter) then
        return {
            chapterIndex = ref.chapterIndex,
            levelIndex = nil,
            board = chapter.challenge,
        }
    end
    local nextChapter = chapters[ref.chapterIndex + 1]
    if nextChapter and nextChapter.levels and nextChapter.levels[1] and IsChapterUnlocked(ref.chapterIndex + 1) then
        return {
            chapterIndex = ref.chapterIndex + 1,
            levelIndex = 1,
            board = nextChapter.levels[1],
        }
    end
    return nil
end

--------------------------------------------------------------------------------
-- 核心规则（与网站 src/games/connections/play.ts 保持一致）
--------------------------------------------------------------------------------

local function ShuffleList(list)
    local out = {}
    for i = 1, #list do
        out[i] = list[i]
    end
    for i = #out, 2, -1 do
        local j = math.random(1, i)
        out[i], out[j] = out[j], out[i]
    end
    return out
end

local function BuildTermIndex(board)
    local byID, groupOf = {}, {}
    for gIdx, group in ipairs(board.groups or {}) do
        for _, term in ipairs(group.terms or {}) do
            byID[term.id] = term
            groupOf[term.id] = gIdx
        end
    end
    return byID, groupOf
end

local function NewGameState(board)
    local byID, groupOf = BuildTermIndex(board)
    local order = {}
    for _, group in ipairs(board.groups or {}) do
        for _, term in ipairs(group.terms or {}) do
            tinsert(order, term.id)
        end
    end
    return {
        board = board,
        byID = byID,
        groupOf = groupOf,
        order = ShuffleList(order),
        selected = {},
        solved = {},
        mistakes = 0,
        limit = MAX_MISTAKES,
        guesses = {},
        hintGroup = nil,
        status = "playing", -- "playing" | "won" | "lost"
        notice = "",
        noticeTone = "textDim",
    }
end

local function IndexOf(list, value)
    for i = 1, #list do
        if list[i] == value then
            return i
        end
    end
    return nil
end

local function SameSet(a, b)
    if #a ~= #b then
        return false
    end
    for i = 1, #a do
        if not IndexOf(b, a[i]) then
            return false
        end
    end
    return true
end

local function ComputeStars(mistakes, usedHint)
    local s
    if mistakes == 0 then
        s = 3
    elseif mistakes <= 2 then
        s = 2
    else
        s = 1
    end
    if usedHint and s > 2 then
        s = 2
    end
    return s
end

local function SubmitSelection(st)
    if st.status ~= "playing" or #st.selected ~= 4 then
        return "incomplete"
    end
    for _, prev in ipairs(st.guesses) do
        if SameSet(prev, st.selected) then
            st.selected = {}
            st.notice = L["Already guessed"]
            st.noticeTone = "gold"
            return "repeat"
        end
    end

    local guess = { st.selected[1], st.selected[2], st.selected[3], st.selected[4] }
    tinsert(st.guesses, guess)

    local counts, unique, firstGroup = {}, 0, nil
    for _, id in ipairs(guess) do
        local g = st.groupOf[id]
        if not counts[g] then
            unique = unique + 1
            firstGroup = firstGroup or g
        end
        counts[g] = (counts[g] or 0) + 1
    end

    if unique == 1 then
        tinsert(st.solved, firstGroup)
        local remaining = {}
        for _, id in ipairs(st.order) do
            if not IndexOf(guess, id) then
                tinsert(remaining, id)
            end
        end
        st.order = remaining
        st.selected = {}
        if #st.solved == #st.board.groups then
            st.status = "won"
            local earned = ComputeStars(st.mistakes, st.hintGroup ~= nil)
            local stars = Save().stars
            if earned > (stars[st.board.id] or 0) then
                stars[st.board.id] = earned
            end
            st.earnedStars = earned
            st.notice = L["Solved! Earned %d / 3 stars"]:format(earned)
            st.noticeTone = "green"
        else
            st.notice = L["Group found!"]
            st.noticeTone = "green"
        end
        return "correct"
    end

    st.mistakes = st.mistakes + 1
    local oneAway = false
    for _, count in pairs(counts) do
        if count == 3 then
            oneAway = true
            break
        end
    end
    st.selected = {}

    if st.mistakes >= st.limit then
        for gIdx = 1, #st.board.groups do
            if not IndexOf(st.solved, gIdx) then
                tinsert(st.solved, gIdx)
            end
        end
        st.order = {}
        st.status = "lost"
        st.notice = L["Out of mistakes"]
        st.noticeTone = "red"
        return "lost"
    end

    if oneAway then
        st.notice = L["One away..."]
        st.noticeTone = "gold"
        return "one-away"
    end
    st.notice = L["Not a group"]
    st.noticeTone = "red"
    return "wrong"
end

local function RevealHint(st)
    if st.status ~= "playing" or st.hintGroup ~= nil then
        return false
    end
    for gIdx = 1, #st.board.groups do
        if not IndexOf(st.solved, gIdx) then
            st.hintGroup = gIdx
            local title = LocalText(st.board.groups[gIdx].title)
            st.notice = L["Hint: %s"]:format(title)
            st.noticeTone = "gold"
            return true
        end
    end
    return false
end

-- 暴露纯逻辑接口供冒烟测试直接调用
Module.NewGameState = NewGameState
Module.SubmitSelection = SubmitSelection
Module.RevealHint = RevealHint
Module.ComputeStars = ComputeStars

--------------------------------------------------------------------------------
-- 界面绘制
--------------------------------------------------------------------------------

local RefreshUI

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
        frame:SetPoint("CENTER", UIParent, "CENTER", 0, 20)
    end
end

local function ApplyScale()
    if frame then
        frame:SetScale(Settings().scale or 1)
    end
end

local function FormatClock(seconds)
    seconds = math.max(0, math.floor(seconds + 0.5))
    return ("%d:%02d"):format(math.floor(seconds / 60), seconds % 60)
end

local function UpdateFlightBadge(status)
    if not (frame and frame.flightBadge) then
        return
    end
    if not status then
        frame.flightBadge:SetText("")
        return
    end
    if status.remaining then
        local clock = FormatClock(status.remaining)
        local timeStr = status.measured and clock or ("~ " .. clock)
        frame.flightBadge:SetText(L["Landing in %s"]:format(timeStr))
    else
        frame.flightBadge:SetText(L["In flight"])
    end
end

local function PaintCard(card)
    local colors = Theme.colors
    local hovered = card:IsMouseOver() and card:IsEnabled()
    local bg, border, text
    if card.isSelected then
        bg, border, text = "selected", "gold", "gold"
    elseif hovered then
        bg, border, text = "raised", "goldDim", "text"
    else
        bg, border, text = "panel", "line", "text"
    end
    card:SetBackdropColor(unpack(colors[bg]))
    card:SetBackdropBorderColor(unpack(colors[border]))
    card.label:SetTextColor(unpack(colors[text]))
end

local function BandLabel(band)
    if band == "Easy" then
        return L["Easy"]
    elseif band == "Medium" then
        return L["Medium"]
    elseif band == "Hard" then
        return L["Hard"]
    elseif band == "Expert" then
        return L["Expert"]
    end
    return tostring(band or "")
end

local function StartBoard(chapterIndex, levelIndex, board)
    currentBoardRef = {
        chapterIndex = chapterIndex,
        levelIndex = levelIndex,
        board = board,
    }
    selectedChapter = chapterIndex
    state = NewGameState(board)
    viewMode = "board"
    if RefreshUI then
        RefreshUI()
    end
end

local function RefreshBoardView()
    if not state then
        local cIdx, lIdx, board = FirstUnsolvedBoard()
        if board then
            StartBoard(cIdx, lIdx, board)
            return
        end
    end
    if not state then
        return
    end
    local boardView = frame.boardView
    local chapter = Data().chapters[currentBoardRef.chapterIndex]
    if currentBoardRef.levelIndex then
        boardView.heading:SetText(L["Chapter %d · Level %d"]:format(
            currentBoardRef.chapterIndex, currentBoardRef.levelIndex))
    else
        boardView.heading:SetText(L["Chapter %d · Challenge"]:format(currentBoardRef.chapterIndex))
    end
    boardView.sub:SetText(LocalText(chapter.title) .. " · " .. BandLabel(state.board.band))

    -- 已解分组横幅
    local solvedCount = #state.solved
    for i = 1, 4 do
        local banner = boardView.banners[i]
        local gIdx = state.solved[i]
        if gIdx then
            local group = state.board.groups[gIdx]
            local style = GROUP_STYLES[gIdx] or GROUP_STYLES[1]
            banner:SetBackdropColor(unpack(Theme.colors[style.bg]))
            banner:SetBackdropBorderColor(unpack(Theme.colors[style.border]))
            banner.title:SetText(LocalText(group.title))
            local names = {}
            for _, term in ipairs(group.terms) do
                tinsert(names, LocalText(term))
            end
            banner.terms:SetText(table.concat(names, L[", "]))
            banner:ClearAllPoints()
            banner:SetPoint("TOPLEFT", boardView.gridArea, "TOPLEFT", 0, -((i - 1) * (BANNER_H + CARD_GAP)))
            banner:Show()
        else
            banner:Hide()
        end
    end

    -- 未解词条网格
    local startY = -(solvedCount * (BANNER_H + CARD_GAP))
    for i = 1, 16 do
        local card = boardView.cards[i]
        local termID = state.order[i]
        if termID and state.status == "playing" then
            local col = (i - 1) % 4
            local row = math.floor((i - 1) / 4)
            card.termID = termID
            card.isSelected = IndexOf(state.selected, termID) ~= nil
            card.label:SetText(LocalText(state.byID[termID]))
            card:ClearAllPoints()
            card:SetPoint("TOPLEFT", boardView.gridArea, "TOPLEFT",
                col * (CARD_W + CARD_GAP), startY - row * (CARD_H + CARD_GAP))
            PaintCard(card)
            card:Show()
        else
            card.termID = nil
            card.isSelected = false
            card:Hide()
        end
    end

    -- 剩余机会与提示
    local left = math.max(0, state.limit - state.mistakes)
    boardView.mistakes:SetText(L["Mistakes left: %d / %d"]:format(left, state.limit))
    boardView.notice:SetText(state.notice or "")
    boardView.notice:SetTextColor(unpack(Theme.colors[state.noticeTone or "textDim"]))

    local playing = state.status == "playing"
    boardView.shuffleBtn:SetShown(playing)
    boardView.deselectBtn:SetShown(playing)
    boardView.deselectBtn:SetEnabled(#state.selected > 0)
    boardView.hintBtn:SetShown(playing)
    boardView.hintBtn:SetEnabled(state.hintGroup == nil)
    boardView.hintBtn:SetLabel(state.hintGroup and L["Hint used"] or L["Hint"])

    boardView.retryBtn:SetShown(not playing)
    local nextRef = NextBoardRef(currentBoardRef)
    boardView.nextBtn:SetShown(not playing and nextRef ~= nil)
end

local function RefreshLevelsView()
    local lv = frame.levelsView
    local data = Data()
    local chapters = data and data.chapters or {}
    local stars = Save().stars

    for i = 1, 4 do
        local btn = lv.chapterBtns[i]
        local chapter = chapters[i]
        if chapter then
            local unlocked = IsChapterUnlocked(i)
            btn:SetLabel(L["Ch. %d"]:format(i))
            btn:SetEnabled(unlocked)
            btn:SetSelected(i == selectedChapter)
            btn:Show()
        else
            btn:Hide()
        end
    end

    local chapter = chapters[selectedChapter]
    if not chapter then
        return
    end
    local earned = ChapterStars(chapter)
    lv.chapterTitle:SetText(("%s  (%s)"):format(
        LocalText(chapter.title),
        L["%d / %d stars"]:format(earned, #chapter.levels * 3)))

    for i = 1, 10 do
        local btn = lv.levelBtns[i]
        local level = chapter.levels[i]
        if level then
            local s = stars[level.id] or 0
            local tag = s > 0 and ("  " .. s .. "/3") or ""
            btn:SetLabel(L["Level %d"]:format(i) .. tag)
            btn:SetSelected(currentBoardRef and currentBoardRef.board and currentBoardRef.board.id == level.id)
            btn:Show()
        else
            btn:Hide()
        end
    end

    if chapter.challenge then
        local unlocked = IsChallengeUnlocked(chapter)
        local s = stars[chapter.challenge.id] or 0
        if unlocked then
            local tag = s > 0 and (" (" .. s .. "/3)") or ""
            lv.challengeBtn:SetLabel(L["Chapter Challenge"] .. tag)
            lv.challengeBtn:SetEnabled(true)
        else
            lv.challengeBtn:SetLabel(L["Chapter Challenge (%d/%d stars)"]:format(earned, CHALLENGE_STARS))
            lv.challengeBtn:SetEnabled(false)
        end
        lv.challengeBtn:Show()
    else
        lv.challengeBtn:Hide()
    end
end

RefreshUI = function()
    if not frame then
        return
    end
    frame.modeBtn:SetLabel(viewMode == "board" and L["Level map"] or L["Back to board"])
    frame.boardView:SetShown(viewMode == "board")
    frame.levelsView:SetShown(viewMode == "levels")
    if viewMode == "board" then
        RefreshBoardView()
    else
        RefreshLevelsView()
    end
end

local function CreateWindow()
    local UI = ns.UI
    local win = CreateFrame("Frame", "WowHandbookConnectionsFrame", UIParent, "BackdropTemplate")
    win:SetSize(WIN_WIDTH, WIN_HEIGHT)
    win:SetFrameStrata("DIALOG")
    win:SetToplevel(true)
    win:SetClampedToScreen(true)
    win:EnableMouse(true)
    win:SetMovable(true)
    win:RegisterForDrag("LeftButton")
    Theme:Skin(win, "window", "line")
    win:Hide()
    tinsert(UISpecialFrames, win:GetName())

    local topLine = win:CreateTexture(nil, "OVERLAY")
    topLine:SetPoint("TOPLEFT", 1, -1)
    topLine:SetPoint("TOPRIGHT", -1, -1)
    topLine:SetHeight(2)
    Theme:Paint(topLine, "gold")

    win:SetScript("OnDragStart", function(self)
        if not Settings().locked then
            self:StartMoving()
        end
    end)
    win:SetScript("OnDragStop", function(self)
        self:StopMovingOrSizing()
        SavePosition()
    end)
    win:SetScript("OnMouseUp", function(_, button)
        if button == "RightButton" then
            UI:ContextMenu(UI:WindowMenuEntries(Settings(), ApplyScale, function()
                Settings().position = nil
                RestorePosition()
            end))
        end
    end)

    -- 顶栏
    local title = UI:Text(win, "Heading", L["Azeroth Connections"])
    title:SetPoint("TOPLEFT", 16, -14)

    local close = UI:CloseButton(win, function()
        win:Hide()
    end, 22)
    close:SetPoint("TOPRIGHT", -10, -10)

    local modeBtn = UI:Button(win, L["Level map"], 104, 22)
    modeBtn:SetPoint("RIGHT", close, "LEFT", -6, 0)
    modeBtn:SetScript("OnClick", function()
        viewMode = viewMode == "board" and "levels" or "board"
        RefreshUI()
    end)
    win.modeBtn = modeBtn

    local flightBadge = UI:Text(win, "Accent", "")
    flightBadge:SetPoint("RIGHT", modeBtn, "LEFT", -10, 0)
    flightBadge:SetJustifyH("RIGHT")
    win.flightBadge = flightBadge

    local headerDiv = win:CreateTexture(nil, "ARTWORK")
    headerDiv:SetPoint("TOPLEFT", 12, -40)
    headerDiv:SetPoint("TOPRIGHT", -12, -40)
    headerDiv:SetHeight(1)
    Theme:Paint(headerDiv, "lineSoft")

    -- 对局视图
    local boardView = CreateFrame("Frame", nil, win)
    boardView:SetPoint("TOPLEFT", 18, -48)
    boardView:SetPoint("BOTTOMRIGHT", -18, 42)
    win.boardView = boardView

    boardView.heading = UI:Text(boardView, "Body", "")
    boardView.heading:SetPoint("TOPLEFT", 0, -2)

    boardView.sub = UI:Text(boardView, "Muted", "")
    boardView.sub:SetPoint("TOPRIGHT", 0, -4)
    boardView.sub:SetJustifyH("RIGHT")

    local gridArea = CreateFrame("Frame", nil, boardView)
    gridArea:SetPoint("TOPLEFT", 0, -28)
    gridArea:SetSize(CARD_W * 4 + CARD_GAP * 3, CARD_H * 4 + CARD_GAP * 3)
    boardView.gridArea = gridArea

    -- 4 个已解分组横幅
    boardView.banners = {}
    for i = 1, 4 do
        local banner = CreateFrame("Frame", nil, gridArea, "BackdropTemplate")
        banner:SetSize(CARD_W * 4 + CARD_GAP * 3, BANNER_H)
        Theme:Skin(banner, "panel", "line")
        banner.title = UI:Text(banner, "Heading", "")
        banner.title:SetPoint("TOP", 0, -8)
        banner.title:SetPoint("LEFT", 10, 0)
        banner.title:SetPoint("RIGHT", -10, 0)
        banner.title:SetJustifyH("CENTER")
        banner.terms = UI:Text(banner, "Small", "")
        banner.terms:SetPoint("BOTTOM", 0, 6)
        banner.terms:SetPoint("LEFT", 10, 0)
        banner.terms:SetPoint("RIGHT", -10, 0)
        banner.terms:SetJustifyH("CENTER")
        banner.terms:SetWordWrap(true)
        banner:Hide()
        boardView.banners[i] = banner
    end

    -- 16 张词条卡片
    boardView.cards = {}
    for i = 1, 16 do
        local card = CreateFrame("Button", nil, gridArea, "BackdropTemplate")
        card:SetSize(CARD_W, CARD_H)
        Theme:Skin(card, "panel", "line")
        local label = card:CreateFontString(nil, "OVERLAY", Theme.fonts.Small:GetName())
        label:SetPoint("TOPLEFT", 6, -4)
        label:SetPoint("BOTTOMRIGHT", -6, 4)
        label:SetJustifyH("CENTER")
        label:SetJustifyV("MIDDLE")
        label:SetWordWrap(true)
        card.label = label
        card:SetScript("OnEnter", PaintCard)
        card:SetScript("OnLeave", PaintCard)
        Theme:Track(card, PaintCard)
        card:SetScript("OnClick", function(self)
            if not (state and state.status == "playing" and self.termID) then
                return
            end
            local idx = IndexOf(state.selected, self.termID)
            if idx then
                tremove(state.selected, idx)
            elseif #state.selected < 4 then
                tinsert(state.selected, self.termID)
                if #state.selected == 4 then
                    SubmitSelection(state)
                end
            end
            RefreshBoardView()
        end)
        card:Hide()
        boardView.cards[i] = card
    end

    boardView.mistakes = UI:Text(boardView, "Small", "")
    boardView.mistakes:SetPoint("TOPLEFT", gridArea, "BOTTOMLEFT", 0, -14)

    boardView.notice = UI:Text(boardView, "Small", "")
    boardView.notice:SetPoint("TOPRIGHT", gridArea, "BOTTOMRIGHT", 0, -14)
    boardView.notice:SetJustifyH("RIGHT")

    boardView.shuffleBtn = UI:Button(boardView, L["Shuffle"], 88, 26)
    boardView.shuffleBtn:SetPoint("BOTTOMLEFT", 0, 4)
    boardView.shuffleBtn:SetScript("OnClick", function()
        if state and state.status == "playing" then
            state.order = ShuffleList(state.order)
            RefreshBoardView()
        end
    end)

    boardView.deselectBtn = UI:Button(boardView, L["Deselect"], 96, 26)
    boardView.deselectBtn:SetPoint("LEFT", boardView.shuffleBtn, "RIGHT", 8, 0)
    boardView.deselectBtn:SetScript("OnClick", function()
        if state and state.status == "playing" then
            state.selected = {}
            RefreshBoardView()
        end
    end)

    boardView.hintBtn = UI:Button(boardView, L["Hint"], 96, 26, "primary")
    boardView.hintBtn:SetPoint("BOTTOMRIGHT", 0, 4)
    boardView.hintBtn:SetScript("OnClick", function()
        if state and RevealHint(state) then
            RefreshBoardView()
        end
    end)

    boardView.retryBtn = UI:Button(boardView, L["Play again"], 110, 26)
    boardView.retryBtn:SetPoint("BOTTOMLEFT", 0, 4)
    boardView.retryBtn:SetScript("OnClick", function()
        if currentBoardRef then
            StartBoard(currentBoardRef.chapterIndex, currentBoardRef.levelIndex, currentBoardRef.board)
        end
    end)

    boardView.nextBtn = UI:Button(boardView, L["Next level"], 110, 26, "primary")
    boardView.nextBtn:SetPoint("BOTTOMRIGHT", 0, 4)
    boardView.nextBtn:SetScript("OnClick", function()
        local nextRef = NextBoardRef(currentBoardRef)
        if nextRef then
            StartBoard(nextRef.chapterIndex, nextRef.levelIndex, nextRef.board)
        end
    end)

    -- 选关视图
    local levelsView = CreateFrame("Frame", nil, win)
    levelsView:SetPoint("TOPLEFT", 18, -52)
    levelsView:SetPoint("BOTTOMRIGHT", -18, 42)
    levelsView:Hide()
    win.levelsView = levelsView

    levelsView.chapterBtns = {}
    for i = 1, 4 do
        local btn = UI:Button(levelsView, L["Ch. %d"]:format(i), 120, 26)
        btn:SetPoint("TOPLEFT", (i - 1) * 128, 0)
        btn:SetScript("OnClick", function()
            selectedChapter = i
            RefreshLevelsView()
        end)
        levelsView.chapterBtns[i] = btn
    end

    levelsView.chapterTitle = UI:Text(levelsView, "Heading", "")
    levelsView.chapterTitle:SetPoint("TOPLEFT", 0, -40)

    levelsView.levelBtns = {}
    for i = 1, 10 do
        local col = (i - 1) % 2
        local row = math.floor((i - 1) / 2)
        local btn = UI:Button(levelsView, "", 246, 34)
        btn:SetPoint("TOPLEFT", col * 258, -72 - row * 44)
        btn:SetScript("OnClick", function()
            local chapter = Data().chapters[selectedChapter]
            local level = chapter and chapter.levels and chapter.levels[i]
            if level then
                StartBoard(selectedChapter, i, level)
            end
        end)
        levelsView.levelBtns[i] = btn
    end

    levelsView.challengeBtn = UI:Button(levelsView, "", 504, 34, "primary")
    levelsView.challengeBtn:SetPoint("TOPLEFT", 0, -304)
    levelsView.challengeBtn:SetScript("OnClick", function()
        local chapter = Data().chapters[selectedChapter]
        if chapter and chapter.challenge and IsChallengeUnlocked(chapter) then
            StartBoard(selectedChapter, nil, chapter.challenge)
        end
    end)

    -- 底部网站每日一题入口（主动点击才弹出复制链接对话框）
    local footDiv = win:CreateTexture(nil, "ARTWORK")
    footDiv:SetPoint("BOTTOMLEFT", 12, 36)
    footDiv:SetPoint("BOTTOMRIGHT", -12, 36)
    footDiv:SetHeight(1)
    Theme:Paint(footDiv, "lineSoft")

    local tip = UI:Text(win, "Muted", L["Pick four related cards to form a group."])
    tip:SetPoint("BOTTOMLEFT", 16, 12)

    local siteBtn = UI:Button(win, L["Daily & leaderboard"], 136, 22, "ghost")
    siteBtn:SetPoint("BOTTOMRIGHT", -14, 7)
    siteBtn:SetScript("OnClick", function()
        ns.Links:ShowCopyDialog(ns.Links:Build("connections"))
    end)

    frame = win
    RestorePosition()
    ApplyScale()
    return win
end

function Module:IsOpen()
    return frame ~= nil and frame:IsShown()
end

function Module:Open()
    if not self.enabled then
        return
    end
    local data = Data()
    if not (data and data.chapters and #data.chapters > 0) then
        return
    end
    local win = frame or CreateWindow()
    if not state then
        local cIdx, lIdx, board = FirstUnsolvedBoard()
        if board then
            StartBoard(cIdx, lIdx, board)
        end
    else
        RefreshUI()
    end
    local ft = ns.modules and ns.modules.FlightTimer
    if ft and ft.GetRemaining then
        UpdateFlightBadge(ft:GetRemaining())
    end
    win:Show()
    win:Raise()
end

function Module:Toggle()
    if self:IsOpen() then
        frame:Hide()
    else
        self:Open()
    end
end

--------------------------------------------------------------------------------
-- 生命周期
--------------------------------------------------------------------------------

function Module:OnEnable()
    local ft = ns.modules and ns.modules.FlightTimer
    if ft and ft.OnFlightUpdate then
        ft:OnFlightUpdate(UpdateFlightBadge)
    end
    ns:AddCommand("game", L["open or close Azeroth Connections"], function()
        Module:Toggle()
    end)
    ns:AddCommand("connections", nil, function()
        Module:Toggle()
    end)
end

function Module:OnDisable()
    if frame then
        frame:Hide()
    end
end
