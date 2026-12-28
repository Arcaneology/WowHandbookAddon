-- 自动生成的数据文件（tools/export_quest_supplements.py），请勿手工编辑。
local ADDON_NAME, ns = ...
local supplements = {
    [93601] = {
        name = {
            enUS = "Passing the Blame",
            zhCN = "推卸责任",
        },
        level = 45,
        chainOnly = true,
        start = {
            kind = "npc",
            id = 254674,
            name = {
                enUS = "Woodwyrd",
                zhCN = "林地怪",
            },
            map = 2652,
            x = 69.5,
            y = 71.9,
        },
        finish = {
            kind = "npc",
            id = 253527,
            name = {
                enUS = "Kog'thug the Brave",
                zhCN = "勇敢的科格苏格",
            },
            map = 2652,
            x = 72.7,
            y = 31.3,
        },
        before = { 93404 },
        rewards = {
            xp = 390,
            money = 600,
        },
    },
    [93604] = {
        name = {
            enUS = "Agamaggan's Blood",
            zhCN = "阿迦玛甘之血",
        },
        level = 45,
        min = 35,
        instances = { "razorfen-downs" },
        start = {
            kind = "npc",
            id = 253527,
            name = {
                enUS = "Kog'thug the Brave",
                zhCN = "勇敢的科格苏格",
            },
            map = 2652,
            x = 72.7,
            y = 31.3,
        },
        finish = {
            kind = "npc",
            id = 253527,
            name = {
                enUS = "Kog'thug the Brave",
                zhCN = "勇敢的科格苏格",
            },
            map = 2652,
            x = 72.7,
            y = 31.3,
        },
        before = { 93601 },
        rewards = {
            xp = 4875,
            money = 6500,
        },
    },
    [95056] = {
        name = {
            enUS = "Krol’dok No More!",
            zhCN = "踏平克罗多克！",
        },
        level = 42,
        min = 40,
        faction = "H",
        instances = { "kroldok-stronghold" },
    },
    [95790] = {
        name = {
            enUS = "Digestible Research",
            zhCN = "可消化的研究",
        },
        level = 60,
        min = 55,
        faction = "A",
        instances = { "shapers-terrace" },
        finish = {
            kind = "npc",
            id = 8256,
            name = {
                enUS = "Curator Thorius",
                zhCN = "索里奥斯馆长",
            },
            map = 1455,
            x = 70.6,
            y = 13.2,
        },
    },
    [96775] = {
        name = {
            enUS = "Zum'rah's Head",
            zhCN = "祖穆拉恩的徽记",
        },
        level = 46,
        min = 42,
        faction = "H",
        instances = { "zulfarrak" },
        start = {
            kind = "npc",
            id = 264074,
            name = {
                enUS = "Mazu'kon",
                zhCN = "马祖康",
            },
            map = 1412,
            x = 32.5,
            y = 20.6,
        },
        finish = {
            kind = "npc",
            id = 264074,
            name = {
                enUS = "Mazu'kon",
                zhCN = "马祖康",
            },
            map = 1412,
            x = 32.5,
            y = 20.6,
        },
    },
    [96776] = {
        name = {
            enUS = "An'she's Radiance",
            zhCN = "安瑟的光辉",
        },
        level = 51,
        min = 43,
        faction = "H",
        instances = { "maraudon" },
        start = {
            kind = "npc",
            id = 268557,
            name = {
                enUS = "Olana Brighthoof",
                zhCN = "奥拉娜·闪蹄",
            },
            map = 1412,
            x = 32.6,
            y = 24.1,
        },
        finish = {
            kind = "npc",
            id = 268557,
            name = {
                enUS = "Olana Brighthoof",
                zhCN = "奥拉娜·闪蹄",
            },
            map = 1412,
            x = 32.6,
            y = 24.1,
        },
    },
    [97197] = {
        name = {
            enUS = "Fragment of the Firelands",
            zhCN = "火焰之地碎片",
        },
        level = 55,
        min = 46,
        faction = "H",
        instances = { "blackrock-depths" },
        start = {
            kind = "npc",
            id = 259119,
            name = {
                enUS = "Alaana Stormwalker",
                zhCN = "阿拉娜·风暴行者",
            },
            map = 1412,
            x = 33.3,
            y = 22.5,
        },
        finish = {
            kind = "npc",
            id = 259119,
            name = {
                enUS = "Alaana Stormwalker",
                zhCN = "阿拉娜·风暴行者",
            },
            map = 1412,
            x = 33.3,
            y = 22.5,
        },
    },
    [98325] = {
        name = {
            enUS = "Blood and Thunder",
            zhCN = "鲜血与雷鸣",
        },
        level = 60,
        min = 55,
        faction = "H",
        instances = { "blackrock-spire" },
        start = {
            kind = "npc",
            id = 9077,
            name = {
                enUS = "Warlord Goretooth",
                zhCN = "军官高图斯",
            },
            map = 1418,
            x = 5.8,
            y = 47.5,
        },
        finish = {
            kind = "npc",
            id = 9077,
            name = {
                enUS = "Warlord Goretooth",
                zhCN = "军官高图斯",
            },
            map = 1418,
            x = 5.8,
            y = 47.5,
        },
    },
}

for id, quest in pairs(supplements) do
    if not ns.Data.quests[id] then
        ns.Data.quests[id] = quest
    end
    for _, dungeon in ipairs(ns.Data.dungeons) do
        for _, slug in ipairs(ns.Data.quests[id].instances or {}) do
            if dungeon.slug == slug then
                local present = false
                for _, existing in ipairs(dungeon.quests) do
                    present = present or existing == id
                end
                if not present then
                    tinsert(dungeon.quests, id)
                    table.sort(dungeon.quests)
                end
            end
        end
    end
end
