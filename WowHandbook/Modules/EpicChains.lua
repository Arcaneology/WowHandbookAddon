local ADDON_NAME, ns = ...

-- 解谜助手的史诗任务线：跨地图的经典长任务链（含黑石深渊拯救公主、末日颅骨、血领主之环、达图尔魔棒、斯塔文与暮色森林三线），与 wowhandbook.com 上“经典史诗长线任务”的攻略一致。
-- 步骤用任务 ID 判断进度，步骤名运行时取客户端的任务名，这里只写阶段、提示与地点。
-- 任务 ID 与前后顺序按 Questie 经典数据核对（QuestieDB 与 Forever 一致处沿用）。数据结构同 SecretChains.lua，另有：
--   quests     { 任务 ID }：这一步中间还有同一条线的其他任务（例如名字相同的一串跑腿任务），
--              其一在任务日志里即算这一步“进行中”；完成判断仍只看 quest（这一步的最后一个任务）
--   ownTitle   true 时步骤名用本地化的 title，不用客户端的任务名（一串同名任务合成一步时用）
--   optional   可选：不挡下一步，不计入进度
-- 同一阶段内按顺序做；parallel 的阶段内各步任意顺序。每一步“后面的步骤做完了，这一步也算完成”
-- 由 Chain() 按阶段顺序自动补上（after），可选步骤除外。
-- 奥妮克希亚开门任务两个阵营是两条完全不同的线，只放玩家所属阵营的那一条。

local function Chain(def)
    local ids = {}
    for _, group in ipairs(def.groups) do
        ids[group.id] = {}
    end
    for _, step in ipairs(def.steps) do
        if not step.optional then
            tinsert(ids[step.group], step.id)
        end
    end
    local order = {}
    for index, group in ipairs(def.groups) do
        order[group.id] = index
    end
    -- 后面还有必做步骤的第一个阶段
    local function NextGroupIDs(groupID)
        for index = order[groupID] + 1, #def.groups do
            local list = ids[def.groups[index].id]
            if #list > 0 then
                return list
            end
        end
        return {}
    end
    for _, step in ipairs(def.steps) do
        if not step.optional then
            local after = {}
            local group = def.groups[order[step.group]]
            local list = ids[step.group]
            local follow
            if not group.parallel then
                for position, id in ipairs(list) do
                    if id == step.id then
                        follow = list[position + 1]
                    end
                end
            end
            if follow then
                tinsert(after, follow)
            else
                for _, id in ipairs(NextGroupIDs(step.group)) do
                    tinsert(after, id)
                end
            end
            step.after = after
        end
    end
    return def
end

local function Quest(id, group, extra)
    local step = { id = "q" .. id, group = group, quest = id }
    for key, value in pairs(extra or {}) do
        step[key] = value
    end
    return step
end

local EPIC = {}

--------------------------------------------------------------------------------
-- 奥妮克希亚开门任务
--------------------------------------------------------------------------------

local faction = UnitFactionGroup and ns.PlayerFaction() or nil
if faction == "H" then
    tinsert(EPIC, Chain({
        id = "onyxia",
        title = "Onyxia's Lair Attunement",
        site = "onyxia-attunement-guide",
        minLevel = 55,
        reward = 16309,
        groups = {
            { id = "kargath", title = "Kargath and Orgrimmar" },
            { id = "rexxar", title = "Rexxar and Emberstrife" },
            { id = "dragons", title = "The four dragons", parallel = true },
            { id = "finale", title = "Rexxar's reward" },
        },
        steps = {
            Quest(4903, "kargath", {
                todo = "Start with Warlord Goretooth at Kargath in the Badlands, then clear Lower Blackrock Spire.",
                spots = { { 1418, 5.8, 47.6, "Warlord Goretooth" } },
            }),
            Quest(4941, "kargath"),
            Quest(4974, "kargath", {
                todo = "Defeat Warchief Rend Blackhand in Upper Blackrock Spire and take his head to Thrall in Orgrimmar.",
            }),
            Quest(6566, "kargath"),
            Quest(6567, "kargath"),
            Quest(6568, "rexxar", {
                todo = "Rexxar patrols the main road of Desolace with his bear Misha.",
            }),
            Quest(6569, "rexxar", {
                todo = "Bring 20 Black Dragonspawn Eyes from Upper Blackrock Spire to Myranda the Hag in the Western Plaguelands.",
            }),
            Quest(6570, "rexxar", {
                todo = "Equip the Amulet of Draconic Subversion before you step into Emberstrife's cave in Dustwallow Marsh.",
            }),
            Quest(6583, "dragons", {
                todo = "Elite dragon in the Swamp of Sorrows. Bring a group.",
            }),
            Quest(6584, "dragons", {
                todo = "Elite dragon outside the Caverns of Time in Tanaris. Bring a group.",
            }),
            Quest(6585, "dragons", {
                todo = "Elite dragon in the Wetlands. Bring a group.",
            }),
            Quest(6582, "dragons", {
                todo = "Elite dragon inside the Mazthoril cave in Winterspring. Bring a group.",
            }),
            Quest(6601, "finale"),
            Quest(6602, "finale", {
                todo = "Defeat General Drakkisath in Upper Blackrock Spire, loot the blood and bring it to Rexxar in Desolace.",
            }),
        },
        ending = "Done! Keep the Drakefire Amulet in your bags or bank for good: it is your key to Onyxia's Lair.",
    }))
else
    tinsert(EPIC, Chain({
        id = "onyxia",
        title = "Onyxia's Lair Attunement",
        site = "onyxia-attunement-guide",
        minLevel = 48,
        reward = 16309,
        groups = {
            { id = "steppes", title = "Morgan's Vigil" },
            { id = "depths", title = "Blackrock Depths" },
            { id = "city", title = "Stormwind and Winterspring" },
        },
        steps = {
            Quest(4182, "steppes", {
                todo = "Start with Helendis Riverhorn at Morgan's Vigil in the Burning Steppes.",
                spots = { { 1428, 85.8, 68.9, "Helendis Riverhorn" } },
            }),
            Quest(4224, "steppes", { quests = { 4183, 4184, 4185, 4186, 4223 } }),
            Quest(4241, "steppes"),
            Quest(4242, "depths", {
                todo = "Windsor is held in the Detention Block of Blackrock Depths.",
            }),
            Quest(4264, "depths", {
                todo = "Kill monsters anywhere inside Blackrock Depths until A Crumpled Up Note drops.",
            }),
            Quest(4282, "depths", {
                todo = "Defeat General Angerforge and Golem Lord Argelmach for Windsor's two tablets.",
            }),
            Quest(4322, "depths", {
                todo = "Clear the prison wing first, then talk to Windsor and stay with him all the way out.",
            }),
            Quest(6402, "city"),
            Quest(6403, "city", {
                todo = "Follow Windsor into Stormwind Keep and help Bolvar Fordragon.",
            }),
            Quest(6501, "city", {
                todo = "Take the cave teleport rune in Mazthoril, Winterspring, up to Haleh.",
            }),
            Quest(6502, "city", {
                todo = "Defeat General Drakkisath in Upper Blackrock Spire, loot the blood and return to Haleh.",
            }),
        },
        ending = "Done! Keep the Drakefire Amulet in your bags or bank for good: it is your key to Onyxia's Lair.",
    }))
end

--------------------------------------------------------------------------------
-- 爱与家庭：提里奥·弗丁
--------------------------------------------------------------------------------

tinsert(EPIC, Chain({
    id = "inDreams",
    title = "In Dreams: Tirion Fordring",
    site = "in-dreams-fordring-quest-chain",
    minLevel = 52,
    groups = {
        { id = "cleanup", title = "Tirion's three tasks", parallel = true },
        { id = "relics", title = "Relics of the past" },
        { id = "strat", title = "Stratholme" },
        { id = "hearth", title = "Hearthglen" },
    },
    steps = {
        Quest(5542, "cleanup", { spots = { { 1423, 7.6, 43.7, "Tirion Fordring" } } }),
        Quest(5543, "cleanup"),
        Quest(5544, "cleanup"),
        Quest(5742, "relics"),
        Quest(5781, "relics", {
            todo = "Click the Loose Dirt Mound at Blackwood Lake. Mercutio Filthgorger appears at once.",
            spots = { { 1423, 28.2, 86.2, "Taelan's Hammer" } },
        }),
        Quest(5845, "relics", {
            todo = "Dive into the pool in Northdale for the lost banner.",
            spots = { { 1423, 71.2, 34.0, "The lost banner" } },
        }),
        Quest(5846, "strat", {
            todo = "Bring a group into the Scarlet side of Stratholme and take the painting from the wall of the Scarlet Bastion.",
        }),
        Quest(5848, "strat"),
        Quest(5861, "hearth"),
        Quest(5862, "hearth", {
            todo = "Wear the Scarlet disguise and find Taelan in the keep of Hearthglen.",
            spots = { { 1422, 45.8, 18.2, "Taelan Fordring" } },
        }),
        Quest(5944, "hearth", {
            todo = "Bring a full group: escort Taelan out of Hearthglen and hold against the ambush at the tower.",
        }),
    },
    ending = "Done! Choose your reward from the four upgraded items.",
}))

--------------------------------------------------------------------------------
-- 达隆郡之战
--------------------------------------------------------------------------------

tinsert(EPIC, Chain({
    id = "darrowshire",
    title = "The Battle of Darrowshire",
    site = "battle-of-darrowshire-quest-chain",
    minLevel = 50,
    reward = 15856,
    groups = {
        { id = "pamela", title = "Pamela and Chromie" },
        { id = "carlin", title = "Carlin Redpath" },
        { id = "heroes", title = "Heroes and villains", parallel = true },
        { id = "battle", title = "The battle" },
    },
    steps = {
        Quest(5149, "pamela", {
            quests = { 5142, 5601 },
            todo = "Find Pamela Redpath in the ruins of Darrowshire and search the three ruined houses for the doll.",
            spots = { { 1423, 36.4, 90.8, "Pamela Redpath" } },
        }),
        Quest(5152, "pamela", { spots = { { 1422, 49.2, 78.4, "Marlene Redpath" } } }),
        Quest(5153, "pamela", {
            todo = "Clear the undead outside the inn at Andorhal first, then go upstairs to Chromie.",
            spots = { { 1422, 39.5, 66.8, "Chromie" } },
        }),
        Quest(5154, "pamela", {
            todo = "Find the one intact book among the decoys in the Andorhal town hall.",
        }),
        Quest(5241, "carlin", {
            optional = true,
            todo = "Optional: free 15 Darrowshire Spirits by clicking the spirit that rises from each ghoul.",
            spots = { { 1423, 81.5, 59.8, "Carlin Redpath" } },
        }),
        Quest(5211, "carlin", { optional = true }),
        Quest(5210, "carlin", { spots = { { 1423, 81.5, 59.8, "Carlin Redpath" } } }),
        Quest(5168, "heroes"),
        Quest(5181, "heroes"),
        Quest(5206, "battle", {
            todo = "Bring Redpath's Shield, Davil's Libram, the Shattered Sword of Marduk and Horgus' Skull to Carlin.",
        }),
        Quest(5941, "battle"),
        Quest(5721, "battle", {
            todo = "Bring three to five players: hold Darrowshire Square and keep Joseph Redpath alive.",
            spots = { { 1423, 38.6, 91.2, "Darrowshire Square" } },
        }),
        Quest(5942, "battle"),
    },
    ending = "Done! Choose one of the three rewards.",
}))

--------------------------------------------------------------------------------
-- 林克的冒险
--------------------------------------------------------------------------------

tinsert(EPIC, Chain({
    id = "linken",
    title = "Linken's Adventure",
    site = "linkens-adventure-quest-chain",
    minLevel = 47,
    reward = 11905,
    groups = {
        { id = "one", title = "Part one" },
        { id = "two", title = "Part two" },
        { id = "three", title = "Part three" },
    },
    steps = {
        Quest(3844, "one", {
            quests = { 3845 },
            todo = "Swim out to the raft in the lake and click the Small Pack.",
            spots = { { 1449, 63.1, 68.5, "Small Pack" }, { 1449, 44.7, 8.1, "Linken" } },
        }),
        Quest(3908, "one", {
            todo = "Show the photograph to Donova Snowden in Winterspring.",
            spots = { { 1452, 61.6, 38.6, "Donova Snowden" } },
        }),
        Quest(3909, "two"),
        Quest(3912, "two"),
        Quest(3913, "two"),
        Quest(3914, "two"),
        Quest(3941, "three"),
        Quest(3942, "three"),
        Quest(4084, "three"),
        Quest(4005, "three", { spots = { { 1446, 70.3, 49.9, "Aquementas" } } }),
        Quest(3961, "three"),
        Quest(3962, "three", {
            todo = "Use the Silver Totem to strip Blazerunner's shield. Bring a friend if you are below level 55.",
            spots = { { 1449, 49.7, 45.7, "Blazerunner" } },
        }),
    },
    ending = "Done! Linken's Boomerang is yours, along with your choice of an upgraded rare weapon.",
}))

--------------------------------------------------------------------------------
-- 失踪的使节（联盟）
--------------------------------------------------------------------------------

if faction ~= "H" then
    tinsert(EPIC, Chain({
        id = "diplomat",
        title = "The Missing Diplomat",
        site = "the-missing-diplomat-quest-chain",
        minLevel = 28,
        reward = 6757,
        groups = {
            { id = "stormwind", title = "Stormwind and Duskwood" },
            { id = "menethil", title = "Menethil Harbor" },
            { id = "theramore", title = "Theramore" },
        },
        steps = {
            Quest(1243, "stormwind", {
                ownTitle = true, title = "Follow the Defias trail in Stormwind", quests = { 1274, 1241, 1242 },
                todo = "Pick up the chain from Thomas in Cathedral Square.",
                spots = { { 1453, 51.4, 45.8, "Thomas" } },
            }),
            Quest(1245, "stormwind", { ownTitle = true, title = "Duskwood: the Defias lead", quests = { 1244 } }),
            Quest(1247, "stormwind", { ownTitle = true, title = "Back in Stormwind: the next lead", quests = { 1246, 1447 } }),
            Quest(1250, "menethil", {
                ownTitle = true, title = "Subdue the brawler at the inn", quests = { 1248, 1249 },
                todo = "Ask the barkeep about the local bruiser, then beat him until he talks. He does not need to die.",
                spots = { { 1437, 10.6, 60.8, "Mikhail" } },
            }),
            Quest(1264, "theramore", { ownTitle = true, title = "Sail to Theramore" }),
            Quest(1266, "theramore", {
                ownTitle = true, title = "Confront Private Hendel", quests = { 1265 },
                todo = "Defeat Private Hendel at the ruined tower in the marsh.",
                spots = { { 1445, 45.1, 24.6, "Private Hendel" } },
            }),
            Quest(1267, "theramore", {
                ownTitle = true, title = "Report to Jaina Proudmoore", quests = { 1324 },
                todo = "Stay for the interrogation, then return to the tower in Theramore.",
                spots = { { 1445, 66.3, 49.0, "Jaina Proudmoore" } },
            }),
        },
        ending = "Done! Jaina's Signet Ring is yours.",
    }))
end

--------------------------------------------------------------------------------
-- 黑石深渊拯救公主（两个阵营是两条不同的线）
--------------------------------------------------------------------------------

if faction == "H" then
    tinsert(EPIC, Chain({
        id = "princess",
        title = "Save the Princess",
        site = "save-the-princess-brd-quest-chain",
        minLevel = 48,
        groups = {
            { id = "kargath", title = "Kargath" },
            { id = "prison", title = "Blackrock Depths prison" },
            { id = "rescue", title = "Thrall and the rescue" },
        },
        steps = {
            Quest(3906, "kargath", {
                todo = "Take Disharmony of Flame from Thunderheart in Kargath and slay Overmaster Pyron in the quarry outside Blackrock Depths.",
                spots = { { 1418, 3.3, 48.3, "Thunderheart" } },
            }),
            Quest(3981, "prison", {
                todo = "Galamav the Marksman in Kargath gives you this one. Loot the Prison Cell Key from High Interrogator Gerstahn to open the cells.",
                spots = { { 1418, 6.0, 47.7, "Galamav the Marksman" } },
            }),
            Quest(3982, "prison", { todo = "Defend Commander Gor'shak from the Dark Iron wave." }),
            Quest(4001, "prison", { todo = "Question Kharan Mighthammer in the next cell, then report to Thrall in Orgrimmar." }),
            Quest(4002, "rescue", { spots = { { 1454, 31.7, 37.8, "Thrall" } } }),
            Quest(4003, "rescue", {
                todo = "Kill Emperor Dagran Thaurissan and keep Princess Moira alive: stop cleave and AoE as he gets low, then talk to her.",
            }),
            Quest(4004, "rescue", { spots = { { 1454, 31.7, 37.8, "Thrall" } } }),
        },
        ending = "Done! Choose Thrall's Resolve or the Eye of Orgrimmar.",
    }))
else
    tinsert(EPIC, Chain({
        id = "princess",
        title = "Save the Princess",
        site = "save-the-princess-brd-quest-chain",
        minLevel = 50,
        groups = {
            { id = "ruins", title = "The Ruins of Thaurissan" },
            { id = "prison", title = "Blackrock Depths prison" },
            { id = "rescue", title = "Magni and the rescue" },
        },
        steps = {
            Quest(3702, "ruins", {
                todo = "Talk to Royal Historian Archesonus in Ironforge.",
                spots = { { 1455, 38.4, 55.3, "Royal Historian Archesonus" } },
            }),
            Quest(3701, "ruins", {
                todo = "Gather the intelligence from the Thaurissan Relics in the Burning Steppes.",
                spots = { { 1428, 61.3, 39.1, "Ruins of Thaurissan" } },
            }),
            Quest(4341, "prison", {
                todo = "King Magni Bronzebeard gives you this one. Loot the Prison Cell Key from High Interrogator Gerstahn to open Kharan's cell.",
                spots = { { 1455, 39.1, 56.2, "King Magni Bronzebeard" } },
            }),
            Quest(4342, "prison"),
            Quest(4361, "rescue", { spots = { { 1455, 39.1, 56.2, "King Magni Bronzebeard" } } }),
            Quest(4362, "rescue", {
                todo = "Kill Emperor Dagran Thaurissan and keep Princess Moira alive: stop cleave and AoE as he gets low, then talk to her.",
            }),
            Quest(4363, "rescue", { spots = { { 1455, 39.1, 56.2, "King Magni Bronzebeard" } } }),
        },
        ending = "Done! Choose Magni's Will or the Songstone of Ironforge.",
    }))
end

--------------------------------------------------------------------------------
-- 末日颅骨
--------------------------------------------------------------------------------

tinsert(EPIC, Chain({
    id = "skull",
    title = "Skull of Impending Doom",
    site = "skull-of-impending-doom-quest-chain",
    minLevel = 30,
    reward = 4984,
    groups = {
        { id = "uldaman", title = "Badlands and Uldaman" },
        { id = "capital", title = "Your capital" },
        { id = "relics", title = "Three elite relics" },
        { id = "finale", title = "Back to Theldurin" },
    },
    steps = {
        Quest(709, "uldaman", {
            todo = "Take Solution to Doom from Theldurin the Lost at Agmond's End, then loot the Tablet of Ryun'eh from the Ancient Chest in Uldaman.",
            spots = { { 1418, 51.4, 76.9, "Theldurin the Lost" } },
        }),
        {
            id = "digest", group = "capital", quest = { A = 727, H = 728 },
            todo = "Theldurin the Lost gives you this one.",
            spots = {
                { 1455, 50.8, 5.6, "Gerrig Bonegrip", "A" },
                { 1458, 53.7, 54.5, "Keeper Bel'dugar", "H" },
            },
        },
        {
            id = "relics", group = "relics", quest = { A = 735, H = 736 },
            todo = "Your capital contact gives you this one.",
            active = "Slay Grel'borg the Miser in Alterac, Dagun the Ravenous off northern Dustwallow Marsh and Mogh the Undying in Stranglethorn Vale. All three are level 44 elites.",
            spots = {
                { 1416, 35.6, 54.4, "Grel'borg the Miser" },
                { 1434, 47.7, 44.3, "Mogh the Undying" },
            },
        },
        Quest(737, "finale", { spots = { { 1418, 51.4, 76.9, "Theldurin the Lost" } } }),
    },
    ending = "Done! The Skull of Impending Doom is yours: its self-damage breaks Polymorph, Sap and Blind.",
}))

--------------------------------------------------------------------------------
-- 河林血领主之环（部落）
--------------------------------------------------------------------------------

if faction ~= "A" then
    local function Fight(id, title, extra)
        local step = Quest(id, "arena", { ownTitle = true, title = title,
            spots = { { 2548, 65.7, 20.2, "Bolder'ok Arena" } } })
        for key, value in pairs(extra or {}) do
            step[key] = value
        end
        return step
    end
    tinsert(EPIC, Chain({
        id = "bloodmaster",
        title = "Bloodmaster's Ring",
        site = "bloodmasters-ring-riverglades-quest-chain",
        minLevel = 36,
        groups = {
            { id = "rogmar", title = "Rog'mar and Sunnyglade" },
            { id = "arena", title = "The Bolder'ok arena" },
        },
        steps = {
            Quest(94727, "rogmar", {
                todo = "Take the lead from Tran'gul at Rog'mar, meet Clubtoe at Sunnyglade and kill the level 41 elite two-headed ogre.",
                spots = {
                    { 2548, 59.46, 44.08, "Tran'gul" },
                    { 2548, 49.9, 47.1, "Clubtoe" },
                    { 2548, 44.9, 51.0, "Two-headed ogre" },
                },
            }),
            Quest(95420, "rogmar", {
                quests = { 95418 },
                todo = "Back at Rog'mar, Tran'gul sends you north to Bolder'ok peak with the trophy.",
                spots = { { 2548, 64.42, 14.65, "Clugfist" } },
            }),
            Quest(94668, "arena", {
                ownTitle = true, title = "Meet Jezap Jinglesprocket",
                spots = { { 2548, 65.6, 21.19, "Jezap Jinglesprocket" } },
            }),
            Quest(94669, "arena", { todo = "Bring 1 gold for the entry fee." }),
            Fight(94670, "Arena: Buzzbeak"),
            Fight(94739, "Arena: Kronk"),
            Fight(94962, "Arena: Bonegnaw"),
            Fight(94964, "Arena: Mog'thar"),
            Quest(94733, "arena", { todo = "Gobam waits just east of Clugfist's camp." }),
            Quest(94734, "arena", { todo = "Gather 8 Sweetberries near the coastal farms and 12 Riverweed from the river." }),
            Quest(94737, "arena"),
            Fight(94965, "Arena: Snufflesnout"),
            Fight(95063, "Arena: Chub'chob", {
                spots = {
                    { 2548, 65.7, 20.2, "Bolder'ok Arena" },
                    { 2548, 64.42, 14.65, "Clugfist" },
                },
            }),
        },
        ending = "Done! Pick one of three item level 45 rings from Clugfist.",
    }))
end

--------------------------------------------------------------------------------
-- 联盟的四条：达图尔魔棒、斯塔文的传说、暮色森林三线
--------------------------------------------------------------------------------

if faction ~= "H" then
    local function Own(id, group, title, extra)
        local step = Quest(id, group, extra)
        step.ownTitle, step.title = true, title
        return step
    end

    tinsert(EPIC, Chain({
        id = "dartol",
        title = "Raene's Cleansing",
        site = "dartols-rod-replica-quest-chain",
        minLevel = 18,
        reward = 276242,
        groups = {
            { id = "lake", title = "Astranaar and Lake Falathim" },
            { id = "rod", title = "Forging the rod" },
            { id = "furbolg", title = "The furbolg finale" },
        },
        steps = {
            Own(991, "lake", "Find Teronis' Corpse", {
                todo = "Raene Wolfrunner in Astranaar starts the chain.",
                spots = {
                    { 1440, 36.6, 49.6, "Raene Wolfrunner" },
                    { 1440, 20.3, 42.3, "Teronis' Corpse" },
                },
            }),
            Own(1023, "lake", "Glowing Gem from the murlocs", {
                todo = "Kill Saltspittle murlocs on the shore until the Glowing Gem drops, then return to Raene.",
                spots = { { 1440, 20.4, 42.7, "Saltspittle murlocs" } },
            }),
            Own(1024, "rod", "Meet Shael'dryn", { spots = { { 1440, 53.5, 46.2, "Shael'dryn" } } }),
            Own(1026, "rod", "Open the Worn Chest", {
                todo = "Withered and Crazed Ancients drop the Wooden Key (about 5%). Open the Worn Chest with it.",
                spots = { { 1440, 54.4, 35.4, "Worn Chest" } },
            }),
            Own(1027, "rod", "Open the Rusty Chest", {
                todo = "Open the Rusty Chest among the slimes along the south-east road.",
                spots = { { 1440, 70.0, 75.0, "Slimes" } },
            }),
            Own(1028, "rod", "Climb to the Hidden Shrine", {
                todo = "Take the mountain trail to the Hidden Shrine. After turning in, click the shrine again for the next step.",
                spots = {
                    { 1440, 55.0, 51.0, "Mountain trail" },
                    { 1440, 56.4, 49.2, "Hidden Shrine" },
                },
            }),
            Own(1055, "rod", "Back to Shael'dryn", { spots = { { 1440, 53.5, 46.2, "Shael'dryn" } } }),
            Own(1029, "rod", "Report to Raene", { spots = { { 1440, 36.6, 49.6, "Raene Wolfrunner" } } }),
            Own(1030, "furbolg", "Talk to Krolg as a furbolg", {
                todo = "Use Dartol's Rod of Transformation before you talk to Krolg above the waterfall.",
                spots = { { 1440, 50.8, 75.1, "Krolg" } },
            }),
            Own(1045, "furbolg", "Slay Ran Bloodtooth", {
                spots = {
                    { 1440, 55.1, 77.5, "Bloodtooth Guards" },
                    { 1440, 54.8, 79.6, "Ran Bloodtooth" },
                },
            }),
            Own(1046, "furbolg", "Return to Raene", { spots = { { 1440, 36.6, 49.6, "Raene Wolfrunner" } } }),
        },
        ending = "Done! The Replica Dartol's Rod is yours to keep, along with the Ring of Pure Silver.",
    }))

    tinsert(EPIC, Chain({
        id = "stalvan",
        title = "The Legend of Stalvan",
        site = "legend-of-stalvan-quest-chain",
        minLevel = 22,
        groups = {
            { id = "moonbrook", title = "Darkshire and Moonbrook" },
            { id = "elwynn", title = "Goldshire, Stormwind and Eastvale" },
            { id = "manor", title = "Darkshire and Manor Mistmantle" },
        },
        steps = {
            Own(66, "moonbrook", "Madame Eva's story", {
                spots = {
                    { 1431, 75.8, 45.3, "Madame Eva" },
                    { 1431, 72.5, 46.9, "Clerk Daltry" },
                },
            }),
            Own(67, "moonbrook", "The Moonbrook footlocker", { spots = { { 1436, 41.5, 66.7, "Old Footlocker" } } }),
            Own(68, "moonbrook", "Back to Clerk Daltry", { spots = { { 1431, 72.5, 46.9, "Clerk Daltry" } } }),
            Own(69, "elwynn", "Innkeeper Farley in Goldshire", { spots = { { 1429, 43.8, 65.8, "Innkeeper Farley" } } }),
            Own(70, "elwynn", "The upstairs Storage Chest", { spots = { { 1429, 44.3, 65.8, "Storage Chest" } } }),
            Own(72, "elwynn", "The Sealed Crate in Stormwind", { spots = { { 1453, 42.5, 72.0, "Sealed Crate" } } }),
            Own(74, "elwynn", "Marshal Haggard in Eastvale", { spots = { { 1429, 84.6, 69.4, "Marshal Haggard" } } }),
            Own(75, "elwynn", "Marshal Haggard's Chest", { spots = { { 1429, 85.7, 69.5, "Marshal Haggard's Chest" } } }),
            Own(78, "manor", "Tavernkeep Smitts", { spots = { { 1431, 73.8, 44.5, "Tavernkeep Smitts" } } }),
            Own(79, "manor", "Commander Althea Ebonlocke", { spots = { { 1431, 73.5, 46.8, "Commander Althea Ebonlocke" } } }),
            Own(80, "manor", "Clerk Daltry once more", { spots = { { 1431, 72.5, 46.9, "Clerk Daltry" } } }),
            Own(97, "manor", "Execution orders", { spots = { { 1431, 73.5, 46.8, "Commander Althea Ebonlocke" } } }),
            Own(98, "manor", "Slay Stalvan Mistmantle", {
                todo = "Clear the ground floor of Manor Mistmantle before pulling upstairs. Stalvan is level 35.",
                spots = { { 1431, 77.3, 36.2, "Stalvan Mistmantle" } },
            }),
        },
        ending = "Done! Pick the Ring of Ruin or a Forlorn Spirits reward from Madame Eva.",
    }))

    tinsert(EPIC, Chain({
        id = "morladim",
        title = "Mor'Ladim",
        site = "morladim-and-svens-revenge-quest-chain",
        minLevel = 28,
        reward = 2000,
        groups = {
            { id = "grave", title = "The weathered grave" },
        },
        steps = {
            Quest(225, "grave", {
                todo = "Click A Weathered Grave at the Darkened Bank, then tell Sirra Von'Indi in Darkshire.",
                spots = {
                    { 1431, 17.7, 29.1, "A Weathered Grave" },
                    { 1431, 72.6, 47.6, "Sirra Von'Indi" },
                },
            }),
            Quest(227, "grave", { spots = { { 1431, 73.5, 46.8, "Commander Althea Ebonlocke" } } }),
            Quest(228, "grave", {
                todo = "Mor'Ladim is a level 35 elite patrolling Raven Hill Cemetery. Bring two or three players.",
                spots = { { 1431, 16.7, 37.4, "Mor'Ladim" } },
            }),
            Quest(229, "grave", { spots = { { 1431, 74.0, 47.8, "Watcher Ladimore" } } }),
            Quest(231, "grave", { spots = { { 1431, 17.7, 29.1, "A Weathered Grave" } } }),
        },
        ending = "Done! Archeus and the Ladimore Heirloom Ring are both yours.",
    }))

    tinsert(EPIC, Chain({
        id = "sven",
        title = "Sven's Revenge",
        site = "morladim-and-svens-revenge-quest-chain",
        minLevel = 20,
        groups = {
            { id = "figure", title = "The shadowy figure" },
            { id = "worth", title = "Proving your worth" },
            { id = "fel", title = "Morbent Fel" },
        },
        steps = {
            Quest(95, "figure", {
                todo = "Sven Yorgen waits at the Hushed Bank.",
                spots = { { 1431, 7.8, 34.1, "Sven Yorgen" } },
            }),
            Quest(230, "figure", { spots = { { 1431, 49.9, 77.7, "Mound of loose dirt" } } }),
            Quest(262, "figure", { spots = { { 1431, 75.8, 45.3, "Madame Eva" } } }),
            Quest(265, "figure", { spots = { { 1431, 72.5, 46.9, "Clerk Daltry" } } }),
            Quest(266, "figure", { spots = { { 1431, 73.8, 44.5, "Tavernkeep Smitts" } } }),
            Quest(453, "figure", { spots = { { 1431, 18.4, 56.4, "Jitters" } } }),
            Quest(268, "figure", { spots = { { 1431, 7.8, 34.1, "Sven Yorgen" } } }),
            Quest(323, "worth", {
                todo = "Clear Skeletal Raiders and Healers in Raven Hill Cemetery.",
                spots = { { 1431, 16.4, 36.0, "Skeletal Raiders" } },
            }),
            Quest(269, "worth", { spots = { { 1453, 49.9, 46.0, "Bishop Farthing" } } }),
            Quest(270, "worth", { spots = { { 1437, 10.6, 60.6, "Glorin Steelbrow" } } }),
            Quest(321, "worth", { spots = { { 1437, 12.1, 64.2, "Waterlogged Chest" } } }),
            Quest(324, "worth", { spots = { { 1437, 10.8, 67.6, "Bluegill Raiders" } } }),
            Quest(322, "fel", { spots = { { 1453, 59.7, 33.8, "Grimand Elmore" } } }),
            Quest(325, "fel"),
            Quest(55, "fel", {
                todo = "Use Morbent's Bane from your bags on Morbent Fel to strip his shield, then burn him down.",
                spots = { { 1431, 16.9, 33.4, "Morbent Fel" } },
            }),
        },
        ending = "Done! The Torch of Holy Flame plus a gear choice are yours.",
    }))

    tinsert(EPIC, Chain({
        id = "embalmer",
        title = "The Embalmer and Eliza",
        site = "morladim-and-svens-revenge-quest-chain",
        minLevel = 20,
        groups = {
            { id = "thread", title = "Errands for Abercrombie" },
            { id = "note", title = "Abercrombie's note" },
            { id = "eliza", title = "Bride of the Embalmer" },
        },
        steps = {
            Quest(148, "thread", {
                todo = "Abercrombie lives in the shack north of Raven Hill Cemetery.",
                spots = { { 1431, 28.1, 31.5, "Abercrombie" } },
            }),
            Quest(149, "thread", { spots = { { 1431, 75.8, 45.3, "Madame Eva" } } }),
            Quest(154, "thread"),
            Quest(157, "thread", { spots = { { 1431, 28.1, 31.5, "Abercrombie" } } }),
            Quest(158, "thread", { spots = { { 1431, 73.8, 44.5, "Tavernkeep Smitts" } } }),
            Quest(156, "thread", { todo = "Skeletal Horrors and Fiends in Raven Hill Cemetery drop the Rot Blossoms." }),
            Quest(159, "thread", { spots = { { 1431, 28.1, 31.5, "Abercrombie" } } }),
            Quest(133, "thread", { spots = { { 1431, 23.3, 33.2, "Ghoul Ribs" } } }),
            Quest(134, "thread", { spots = { { 1431, 33.4, 76.3, "Abercrombie's Crate" } } }),
            Quest(160, "note", { spots = { { 1431, 71.9, 46.4, "Lord Ello Ebonlocke" } } }),
            Quest(251, "note", { spots = { { 1431, 72.6, 47.6, "Sirra Von'Indi" } } }),
            Quest(401, "note"),
            Quest(252, "note", {
                todo = "Turning this in unleashes Stitches down the Duskwood road.",
                spots = { { 1431, 71.9, 46.4, "Lord Ello Ebonlocke" } },
            }),
            Quest(253, "eliza", {
                todo = "Click Eliza's Grave beside Abercrombie's shack to summon Eliza (level 30 elite) and her skeletons.",
                spots = { { 1431, 28.9, 30.8, "Eliza's Grave" } },
            }),
        },
        ending = "Done! The Crest of Darkshire plus a shoulder choice are yours.",
    }))
end

for _, chain in ipairs(EPIC) do
    tinsert(ns.SecretChains, chain)
end
