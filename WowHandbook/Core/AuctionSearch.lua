local ADDON_NAME, ns = ...

-- 在拍卖行搜索物品：专业工作台与拍卖行工作台的 Shift 点击共用。
--   · 单件物品（SearchItem）：Auctionator 的购物标签页开着时填进它的搜索栏并搜索（与它自己 Shift 点击物品的做法相同）；
--     游戏的“购买”页开着时用游戏的搜索栏；拍卖行停在别的页时，装了 Auctionator 用它的公开接口
--     （切到购物页搜这一件），没装就切到“购买”页再搜。
--   · 多件物品：调用方用 WithNames 取名字后自己拼 Auctionator 的搜索条件（AuctionatorCall），
--     失败时用 NativeSearch 搜其中一件。
-- 物品名字没缓存时先请求，到齐了再搜；拍卖行没开时什么也不做（调用方改为插入聊天链接）。
local AuctionSearch = {}
ns.AuctionSearch = AuctionSearch

function AuctionSearch.IsOpen()
    return AuctionHouseFrame and AuctionHouseFrame.IsShown and AuctionHouseFrame:IsShown() or false
end

function AuctionSearch.UsesAuctionator()
    return type(Auctionator) == "table" and type(Auctionator.API) == "table"
        and type(Auctionator.API.v1) == "table" or false
end

-- 正在聊天框里打字（光标在一个不是拍卖行搜索栏的输入框里）时，Shift 点击还是插入链接
function AuctionSearch.Typing()
    local focus = GetCurrentKeyBoardFocus and GetCurrentKeyBoardFocus()
    if not focus then
        return false
    end
    local bar = AuctionHouseFrame and AuctionHouseFrame.SearchBar
    return not (bar and focus == bar.SearchBox)
end

-- 拍卖行开着、没有在聊天框里打字：Shift 点击应当搜索而不是插入链接
function AuctionSearch.Ready()
    return AuctionSearch.IsOpen() and not AuctionSearch.Typing()
end

-- 物品名字都到了以后调用 done(名字表)；没缓存的先请求（每件最多等一次，没到的跳过）
function AuctionSearch.WithNames(itemIDs, done)
    -- 从 1 起数，全部登记完再减掉：物品可能当场就绪、立即回调，不能让 done 提前或重复调用
    local waiting = 1
    local function Arrived()
        waiting = waiting - 1
        if waiting > 0 then
            return
        end
        local names = {}
        for _, itemID in ipairs(itemIDs) do
            names[itemID] = C_Item.GetItemInfo(itemID)
        end
        done(names)
    end
    for _, itemID in ipairs(itemIDs) do
        if not C_Item.GetItemInfo(itemID) and Item and Item.CreateFromItemID then
            local item = Item:CreateFromItemID(itemID)
            if not item:IsItemEmpty() then
                waiting = waiting + 1
                item:ContinueOnItemLoad(Arrived)
            end
        end
    end
    Arrived()
end

-- 游戏拍卖行的搜索栏：不在“购买”页时先切过去
function AuctionSearch.NativeSearch(name)
    local frame = AuctionHouseFrame
    local bar = frame and frame.SearchBar
    if not (bar and name) then
        return false
    end
    if not bar:IsVisible() then
        if frame.BuyTab and frame.BuyTab.Click then
            frame.BuyTab:Click()
        elseif frame.SetDisplayMode and AuctionHouseFrameDisplayMode and AuctionHouseFrameDisplayMode.Buy then
            frame:SetDisplayMode(AuctionHouseFrameDisplayMode.Buy)
        end
    end
    if bar.SetSearchText then
        bar:SetSearchText(name)
    elseif bar.SearchBox and bar.SearchBox.SetText then
        bar.SearchBox:SetText(name)
    else
        return false
    end
    if bar.StartSearch then
        bar:StartSearch()
    elseif bar.SearchButton and bar.SearchButton.Click then
        bar.SearchButton:Click()
    else
        return false
    end
    return true
end

-- Auctionator 的公开接口（caller 是显示在它界面里的调用方名字）：拍卖行没开等情况会报错，
-- 接住后返回 false，由调用方改用游戏的搜索栏
function AuctionSearch.AuctionatorCall(caller, method, terms)
    local api = Auctionator.API.v1
    if type(api[method]) ~= "function" then
        return false
    end
    return pcall(api[method], caller, terms)
end

-- Auctionator 购物页开着时填进它的搜索栏（与它自己 Shift 点击物品的做法相同，精确匹配）
local function AuctionatorShoppingSearch(name)
    local frame = AuctionatorShoppingFrame
    if not (frame and frame.IsVisible and frame:IsVisible() and frame.DoSearch
        and frame.SearchOptions and frame.SearchOptions.SetSearchTerm) then
        return false
    end
    local term = "\"" .. name .. "\""
    frame:DoSearch({ term }, {})
    frame.SearchOptions:SetSearchTerm(term)
    local recents = Auctionator.Shopping and Auctionator.Shopping.Recents
    if recents and type(recents.Save) == "function" then
        recents.Save(term)
    end
    return true
end

-- 搜一件物品：Auctionator 优先，没装或它搜不了时用游戏的搜索栏
function AuctionSearch.SearchItem(itemID, caller)
    AuctionSearch.WithNames({ itemID }, function(names)
        local name = names[itemID]
        if not (name and AuctionSearch.IsOpen()) then
            return
        end
        if AuctionSearch.UsesAuctionator() then
            if AuctionatorShoppingSearch(name) then
                return
            end
            local bar = AuctionHouseFrame.SearchBar
            if not (bar and bar:IsVisible()) and AuctionSearch.AuctionatorCall(caller, "MultiSearchExact", { name }) then
                return
            end
        end
        AuctionSearch.NativeSearch(name)
    end)
end
