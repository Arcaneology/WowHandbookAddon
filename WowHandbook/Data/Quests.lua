-- 自动生成的数据文件，请勿手工编辑。
local ADDON_NAME, ns = ...
ns.Data = ns.Data or {}
ns.Data.quests = {
    [6564] = {
        name = {
            enUS = "Allegiance to the Old Gods",
            zhCN = "上古之神的仆从",
        },
        level = 22,
        min = 17,
        faction = "H",
        instances = { "blackfathom-deeps" },
        start = {
            kind = "item",
            id = 16790,
            name = {
                enUS = "Damp Note",
                zhCN = "潮湿的便笺",
            },
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 12736,
            name = {
                enUS = "Je'neu Sancrea",
                zhCN = "耶努萨克雷",
            },
            map = 1440,
            x = 11.56,
            y = 34.29,
        },
        before = { 6562 },
        after = { 6565 },
        summary = {
            enUS = "Bring the Damp Note to Je'neu Sancrea in Ashenvale.",
            zhCN = "把潮湿的便笺交给灰谷的耶努萨克雷。",
        },
        objectives = {
            enUS = { "Damp Note" },
            zhCN = { "潮湿的便笺" },
        },
        rewards = {
            xp = 1300,
            money = 1100,
            reputation = {
                {
                    name = {
                        enUS = "Darkspear Trolls",
                        zhCN = "暗矛巨魔",
                    },
                    value = 75,
                },
            },
        },
    },
    [6563] = {
        name = {
            enUS = "The Essence of Aku'Mai",
            zhCN = "阿库麦尔水晶",
        },
        level = 22,
        min = 17,
        faction = "H",
        instances = { "blackfathom-deeps" },
        start = {
            kind = "npc",
            id = 12736,
            name = {
                enUS = "Je'neu Sancrea",
                zhCN = "耶努萨克雷",
            },
            map = 1440,
            x = 11.56,
            y = 34.29,
        },
        finish = {
            kind = "npc",
            id = 12736,
            name = {
                enUS = "Je'neu Sancrea",
                zhCN = "耶努萨克雷",
            },
            map = 1440,
            x = 11.56,
            y = 34.29,
        },
        before = { 6562 },
        summary = {
            enUS = "Bring 20 Sapphires of Aku'Mai to Je'neu Sancrea in Ashenvale.",
            zhCN = "收集20颗阿库麦尔蓝宝石，把它们交给灰谷的耶努萨克雷。",
        },
        objectives = {
            enUS = { "Sapphire of Aku'Mai ×20" },
            zhCN = { "阿库麦尔蓝宝石 ×20" },
        },
        rewards = {
            xp = 1750,
            money = 1400,
            reputation = {
                {
                    name = {
                        enUS = "Darkspear Trolls",
                        zhCN = "暗矛巨魔",
                    },
                    value = 100,
                },
                {
                    name = {
                        enUS = "Earthen Ring",
                        zhCN = "大地之环",
                    },
                    value = 150,
                },
            },
        },
    },
    [6562] = {
        name = {
            enUS = "Trouble in the Deeps",
            zhCN = "帮助耶努萨克雷",
        },
        level = 22,
        min = 17,
        faction = "H",
        instances = { "blackfathom-deeps" },
        start = {
            kind = "npc",
            id = 11862,
            name = {
                enUS = "Tsunaman",
                zhCN = "苏纳曼",
            },
            map = 1442,
            x = 47.2,
            y = 64.2,
        },
        finish = {
            kind = "npc",
            id = 12736,
            name = {
                enUS = "Je'neu Sancrea",
                zhCN = "耶努萨克雷",
            },
            map = 1440,
            x = 11.6,
            y = 34.2,
        },
        after = { 6563, 6564, 6565 },
        summary = {
            enUS = "Speak to Je'neu Sancrea in Ashenvale.",
            zhCN = "与灰谷的耶努萨克雷谈一谈。",
        },
        rewards = {
            xp = 440,
            reputation = {
                {
                    name = {
                        enUS = "Darkspear Trolls",
                        zhCN = "暗矛巨魔",
                    },
                    value = 25,
                },
                {
                    name = {
                        enUS = "Earthen Ring",
                        zhCN = "大地之环",
                    },
                    value = 100,
                },
            },
        },
    },
    [971] = {
        name = {
            enUS = "Knowledge in the Deeps",
            zhCN = "深渊中的知识",
        },
        level = 23,
        min = 18,
        faction = "A",
        instances = { "blackfathom-deeps" },
        start = {
            kind = "npc",
            id = 2786,
            name = {
                enUS = "Gerrig Bonegrip",
                zhCN = "葛利·硬骨",
            },
            map = 1455,
            x = 50.83,
            y = 5.62,
        },
        finish = {
            kind = "npc",
            id = 2786,
            name = {
                enUS = "Gerrig Bonegrip",
                zhCN = "葛利·硬骨",
            },
            map = 1455,
            x = 50.83,
            y = 5.62,
        },
        summary = {
            enUS = "Bring the Lorgalis Manuscript to Gerrig Bonegrip in the Forlorn Cavern in Ironforge.",
            zhCN = "把洛迦里斯手稿带给铁炉堡的葛利·硬骨。",
        },
        objectives = {
            enUS = { "Lorgalis Manuscript" },
            zhCN = { "洛迦里斯手稿" },
        },
        rewards = {
            xp = 6550,
            items = {
                {
                    id = 6743,
                    count = 1,
                },
            },
            reputation = {
                {
                    name = {
                        enUS = "Ironforge",
                        zhCN = "铁炉堡",
                    },
                    value = 50,
                },
            },
        },
    },
    [1198] = {
        name = {
            enUS = "In Search of Thaelrid",
            zhCN = "寻找塞尔瑞德",
        },
        level = 24,
        min = 18,
        faction = "A",
        instances = { "blackfathom-deeps" },
        start = {
            kind = "npc",
            id = 4786,
            name = {
                enUS = "Dawnwatcher Shaedlass",
                zhCN = "哨兵山德拉斯",
            },
            map = 1457,
            x = 55.36,
            y = 25.03,
        },
        finish = {
            kind = "npc",
            id = 4787,
            name = {
                enUS = "Argent Guard Thaelrid",
                zhCN = "银月守卫塞尔瑞德",
            },
        },
        after = { 1200 },
        summary = {
            enUS = "Seek out Argent Guard Thaelrid in Blackfathom Deeps.",
            zhCN = "到黑色深渊去找到银月守卫塞尔瑞德。",
        },
        rewards = {
            xp = 5700,
            reputation = {
                {
                    name = {
                        enUS = "Argent Dawn",
                        zhCN = "银色黎明",
                    },
                    value = 150,
                },
                {
                    name = {
                        enUS = "Darnassus",
                        zhCN = "达纳苏斯",
                    },
                    value = 150,
                },
            },
        },
    },
    [1275] = {
        name = {
            enUS = "Researching the Corruption",
            zhCN = "研究堕落",
        },
        level = 24,
        min = 18,
        faction = "A",
        instances = { "blackfathom-deeps" },
        start = {
            kind = "npc",
            id = 8997,
            name = {
                enUS = "Gershala Nightwhisper",
                zhCN = "戈沙拉·夜语",
            },
            map = 1439,
            x = 38.33,
            y = 43.04,
        },
        finish = {
            kind = "npc",
            id = 8997,
            name = {
                enUS = "Gershala Nightwhisper",
                zhCN = "戈沙拉·夜语",
            },
            map = 1439,
            x = 38.33,
            y = 43.04,
        },
        before = { 3765 },
        summary = {
            enUS = "Gershala Nightwhisper in Auberdine wants 8 Corrupt Brain stems.",
            zhCN = "奥伯丁的戈沙拉·夜语需要8块堕落者的脑干。",
        },
        objectives = {
            enUS = { "Corrupted Brain Stem ×8" },
            zhCN = { "堕落者的脑干 ×8" },
        },
        rewards = {
            xp = 2400,
            money = 3500,
            choices = {
                {
                    id = 7003,
                    count = 1,
                },
                {
                    id = 7004,
                    count = 1,
                },
                {
                    id = 270021,
                    count = 1,
                },
            },
            reputation = {
                {
                    name = {
                        enUS = "Darnassus",
                        zhCN = "达纳苏斯",
                    },
                    value = 150,
                },
            },
        },
    },
    [3765] = {
        name = {
            enUS = "The Corruption Abroad",
            zhCN = "遥远的旅途",
        },
        level = 24,
        min = 18,
        faction = "A",
        instances = { "blackfathom-deeps" },
        start = {
            kind = "npc",
            id = 4984,
            name = {
                enUS = "Argos Nightwhisper",
                zhCN = "阿古斯·夜语",
            },
            map = 1453,
            x = 36.2,
            y = 67.6,
        },
        finish = {
            kind = "npc",
            id = 8997,
            name = {
                enUS = "Gershala Nightwhisper",
                zhCN = "戈沙拉·夜语",
            },
            map = 1439,
            x = 38.33,
            y = 43.04,
        },
        after = { 1275 },
        summary = {
            enUS = "Travel to Gershala Nightwhisper in Auberdine.",
            zhCN = "到奥伯丁的戈沙拉·夜语那儿去。",
        },
        rewards = {
            xp = 1450,
            money = 1300,
        },
    },
    [1199] = {
        name = {
            enUS = "Twilight Falls",
            zhCN = "暮光之锤的末日",
        },
        level = 25,
        min = 20,
        faction = "A",
        instances = { "blackfathom-deeps" },
        start = {
            kind = "npc",
            id = 4784,
            name = {
                enUS = "Argent Guard Manados",
                zhCN = "银月守卫玛纳杜斯",
            },
            map = 1457,
            x = 55.24,
            y = 23.99,
        },
        finish = {
            kind = "npc",
            id = 4784,
            name = {
                enUS = "Argent Guard Manados",
                zhCN = "银月守卫玛纳杜斯",
            },
            map = 1457,
            x = 55.24,
            y = 23.99,
        },
        summary = {
            enUS = "Bring 10 Twilight Pendants to Argent Guard Manados in Darnassus.",
            zhCN = "收集10个暮光坠饰，把它们交给达纳苏斯的银月守卫玛纳杜斯。",
        },
        objectives = {
            enUS = { "Twilight Pendant ×10" },
            zhCN = { "暮光坠饰 ×10" },
        },
        rewards = {
            xp = 6050,
            items = {
                {
                    id = 6998,
                    count = 1,
                },
                {
                    id = 7000,
                    count = 1,
                },
                {
                    id = 270025,
                    count = 1,
                },
            },
            reputation = {
                {
                    name = {
                        enUS = "Argent Dawn",
                        zhCN = "银色黎明",
                    },
                    value = 150,
                },
                {
                    name = {
                        enUS = "Darnassus",
                        zhCN = "达纳苏斯",
                    },
                    value = 150,
                },
            },
        },
    },
    [6565] = {
        name = {
            enUS = "Allegiance to the Old Gods",
            zhCN = "上古之神的仆从",
        },
        level = 26,
        min = 17,
        faction = "H",
        instances = { "blackfathom-deeps" },
        start = {
            kind = "npc",
            id = 12736,
            name = {
                enUS = "Je'neu Sancrea",
                zhCN = "耶努萨克雷",
            },
            map = 1440,
            x = 11.56,
            y = 34.29,
        },
        finish = {
            kind = "npc",
            id = 12736,
            name = {
                enUS = "Je'neu Sancrea",
                zhCN = "耶努萨克雷",
            },
            map = 1440,
            x = 11.56,
            y = 34.29,
        },
        before = { 6562, 6564 },
        summary = {
            enUS = "Kill Lorgus Jett in Blackfathom Deeps and then return to Je'neu Sancrea in Ashenvale.",
            zhCN = "杀掉黑暗深渊里的洛古斯·杰特，然后向灰谷的耶努萨克雷复命。",
        },
        objectives = {
            enUS = { "Lorgus Jett" },
            zhCN = { "洛古斯·杰特" },
        },
        rewards = {
            xp = 6300,
            money = 4000,
            choices = {
                {
                    id = 17694,
                    count = 1,
                },
                {
                    id = 17695,
                    count = 1,
                },
            },
            reputation = {
                {
                    name = {
                        enUS = "Darkspear Trolls",
                        zhCN = "暗矛巨魔",
                    },
                    value = 150,
                },
                {
                    name = {
                        enUS = "Earthen Ring",
                        zhCN = "大地之环",
                    },
                    value = 150,
                },
            },
        },
    },
    [6921] = {
        name = {
            enUS = "Amongst the Ruins",
            zhCN = "废墟之间",
        },
        level = 27,
        min = 21,
        faction = "H",
        instances = { "blackfathom-deeps" },
        start = {
            kind = "npc",
            id = 12736,
            name = {
                enUS = "Je'neu Sancrea",
                zhCN = "耶努萨克雷",
            },
            map = 1440,
            x = 11.56,
            y = 34.29,
        },
        finish = {
            kind = "npc",
            id = 12736,
            name = {
                enUS = "Je'neu Sancrea",
                zhCN = "耶努萨克雷",
            },
            map = 1440,
            x = 11.56,
            y = 34.29,
        },
        summary = {
            enUS = "Bring the Fathom Core to Je'neu Sancrea at Zoram'gar Outpost, Ashenvale.",
            zhCN = "把深渊之核交给灰谷佐拉姆加前哨站里的耶努萨克雷。",
        },
        rewards = {
            xp = 2750,
            money = 4500,
        },
    },
    [1200] = {
        name = {
            enUS = "Blackfathom Villainy",
            zhCN = "黑暗深渊中的恶魔",
        },
        level = 27,
        min = 18,
        faction = "A",
        instances = { "blackfathom-deeps" },
        start = {
            kind = "npc",
            id = 4787,
            name = {
                enUS = "Argent Guard Thaelrid",
                zhCN = "银月守卫塞尔瑞德",
            },
            map = 719,
            x = 20.1,
            y = 52.3,
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 4783,
            name = {
                enUS = "Dawnwatcher Selgorm",
                zhCN = "哨兵塞尔高姆",
            },
            map = 1457,
            x = 56.16,
            y = 24.39,
        },
        before = { 1198 },
        summary = {
            enUS = "Bring the head of Twilight Lord Kelris to Dawnwatcher Selgorm in Darnassus.",
            zhCN = "把梦游者克尔里斯的头颅交给达纳苏斯的哨兵塞尔高姆。",
        },
        objectives = {
            enUS = { "Head of Kelris" },
            zhCN = { "克尔里斯的头颅" },
        },
        rewards = {
            xp = 7850,
            money = 6500,
            choices = {
                {
                    id = 7001,
                    count = 1,
                },
                {
                    id = 7002,
                    count = 1,
                },
                {
                    id = 270031,
                    count = 1,
                },
                {
                    id = 270032,
                    count = 1,
                },
            },
            reputation = {
                {
                    name = {
                        enUS = "Argent Dawn",
                        zhCN = "银色黎明",
                    },
                    value = 200,
                },
                {
                    name = {
                        enUS = "Darnassus",
                        zhCN = "达纳苏斯",
                    },
                    value = 200,
                },
            },
        },
    },
    [6561] = {
        name = {
            enUS = "Blackfathom Villainy",
            zhCN = "黑暗深渊中的邪恶",
        },
        level = 27,
        min = 18,
        faction = "H",
        instances = { "blackfathom-deeps" },
        start = {
            kind = "npc",
            id = 4787,
            name = {
                enUS = "Argent Guard Thaelrid",
                zhCN = "银月守卫塞尔瑞德",
            },
            map = 719,
            x = 20.1,
            y = 52.3,
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 9087,
            name = {
                enUS = "Bashana Runetotem",
                zhCN = "巴珊娜·符文图腾",
            },
            map = 1456,
            x = 71.06,
            y = 34.19,
        },
        summary = {
            enUS = "Bring the head of Twilight Lord Kelris to Bashana Runetotem in Thunder Bluff.",
            zhCN = "把梦游者克尔里斯的头颅交给雷霆崖的巴珊娜·符文图腾。",
        },
        objectives = {
            enUS = { "Head of Kelris" },
            zhCN = { "克尔里斯的头颅" },
        },
        rewards = {
            xp = 7850,
            money = 6500,
            choices = {
                {
                    id = 7001,
                    count = 1,
                },
                {
                    id = 7002,
                    count = 1,
                },
                {
                    id = 270031,
                    count = 1,
                },
                {
                    id = 270032,
                    count = 1,
                },
            },
            reputation = {
                {
                    name = {
                        enUS = "Argent Dawn",
                        zhCN = "银色黎明",
                    },
                    value = 200,
                },
                {
                    name = {
                        enUS = "Thunder Bluff",
                        zhCN = "雷霆崖",
                    },
                    value = 200,
                },
            },
        },
    },
    [6922] = {
        name = {
            enUS = "Baron Aquanis",
            zhCN = "阿奎尼斯男爵",
        },
        level = 30,
        min = 21,
        faction = "H",
        instances = { "blackfathom-deeps" },
        start = {
            kind = "item",
            id = 16782,
            name = {
                enUS = "Strange Water Globe",
                zhCN = "奇怪的水球",
            },
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 12736,
            name = {
                enUS = "Je'neu Sancrea",
                zhCN = "耶努萨克雷",
            },
            map = 1440,
            x = 11.56,
            y = 34.29,
        },
        summary = {
            enUS = "Bring the Strange Water Globe to Je'neu Sancrea at Zoram'gar Outpost, Ashenvale.",
            zhCN = "把奇怪的水球交给灰谷佐拉姆加前哨站的耶努萨克雷。",
        },
        rewards = {
            xp = 7244,
            choices = {
                {
                    id = 16886,
                    count = 1,
                },
                {
                    id = 16887,
                    count = 1,
                },
                {
                    id = 270043,
                    count = 1,
                },
            },
        },
    },
    [3981] = {
        name = {
            enUS = "Commander Gor'shak",
            zhCN = "指挥官哥沙克",
        },
        level = 52,
        min = 48,
        faction = "H",
        instances = { "blackrock-depths" },
        start = {
            kind = "npc",
            id = 9081,
            name = {
                enUS = "Galamav the Marksman",
                zhCN = "神射手贾拉玛弗",
            },
            map = 1418,
            x = 5.96,
            y = 47.73,
        },
        finish = {
            kind = "npc",
            id = 9020,
            name = {
                enUS = "Commander Gor'shak",
                zhCN = "指挥官哥沙克",
            },
        },
        before = { 3906 },
        after = { 3982, 4002, 4003, 4001 },
        summary = {
            enUS = "Find Commander Gor'shak in Blackrock Depths. You recall that the crudely drawn picture of the orc included bars drawn over the portrait....",
            zhCN = "在黑石深渊里找到指挥官哥沙克。 在那幅草图上画着的是一个铁栏后面的兽人，也许你应该到某个类似监狱的地方去找找看。",
        },
        rewards = {
            xp = 9450,
        },
    },
    [3801] = {
        name = {
            enUS = "Dark Iron Legacy (3801)",
            zhCN = "黑铁的遗产",
        },
        level = 52,
        min = 48,
        instances = { "blackrock-depths" },
        start = {
            kind = "npc",
            id = 8888,
            name = {
                enUS = "Franclorn Forgewright",
                zhCN = "弗兰克罗恩·铸铁",
            },
        },
        finish = {
            kind = "npc",
            id = 8888,
            name = {
                enUS = "Franclorn Forgewright",
                zhCN = "弗兰克罗恩·铸铁",
            },
        },
        after = { 3802 },
        summary = {
            enUS = "Speak with Franclorn Forgewright if you are interested in obtaining a key to the city major.",
            zhCN = "如果你想要得到进入这座城市主城区的钥匙，就去和弗兰克罗恩·铸铁谈一谈。",
        },
    },
    [3802] = {
        name = {
            enUS = "Dark Iron Legacy (3802)",
            zhCN = "黑铁的遗产",
        },
        level = 52,
        min = 48,
        instances = { "blackrock-depths" },
        start = {
            kind = "npc",
            id = 8888,
            name = {
                enUS = "Franclorn Forgewright",
                zhCN = "弗兰克罗恩·铸铁",
            },
            map = 1415,
            x = 48.6,
            y = 64.2,
        },
        finish = {
            kind = "object",
            id = 164689,
            name = {
                enUS = "Monument of Franclorn Forgewright",
                zhCN = "弗兰克罗恩·铸铁的雕像",
            },
        },
        before = { 3801 },
        summary = {
            enUS = "Slay Fineous Darkvire and recover the great hammer, Ironfel. Take Ironfel to the Shrine of Thaurissan and place it on the statue of...",
            zhCN = "杀掉弗诺斯·达克维尔并拿回战锤铁胆。把铁胆之锤拿到索瑞森神殿去，将其放在弗兰克罗恩·铸铁的雕像上。",
        },
        rewards = {
            xp = 9435,
            money = 23000,
            items = {
                {
                    id = 11000,
                    count = 1,
                },
            },
        },
    },
    [3906] = {
        name = {
            enUS = "Disharmony of Flame",
            zhCN = "不和谐的烈焰",
        },
        level = 52,
        min = 48,
        faction = "H",
        instances = { "blackrock-depths" },
        start = {
            kind = "npc",
            id = 9084,
            name = {
                enUS = "Thunderheart",
                zhCN = "桑德哈特",
            },
            map = 1418,
            x = 3.33,
            y = 48.26,
        },
        finish = {
            kind = "npc",
            id = 9084,
            name = {
                enUS = "Thunderheart",
                zhCN = "桑德哈特",
            },
            map = 1418,
            x = 3.33,
            y = 48.26,
        },
        after = { 3907, 3981, 7201, 3982, 4001, 4003 },
        summary = {
            enUS = "Travel to the quarry in Blackrock Mountain and slay Overmaster Pyron. Return to Thunderheart when you have completed this assignment.",
            zhCN = "到黑石山脉的采石场去干掉征服者派隆，然后向桑德哈特回报。",
        },
        rewards = {
            xp = 5100,
        },
    },
    [4081] = {
        name = {
            enUS = "KILL ON SIGHT: Dark Iron Dwarves",
            zhCN = "格杀勿论：黑铁矮人",
        },
        level = 52,
        min = 48,
        faction = "H",
        instances = { "blackrock-depths" },
        start = {
            kind = "object",
            id = 164867,
            name = {
                enUS = "WANTED",
                zhCN = "通缉",
            },
            map = 1418,
            x = 3.74,
            y = 47.43,
        },
        finish = {
            kind = "npc",
            id = 9077,
            name = {
                enUS = "Warlord Goretooth",
                zhCN = "军官高图斯",
            },
            map = 1418,
            x = 5.81,
            y = 47.52,
        },
        after = { 4082, 4122, 4121, 4132 },
        summary = {
            enUS = "Venture to Blackrock Depths and destroy the vile aggressors! Warlord Goretooth wants you to kill 15 Anvilrage Guardsmen, 10...",
            zhCN = "到黑石深渊去消灭那些邪恶的侵略者！ 军官高图斯要你去杀死15个铁怒卫士、10个铁怒狱卒和5个铁怒步兵。完成任务之后回去向他复命。",
        },
        rewards = {
            xp = 5100,
            money = 15500,
        },
    },
    [4262] = {
        name = {
            enUS = "Overmaster Pyron",
            zhCN = "征服者派隆",
        },
        level = 52,
        min = 48,
        faction = "A",
        instances = { "blackrock-depths" },
        start = {
            kind = "npc",
            id = 9561,
            name = {
                enUS = "Jalinda Sprig",
                zhCN = "加琳达",
            },
            map = 1428,
            x = 85.41,
            y = 70.06,
        },
        finish = {
            kind = "npc",
            id = 9561,
            name = {
                enUS = "Jalinda Sprig",
                zhCN = "加琳达",
            },
            map = 1428,
            x = 85.41,
            y = 70.06,
        },
        after = { 4263 },
        summary = {
            enUS = "Slay Overmaster Pyron and return to Jalinda Sprig. You recall Jalinda talking about Pyron guarding the quarry. Perhaps you should search there?",
            zhCN = "杀掉征服者派隆，然后向加琳达复命。 加琳达告诉过你，派隆守在采矿场中，也许你应该去那里找找。",
        },
        rewards = {
            xp = 5100,
        },
    },
    [4136] = {
        name = {
            enUS = "Ribbly Screwspigot",
            zhCN = "雷布里·斯库比格特",
        },
        level = 53,
        min = 48,
        instances = { "blackrock-depths" },
        start = {
            kind = "npc",
            id = 9544,
            name = {
                enUS = "Yuka Screwspigot",
                zhCN = "尤卡·斯库比格特",
            },
            map = 1428,
            x = 66.06,
            y = 21.95,
        },
        finish = {
            kind = "npc",
            id = 9544,
            name = {
                enUS = "Yuka Screwspigot",
                zhCN = "尤卡·斯库比格特",
            },
            map = 1428,
            x = 66.06,
            y = 21.95,
        },
        before = { 4324 },
        summary = {
            enUS = "Bring Ribbly's Head to Yuka Screwspigot in the Burning Steppes.",
            zhCN = "把雷布里的头颅交给燃烧平原的尤卡·斯库比格特。",
        },
        rewards = {
            xp = 5565,
            money = 6000,
            choices = {
                {
                    id = 11865,
                    count = 1,
                },
                {
                    id = 11963,
                    count = 1,
                },
                {
                    id = 12049,
                    count = 1,
                },
            },
        },
    },
    [4324] = {
        name = {
            enUS = "Yuka Screwspigot",
            zhCN = "尤卡·斯库比格特",
        },
        level = 53,
        min = 48,
        instances = { "blackrock-depths" },
        start = {
            kind = "npc",
            id = 9706,
            name = {
                enUS = "Yorba Screwspigot",
                zhCN = "尤尔巴·斯库比格特",
            },
            map = 1446,
            x = 67.04,
            y = 24.01,
        },
        finish = {
            kind = "npc",
            id = 9544,
            name = {
                enUS = "Yuka Screwspigot",
                zhCN = "尤卡·斯库比格特",
            },
            map = 1428,
            x = 66.06,
            y = 21.95,
        },
        after = { 4136 },
        summary = {
            enUS = "Speak with Yuka Screwspigot in the Burning Steppes.",
            zhCN = "与燃烧平原的尤卡·斯库比格特谈一谈。",
        },
    },
    [4022] = {
        name = {
            enUS = "A Taste of Flame (4022)",
            zhCN = "烈焰精华",
        },
        level = 54,
        min = 52,
        instances = { "blackrock-depths" },
        start = {
            kind = "npc",
            id = 9459,
            name = {
                enUS = "Cyrus Therepentous",
                zhCN = "塞勒斯·萨雷芬图斯",
            },
            map = 1428,
            x = 95.09,
            y = 31.56,
        },
        finish = {
            kind = "npc",
            id = 9459,
            name = {
                enUS = "Cyrus Therepentous",
                zhCN = "塞勒斯·萨雷芬图斯",
            },
            map = 1428,
            x = 95.09,
            y = 31.56,
        },
        before = { 3481 },
        after = { 4024 },
        summary = {
            enUS = "Show Cyrus Therepentous the Black Dragonflight Molt you received from Kalaran Windblade.",
            zhCN = "向塞勒斯·萨雷芬图斯展示你从卡拉然·温布雷那里得到的黑龙皮。",
        },
    },
    [4023] = {
        name = {
            enUS = "A Taste of Flame (4023)",
            zhCN = "烈焰精华",
        },
        level = 54,
        min = 52,
        instances = { "blackrock-depths" },
        start = {
            kind = "npc",
            id = 9459,
            name = {
                enUS = "Cyrus Therepentous",
                zhCN = "塞勒斯·萨雷芬图斯",
            },
            map = 1428,
            x = 95.09,
            y = 31.56,
        },
        finish = {
            kind = "npc",
            id = 9459,
            name = {
                enUS = "Cyrus Therepentous",
                zhCN = "塞勒斯·萨雷芬图斯",
            },
            map = 1428,
            x = 95.09,
            y = 31.56,
        },
        summary = {
            enUS = "Show Cyrus Therepentous proof of your worth. You have a feeling that Cyrus already knows that you are unworthy.",
            zhCN = "向塞勒斯·萨雷芬图斯证明你的价值。 你感觉到塞勒斯似乎对你不屑一顾。",
        },
    },
    [4182] = {
        name = {
            enUS = "Dragonkin Menace",
            zhCN = "黑龙的威胁",
        },
        level = 54,
        min = 48,
        faction = "A",
        instances = { "blackrock-depths" },
        start = {
            kind = "npc",
            id = 9562,
            name = {
                enUS = "Helendis Riverhorn",
                zhCN = "赫林迪斯·河角",
            },
            map = 1428,
            x = 85.82,
            y = 68.95,
        },
        finish = {
            kind = "npc",
            id = 9562,
            name = {
                enUS = "Helendis Riverhorn",
                zhCN = "赫林迪斯·河角",
            },
            map = 1428,
            x = 85.82,
            y = 68.95,
        },
        after = { 4241, 4183 },
        summary = {
            enUS = "Slay 15 Black Broodlings, 10 Black Dragonspawn, 4 Black Wyrmkin and 1 Black Drake. Return to Helendis Riverhorn when the task is complete.",
            zhCN = "杀掉15条黑色小龙、10条黑色龙人和1条黑色幼龙。当你完成任务之后就向赫林迪斯·河角回报。",
        },
    },
    [4082] = {
        name = {
            enUS = "KILL ON SIGHT: High Ranking Dark Iron Officials",
            zhCN = "格杀勿论：高阶黑铁军官",
        },
        level = 54,
        min = 50,
        faction = "H",
        instances = { "blackrock-depths" },
        start = {
            kind = "object",
            id = 164868,
            name = {
                enUS = "KILL ON SIGHT",
                zhCN = "格杀勿论",
            },
            map = 1418,
            x = 3.94,
            y = 46.73,
        },
        finish = {
            kind = "npc",
            id = 9077,
            name = {
                enUS = "Warlord Goretooth",
                zhCN = "军官高图斯",
            },
            map = 1418,
            x = 5.81,
            y = 47.52,
        },
        before = { 4081 },
        after = { 4122, 4121, 4132 },
        summary = {
            enUS = "Venture to Blackrock Depths and destroy the vile aggressors! Warlord Goretooth wants you to kill 10 Anvilrage...",
            zhCN = "到黑石深渊去消灭那些邪恶的侵略者！ 高图斯军阀要你杀死10个铁怒医师,、10个铁怒士兵和10个铁怒军官。完成任务之后回去向他复命。",
        },
        rewards = {
            xp = 5450,
            money = 16500,
        },
    },
    [4241] = {
        name = {
            enUS = "Marshal Windsor",
            zhCN = "温德索尔元帅",
        },
        level = 54,
        min = 48,
        faction = "A",
        instances = { "blackrock-depths" },
        start = {
            kind = "npc",
            id = 9560,
            name = {
                enUS = "Marshal Maxwell",
                zhCN = "麦克斯韦尔元帅",
            },
            map = 1428,
            x = 84.74,
            y = 69.02,
        },
        finish = {
            kind = "npc",
            id = 9023,
            name = {
                enUS = "Marshal Windsor",
                zhCN = "温德索尔元帅",
            },
        },
        before = { 4182, 4183, 4184, 4185, 4223, 4224 },
        after = { 4242, 4264, 4282, 4322 },
        summary = {
            enUS = "Travel to Blackrock Mountain in the northwest and enter Blackrock Depths. Find out what became of Marshal Windsor. You recall Ragged John...",
            zhCN = "到西北部的黑石山脉去，在黑石深渊中找到温德索尔元帅的下落。 狼狈不堪的约翰曾告诉你说温德索尔被关进了一个监狱。",
        },
    },
    [7201] = {
        name = {
            enUS = "The Last Element",
            zhCN = "最后的元素",
        },
        level = 54,
        min = 48,
        faction = "H",
        instances = { "blackrock-depths" },
        start = {
            kind = "npc",
            id = 9078,
            name = {
                enUS = "Shadowmage Vivian Lagrave",
                zhCN = "暗法师薇薇安·拉格雷",
            },
            map = 1418,
            x = 2.9,
            y = 47.76,
        },
        finish = {
            kind = "npc",
            id = 9078,
            name = {
                enUS = "Shadowmage Vivian Lagrave",
                zhCN = "暗法师薇薇安·拉格雷",
            },
            map = 1418,
            x = 2.9,
            y = 47.76,
        },
        before = { 3906 },
        summary = {
            enUS = "Travel to Blackrock Depths and recover 10 Essence of the Elements. Your first inclination is to search the golems and golem makers. You...",
            zhCN = "到黑石深渊去取得10份元素精华。你应该在那些作战傀儡和傀儡制造者身上找找，另外，薇薇安·拉格雷也提到了一些有关元素生物的话题……",
        },
        rewards = {
            xp = 10083,
            money = 24500,
            choices = {
                {
                    id = 12038,
                    count = 1,
                },
                {
                    id = 270119,
                    count = 1,
                },
            },
        },
    },
    [4201] = {
        name = {
            enUS = "The Love Potion",
            zhCN = "爱情药水",
        },
        level = 54,
        min = 50,
        instances = { "blackrock-depths" },
        start = {
            kind = "npc",
            id = 9500,
            name = {
                enUS = "Mistress Nagmara",
                zhCN = "娜玛拉小姐",
            },
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 9500,
            name = {
                enUS = "Mistress Nagmara",
                zhCN = "娜玛拉小姐",
            },
        },
        summary = {
            enUS = "Bring 4 Gromsblood, 10 Giant Silver Veins and Nagmara's Filled Vial to Mistress Nagmara in Blackrock Depths.",
            zhCN = "将4份格罗姆之血、10块巨型银矿和装满水的娜玛拉之瓶交给黑石深渊的娜玛拉小姐。",
        },
        rewards = {
            xp = 10900,
            money = 8000,
            choices = {
                {
                    id = 11962,
                    count = 1,
                },
                {
                    id = 11866,
                    count = 1,
                },
                {
                    id = 270120,
                    count = 1,
                },
                {
                    id = 270121,
                    count = 1,
                },
            },
        },
    },
    [4061] = {
        name = {
            enUS = "The Rise of the Machines (4061)",
            zhCN = "机器的崛起",
        },
        level = 54,
        min = 52,
        faction = "H",
        instances = { "blackrock-depths" },
        start = {
            kind = "npc",
            id = 9079,
            name = {
                enUS = "Hierophant Theodora Mulvadania",
                zhCN = "塞朵拉·穆瓦丹尼",
            },
            map = 1418,
            x = 3.02,
            y = 47.81,
        },
        finish = {
            kind = "npc",
            id = 9079,
            name = {
                enUS = "Hierophant Theodora Mulvadania",
                zhCN = "塞朵拉·穆瓦丹尼",
            },
            map = 1418,
            x = 3.02,
            y = 47.81,
        },
        after = { 4062, 4063 },
        summary = {
            enUS = "Venture to the Burning Steppes and recover 10 Fractured Elemental Shards for Hierophant Theodora Mulvadania. You recall Theodora...",
            zhCN = "到燃烧平原去为塞朵拉·穆瓦丹尼收集10块断裂的元素碎片。 塞朵拉曾经说过，那里的机械傀儡和元素生物是这种碎片的主要来源。",
        },
    },
    [4062] = {
        name = {
            enUS = "The Rise of the Machines (4062)",
            zhCN = "机器的崛起",
        },
        level = 54,
        min = 52,
        faction = "H",
        instances = { "blackrock-depths" },
        start = {
            kind = "npc",
            id = 9079,
            name = {
                enUS = "Hierophant Theodora Mulvadania",
                zhCN = "塞朵拉·穆瓦丹尼",
            },
            map = 1418,
            x = 3.02,
            y = 47.81,
        },
        finish = {
            kind = "npc",
            id = 2921,
            name = {
                enUS = "Lotwil Veriatus",
                zhCN = "鲁特维尔·沃拉图斯",
            },
            map = 1418,
            x = 25.95,
            y = 44.87,
        },
        before = { 4061 },
        after = { 4063 },
        summary = {
            enUS = "Take the Elemental Shard Sample to Lotwil Veriatus. You recall Theodora saying that Lotwil was stationed in a camp to the east.",
            zhCN = "将元素碎片样本交给鲁特维尔·沃拉图斯。 塞朵拉说鲁特维尔就在东边的一处营地里。",
        },
    },
    [3701] = {
        name = {
            enUS = "The Smoldering Ruins of Thaurissan (3701)",
            zhCN = "索瑞森废墟",
        },
        level = 54,
        min = 50,
        faction = "A",
        instances = { "blackrock-depths" },
        start = {
            kind = "npc",
            id = 8879,
            name = {
                enUS = "Royal Historian Archesonus",
                zhCN = "皇家历史学家阿克瑟努斯",
            },
            map = 1455,
            x = 38.37,
            y = 55.31,
        },
        finish = {
            kind = "npc",
            id = 8879,
            name = {
                enUS = "Royal Historian Archesonus",
                zhCN = "皇家历史学家阿克瑟努斯",
            },
            map = 1455,
            x = 38.37,
            y = 55.31,
        },
        before = { 3702 },
        after = { 4341 },
        summary = {
            enUS = "Venture to the Ruins of Thaurissan in the Burning Steppes and recover information from the Thaurissan Relics. Return...",
            zhCN = "到燃烧平原的索瑞森废墟中去，从索瑞森遗物上搜集信息。当你收集到足够的信息之后，就回到皇家历史学家阿克瑟努斯那里。",
        },
        rewards = {
            xp = 5450,
            money = 16500,
            items = {
                {
                    id = 12102,
                    count = 1,
                },
            },
        },
    },
    [3702] = {
        name = {
            enUS = "The Smoldering Ruins of Thaurissan (3702)",
            zhCN = "索瑞森废墟",
        },
        level = 54,
        min = 50,
        faction = "A",
        instances = { "blackrock-depths" },
        start = {
            kind = "npc",
            id = 8879,
            name = {
                enUS = "Royal Historian Archesonus",
                zhCN = "皇家历史学家阿克瑟努斯",
            },
            map = 1455,
            x = 38.37,
            y = 55.31,
        },
        finish = {
            kind = "npc",
            id = 8879,
            name = {
                enUS = "Royal Historian Archesonus",
                zhCN = "皇家历史学家阿克瑟努斯",
            },
            map = 1455,
            x = 38.37,
            y = 55.31,
        },
        after = { 3701, 4341, 4342, 4361, 4362 },
        summary = {
            enUS = "Listen to Royal Historian Archesonus recant the history of Thaurissan.",
            zhCN = "听皇家历史学家阿克瑟努斯讲述索瑞森的历史。",
        },
    },
    [4183] = {
        name = {
            enUS = "The True Masters (4183)",
            zhCN = "真正的主人",
        },
        level = 54,
        min = 48,
        faction = "A",
        instances = { "blackrock-depths" },
        start = {
            kind = "npc",
            id = 9562,
            name = {
                enUS = "Helendis Riverhorn",
                zhCN = "赫林迪斯·河角",
            },
            map = 1428,
            x = 85.82,
            y = 68.95,
        },
        finish = {
            kind = "npc",
            id = 344,
            name = {
                enUS = "Magistrate Solomon",
                zhCN = "所罗门镇长",
            },
            map = 1433,
            x = 24.9,
            y = 44.3,
        },
        before = { 4182 },
        after = { 4241, 4184 },
        summary = {
            enUS = "Travel to Lakeshire and deliver Helendis Riverhorn's Letter to Magistrate Solomon.",
            zhCN = "把赫林迪斯·河角的信交给湖畔镇的所罗门镇长。",
        },
    },
    [4184] = {
        name = {
            enUS = "The True Masters (4184)",
            zhCN = "真正的主人",
        },
        level = 54,
        min = 48,
        faction = "A",
        instances = { "blackrock-depths" },
        start = {
            kind = "npc",
            id = 344,
            name = {
                enUS = "Magistrate Solomon",
                zhCN = "所罗门镇长",
            },
            map = 1433,
            x = 24.9,
            y = 44.3,
        },
        finish = {
            kind = "npc",
            id = 1748,
            name = {
                enUS = "Highlord Bolvar Fordragon",
                zhCN = "伯瓦尔·弗塔根公爵",
            },
            map = 1453,
            x = 79.6,
            y = 38.3,
        },
        before = { 4183 },
        after = { 4241, 4185 },
        summary = {
            enUS = "Travel to Stormwind and deliver Solomon's Plea to Highlord Bolvar Fordragon. Bolvar resides in Stormwind Keep.",
            zhCN = "到暴风城去把所罗门的求援信交给伯瓦尔·弗塔根公爵。 伯瓦尔在暴风要塞里。",
        },
    },
    [4185] = {
        name = {
            enUS = "The True Masters (4185)",
            zhCN = "真正的主人",
        },
        level = 54,
        min = 48,
        faction = "A",
        instances = { "blackrock-depths" },
        start = {
            kind = "npc",
            id = 1748,
            name = {
                enUS = "Highlord Bolvar Fordragon",
                zhCN = "伯瓦尔·弗塔根公爵",
            },
            map = 1453,
            x = 79.6,
            y = 38.3,
        },
        finish = {
            kind = "npc",
            id = 1748,
            name = {
                enUS = "Highlord Bolvar Fordragon",
                zhCN = "伯瓦尔·弗塔根公爵",
            },
            map = 1453,
            x = 79.6,
            y = 38.3,
        },
        before = { 4184 },
        after = { 4241, 4186 },
        summary = {
            enUS = "Speak with Highlord Bolvar Fordragon after speaking with Lady Katrana Prestor.",
            zhCN = "与女伯爵卡特拉娜·普瑞斯托谈话，然后再与伯瓦尔·弗塔根公爵谈话。",
        },
    },
    [4186] = {
        name = {
            enUS = "The True Masters (4186)",
            zhCN = "真正的主人",
        },
        level = 54,
        min = 48,
        faction = "A",
        instances = { "blackrock-depths" },
        start = {
            kind = "npc",
            id = 1748,
            name = {
                enUS = "Highlord Bolvar Fordragon",
                zhCN = "伯瓦尔·弗塔根公爵",
            },
            map = 1453,
            x = 79.6,
            y = 38.3,
        },
        finish = {
            kind = "npc",
            id = 344,
            name = {
                enUS = "Magistrate Solomon",
                zhCN = "所罗门镇长",
            },
            map = 1433,
            x = 24.9,
            y = 44.3,
        },
        before = { 4185 },
        after = { 4223 },
        summary = {
            enUS = "Take Bolvar's Decree to Magistrate Solomon in Lakeshire.",
            zhCN = "把伯瓦尔的命令交给湖畔镇的所罗门镇长。",
        },
    },
    [4223] = {
        name = {
            enUS = "The True Masters (4223)",
            zhCN = "真正的主人",
        },
        level = 54,
        min = 48,
        faction = "A",
        instances = { "blackrock-depths" },
        start = {
            kind = "npc",
            id = 344,
            name = {
                enUS = "Magistrate Solomon",
                zhCN = "所罗门镇长",
            },
            map = 1433,
            x = 24.9,
            y = 44.3,
        },
        finish = {
            kind = "npc",
            id = 9560,
            name = {
                enUS = "Marshal Maxwell",
                zhCN = "麦克斯韦尔元帅",
            },
            map = 1428,
            x = 84.74,
            y = 69.02,
        },
        before = { 4186 },
        after = { 4241, 4224 },
        summary = {
            enUS = "Speak with Marshal Maxwell in the Burning Steppes.",
            zhCN = "和燃烧平原的麦克斯韦尔元帅谈一谈。",
        },
    },
    [4224] = {
        name = {
            enUS = "The True Masters (4224)",
            zhCN = "真正的主人",
        },
        level = 54,
        min = 48,
        faction = "A",
        instances = { "blackrock-depths" },
        start = {
            kind = "npc",
            id = 9560,
            name = {
                enUS = "Marshal Maxwell",
                zhCN = "麦克斯韦尔元帅",
            },
            map = 1428,
            x = 84.74,
            y = 69.02,
        },
        finish = {
            kind = "npc",
            id = 9560,
            name = {
                enUS = "Marshal Maxwell",
                zhCN = "麦克斯韦尔元帅",
            },
            map = 1428,
            x = 84.74,
            y = 69.02,
        },
        before = { 4223 },
        after = { 4241 },
        summary = {
            enUS = "Speak with Ragged John to learn of Marshal Windsor's fate and return to Marshal Maxwell when you have completed this task. You recall...",
            zhCN = "和狼狈不堪的约翰谈谈来了解温德索尔元帅的命运，然后回到麦克斯韦尔元帅那里。 你想起麦克斯韦尔元帅说过他在一个北面的洞穴那里。",
        },
    },
    [3982] = {
        name = {
            enUS = "What Is Going On? (3982)",
            zhCN = "出了什么事？",
        },
        level = 54,
        min = 48,
        faction = "H",
        instances = { "blackrock-depths" },
        start = {
            kind = "npc",
            id = 9020,
            name = {
                enUS = "Commander Gor'shak",
                zhCN = "指挥官哥沙克",
            },
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 9020,
            name = {
                enUS = "Commander Gor'shak",
                zhCN = "指挥官哥沙克",
            },
        },
        before = { 3906, 3981 },
        after = { 4002, 4003, 4004, 4001 },
        summary = {
            enUS = "Defend Gor'shak.",
            zhCN = "保护哥沙克。",
        },
    },
    [4001] = {
        name = {
            enUS = "What Is Going On? (4001)",
            zhCN = "出了什么事？",
        },
        level = 54,
        min = 48,
        faction = "H",
        instances = { "blackrock-depths" },
        start = {
            kind = "npc",
            id = 9020,
            name = {
                enUS = "Commander Gor'shak",
                zhCN = "指挥官哥沙克",
            },
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 4949,
            name = {
                enUS = "Thrall",
                zhCN = "萨尔",
            },
            map = 1454,
            x = 31.73,
            y = 37.82,
        },
        before = { 3906, 3981, 3982 },
        after = { 4002, 4003, 4004 },
        summary = {
            enUS = "Speak with Kharan Mighthammer and gather information about Princess Moira Bronzebeard's kidnapping. Take that information to Thrall in...",
            zhCN = "与卡兰·巨锤谈一谈，收集关于绑架公主铁炉堡公主茉艾拉·铜须这一事件的情报。将情报反馈给奥格瑞玛城里的萨尔。 哥沙克提到过卡兰被关在附近的某个牢房中。",
        },
    },
    [4126] = {
        name = {
            enUS = "Hurley Blackbreath",
            zhCN = "霍尔雷·黑须",
        },
        level = 55,
        min = 50,
        faction = "A",
        instances = { "blackrock-depths" },
        start = {
            kind = "npc",
            id = 1267,
            name = {
                enUS = "Ragnar Thunderbrew",
                zhCN = "拉格纳·雷酒",
            },
            map = 1426,
            x = 46.83,
            y = 52.36,
        },
        finish = {
            kind = "npc",
            id = 1267,
            name = {
                enUS = "Ragnar Thunderbrew",
                zhCN = "拉格纳·雷酒",
            },
            map = 1426,
            x = 46.83,
            y = 52.36,
        },
        before = { 4128 },
        summary = {
            enUS = "Bring the Lost Thunderbrew Recipe to Ragnar Thunderbrew in Kharanos.",
            zhCN = "把遗失的雷酒秘方带给卡拉诺斯的拉格纳·雷酒。",
        },
        rewards = {
            xp = 14805,
            money = 16500,
            items = {
                {
                    id = 12003,
                    count = 1,
                },
            },
            choices = {
                {
                    id = 11964,
                    count = 1,
                },
                {
                    id = 12000,
                    count = 1,
                },
                {
                    id = 270123,
                    count = 1,
                },
            },
        },
    },
    [4134] = {
        name = {
            enUS = "Lost Thunderbrew Recipe",
            zhCN = "遗失的雷酒秘方",
        },
        level = 55,
        min = 50,
        faction = "H",
        instances = { "blackrock-depths" },
        start = {
            kind = "npc",
            id = 9078,
            name = {
                enUS = "Shadowmage Vivian Lagrave",
                zhCN = "暗法师薇薇安·拉格雷",
            },
            map = 1418,
            x = 2.9,
            y = 47.76,
        },
        finish = {
            kind = "npc",
            id = 9078,
            name = {
                enUS = "Shadowmage Vivian Lagrave",
                zhCN = "暗法师薇薇安·拉格雷",
            },
            map = 1418,
            x = 2.9,
            y = 47.76,
        },
        before = { 4133 },
        summary = {
            enUS = "Bring the Lost Thunderbrew Recipe to Vivian Lagrave in Kargath.",
            zhCN = "把遗失的雷酒秘方交给卡加斯的薇薇安·拉格雷。",
        },
        rewards = {
            xp = 11300,
            money = 8500,
            items = {
                {
                    id = 3928,
                    count = 1,
                },
                {
                    id = 6149,
                    count = 1,
                },
            },
            choices = {
                {
                    id = 11964,
                    count = 1,
                },
                {
                    id = 12000,
                    count = 1,
                },
                {
                    id = 270123,
                    count = 1,
                },
            },
        },
    },
    [4128] = {
        name = {
            enUS = "Ragnar Thunderbrew",
            zhCN = "拉格纳·雷酒",
        },
        level = 55,
        min = 50,
        faction = "A",
        instances = { "blackrock-depths" },
        start = {
            kind = "npc",
            id = 9540,
            name = {
                enUS = "Enohar Thunderbrew",
                zhCN = "恩诺哈尔·雷酒",
            },
            map = 1419,
            x = 63.63,
            y = 20.63,
        },
        finish = {
            kind = "npc",
            id = 1267,
            name = {
                enUS = "Ragnar Thunderbrew",
                zhCN = "拉格纳·雷酒",
            },
            map = 1426,
            x = 46.83,
            y = 52.36,
        },
        after = { 4126 },
        summary = {
            enUS = "Speak with Ragnar Thunderbrew.",
            zhCN = "和拉格纳·雷酒谈一谈。",
        },
    },
    [4123] = {
        name = {
            enUS = "The Heart of the Mountain",
            zhCN = "山脉之心",
        },
        level = 55,
        min = 50,
        instances = { "blackrock-depths" },
        start = {
            kind = "npc",
            id = 9536,
            name = {
                enUS = "Maxwort Uberglint",
                zhCN = "麦克斯沃特·尤博格林",
            },
            map = 1428,
            x = 65.15,
            y = 23.91,
        },
        finish = {
            kind = "npc",
            id = 9536,
            name = {
                enUS = "Maxwort Uberglint",
                zhCN = "麦克斯沃特·尤博格林",
            },
            map = 1428,
            x = 65.15,
            y = 23.91,
        },
        summary = {
            enUS = "Bring the Heart of the Mountain to Maxwort Uberglint in the Burning Steppes.",
            zhCN = "把山脉之心交给燃烧平原的麦克斯沃特·尤博格林。",
        },
        rewards = {
            xp = 5650,
            money = 8500,
        },
    },
    [4133] = {
        name = {
            enUS = "Vivian Lagrave",
            zhCN = "薇薇安·拉格雷",
        },
        level = 55,
        min = 50,
        faction = "H",
        instances = { "blackrock-depths" },
        start = {
            kind = "npc",
            id = 5204,
            name = {
                enUS = "Apothecary Zinge",
                zhCN = "药剂师金格",
            },
            map = 1458,
            x = 50.14,
            y = 67.97,
        },
        finish = {
            kind = "npc",
            id = 9078,
            name = {
                enUS = "Shadowmage Vivian Lagrave",
                zhCN = "暗法师薇薇安·拉格雷",
            },
            map = 1418,
            x = 2.9,
            y = 47.76,
        },
        after = { 4134 },
        summary = {
            enUS = "Speak with Shadowmaster Vivian Lagrave in Kargath.",
            zhCN = "与卡加斯的暗法师薇薇安·拉格雷谈一谈。",
        },
    },
    [3907] = {
        name = {
            enUS = "Disharmony of Fire",
            zhCN = "不和谐的火焰",
        },
        level = 56,
        min = 48,
        faction = "H",
        instances = { "blackrock-depths" },
        start = {
            kind = "npc",
            id = 9084,
            name = {
                enUS = "Thunderheart",
                zhCN = "桑德哈特",
            },
            map = 1418,
            x = 3.33,
            y = 48.26,
        },
        finish = {
            kind = "npc",
            id = 9084,
            name = {
                enUS = "Thunderheart",
                zhCN = "桑德哈特",
            },
            map = 1418,
            x = 3.33,
            y = 48.26,
        },
        before = { 3906 },
        summary = {
            enUS = "Enter Blackrock Depths and track down Lord Incendius. Slay him and return any source of information you may find to Thunderheart.",
            zhCN = "进入黑石深渊并找到伊森迪奥斯。杀掉它，然后把你找到的信息汇报给桑德哈特。",
        },
        rewards = {
            xp = 13505,
            money = 25500,
            choices = {
                {
                    id = 12113,
                    count = 1,
                },
                {
                    id = 12114,
                    count = 1,
                },
                {
                    id = 12112,
                    count = 1,
                },
                {
                    id = 12115,
                    count = 1,
                },
            },
        },
    },
    [4263] = {
        name = {
            enUS = "Incendius!",
            zhCN = "伊森迪奥斯！",
        },
        level = 56,
        min = 48,
        faction = "A",
        instances = { "blackrock-depths" },
        start = {
            kind = "npc",
            id = 9561,
            name = {
                enUS = "Jalinda Sprig",
                zhCN = "加琳达",
            },
            map = 1428,
            x = 85.41,
            y = 70.06,
        },
        finish = {
            kind = "npc",
            id = 9561,
            name = {
                enUS = "Jalinda Sprig",
                zhCN = "加琳达",
            },
            map = 1428,
            x = 85.41,
            y = 70.06,
        },
        before = { 4262 },
        summary = {
            enUS = "Find Lord Incendius in Blackrock Depths and destroy him!",
            zhCN = "在黑石深渊里找到伊森迪奥斯，然后把他干掉！",
        },
        rewards = {
            xp = 10440,
            money = 8500,
            choices = {
                {
                    id = 12113,
                    count = 1,
                },
                {
                    id = 12114,
                    count = 1,
                },
                {
                    id = 12112,
                    count = 1,
                },
                {
                    id = 12115,
                    count = 1,
                },
            },
        },
    },
    [4286] = {
        name = {
            enUS = "The Good Stuff",
            zhCN = "好东西",
        },
        level = 56,
        min = 50,
        faction = "A",
        instances = { "blackrock-depths" },
        start = {
            kind = "npc",
            id = 9177,
            name = {
                enUS = "Oralius",
                zhCN = "奥拉留斯",
            },
            map = 1428,
            x = 84.56,
            y = 68.68,
        },
        finish = {
            kind = "npc",
            id = 9177,
            name = {
                enUS = "Oralius",
                zhCN = "奥拉留斯",
            },
            map = 1428,
            x = 84.56,
            y = 68.68,
        },
        summary = {
            enUS = "Travel to Blackrock Depths and recover 20 Dark Iron Fanny Packs. Return to Oralius when you have completed this task. You assume that the Dark...",
            zhCN = "到黑石深渊去找到20个黑铁挎包。当你完成任务之后，回到奥拉留斯那里复命。你认为黑石深渊里的黑铁矮人应该会有这些黑铁挎包。",
        },
        rewards = {
            xp = 10440,
            money = 8500,
            items = {
                {
                    id = 11883,
                    count = 1,
                },
            },
        },
    },
    [4024] = {
        name = {
            enUS = "A Taste of Flame (4024)",
            zhCN = "烈焰精华",
        },
        level = 58,
        min = 52,
        instances = { "blackrock-depths" },
        start = {
            kind = "npc",
            id = 9459,
            name = {
                enUS = "Cyrus Therepentous",
                zhCN = "塞勒斯·萨雷芬图斯",
            },
            map = 1428,
            x = 95.09,
            y = 31.56,
        },
        finish = {
            kind = "npc",
            id = 9459,
            name = {
                enUS = "Cyrus Therepentous",
                zhCN = "塞勒斯·萨雷芬图斯",
            },
            map = 1428,
            x = 95.09,
            y = 31.56,
        },
        before = { 3441, 3442, 3443, 3452, 3453, 3454, 3462, 3463, 3481, 4022 },
        summary = {
            enUS = "Travel to Blackrock Depths and slay Bael'Gar. You only know that the giant resides inside Blackrock Depths. Remember to use the Altered...",
            zhCN = "到黑石深渊去杀掉贝尔加。 你只知道这个巨型怪物住在黑石深渊的最深处。记住你要使用特殊的黑龙皮从贝尔加的尸体上采集烈焰精华。 将你采集到的烈焰精华交给塞勒斯·萨雷芬图斯。",
        },
        rewards = {
            xp = 11470,
            money = 26500,
            choices = {
                {
                    id = 12066,
                    count = 1,
                },
                {
                    id = 12082,
                    count = 1,
                },
                {
                    id = 12083,
                    count = 1,
                },
            },
        },
    },
    [4122] = {
        name = {
            enUS = "Grark Lorkrub",
            zhCN = "格拉克·洛克鲁布",
        },
        level = 58,
        min = 52,
        faction = "H",
        instances = { "blackrock-depths" },
        start = {
            kind = "npc",
            id = 9080,
            name = {
                enUS = "Lexlort",
                zhCN = "雷克斯洛特",
            },
            map = 1418,
            x = 5.88,
            y = 47.63,
        },
        finish = {
            kind = "npc",
            id = 9520,
            name = {
                enUS = "Grark Lorkrub",
                zhCN = "格拉克·洛克鲁布",
            },
            map = 1428,
            x = 40.2,
            y = 34.24,
        },
        before = { 4081, 4082 },
        after = { 4121, 4132 },
        summary = {
            enUS = "Travel to the Burning Steppes and find Grark Lorkrub. You recall Lexlort mentioning that he was last seen in a massive Blackrock fortress. When...",
            zhCN = "到燃烧平原去找到格拉克·洛克鲁布。你回忆起雷克斯洛特曾经提起过，格拉克应该是在一座大型的黑石要塞中。 当你找到格拉克·洛克鲁布之后，用瑟银镣铐把他铐起来，然后将其带回灼热峡谷。雷克斯洛特会让他的部下等在那里接应你。",
        },
    },
    [4132] = {
        name = {
            enUS = "Operation: Death to Angerforge",
            zhCN = "行动：杀死安格弗将军",
        },
        level = 58,
        min = 52,
        faction = "H",
        instances = { "blackrock-depths" },
        start = {
            kind = "npc",
            id = 9077,
            name = {
                enUS = "Warlord Goretooth",
                zhCN = "军官高图斯",
            },
            map = 1418,
            x = 5.81,
            y = 47.52,
        },
        finish = {
            kind = "npc",
            id = 9077,
            name = {
                enUS = "Warlord Goretooth",
                zhCN = "军官高图斯",
            },
            map = 1418,
            x = 5.81,
            y = 47.52,
        },
        before = { 4081, 4082, 4122, 4121 },
        summary = {
            enUS = "Travel to Blackrock Depths and slay General Angerforge! Return to Warlord Goretooth when the task is complete.",
            zhCN = "到黑石深渊去杀掉安格弗将军！当任务完成之后向军官高图斯复命。",
        },
        rewards = {
            xp = 15500,
            money = 26500,
            choices = {
                {
                    id = 12059,
                    count = 1,
                },
                {
                    id = 270126,
                    count = 1,
                },
            },
        },
    },
    [4121] = {
        name = {
            enUS = "Precarious Predicament",
            zhCN = "押送囚徒",
        },
        level = 58,
        min = 52,
        faction = "H",
        instances = { "blackrock-depths" },
        start = {
            kind = "npc",
            id = 9520,
            name = {
                enUS = "Grark Lorkrub",
                zhCN = "格拉克·洛克鲁布",
            },
            map = 1428,
            x = 40.2,
            y = 34.24,
        },
        finish = {
            kind = "npc",
            id = 9080,
            name = {
                enUS = "Lexlort",
                zhCN = "雷克斯洛特",
            },
            map = 1418,
            x = 5.88,
            y = 47.63,
        },
        before = { 4081, 4082, 4122 },
        after = { 4132 },
        summary = {
            enUS = "Escort your prisoner, Grark Lorkrub, through Burning Steppes and through Blackrock Mountain to the Searing Gorge. You recall Lexlort...",
            zhCN = "押送你的囚犯格拉克·洛克鲁布。穿过燃烧平原和黑石山脉，一直走到灼热峡谷。 雷克斯洛特曾经告诉过你，他会让他的人等在黑石山脉的另外一边准备接收格拉克。 另外，你还要把瑟银镣铐一并还给雷克斯洛特。",
        },
        rewards = {
            xp = 7750,
            money = 26500,
        },
    },
    [4063] = {
        name = {
            enUS = "The Rise of the Machines (4063)",
            zhCN = "机器的崛起",
        },
        level = 58,
        min = 52,
        faction = "H",
        instances = { "blackrock-depths" },
        start = {
            kind = "npc",
            id = 2921,
            name = {
                enUS = "Lotwil Veriatus",
                zhCN = "鲁特维尔·沃拉图斯",
            },
            map = 1418,
            x = 25.95,
            y = 44.87,
        },
        finish = {
            kind = "npc",
            id = 2921,
            name = {
                enUS = "Lotwil Veriatus",
                zhCN = "鲁特维尔·沃拉图斯",
            },
            map = 1418,
            x = 25.95,
            y = 44.87,
        },
        before = { 4061, 4062 },
        summary = {
            enUS = "Find and slay Golem Lord Argelmach. Return his head to Lotwil. You will also need to collect 10 Intact Elemental Cores from the...",
            zhCN = "找到并杀掉傀儡统帅阿格曼奇，将他的头交给鲁特维尔。你还需要从守卫着阿格曼奇的狂怒傀儡和战斗傀儡身上收集10块完整的元素核心。",
        },
        rewards = {
            xp = 12400,
            money = 26500,
            choices = {
                {
                    id = 12109,
                    count = 1,
                },
                {
                    id = 12110,
                    count = 1,
                },
                {
                    id = 12108,
                    count = 1,
                },
                {
                    id = 12111,
                    count = 1,
                },
            },
        },
    },
    [4341] = {
        name = {
            enUS = "Kharan Mighthammer",
            zhCN = "卡兰·巨锤",
        },
        level = 59,
        min = 50,
        faction = "A",
        instances = { "blackrock-depths" },
        start = {
            kind = "npc",
            id = 2784,
            name = {
                enUS = "King Magni Bronzebeard",
                zhCN = "国王麦格尼·铜须",
            },
            map = 1455,
            x = 39.09,
            y = 56.2,
        },
        finish = {
            kind = "npc",
            id = 9021,
            name = {
                enUS = "Kharan Mighthammer",
                zhCN = "卡兰·巨锤",
            },
        },
        before = { 3702, 3701 },
        after = { 4342, 4361, 4362 },
        summary = {
            enUS = "Travel to Blackrock Depths and find Kharan Mighthammer. The King mentioned that Kharan was being held prisoner there - perhaps you should try...",
            zhCN = "去黑石深渊找到卡兰·巨锤。 国王提到卡兰在那里负责看守囚犯——也许你应该在监狱附近寻找他。",
        },
        rewards = {
            xp = 11500,
        },
    },
    [4342] = {
        name = {
            enUS = "Kharan's Tale",
            zhCN = "卡兰的故事",
        },
        level = 59,
        faction = "A",
        instances = { "blackrock-depths" },
        start = {
            kind = "npc",
            id = 9021,
            name = {
                enUS = "Kharan Mighthammer",
                zhCN = "卡兰·巨锤",
            },
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 9021,
            name = {
                enUS = "Kharan Mighthammer",
                zhCN = "卡兰·巨锤",
            },
        },
        before = { 3702, 4341 },
        after = { 4361, 4362, 4363 },
        summary = {
            enUS = "Listen as Kharan Mighthammer tells his story.",
            zhCN = "听卡兰·巨锤说他的故事。",
        },
    },
    [4361] = {
        name = {
            enUS = "The Bearer of Bad News",
            zhCN = "糟糕的消息",
        },
        level = 59,
        min = 50,
        faction = "A",
        instances = { "blackrock-depths" },
        start = {
            kind = "npc",
            id = 9021,
            name = {
                enUS = "Kharan Mighthammer",
                zhCN = "卡兰·巨锤",
            },
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 2784,
            name = {
                enUS = "King Magni Bronzebeard",
                zhCN = "国王麦格尼·铜须",
            },
            map = 1455,
            x = 39.09,
            y = 56.2,
        },
        before = { 3702, 4341, 4342 },
        after = { 4362, 4363 },
        summary = {
            enUS = "Return to Ironforge and deliver the bad news to King Magni Bronzebeard.",
            zhCN = "回到铁炉堡，把这个坏消息带给国王麦格尼·铜须。",
        },
    },
    [4362] = {
        name = {
            enUS = "The Fate of the Kingdom",
            zhCN = "王国的命运",
        },
        level = 59,
        min = 50,
        faction = "A",
        instances = { "blackrock-depths" },
        start = {
            kind = "npc",
            id = 2784,
            name = {
                enUS = "King Magni Bronzebeard",
                zhCN = "国王麦格尼·铜须",
            },
            map = 1455,
            x = 39.09,
            y = 56.2,
        },
        finish = {
            kind = "npc",
            id = 8929,
            name = {
                enUS = "Princess Moira Bronzebeard",
                zhCN = "铁炉堡公主茉艾拉·铜须",
            },
        },
        before = { 3702, 4341, 4342, 4361 },
        after = { 4363 },
        summary = {
            enUS = "Return to Blackrock Depths and rescue Princess Moira Bronzebeard from the evil clutches of Emperor Dagran Thaurissan.",
            zhCN = "回到黑石深渊，从达格兰·索瑞森大帝的魔掌中救出铁炉堡公主茉艾拉·铜须。",
        },
        rewards = {
            xp = 8050,
        },
    },
    [4003] = {
        name = {
            enUS = "The Royal Rescue",
            zhCN = "拯救公主",
        },
        level = 59,
        min = 48,
        faction = "H",
        instances = { "blackrock-depths" },
        start = {
            kind = "npc",
            id = 4949,
            name = {
                enUS = "Thrall",
                zhCN = "萨尔",
            },
            map = 1454,
            x = 31.73,
            y = 37.82,
        },
        finish = {
            kind = "npc",
            id = 8929,
            name = {
                enUS = "Princess Moira Bronzebeard",
                zhCN = "铁炉堡公主茉艾拉·铜须",
            },
        },
        before = { 3906, 3981, 3982, 4001, 4002 },
        after = { 4004 },
        summary = {
            enUS = "Slay Emperor Dagran Thaurissan and free Princess Moira Bronzebeard from his evil spell.",
            zhCN = "杀掉达格兰·索瑞森大帝，然后将铁炉堡公主茉艾拉·铜须从他的邪恶诅咒中拯救出来。",
        },
        rewards = {
            xp = 8050,
        },
    },
    [7848] = {
        name = {
            enUS = "Attunement to the Core",
            zhCN = "熔火之心的传送门",
        },
        level = 60,
        min = 55,
        instances = { "blackrock-depths" },
        start = {
            kind = "npc",
            id = 14387,
            name = {
                enUS = "Lothos Riftwaker",
                zhCN = "洛索斯·天痕",
            },
            map = 1427,
            x = 32.1,
            y = 94.7,
        },
        finish = {
            kind = "npc",
            id = 14387,
            name = {
                enUS = "Lothos Riftwaker",
                zhCN = "洛索斯·天痕",
            },
        },
        summary = {
            enUS = "Venture to the Molten Core entry portal in Blackrock Depths and recover a Core Fragment. Return to Lothos Riftwaker in Blackrock Mountain...",
            zhCN = "进入黑石深渊，在通往熔火之心的传送门附近找到一块熔火碎片，然后回到黑石山脉的洛索斯·天痕那里。",
        },
        rewards = {
            xp = 6600,
        },
    },
    [6804] = {
        name = {
            enUS = "Poisoned Water",
            zhCN = "被囚禁的水元素",
        },
        level = 56,
        min = 55,
        instances = { "blackrock-spire" },
        sectionSlugs = { "unassigned" },
        start = {
            kind = "npc",
            id = 13278,
            name = {
                enUS = "Duke Hydraxis",
                zhCN = "海达克西斯公爵",
            },
            map = 1447,
            x = 79.28,
            y = 73.7,
        },
        finish = {
            kind = "npc",
            id = 13278,
            name = {
                enUS = "Duke Hydraxis",
                zhCN = "海达克西斯公爵",
            },
            map = 1447,
            x = 79.28,
            y = 73.7,
        },
        after = { 6821 },
        summary = {
            enUS = "Use the Aspect of Neptulon on poisoned elementals of Eastern Plaguelands. Bring 12 Discordant Bracers and the Aspect of Neptulon to Duke Hydraxis...",
            zhCN = "对东瘟疫之地的被感染的水元素使用海神之水。把12副不谐护腕和海神之水交给艾萨拉的海达克西斯公爵。",
        },
    },
    [6805] = {
        name = {
            enUS = "Stormers and Rumblers",
            zhCN = "雷暴和磐石",
        },
        level = 57,
        min = 55,
        instances = { "blackrock-spire" },
        sectionSlugs = { "unassigned" },
        start = {
            kind = "npc",
            id = 13278,
            name = {
                enUS = "Duke Hydraxis",
                zhCN = "海达克西斯公爵",
            },
            map = 1447,
            x = 79.28,
            y = 73.7,
        },
        finish = {
            kind = "npc",
            id = 13278,
            name = {
                enUS = "Duke Hydraxis",
                zhCN = "海达克西斯公爵",
            },
            map = 1447,
            x = 79.28,
            y = 73.7,
        },
        summary = {
            enUS = "Kill 15 Dust Stormers and 15 Desert Rumblers and then return to Duke Hydraxis in Azshara.",
            zhCN = "杀死15个灰尘风暴和15个沙漠奔行者，然后回到艾萨拉的海达克西斯公爵那儿。",
        },
    },
    [4788] = {
        name = {
            enUS = "The Final Tablets",
            zhCN = "最后的石板",
        },
        level = 58,
        min = 40,
        instances = { "blackrock-spire" },
        sectionSlugs = { "upper", "lower" },
        start = {
            kind = "npc",
            id = 10460,
            name = {
                enUS = "Prospector Ironboot",
                zhCN = "勘查员詹斯·铁靴",
            },
            map = 1446,
            x = 66.89,
            y = 24.03,
        },
        finish = {
            kind = "npc",
            id = 10460,
            name = {
                enUS = "Prospector Ironboot",
                zhCN = "勘查员詹斯·铁靴",
            },
            map = 1446,
            x = 66.89,
            y = 24.03,
        },
        before = { 3520, 3527, 4787, 3528, 5065 },
        after = { 8181, 8182 },
        summary = {
            enUS = "Bring the Fifth and Sixth Mosh'aru Tablets to Prospector Ironboot in Tanaris.",
            zhCN = "将第五块和第六块摩沙鲁石板交给塔纳利斯的勘查员詹斯·铁靴。",
        },
        rewards = {
            xp = 7750,
        },
    },
    [5065] = {
        name = {
            enUS = "The Lost Tablets of Mosh'aru",
            zhCN = "失落的摩沙鲁石板",
        },
        level = 58,
        min = 40,
        instances = { "blackrock-spire" },
        sectionSlugs = { "unassigned" },
        start = {
            kind = "npc",
            id = 10460,
            name = {
                enUS = "Prospector Ironboot",
                zhCN = "勘查员詹斯·铁靴",
            },
            map = 1446,
            x = 66.89,
            y = 24.03,
        },
        finish = {
            kind = "npc",
            id = 10460,
            name = {
                enUS = "Prospector Ironboot",
                zhCN = "勘查员詹斯·铁靴",
            },
            map = 1446,
            x = 66.89,
            y = 24.03,
        },
        before = { 3528 },
        after = { 4788 },
        summary = {
            enUS = "Bring the Third and Fourth Mosh'aru Tablets to Prospector Ironboot in Tanaris.",
            zhCN = "把第三块和第四块摩沙鲁石板交给塔纳利斯的勘查员詹斯·铁靴。",
        },
    },
    [4982] = {
        name = {
            enUS = "Bijou's Belongings (4982)",
            zhCN = "比修的装置",
        },
        level = 59,
        min = 55,
        faction = "H",
        instances = { "blackrock-spire" },
        sectionSlugs = { "upper", "lower" },
        start = {
            kind = "npc",
            id = 10257,
            name = {
                enUS = "Bijou",
                zhCN = "比修",
            },
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 10257,
            name = {
                enUS = "Bijou",
                zhCN = "比修",
            },
        },
        before = { 4981 },
        after = { 4983 },
        summary = {
            enUS = "Find Bijou's Belongings and return them to her. You recall her mentioning that she stashed them on the bottom floor of the city.",
            zhCN = "找到比修的装置并把它们还给她。你记得她说过她把装置藏在城市的最底层。",
        },
        rewards = {
            xp = 6400,
        },
    },
    [5001] = {
        name = {
            enUS = "Bijou's Belongings (5001)",
            zhCN = "比修的装置",
        },
        level = 59,
        min = 55,
        faction = "A",
        instances = { "blackrock-spire" },
        sectionSlugs = { "upper", "lower" },
        start = {
            kind = "npc",
            id = 10257,
            name = {
                enUS = "Bijou",
                zhCN = "比修",
            },
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 10257,
            name = {
                enUS = "Bijou",
                zhCN = "比修",
            },
        },
        after = { 5002, 5081 },
        summary = {
            enUS = "Find Bijou's Belongings and return them to her. Good luck!",
            zhCN = "找到比修的装置并把它们还给她。祝你好运！",
        },
        rewards = {
            xp = 6400,
        },
    },
    [4862] = {
        name = {
            enUS = "En-Ay-Es-Tee-Why",
            zhCN = "蜘蛛卵",
        },
        level = 59,
        min = 55,
        instances = { "blackrock-spire" },
        sectionSlugs = { "upper", "lower" },
        start = {
            kind = "npc",
            id = 10260,
            name = {
                enUS = "Kibler",
                zhCN = "基布雷尔",
            },
            map = 1428,
            x = 65.89,
            y = 21.92,
        },
        finish = {
            kind = "npc",
            id = 10260,
            name = {
                enUS = "Kibler",
                zhCN = "基布雷尔",
            },
            map = 1428,
            x = 65.89,
            y = 21.92,
        },
        summary = {
            enUS = "Travel to Blackrock Spire and collect 15 Spire Spider Eggs for Kibler. By the sound of it, these eggs could be found near spiders.",
            zhCN = "到黑石塔去为基布雷尔收集15枚尖塔蜘蛛卵。 听说那些蜘蛛周围有许多这样的卵。",
        },
        rewards = {
            xp = 12480,
            money = 9000,
            items = {
                {
                    id = 12529,
                    count = 1,
                },
            },
        },
    },
    [4729] = {
        name = {
            enUS = "Kibler's Exotic Pets",
            zhCN = "基布雷尔的特殊宠物",
        },
        level = 59,
        min = 55,
        instances = { "blackrock-spire" },
        sectionSlugs = { "upper", "lower" },
        start = {
            kind = "npc",
            id = 10260,
            name = {
                enUS = "Kibler",
                zhCN = "基布雷尔",
            },
            map = 1428,
            x = 65.89,
            y = 21.92,
        },
        finish = {
            kind = "npc",
            id = 10260,
            name = {
                enUS = "Kibler",
                zhCN = "基布雷尔",
            },
            map = 1428,
            x = 65.89,
            y = 21.92,
        },
        summary = {
            enUS = "Travel to Blackrock Spire and find Bloodaxe Worg Pups. Use the cage to carry the ferocious little beasts. Bring back a Caged Worg Pup to...",
            zhCN = "到黑石塔去找到血斧座狼幼崽。使用笼子来捕捉这些凶猛的小野兽，然后把笼中的座狼幼崽交给基布雷尔。",
        },
        rewards = {
            xp = 12480,
            money = 9000,
            items = {
                {
                    id = 12264,
                    count = 1,
                },
            },
        },
    },
    [5002] = {
        name = {
            enUS = "Message to Maxwell",
            zhCN = "给麦克斯韦尔的消息",
        },
        level = 59,
        min = 55,
        faction = "A",
        instances = { "blackrock-spire" },
        sectionSlugs = { "upper", "lower" },
        start = {
            kind = "npc",
            id = 10257,
            name = {
                enUS = "Bijou",
                zhCN = "比修",
            },
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 9560,
            name = {
                enUS = "Marshal Maxwell",
                zhCN = "麦克斯韦尔元帅",
            },
            map = 1428,
            x = 84.74,
            y = 69.02,
        },
        before = { 5001 },
        after = { 5081 },
        summary = {
            enUS = "Travel to the Burning Steppes and give Bijou's Information to Marshal Maxwell.",
            zhCN = "到燃烧平原去，把比修的情报交给麦克斯韦尔元帅。",
        },
        rewards = {
            xp = 6400,
            money = 18000,
        },
    },
    [4981] = {
        name = {
            enUS = "Operative Bijou",
            zhCN = "狡猾的比修",
        },
        level = 59,
        min = 55,
        faction = "H",
        instances = { "blackrock-spire" },
        sectionSlugs = { "lower" },
        start = {
            kind = "npc",
            id = 9080,
            name = {
                enUS = "Lexlort",
                zhCN = "雷克斯洛特",
            },
            map = 1418,
            x = 5.88,
            y = 47.63,
        },
        finish = {
            kind = "npc",
            id = 10257,
            name = {
                enUS = "Bijou",
                zhCN = "比修",
            },
        },
        after = { 4982, 4983 },
        summary = {
            enUS = "Travel to Blackrock Spire and find out what happened to Bijou.",
            zhCN = "到黑石塔去查明比修的下落。",
        },
        rewards = {
            xp = 11850,
        },
    },
    [4701] = {
        name = {
            enUS = "Put Her Down",
            zhCN = "座狼之源",
        },
        level = 59,
        min = 55,
        faction = "A",
        instances = { "blackrock-spire" },
        sectionSlugs = { "lower" },
        start = {
            kind = "npc",
            id = 9562,
            name = {
                enUS = "Helendis Riverhorn",
                zhCN = "赫林迪斯·河角",
            },
            map = 1428,
            x = 85.82,
            y = 68.95,
        },
        finish = {
            kind = "npc",
            id = 9562,
            name = {
                enUS = "Helendis Riverhorn",
                zhCN = "赫林迪斯·河角",
            },
            map = 1428,
            x = 85.82,
            y = 68.95,
        },
        summary = {
            enUS = "Travel to Blackrock Spire and destroy the source of the worg menace. As you left Helendis, he shouted a name: Halycon. It is what the orcs refer to...",
            zhCN = "到黑石塔去摧毁那里的座狼源头。当你离开的时候，赫林迪斯喊出了一个名字：哈雷肯。这个词就是兽人语中“座狼”的意思。",
        },
        rewards = {
            xp = 12480,
            money = 18000,
            choices = {
                {
                    id = 15824,
                    count = 1,
                },
                {
                    id = 15825,
                    count = 1,
                },
                {
                    id = 15827,
                    count = 1,
                },
            },
        },
    },
    [4724] = {
        name = {
            enUS = "The Pack Mistress",
            zhCN = "座狼的首领",
        },
        level = 59,
        min = 55,
        faction = "H",
        instances = { "blackrock-spire" },
        sectionSlugs = { "lower" },
        start = {
            kind = "npc",
            id = 9081,
            name = {
                enUS = "Galamav the Marksman",
                zhCN = "神射手贾拉玛弗",
            },
            map = 1418,
            x = 5.96,
            y = 47.73,
        },
        finish = {
            kind = "npc",
            id = 9081,
            name = {
                enUS = "Galamav the Marksman",
                zhCN = "神射手贾拉玛弗",
            },
            map = 1418,
            x = 5.96,
            y = 47.73,
        },
        summary = {
            enUS = "Slay Halycon, pack mistress of the Bloodaxe worg.",
            zhCN = "杀死血斧座狼的领袖，哈雷肯。",
        },
        rewards = {
            xp = 11840,
            money = 18000,
            choices = {
                {
                    id = 15824,
                    count = 1,
                },
                {
                    id = 15825,
                    count = 1,
                },
                {
                    id = 15827,
                    count = 1,
                },
            },
        },
    },
    [7761] = {
        name = {
            enUS = "Blackhand's Command",
            zhCN = "黑手的命令",
        },
        level = 60,
        min = 55,
        instances = { "blackrock-spire" },
        sectionSlugs = { "upper" },
        start = {
            kind = "item",
            id = 18987,
            name = {
                enUS = "Blackhand's Command",
                zhCN = "黑手的命令",
            },
        },
        inside = true,
        finish = {
            kind = "object",
            id = 179880,
            name = {
                enUS = "Drakkisath's Brand",
                zhCN = "达基萨斯的烙印",
            },
        },
        summary = {
            enUS = "That is one stupid orc. It would appear as if you need to find this brand and gain the Mark of Drakkisath in order to access the Orb of...",
            zhCN = "真是个愚蠢的兽人。看来你需要找到那枚烙印并获得达基萨斯徽记才可以使用命令宝珠。 你从信中获知，达基萨斯将军守卫着烙印。也许你应该就此进行更深入的调查。",
        },
        rewards = {
            xp = 6600,
        },
    },
    [4764] = {
        name = {
            enUS = "Doomrigger's Clasp",
            zhCN = "末日扣环",
        },
        level = 60,
        min = 57,
        faction = "A",
        instances = { "blackrock-spire" },
        sectionSlugs = { "upper", "lower" },
        start = {
            kind = "npc",
            id = 9565,
            name = {
                enUS = "Mayara Brightwing",
                zhCN = "玛亚拉·布莱特文",
            },
            map = 1428,
            x = 84.84,
            y = 69.12,
        },
        finish = {
            kind = "npc",
            id = 9565,
            name = {
                enUS = "Mayara Brightwing",
                zhCN = "玛亚拉·布莱特文",
            },
            map = 1428,
            x = 84.84,
            y = 69.12,
        },
        before = { 4766 },
        after = { 4765 },
        summary = {
            enUS = "Bring Doomrigger's Clasp to Mayara Brightwing in the Burning Steppes.",
            zhCN = "将末日扣环交给燃烧平原的玛亚拉·布莱特文。",
        },
        rewards = {
            xp = 1650,
        },
    },
    [6821] = {
        name = {
            enUS = "Eye of the Emberseer",
            zhCN = "艾博希尔之眼",
        },
        level = 60,
        min = 55,
        instances = { "blackrock-spire" },
        sectionSlugs = { "upper" },
        start = {
            kind = "npc",
            id = 13278,
            name = {
                enUS = "Duke Hydraxis",
                zhCN = "海达克西斯公爵",
            },
            map = 1447,
            x = 79.28,
            y = 73.7,
        },
        finish = {
            kind = "npc",
            id = 13278,
            name = {
                enUS = "Duke Hydraxis",
                zhCN = "海达克西斯公爵",
            },
            map = 1447,
            x = 79.28,
            y = 73.7,
        },
        before = { 6804 },
        summary = {
            enUS = "Bring the Eye of the Emberseer to Duke Hydraxis in Azshara.",
            zhCN = "将艾博希尔之眼交给艾萨拉的海达克西斯公爵。",
        },
        rewards = {
            xp = 8300,
        },
    },
    [4974] = {
        name = {
            enUS = "For The Horde!",
            zhCN = "为部落而战！",
        },
        level = 60,
        min = 55,
        faction = "H",
        instances = { "blackrock-spire" },
        sectionSlugs = { "upper" },
        start = {
            kind = "npc",
            id = 4949,
            name = {
                enUS = "Thrall",
                zhCN = "萨尔",
            },
            map = 1454,
            x = 31.73,
            y = 37.82,
        },
        finish = {
            kind = "npc",
            id = 4949,
            name = {
                enUS = "Thrall",
                zhCN = "萨尔",
            },
            map = 1454,
            x = 31.73,
            y = 37.82,
        },
        before = { 4941 },
        after = { 6566 },
        summary = {
            enUS = "Travel to Blackrock Spire and slay Warchief Rend Blackhand. Take his head and return to Orgrimmar.",
            zhCN = "去黑石塔杀死大酋长雷德·黑手，带着他的头颅返回奥格瑞玛。",
        },
        rewards = {
            xp = 26616,
            money = 27000,
            choices = {
                {
                    id = 13966,
                    count = 1,
                },
                {
                    id = 13968,
                    count = 1,
                },
                {
                    id = 13965,
                    count = 1,
                },
            },
        },
    },
    [5089] = {
        name = {
            enUS = "General Drakkisath's Command",
            zhCN = "达基萨斯将军的命令",
        },
        level = 60,
        min = 55,
        faction = "A",
        instances = { "blackrock-spire" },
        sectionSlugs = { "lower" },
        start = {
            kind = "item",
            id = 12780,
            name = {
                enUS = "General Drakkisath's Command",
                zhCN = "达基萨斯将军的命令",
            },
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 9560,
            name = {
                enUS = "Marshal Maxwell",
                zhCN = "麦克斯韦尔元帅",
            },
            map = 1428,
            x = 84.74,
            y = 69.02,
        },
        after = { 5102 },
        summary = {
            enUS = "Take General Drakkisath's Command to Marshal Maxwell in Burning Steppes.",
            zhCN = "把达基萨斯将军的命令交给燃烧平原的麦克斯韦尔元帅。",
        },
        rewards = {
            xp = 6600,
        },
    },
    [5102] = {
        name = {
            enUS = "General Drakkisath's Demise",
            zhCN = "达基萨斯将军之死",
        },
        level = 60,
        min = 55,
        faction = "A",
        instances = { "blackrock-spire" },
        sectionSlugs = { "upper" },
        start = {
            kind = "npc",
            id = 9560,
            name = {
                enUS = "Marshal Maxwell",
                zhCN = "麦克斯韦尔元帅",
            },
            map = 1428,
            x = 84.74,
            y = 69.02,
        },
        finish = {
            kind = "npc",
            id = 9560,
            name = {
                enUS = "Marshal Maxwell",
                zhCN = "麦克斯韦尔元帅",
            },
            map = 1428,
            x = 84.74,
            y = 69.02,
        },
        before = { 5089 },
        summary = {
            enUS = "Travel to Blackrock Spire and destroy General Drakkisath. Return to Marshal Maxwell when the job is done.",
            zhCN = "到黑石塔去杀掉达基萨斯将军，完成任务之后就回到麦克斯韦尔元帅那里复命。",
        },
        rewards = {
            xp = 26616,
            money = 27000,
            choices = {
                {
                    id = 13966,
                    count = 1,
                },
                {
                    id = 13968,
                    count = 1,
                },
                {
                    id = 13965,
                    count = 1,
                },
            },
        },
    },
    [5126] = {
        name = {
            enUS = "Lorax's Tale",
            zhCN = "罗拉克斯的故事",
        },
        level = 60,
        min = 55,
        instances = { "blackrock-spire" },
        sectionSlugs = { "unassigned" },
        classes = { "PALADIN", "SHAMAN", "WARRIOR" },
        start = {
            kind = "npc",
            id = 10918,
            name = {
                enUS = "Lorax",
                zhCN = "罗拉克斯",
            },
            map = 1452,
            x = 63.79,
            y = 73.76,
        },
        finish = {
            kind = "npc",
            id = 10918,
            name = {
                enUS = "Lorax",
                zhCN = "罗拉克斯",
            },
            map = 1452,
            x = 63.79,
            y = 73.76,
        },
        after = { 5127 },
        summary = {
            enUS = "Speak with Lorax. Listen to what he has to say.",
            zhCN = "与罗拉克斯谈一谈，听听他要说什么。",
        },
    },
    [5081] = {
        name = {
            enUS = "Maxwell's Mission",
            zhCN = "麦克斯韦尔的任务",
        },
        level = 60,
        min = 55,
        faction = "A",
        instances = { "blackrock-spire" },
        sectionSlugs = { "lower" },
        start = {
            kind = "npc",
            id = 9560,
            name = {
                enUS = "Marshal Maxwell",
                zhCN = "麦克斯韦尔元帅",
            },
            map = 1428,
            x = 84.74,
            y = 69.02,
        },
        finish = {
            kind = "npc",
            id = 9560,
            name = {
                enUS = "Marshal Maxwell",
                zhCN = "麦克斯韦尔元帅",
            },
            map = 1428,
            x = 84.74,
            y = 69.02,
        },
        before = { 5001, 5002 },
        summary = {
            enUS = "Travel to Blackrock Spire and destroy War Master Voone, Highlord Omokk, and Overlord Wyrmthalak. Return to Marshal Maxwell when the job is done.",
            zhCN = "到黑石塔去消灭指挥官沃恩、欧莫克大王和维姆萨拉克。完成任务之后回到麦克斯韦尔元帅处复命。",
        },
        rewards = {
            xp = 16185,
            money = 18000,
            choices = {
                {
                    id = 13958,
                    count = 1,
                },
                {
                    id = 13959,
                    count = 1,
                },
                {
                    id = 13961,
                    count = 1,
                },
                {
                    id = 13962,
                    count = 1,
                },
                {
                    id = 13963,
                    count = 1,
                },
            },
        },
    },
    [4766] = {
        name = {
            enUS = "Mayara Brightwing",
            zhCN = "玛亚拉·布莱特文",
        },
        level = 60,
        min = 57,
        faction = "A",
        instances = { "blackrock-spire" },
        sectionSlugs = { "unassigned" },
        start = {
            kind = "npc",
            id = 2285,
            name = {
                enUS = "Count Remington Ridgewell",
                zhCN = "雷明顿·瑞治维尔伯爵",
            },
            map = 1453,
            x = 76.5,
            y = 45.4,
        },
        finish = {
            kind = "npc",
            id = 9565,
            name = {
                enUS = "Mayara Brightwing",
                zhCN = "玛亚拉·布莱特文",
            },
            map = 1428,
            x = 84.84,
            y = 69.12,
        },
        after = { 4764 },
        summary = {
            enUS = "Speak with Mayara Brightwing in the Burning Steppes.",
            zhCN = "与燃烧平原的玛亚拉·布莱特文谈一谈。",
        },
    },
    [4742] = {
        name = {
            enUS = "Seal of Ascension (4742)",
            zhCN = "晋升印章",
        },
        level = 60,
        min = 57,
        instances = { "blackrock-spire" },
        sectionSlugs = { "lower" },
        start = {
            kind = "npc",
            id = 10296,
            name = {
                enUS = "Vaelan",
                zhCN = "维埃兰",
            },
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 10296,
            name = {
                enUS = "Vaelan",
                zhCN = "维埃兰",
            },
        },
        after = { 4743 },
        summary = {
            enUS = "Find the three gemstones of command: The Gemstone of Smolderthorn, Gemstone of Spirestone, and Gemstone of Bloodaxe. Return them, along...",
            zhCN = "找到三块命令宝石：燃棘宝钻、尖石宝钻和血斧宝钻。把它们和原始晋升印章一起交给维埃兰。 可能携带者三块宝石的将军是：燃棘氏族的指挥官沃恩、尖石氏族的欧莫克大王，以及血斧氏族的维姆萨拉克。",
        },
        rewards = {
            xp = 8300,
        },
    },
    [4743] = {
        name = {
            enUS = "Seal of Ascension (4743)",
            zhCN = "晋升印章",
        },
        level = 60,
        min = 57,
        instances = { "blackrock-spire" },
        sectionSlugs = { "upper", "lower" },
        start = {
            kind = "npc",
            id = 10296,
            name = {
                enUS = "Vaelan",
                zhCN = "维埃兰",
            },
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 10296,
            name = {
                enUS = "Vaelan",
                zhCN = "维埃兰",
            },
        },
        before = { 4742 },
        summary = {
            enUS = "Travel to the Wyrmbog in Dustwallow Marsh. Find the ancient drake, Emberstrife and beat him without mercy until his will is broken. It...",
            zhCN = "到尘泥沼泽中的巨龙沼泽去。找到上古老龙埃博斯塔夫，对他发起无情的攻击，直到他的意志被摧毁。 此时，你必须尽快将未铸造的晋升印章放在这条龙面前，并使用龙力宝珠控制他的躯体，强迫他将黑龙的烈焰喷向未铸造的晋升印章！",
        },
        rewards = {
            xp = 9950,
            items = {
                {
                    id = 12344,
                    count = 1,
                },
            },
        },
    },
    [4768] = {
        name = {
            enUS = "The Darkstone Tablet",
            zhCN = "黑暗石板",
        },
        level = 60,
        min = 57,
        faction = "H",
        instances = { "blackrock-spire" },
        sectionSlugs = { "upper" },
        start = {
            kind = "npc",
            id = 9078,
            name = {
                enUS = "Shadowmage Vivian Lagrave",
                zhCN = "暗法师薇薇安·拉格雷",
            },
            map = 1418,
            x = 2.9,
            y = 47.76,
        },
        finish = {
            kind = "npc",
            id = 9078,
            name = {
                enUS = "Shadowmage Vivian Lagrave",
                zhCN = "暗法师薇薇安·拉格雷",
            },
            map = 1418,
            x = 2.9,
            y = 47.76,
        },
        before = { 4769 },
        summary = {
            enUS = "Bring the Darkstone Tablet to Shadow Mage Vivian Lagrave in Kargath.",
            zhCN = "将黑暗石板交给卡加斯的暗法师薇薇安·拉格雷。",
        },
        rewards = {
            xp = 22202,
            money = 27000,
            choices = {
                {
                    id = 15861,
                    count = 1,
                },
                {
                    id = 15860,
                    count = 1,
                },
            },
        },
    },
    [5127] = {
        name = {
            enUS = "The Demon Forge",
            zhCN = "恶魔熔炉",
        },
        level = 60,
        min = 55,
        instances = { "blackrock-spire" },
        sectionSlugs = { "upper", "lower" },
        classes = { "PALADIN", "SHAMAN", "WARRIOR" },
        start = {
            kind = "npc",
            id = 10918,
            name = {
                enUS = "Lorax",
                zhCN = "罗拉克斯",
            },
            map = 1452,
            x = 63.79,
            y = 73.76,
        },
        finish = {
            kind = "npc",
            id = 10918,
            name = {
                enUS = "Lorax",
                zhCN = "罗拉克斯",
            },
            map = 1452,
            x = 63.79,
            y = 73.76,
        },
        before = { 5126 },
        summary = {
            enUS = "Travel to Blackrock Spire and find Goraluk Anvilcrack. Slay him and then use the Blood Stained Pike upon his corpse. After his soul has been...",
            zhCN = "到黑石塔去找到古拉鲁克。杀死他，然后用血污长矛刺入他的尸体。当他的灵魂被吸干后，这支矛就会成为穿魂长矛。 你还必须找到未铸造的符文覆饰胸甲。 将穿魂长矛和未铸造的符文覆饰胸甲都交给冬泉谷的罗拉克斯。",
        },
        rewards = {
            xp = 16600,
            items = {
                {
                    id = 12696,
                    count = 1,
                },
                {
                    id = 9224,
                    count = 1,
                },
                {
                    id = 12849,
                    count = 1,
                },
            },
        },
    },
    [5160] = {
        name = {
            enUS = "The Matron Protectorate",
            zhCN = "监护者",
        },
        level = 60,
        min = 57,
        instances = { "blackrock-spire" },
        sectionSlugs = { "upper", "lower" },
        start = {
            kind = "npc",
            id = 10740,
            name = {
                enUS = "Awbee",
                zhCN = "奥比",
            },
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 10929,
            name = {
                enUS = "Haleh",
                zhCN = "哈尔琳",
            },
            map = 1452,
            x = 54.55,
            y = 51.2,
        },
        after = { 5161, 5164, 5166, 5167 },
        summary = {
            enUS = "Travel to Winterspring and find Haleh. Give her Awbee's scale.",
            zhCN = "到冬泉谷去找到哈尔琳，把奥比的鳞片交给她。",
        },
        rewards = {
            xp = 6600,
        },
    },
    [4903] = {
        name = {
            enUS = "Warlord's Command",
            zhCN = "高图斯的命令",
        },
        level = 60,
        min = 55,
        faction = "H",
        instances = { "blackrock-spire" },
        sectionSlugs = { "lower" },
        start = {
            kind = "npc",
            id = 9077,
            name = {
                enUS = "Warlord Goretooth",
                zhCN = "军官高图斯",
            },
            map = 1418,
            x = 5.81,
            y = 47.52,
        },
        finish = {
            kind = "npc",
            id = 9077,
            name = {
                enUS = "Warlord Goretooth",
                zhCN = "军官高图斯",
            },
            map = 1418,
            x = 5.81,
            y = 47.52,
        },
        after = { 4941, 4974, 6566, 6567 },
        summary = {
            enUS = "Slay Highlord Omokk, War Master Voone, and Overlord Wyrmthalak. Recover Important Blackrock Documents. Return to Warlord Goretooth in Kargath...",
            zhCN = "杀死欧莫克大王、指挥官沃恩和维姆萨拉克。找到重要的黑石文件，然后向卡加斯的军官高图斯汇报。",
        },
        rewards = {
            xp = 15355,
            money = 18000,
            choices = {
                {
                    id = 13958,
                    count = 1,
                },
                {
                    id = 13959,
                    count = 1,
                },
                {
                    id = 13961,
                    count = 1,
                },
                {
                    id = 13962,
                    count = 1,
                },
                {
                    id = 13963,
                    count = 1,
                },
            },
        },
    },
    [214] = {
        name = {
            enUS = "Red Silk Bandanas",
            zhCN = "红色丝质面罩",
        },
        level = 17,
        min = 14,
        faction = "A",
        instances = { "deadmines" },
        start = {
            kind = "npc",
            id = 820,
            name = {
                enUS = "Scout Riell",
                zhCN = "哨兵瑞尔",
            },
            map = 1436,
            x = 56.7,
            y = 47.3,
        },
        finish = {
            kind = "npc",
            id = 820,
            name = {
                enUS = "Scout Riell",
                zhCN = "哨兵瑞尔",
            },
        },
        before = { 65, 132, 135, 141, 142, 155 },
        summary = {
            enUS = "Scout Riell at the Sentinel Hill Tower wants you to bring her 10 Red Silk Bandanas.",
            zhCN = "给哨兵岭哨塔的哨兵瑞尔带回10条红色丝质面罩。",
        },
        objectives = {
            enUS = { "Red Silk Bandana ×10" },
            zhCN = { "红色丝质面罩 ×10" },
        },
        rewards = {
            xp = 4700,
            choices = {
                {
                    id = 2074,
                    count = 1,
                },
                {
                    id = 2089,
                    count = 1,
                },
                {
                    id = 6094,
                    count = 1,
                },
                {
                    id = 270005,
                    count = 1,
                },
            },
            reputation = {
                {
                    name = {
                        enUS = "Stormwind",
                        zhCN = "暴风城",
                    },
                    value = 100,
                },
            },
        },
    },
    [168] = {
        name = {
            enUS = "Collecting Memories",
            zhCN = "收集记忆",
        },
        level = 18,
        min = 14,
        faction = "A",
        instances = { "deadmines" },
        start = {
            kind = "npc",
            id = 656,
            name = {
                enUS = "Wilder Thistlenettle",
                zhCN = "维尔德·蓟草",
            },
            map = 1453,
            x = 70.2,
            y = 40.8,
        },
        finish = {
            kind = "npc",
            id = 656,
            name = {
                enUS = "Wilder Thistlenettle",
                zhCN = "维尔德·蓟草",
            },
            map = 1453,
            x = 70.2,
            y = 40.8,
        },
        summary = {
            enUS = "Retrieve 4 Miners' Union Cards and return them to Wilder Thistlenettle in Stormwind.",
            zhCN = "给暴风城的维尔德·蓟草带回4张矿业工会会员卡。",
        },
        objectives = {
            enUS = { "Miners' Union Card ×4" },
            zhCN = { "矿业工会会员卡 ×4" },
        },
        rewards = {
            xp = 1350,
            choices = {
                {
                    id = 2037,
                    count = 1,
                },
                {
                    id = 2036,
                    count = 1,
                },
                {
                    id = 270007,
                    count = 1,
                },
            },
            reputation = {
                {
                    name = {
                        enUS = "Ironforge",
                        zhCN = "铁炉堡",
                    },
                    value = 100,
                },
            },
        },
    },
    [92753] = {
        name = {
            enUS = "Destruction in Deadmines",
            zhCN = "爆破死亡矿井",
        },
        level = 18,
        min = 12,
        faction = "A",
        instances = { "deadmines" },
        newInForeverChain = true,
        start = {
            kind = "npc",
            id = 253092,
            name = {
                enUS = "Alba Fairmoon",
                zhCN = "阿尔巴·晴月",
            },
            map = 1436,
            x = 52.5,
            y = 53.0,
        },
        finish = {
            kind = "npc",
            id = 253279,
            name = {
                enUS = "Alba Fairmoon",
                zhCN = "阿尔巴·晴月",
            },
            map = 1436,
            x = 38.6,
            y = 83.2,
        },
        before = { 92742, 92744, 92745, 92747, 92748, 92749, 92750, 92751, 92752 },
        after = { 92819 },
        summary = {
            enUS = "Find the forge hidden in the Deadmines, and plant the Extra-Destructive Explosives nearby. Then, meet up with Alba Fairmoon at the Deadmines exit.",
            zhCN = "找到死亡矿井深处的熔炉，在附近安放强效炸药，然后在死亡矿井出口与阿尔巴·晴月会合。",
        },
        objectives = {
            enUS = { "Explosives placed", "Extra-Destructive Explosives" },
            zhCN = { "已安放炸药", "强效炸药" },
        },
        rewards = {
            xp = 4050,
            reputation = {
                {
                    name = {
                        enUS = "Stormwind",
                        zhCN = "暴风城",
                    },
                    value = 50,
                },
            },
        },
    },
    [132] = {
        name = {
            enUS = "The Defias Brotherhood (132)",
            zhCN = "迪菲亚兄弟会",
        },
        level = 18,
        min = 14,
        faction = "A",
        instances = { "deadmines" },
        start = {
            kind = "npc",
            id = 266,
            name = {
                enUS = "Wiley the Black",
                zhCN = "黑衣威利",
            },
            map = 1433,
            x = 21.5,
            y = 45.3,
        },
        finish = {
            kind = "npc",
            id = 234,
            name = {
                enUS = "Gryan Stoutmantle",
                zhCN = "格里安·斯托曼",
            },
            map = 1436,
            x = 56.33,
            y = 47.52,
        },
        before = { 65 },
        after = { 214, 135, 166 },
        summary = {
            enUS = "Take Wiley's Note to Gryan Stoutmantle in Westfall.",
            zhCN = "将威利的便笺交给西部荒野的格里安·斯托曼。",
        },
        rewards = {
            xp = 675,
        },
    },
    [135] = {
        name = {
            enUS = "The Defias Brotherhood (135)",
            zhCN = "迪菲亚兄弟会",
        },
        level = 18,
        min = 14,
        faction = "A",
        instances = { "deadmines" },
        start = {
            kind = "npc",
            id = 234,
            name = {
                enUS = "Gryan Stoutmantle",
                zhCN = "格里安·斯托曼",
            },
            map = 1436,
            x = 56.33,
            y = 47.52,
        },
        finish = {
            kind = "npc",
            id = 332,
            name = {
                enUS = "Master Mathias Shaw",
                zhCN = "马迪亚斯·肖尔",
            },
            map = 1453,
            x = 78.4,
            y = 70.7,
        },
        before = { 132 },
        after = { 214, 141, 166 },
        summary = {
            enUS = "Take Wiley's Note to Mathias Shaw in Stormwind.",
            zhCN = "将威利的便笺交给暴风城的马迪亚斯·肖尔。",
        },
        rewards = {
            xp = 675,
        },
    },
    [141] = {
        name = {
            enUS = "The Defias Brotherhood (141)",
            zhCN = "迪菲亚兄弟会",
        },
        level = 18,
        min = 14,
        faction = "A",
        instances = { "deadmines" },
        start = {
            kind = "npc",
            id = 332,
            name = {
                enUS = "Master Mathias Shaw",
                zhCN = "马迪亚斯·肖尔",
            },
            map = 1453,
            x = 78.4,
            y = 70.7,
        },
        finish = {
            kind = "npc",
            id = 234,
            name = {
                enUS = "Gryan Stoutmantle",
                zhCN = "格里安·斯托曼",
            },
            map = 1436,
            x = 56.33,
            y = 47.52,
        },
        before = { 135 },
        after = { 214, 142, 166 },
        summary = {
            enUS = "Take Shaw's report to Gryan Stoutmantle in Westfall.",
            zhCN = "将肖尔的报告交给西部荒野的格里安·斯托曼。",
        },
        rewards = {
            xp = 340,
        },
    },
    [142] = {
        name = {
            enUS = "The Defias Brotherhood (142)",
            zhCN = "迪菲亚兄弟会",
        },
        level = 18,
        min = 14,
        faction = "A",
        instances = { "deadmines" },
        start = {
            kind = "npc",
            id = 234,
            name = {
                enUS = "Gryan Stoutmantle",
                zhCN = "格里安·斯托曼",
            },
            map = 1436,
            x = 56.33,
            y = 47.52,
        },
        finish = {
            kind = "npc",
            id = 234,
            name = {
                enUS = "Gryan Stoutmantle",
                zhCN = "格里安·斯托曼",
            },
            map = 1436,
            x = 56.33,
            y = 47.52,
        },
        before = { 141 },
        after = { 214, 155, 166 },
        summary = {
            enUS = "Track down the Defias Messenger in Westfall and bring his message to Stoutmantle.",
            zhCN = "追捕西部荒野的迪菲亚信使，并将他身上携带着的信件交给斯托曼。",
        },
        rewards = {
            xp = 1350,
        },
    },
    [155] = {
        name = {
            enUS = "The Defias Brotherhood (155)",
            zhCN = "迪菲亚兄弟会",
        },
        level = 18,
        min = 14,
        faction = "A",
        instances = { "deadmines" },
        start = {
            kind = "npc",
            id = 467,
            name = {
                enUS = "The Defias Traitor",
                zhCN = "迪菲亚叛徒",
            },
            map = 1436,
            x = 55.6,
            y = 47.5,
        },
        finish = {
            kind = "npc",
            id = 234,
            name = {
                enUS = "Gryan Stoutmantle",
                zhCN = "格里安·斯托曼",
            },
            map = 1436,
            x = 56.33,
            y = 47.52,
        },
        before = { 142 },
        after = { 214, 166 },
        summary = {
            enUS = "Escort the Defias Traitor to the secret hideout of the Defias Brotherhood. Once the Defias Traitor shows you where VanCleef and his...",
            zhCN = "护送迪菲亚叛徒前往迪菲亚兄弟会的秘密藏身处。迪菲亚叛徒把你带到范克里夫和他的手下的巢穴之后，尽快回去向格里安·斯托曼汇报相关信息。",
        },
        rewards = {
            xp = 1700,
        },
    },
    [65] = {
        name = {
            enUS = "The Defias Brotherhood (65)",
            zhCN = "迪菲亚兄弟会",
        },
        level = 18,
        min = 14,
        faction = "A",
        instances = { "deadmines" },
        start = {
            kind = "npc",
            id = 234,
            name = {
                enUS = "Gryan Stoutmantle",
                zhCN = "格里安·斯托曼",
            },
            map = 1436,
            x = 56.33,
            y = 47.52,
        },
        finish = {
            kind = "npc",
            id = 266,
            name = {
                enUS = "Wiley the Black",
                zhCN = "黑衣威利",
            },
            map = 1433,
            x = 21.5,
            y = 45.3,
        },
        after = { 214, 132, 166 },
        summary = {
            enUS = "Gryan Stoutmantle wants you to talk to Wiley in Lakeshire.",
            zhCN = "格里安·斯托曼要求你去和湖畔镇的威利谈一谈。",
        },
        rewards = {
            xp = 1350,
        },
    },
    [167] = {
        name = {
            enUS = "Oh Brother...",
            zhCN = "啊，兄弟……",
        },
        level = 20,
        min = 15,
        faction = "A",
        instances = { "deadmines" },
        start = {
            kind = "npc",
            id = 656,
            name = {
                enUS = "Wilder Thistlenettle",
                zhCN = "维尔德·蓟草",
            },
            map = 1453,
            x = 70.2,
            y = 40.8,
        },
        finish = {
            kind = "npc",
            id = 656,
            name = {
                enUS = "Wilder Thistlenettle",
                zhCN = "维尔德·蓟草",
            },
            map = 1453,
            x = 70.2,
            y = 40.8,
        },
        summary = {
            enUS = "Bring Foreman Thistlenettle's Explorers' League Badge to Wilder Thistlenettle in Stormwind.",
            zhCN = "将工头希斯耐特的探险者协会徽章交给暴风城的维尔德·蓟草。",
        },
        objectives = {
            enUS = { "Thistlenettle's Badge" },
            zhCN = { "希斯耐特的徽章" },
        },
        rewards = {
            xp = 1550,
            money = 500,
            choices = {
                {
                    id = 1893,
                    count = 1,
                },
                {
                    id = 270012,
                    count = 1,
                },
                {
                    id = 270013,
                    count = 1,
                },
            },
            reputation = {
                {
                    name = {
                        enUS = "Ironforge",
                        zhCN = "铁炉堡",
                    },
                    value = 100,
                },
            },
        },
    },
    [2040] = {
        name = {
            enUS = "Underground Assault",
            zhCN = "地底突袭",
        },
        level = 20,
        min = 15,
        faction = "A",
        instances = { "deadmines" },
        start = {
            kind = "npc",
            id = 6579,
            name = {
                enUS = "Shoni the Shilent",
                zhCN = "沉默的舒尼",
            },
            map = 1453,
            x = 62.7,
            y = 34.2,
        },
        finish = {
            kind = "npc",
            id = 6579,
            name = {
                enUS = "Shoni the Shilent",
                zhCN = "沉默的舒尼",
            },
            map = 1453,
            x = 62.7,
            y = 34.2,
        },
        summary = {
            enUS = "Retrieve the Gnoam Sprecklesprocket from the Deadmines and return it to Shoni the Shilent in Stormwind.",
            zhCN = "从死亡矿井中带回小型高能发动机，将其带给暴风城矮人区中的沉默的舒尼。",
        },
        objectives = {
            enUS = { "Gnoam Sprecklesprocket" },
            zhCN = { "小型高能发动机" },
        },
        rewards = {
            xp = 3700,
            choices = {
                {
                    id = 7606,
                    count = 1,
                },
                {
                    id = 7607,
                    count = 1,
                },
                {
                    id = 270015,
                    count = 1,
                },
                {
                    id = 270016,
                    count = 1,
                },
            },
            reputation = {
                {
                    name = {
                        enUS = "Stormwind",
                        zhCN = "暴风城",
                    },
                    value = 100,
                },
                {
                    name = {
                        enUS = "Gnomeregan Exiles",
                        zhCN = "诺莫瑞根流亡者",
                    },
                    value = 100,
                },
            },
        },
    },
    [166] = {
        name = {
            enUS = "The Defias Brotherhood",
            zhCN = "迪菲亚兄弟会",
        },
        level = 22,
        min = 14,
        faction = "A",
        instances = { "deadmines" },
        start = {
            kind = "npc",
            id = 234,
            name = {
                enUS = "Gryan Stoutmantle",
                zhCN = "格里安·斯托曼",
            },
            map = 1436,
            x = 56.4,
            y = 47.5,
        },
        finish = {
            kind = "npc",
            id = 234,
            name = {
                enUS = "Gryan Stoutmantle",
                zhCN = "格里安·斯托曼",
            },
        },
        before = { 65, 132, 135, 141, 142, 155 },
        summary = {
            enUS = "Kill Edwin VanCleef and bring his head to Gryan Stoutmantle.",
            zhCN = "杀死艾德温·范克里夫，把他的头交给格里安·斯托曼。",
        },
        objectives = {
            enUS = { "Head of VanCleef" },
            zhCN = { "范克里夫的头颅" },
        },
        rewards = {
            xp = 9750,
            choices = {
                {
                    id = 6087,
                    count = 1,
                },
                {
                    id = 2041,
                    count = 1,
                },
                {
                    id = 2042,
                    count = 1,
                },
            },
            reputation = {
                {
                    name = {
                        enUS = "Stormwind",
                        zhCN = "暴风城",
                    },
                    value = 200,
                },
            },
        },
    },
    [373] = {
        name = {
            enUS = "The Unsent Letter",
            zhCN = "未寄出的信",
        },
        level = 22,
        min = 16,
        faction = "A",
        instances = { "deadmines" },
        start = {
            kind = "item",
            id = 2874,
            name = {
                enUS = "An Unsent Letter",
                zhCN = "未寄出的信",
            },
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 1646,
            name = {
                enUS = "Baros Alexston",
                zhCN = "巴隆斯·阿历克斯顿",
            },
            map = 1453,
            x = 57.7,
            y = 47.9,
        },
        after = { 391 },
        summary = {
            enUS = "Deliver the Letter to the City Architect to Baros Alexston in Stormwind.",
            zhCN = "将艾德温·范克里夫的信交给巴隆斯·阿历克斯顿。",
        },
        objectives = {
            enUS = { "An Unsent Letter" },
            zhCN = { "未寄出的信" },
        },
        rewards = {
            xp = 2050,
            money = 700,
            reputation = {
                {
                    name = {
                        enUS = "Stormwind",
                        zhCN = "暴风城",
                    },
                    value = 50,
                },
            },
        },
    },
    [7488] = {
        name = {
            enUS = "Lethtendris's Web (7488)",
            zhCN = "蕾瑟塔蒂丝的网",
        },
        level = 57,
        min = 54,
        faction = "A",
        instances = { "dire-maul" },
        sectionSlugs = { "east" },
        start = {
            kind = "npc",
            id = 7877,
            name = {
                enUS = "Latronicus Moonspear",
                zhCN = "拉托尼库斯·月矛",
            },
            map = 1444,
            x = 30.38,
            y = 46.17,
        },
        finish = {
            kind = "npc",
            id = 7877,
            name = {
                enUS = "Latronicus Moonspear",
                zhCN = "拉托尼库斯·月矛",
            },
            map = 1444,
            x = 30.38,
            y = 46.17,
        },
        before = { 7494 },
        summary = {
            enUS = "Bring Lethtendris' Web to Latronicus Moonspear at the Feathermoon Stronghold in Feralas.",
            zhCN = "把蕾瑟塔蒂丝的网交给菲拉斯羽月要塞的拉托尼库斯·月矛。",
        },
        rewards = {
            xp = 20196,
            money = 17000,
            choices = {
                {
                    id = 18491,
                    count = 1,
                },
                {
                    id = 270124,
                    count = 1,
                },
                {
                    id = 270125,
                    count = 1,
                },
            },
        },
    },
    [7489] = {
        name = {
            enUS = "Lethtendris's Web (7489)",
            zhCN = "蕾瑟塔蒂丝的网",
        },
        level = 57,
        min = 54,
        faction = "H",
        instances = { "dire-maul" },
        sectionSlugs = { "east" },
        start = {
            kind = "npc",
            id = 7776,
            name = {
                enUS = "Talo Thornhoof",
                zhCN = "塔罗·刺蹄",
            },
            map = 1444,
            x = 76.18,
            y = 43.83,
        },
        finish = {
            kind = "npc",
            id = 7776,
            name = {
                enUS = "Talo Thornhoof",
                zhCN = "塔罗·刺蹄",
            },
            map = 1444,
            x = 76.18,
            y = 43.83,
        },
        before = { 7492 },
        summary = {
            enUS = "Bring Lethtendris's Web to Talo Thornhoof at Camp Mojache in Feralas.",
            zhCN = "把蕾瑟塔蒂丝的网交给非拉斯莫沙彻营地的塔罗·刺蹄。",
        },
        rewards = {
            xp = 20196,
            money = 17000,
            choices = {
                {
                    id = 18491,
                    count = 1,
                },
                {
                    id = 270124,
                    count = 1,
                },
                {
                    id = 270125,
                    count = 1,
                },
            },
        },
    },
    [7441] = {
        name = {
            enUS = "Pusillin and the Elder Azj'Tordin",
            zhCN = "普希林和埃斯托尔迪",
        },
        level = 58,
        min = 54,
        instances = { "dire-maul" },
        sectionSlugs = { "east" },
        start = {
            kind = "npc",
            id = 14355,
            name = {
                enUS = "Azj'Tordin",
                zhCN = "埃斯托尔迪",
            },
            map = 1444,
            x = 76.91,
            y = 37.35,
        },
        finish = {
            kind = "npc",
            id = 14355,
            name = {
                enUS = "Azj'Tordin",
                zhCN = "埃斯托尔迪",
            },
            map = 1444,
            x = 76.91,
            y = 37.35,
        },
        summary = {
            enUS = "Travel to Dire Maul and locate the Imp, Pusillin. Convince Pusillin to give you Azj'Tordin's Book of Incantations through any...",
            zhCN = "到厄运之槌去找到小鬼普希林。你可以使用任何手段从小鬼那里得到埃斯托尔迪的咒术之书。 找到咒术之书后，回到拉瑞斯小亭的埃斯托尔迪那里。",
        },
        rewards = {
            xp = 20731,
            money = 17500,
            choices = {
                {
                    id = 18411,
                    count = 1,
                },
                {
                    id = 18410,
                    count = 1,
                },
                {
                    id = 270127,
                    count = 1,
                },
            },
        },
    },
    [5527] = {
        name = {
            enUS = "A Reliquary of Purity",
            zhCN = "净化之匣",
        },
        level = 60,
        min = 56,
        instances = { "dire-maul" },
        sectionSlugs = { "unassigned" },
        start = {
            kind = "npc",
            id = 11801,
            name = {
                enUS = "Rabine Saturna",
                zhCN = "拉比恩·萨图纳",
            },
            map = 1450,
            x = 51.69,
            y = 45.1,
        },
        finish = {
            kind = "npc",
            id = 11801,
            name = {
                enUS = "Rabine Saturna",
                zhCN = "拉比恩·萨图纳",
            },
            map = 1450,
            x = 51.69,
            y = 45.1,
        },
        after = { 5526 },
        summary = {
            enUS = "Travel to Silithus and search for a Reliquary of Purity within the ruins of Southwind Village. If you are able to find it, return with it...",
            zhCN = "到希利苏斯的南风村去寻找净化之匣。然后将其交给月光林地永夜港的拉比恩·萨图纳。",
        },
    },
    [7631] = {
        name = {
            enUS = "Dreadsteed of Xoroth",
            zhCN = "克索诺斯恐惧战马",
        },
        level = 60,
        min = 60,
        instances = { "dire-maul" },
        sectionSlugs = { "west" },
        classes = { "WARLOCK" },
        start = {
            kind = "npc",
            id = 14436,
            name = {
                enUS = "Mor'zul Bloodbringer",
                zhCN = "莫苏尔·召血者",
            },
            map = 1428,
            x = 12.69,
            y = 31.64,
        },
        finish = {
            kind = "npc",
            id = 14504,
            name = {
                enUS = "Dreadsteed Spirit",
                zhCN = "恐惧战马的灵魂",
            },
        },
        before = { 7562, 7563, 7564, 7623, 7624, 7625, 7629, 7626, 7627, 7628, 7630 },
        summary = {
            enUS = "Read Mor'zul's Instructions. Summon a Xorothian Dreadsteed, defeat it, then bind its spirit to you.",
            zhCN = "阅读莫苏尔的指南，并召唤出一匹克索诺斯恐惧战马，击败它，然后控制它的灵魂。",
        },
        rewards = {
            xp = 6600,
            extraItems = {
                {
                    id = 23161,
                },
            },
        },
    },
    [7481] = {
        name = {
            enUS = "Elven Legends (7481)",
            zhCN = "精灵的传说",
        },
        level = 60,
        min = 54,
        faction = "H",
        instances = { "dire-maul" },
        sectionSlugs = { "west" },
        start = {
            kind = "npc",
            id = 14373,
            name = {
                enUS = "Sage Korolusk",
                zhCN = "先知科鲁拉克",
            },
            map = 1444,
            x = 75.24,
            y = 43.76,
        },
        finish = {
            kind = "npc",
            id = 14373,
            name = {
                enUS = "Sage Korolusk",
                zhCN = "先知科鲁拉克",
            },
            map = 1444,
            x = 75.24,
            y = 43.76,
        },
        after = { 7483, 7484, 7485 },
        summary = {
            enUS = "Search Dire Maul for Kariel Winthalus. Report back to Sage Korolusk at Camp Mojache with whatever information that you may find.",
            zhCN = "到厄运之槌去寻找泰尔米乌斯·探梦者。向莫沙彻营地的先知科鲁拉克报告你所找到的信息。",
        },
        rewards = {
            xp = 19700,
        },
    },
    [7482] = {
        name = {
            enUS = "Elven Legends (7482)",
            zhCN = "精灵的传说",
        },
        level = 60,
        min = 54,
        faction = "A",
        instances = { "dire-maul" },
        sectionSlugs = { "west" },
        start = {
            kind = "npc",
            id = 14374,
            name = {
                enUS = "Scholar Runethorn",
                zhCN = "学者卢索恩·纹角",
            },
            map = 1444,
            x = 31.65,
            y = 43.45,
        },
        finish = {
            kind = "npc",
            id = 14374,
            name = {
                enUS = "Scholar Runethorn",
                zhCN = "学者卢索恩·纹角",
            },
            map = 1444,
            x = 31.65,
            y = 43.45,
        },
        after = { 7483, 7484, 7485 },
        summary = {
            enUS = "Search Dire Maul for Kariel Winthalus. Report back to Scholar Runethorn at Feathermoon with whatever information that you may find.",
            zhCN = "到厄运之槌去寻找泰尔米乌斯·探梦者。向羽月要塞的学者卢索恩·纹角报告你所找到的信息。",
        },
        rewards = {
            xp = 19700,
        },
    },
    [5525] = {
        name = {
            enUS = "Free Knot! (5525)",
            zhCN = "逃出生天！",
        },
        level = 60,
        min = 57,
        instances = { "dire-maul" },
        sectionSlugs = { "north" },
        start = {
            kind = "npc",
            id = 14338,
            name = {
                enUS = "Knot Thimblejack",
                zhCN = "诺特·希姆加克",
            },
            map = 2557,
            x = 24.7,
            y = 31.7,
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 14338,
            name = {
                enUS = "Knot Thimblejack",
                zhCN = "诺特·希姆加克",
            },
        },
        summary = {
            enUS = "Dire Maul Level 60. View quest details and related records.",
            zhCN = "找到戈多克镣铐钥匙，释放诺特·希姆加克。",
        },
        rewards = {
            xp = 6600,
        },
    },
    [5526] = {
        name = {
            enUS = "Shards of the Felvine",
            zhCN = "魔藤碎片",
        },
        level = 60,
        min = 56,
        instances = { "dire-maul" },
        sectionSlugs = { "east" },
        start = {
            kind = "npc",
            id = 11801,
            name = {
                enUS = "Rabine Saturna",
                zhCN = "拉比恩·萨图纳",
            },
            map = 1450,
            x = 51.69,
            y = 45.1,
        },
        finish = {
            kind = "npc",
            id = 11801,
            name = {
                enUS = "Rabine Saturna",
                zhCN = "拉比恩·萨图纳",
            },
            map = 1450,
            x = 51.69,
            y = 45.1,
        },
        before = { 5527 },
        summary = {
            enUS = "Find the Felvine in Dire Maul and acquire a shard from it. Chances are you'll only be able to procure one with the demise of Alzzin the...",
            zhCN = "在厄运之槌中找到魔藤，然后从它上面采集一块碎片。只有干掉了奥兹恩之后，你才能进行采集工作。使用净化之匣安全地封印碎片，然后将其交给月光林地永夜港的拉比恩·萨图纳。",
        },
        rewards = {
            xp = 22202,
            choices = {
                {
                    id = 18535,
                    count = 1,
                },
                {
                    id = 18536,
                    count = 1,
                },
            },
        },
    },
    [5518] = {
        name = {
            enUS = "The Gordok Ogre Suit (5518)",
            zhCN = "戈多克食人魔装",
        },
        level = 60,
        min = 56,
        instances = { "dire-maul" },
        sectionSlugs = { "north" },
        start = {
            kind = "npc",
            id = 14338,
            name = {
                enUS = "Knot Thimblejack",
                zhCN = "诺特·希姆加克",
            },
            map = 2557,
            x = 24.7,
            y = 31.7,
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 14338,
            name = {
                enUS = "Knot Thimblejack",
                zhCN = "诺特·希姆加克",
            },
        },
        summary = {
            enUS = "Bring 4 Bolts of Runecloth, 8 Rugged Leather, 2 Rune Threads, and Ogre Tannin to Knot Thimblejack. He is currently chained inside...",
            zhCN = "把4份符文布卷、8块硬甲皮、2卷符文线和一份食人魔鞣酸交给诺特·希姆加克。他现在被拴在厄运之槌的戈多克食人魔那边。",
        },
        rewards = {
            xp = 17655,
            items = {
                {
                    id = 18258,
                    count = 1,
                },
            },
        },
    },
    [7461] = {
        name = {
            enUS = "The Madness Within",
            zhCN = "伊莫塔尔的疯狂",
        },
        level = 60,
        min = 56,
        instances = { "dire-maul" },
        sectionSlugs = { "west" },
        start = {
            kind = "npc",
            id = 14358,
            name = {
                enUS = "Shen'dralar Ancient",
                zhCN = "辛德拉古灵",
            },
            map = 2557,
            x = 31.4,
            y = 76.8,
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 14358,
            name = {
                enUS = "Shen'dralar Ancient",
                zhCN = "辛德拉古灵",
            },
        },
        after = { 7462, 7877 },
        summary = {
            enUS = "You must destroy the guardians surrounding the 5 Pylons that power the Prison of Immol'thar. Once the Pylons have powered down, the force...",
            zhCN = "你必须干掉5座水晶塔周围的守卫，那5座水晶塔维持着关押伊莫塔尔的监狱。一旦水晶塔的能量被削弱，伊莫塔尔周围的能量力场就会消散。 进入伊莫塔尔的监狱，干掉站在中间的那个恶魔。最后，在图书馆挑战托塞德林王子。 当任务完成之后，到庭院中去找辛德拉古灵。",
        },
        rewards = {
            xp = 9950,
        },
    },
    [7462] = {
        name = {
            enUS = "The Treasure of the Shen'dralar (7462)",
            zhCN = "辛德拉的宝藏",
        },
        level = 60,
        min = 56,
        faction = "A",
        instances = { "dire-maul" },
        sectionSlugs = { "east", "west", "north" },
        start = {
            kind = "npc",
            id = 14358,
            name = {
                enUS = "Shen'dralar Ancient",
                zhCN = "辛德拉古灵",
            },
            map = 2557,
            x = 31.4,
            y = 76.8,
        },
        inside = true,
        finish = {
            kind = "object",
            id = 179517,
            name = {
                enUS = "Treasure of the Shen'dralar",
                zhCN = "辛德拉的宝藏",
            },
        },
        before = { 7461 },
        summary = {
            enUS = "Return to the Athenaeum and find the Treasure of the Shen'dralar. Claim your reward!",
            zhCN = "返回图书馆去找到辛德拉的宝藏。拿取你的奖励吧！",
        },
        rewards = {
            xp = 1568,
            money = 27000,
            choices = {
                {
                    id = 18420,
                    count = 1,
                },
                {
                    id = 18421,
                    count = 1,
                },
                {
                    id = 18424,
                    count = 1,
                },
            },
        },
    },
    [7877] = {
        name = {
            enUS = "The Treasure of the Shen'dralar (7877)",
            zhCN = "辛德拉的宝藏",
        },
        level = 60,
        min = 56,
        faction = "H",
        instances = { "dire-maul" },
        sectionSlugs = { "east", "west", "north" },
        start = {
            kind = "npc",
            id = 14358,
            name = {
                enUS = "Shen'dralar Ancient",
                zhCN = "辛德拉古灵",
            },
            map = 2557,
            x = 31.4,
            y = 76.8,
        },
        inside = true,
        finish = {
            kind = "object",
            id = 179517,
            name = {
                enUS = "Treasure of the Shen'dralar",
                zhCN = "辛德拉的宝藏",
            },
        },
        before = { 7461 },
        summary = {
            enUS = "Return to the Athenaeum and find the Treasure of the Shen'dralar. Claim your reward!",
            zhCN = "返回图书馆去找到辛德拉的宝藏。拿取你的奖励吧！",
        },
        rewards = {
            xp = 1568,
            money = 27000,
            choices = {
                {
                    id = 18420,
                    count = 1,
                },
                {
                    id = 18421,
                    count = 1,
                },
                {
                    id = 18424,
                    count = 1,
                },
            },
        },
    },
    [7703] = {
        name = {
            enUS = "Unfinished Gordok Business (7703)",
            zhCN = "戈多克食人魔的事务",
        },
        level = 60,
        min = 56,
        instances = { "dire-maul" },
        sectionSlugs = { "north" },
        start = {
            kind = "npc",
            id = 14325,
            name = {
                enUS = "Captain Kromcrush",
                zhCN = "克罗卡斯",
            },
            map = 2557,
            x = 26.9,
            y = 28,
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 14325,
            name = {
                enUS = "Captain Kromcrush",
                zhCN = "克罗卡斯",
            },
        },
        summary = {
            enUS = "Find the Gauntlet of Gordok Might and return it to Captain Kromcrush in Dire Maul. According to Kromcrush, the \"old timey...",
            zhCN = "找到戈多克力量护手，并将它交给厄运之槌的克罗卡斯。 根据克罗卡斯所说的，“传说”自称是王子的精灵托塞德林从一名戈多克食人魔手中偷走了那件神器。",
        },
        rewards = {
            xp = 22202,
            choices = {
                {
                    id = 18366,
                    count = 1,
                },
                {
                    id = 18367,
                    count = 1,
                },
                {
                    id = 18368,
                    count = 1,
                },
                {
                    id = 18369,
                    count = 1,
                },
            },
        },
    },
    [7503] = {
        name = {
            enUS = "The Greatest Race of Hunters",
            zhCN = "最伟大的猎手",
        },
        level = 60,
        min = 54,
        instances = { "dire-maul" },
        sectionSlugs = { "east", "west", "north" },
        classes = { "HUNTER" },
        start = {
            kind = "item",
            id = 18361,
            name = {
                enUS = "The Greatest Race of Hunters",
                zhCN = "最伟大的猎手",
            },
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 14382,
            name = {
                enUS = "Lorekeeper Mykos",
                zhCN = "博学者麦库斯",
            },
        },
        summary = {
            enUS = "Return the book to its rightful owners.",
            zhCN = "将这本典籍交给它的主人。",
        },
        rewards = {
            xp = 15675,
            items = {
                {
                    id = 18473,
                    count = 1,
                },
            },
        },
    },
    [2922] = {
        name = {
            enUS = "Save Techbot's Brain!",
            zhCN = "拯救尖端机器人！",
        },
        level = 26,
        min = 20,
        faction = "A",
        instances = { "gnomeregan" },
        start = {
            kind = "npc",
            id = 7944,
            name = {
                enUS = "Tinkmaster Overspark",
                zhCN = "工匠大师欧沃斯巴克",
            },
            map = 1455,
            x = 69.55,
            y = 50.33,
        },
        finish = {
            kind = "npc",
            id = 7944,
            name = {
                enUS = "Tinkmaster Overspark",
                zhCN = "工匠大师欧沃斯巴克",
            },
            map = 1455,
            x = 69.55,
            y = 50.33,
        },
        before = { 2923 },
        summary = {
            enUS = "Bring Techbot's Memory Core to Tinkmaster Overspark in Ironforge.",
            zhCN = "将尖端机器人的存储器核心交给铁炉堡的工匠大师欧沃斯巴克。",
        },
        objectives = {
            enUS = { "Techbot's Memory Core" },
            zhCN = { "尖端机器人的存储器核心" },
        },
        rewards = {
            xp = 4750,
            money = 2000,
            reputation = {
                {
                    name = {
                        enUS = "Gnomeregan Exiles",
                        zhCN = "诺莫瑞根流亡者",
                    },
                    value = 150,
                },
            },
        },
    },
    [2923] = {
        name = {
            enUS = "Tinkmaster Overspark",
            zhCN = "工匠大师欧沃斯巴克",
        },
        level = 26,
        min = 20,
        faction = "A",
        instances = { "gnomeregan" },
        start = {
            kind = "npc",
            id = 7917,
            name = {
                enUS = "Brother Sarno",
                zhCN = "萨尔努修士",
            },
            map = 1453,
            x = 51.0,
            y = 48.4,
        },
        finish = {
            kind = "npc",
            id = 7944,
            name = {
                enUS = "Tinkmaster Overspark",
                zhCN = "工匠大师欧沃斯巴克",
            },
            map = 1455,
            x = 69.4,
            y = 50.4,
        },
        after = { 2922 },
        summary = {
            enUS = "Speak with Tinkmaster Overspark in Ironforge.",
            zhCN = "与铁炉堡的工匠大师欧沃斯巴克谈一谈。",
        },
        rewards = {
            xp = 210,
            reputation = {
                {
                    name = {
                        enUS = "Gnomeregan Exiles",
                        zhCN = "诺莫瑞根流亡者",
                    },
                    value = 25,
                },
            },
        },
    },
    [2926] = {
        name = {
            enUS = "Gnogaine",
            zhCN = "诺恩",
        },
        level = 27,
        min = 20,
        faction = "A",
        instances = { "gnomeregan" },
        start = {
            kind = "npc",
            id = 1268,
            name = {
                enUS = "Ozzie Togglevolt",
                zhCN = "奥齐·电环",
            },
            map = 1426,
            x = 45.89,
            y = 49.39,
        },
        finish = {
            kind = "npc",
            id = 1268,
            name = {
                enUS = "Ozzie Togglevolt",
                zhCN = "奥齐·电环",
            },
            map = 1426,
            x = 45.89,
            y = 49.39,
        },
        before = { 2927 },
        after = { 2962 },
        summary = {
            enUS = "Use the Empty Leaden Collection Phial on Irradiated Invaders or Irradiated Pillagers to collect radioactive fallout. Once it is full, take it back to Ozzie Togglevolt in Kharanos.",
            zhCN = "用空铅瓶对着辐射入侵者或者辐射抢劫者，从它们身上收集放射尘。瓶子装满之后，把它交给卡拉诺斯的奥齐·电环。",
        },
        objectives = {
            enUS = { "Full Leaden Collection Phial" },
            zhCN = { "装满的铅瓶" },
        },
        rewards = {
            xp = 3950,
            money = 2200,
            reputation = {
                {
                    name = {
                        enUS = "Gnomeregan Exiles",
                        zhCN = "诺莫瑞根流亡者",
                    },
                    value = 100,
                },
            },
        },
    },
    [2927] = {
        name = {
            enUS = "The Day After",
            zhCN = "灾难之后",
        },
        level = 27,
        min = 20,
        faction = "A",
        instances = { "gnomeregan" },
        start = {
            kind = "npc",
            id = 6569,
            name = {
                enUS = "Gnoarn",
                zhCN = "诺恩",
            },
            map = 1455,
            x = 69.18,
            y = 50.55,
        },
        finish = {
            kind = "npc",
            id = 1268,
            name = {
                enUS = "Ozzie Togglevolt",
                zhCN = "奥齐·电环",
            },
            map = 1426,
            x = 45.89,
            y = 49.39,
        },
        after = { 2926, 2962 },
        summary = {
            enUS = "Speak with Ozzie Togglevolt in Kharanos.",
            zhCN = "与卡拉诺斯的奥齐·电环谈一谈。",
        },
        rewards = {
            xp = 220,
            reputation = {
                {
                    name = {
                        enUS = "Gnomeregan Exiles",
                        zhCN = "诺莫瑞根流亡者",
                    },
                    value = 10,
                },
            },
        },
    },
    [2904] = {
        name = {
            enUS = "A Fine Mess",
            zhCN = "一团混乱",
        },
        level = 30,
        min = 24,
        instances = { "gnomeregan" },
        start = {
            kind = "npc",
            id = 7850,
            name = {
                enUS = "Kernobee",
                zhCN = "克努比",
            },
            map = 721,
            x = 71.5,
            y = 58.8,
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 7853,
            name = {
                enUS = "Scooty",
                zhCN = "斯库提",
            },
            map = 1434,
            x = 27.6,
            y = 77.48,
        },
        summary = {
            enUS = "Escort Kernobee to the Clockwerk Run exit and then report to Scooty in Booty Bay.",
            zhCN = "将克努比护送到出口，然后向藏宝海湾的斯库提汇报。",
        },
        rewards = {
            xp = 5800,
            choices = {
                {
                    id = 9535,
                    count = 1,
                },
                {
                    id = 9536,
                    count = 1,
                },
                {
                    id = 270042,
                    count = 1,
                },
            },
        },
    },
    [2930] = {
        name = {
            enUS = "Data Rescue",
            zhCN = "抢救数据",
        },
        level = 30,
        min = 25,
        faction = "A",
        instances = { "gnomeregan" },
        start = {
            kind = "npc",
            id = 7950,
            name = {
                enUS = "Master Mechanic Castpipe",
                zhCN = "大机械师卡斯派普",
            },
            map = 1455,
            x = 69.83,
            y = 48.1,
        },
        finish = {
            kind = "npc",
            id = 7950,
            name = {
                enUS = "Master Mechanic Castpipe",
                zhCN = "大机械师卡斯派普",
            },
            map = 1455,
            x = 69.83,
            y = 48.1,
        },
        before = { 2931 },
        summary = {
            enUS = "Bring a Prismatic Punch Card to Master Mechanic Castpipe in Ironforge.",
            zhCN = "将彩色穿孔卡片交给铁炉堡的大机械师卡斯派普。",
        },
        rewards = {
            xp = 6570,
            money = 2500,
            items = {
                {
                    id = 9605,
                    count = 1,
                },
                {
                    id = 9604,
                    count = 1,
                },
            },
        },
    },
    [2924] = {
        name = {
            enUS = "Essential Artificials",
            zhCN = "基础模组",
        },
        level = 30,
        min = 24,
        faction = "A",
        instances = { "gnomeregan" },
        start = {
            kind = "npc",
            id = 6169,
            name = {
                enUS = "Klockmort Spannerspan",
                zhCN = "科罗莫特·钢尺",
            },
            map = 1455,
            x = 68.1,
            y = 46.4,
        },
        finish = {
            kind = "npc",
            id = 6169,
            name = {
                enUS = "Klockmort Spannerspan",
                zhCN = "科罗莫特·钢尺",
            },
            map = 1455,
            x = 68.1,
            y = 44.3,
        },
        before = { 2925 },
        summary = {
            enUS = "Bring 12 Essential Artificials to Klockmort Spannerspan in Ironforge.",
            zhCN = "收集12个基础模组，把它们交给铁炉堡的科劳莫特·钢尺。",
        },
        rewards = {
            xp = 3050,
            money = 5500,
        },
    },
    [2928] = {
        name = {
            enUS = "Gyrodrillmatic Excavationators",
            zhCN = "陀螺式挖掘机",
        },
        level = 30,
        min = 20,
        faction = "A",
        instances = { "gnomeregan" },
        start = {
            kind = "npc",
            id = 6579,
            name = {
                enUS = "Shoni the Shilent",
                zhCN = "沉默的舒尼",
            },
            map = 1453,
            x = 62.7,
            y = 34.2,
        },
        finish = {
            kind = "npc",
            id = 6579,
            name = {
                enUS = "Shoni the Shilent",
                zhCN = "沉默的舒尼",
            },
            map = 1453,
            x = 62.7,
            y = 34.2,
        },
        summary = {
            enUS = "Bring twenty-four Robo-mechanical Guts to Shoni in Stormwind.",
            zhCN = "收集24副机械内胆，把它们交给暴风城的舒尼。",
        },
        objectives = {
            enUS = { "Robo-mechanical Guts ×24" },
            zhCN = { "机械内胆 ×24" },
        },
        rewards = {
            xp = 4400,
            choices = {
                {
                    id = 9608,
                    count = 1,
                },
                {
                    id = 9609,
                    count = 1,
                },
                {
                    id = 270045,
                    count = 1,
                },
            },
            reputation = {
                {
                    name = {
                        enUS = "Stormwind",
                        zhCN = "暴风城",
                    },
                    value = 100,
                },
                {
                    name = {
                        enUS = "Gnomeregan Exiles",
                        zhCN = "诺莫瑞根流亡者",
                    },
                    value = 100,
                },
            },
        },
    },
    [2962] = {
        name = {
            enUS = "The Only Cure is More Green Glow",
            zhCN = "更多的辐射尘！",
        },
        level = 30,
        min = 20,
        faction = "A",
        instances = { "gnomeregan" },
        start = {
            kind = "npc",
            id = 1268,
            name = {
                enUS = "Ozzie Togglevolt",
                zhCN = "奥齐·电环",
            },
            map = 1426,
            x = 45.89,
            y = 49.39,
        },
        finish = {
            kind = "npc",
            id = 1268,
            name = {
                enUS = "Ozzie Togglevolt",
                zhCN = "奥齐·电环",
            },
            map = 1426,
            x = 45.89,
            y = 49.39,
        },
        before = { 2927, 2926 },
        summary = {
            enUS = "Travel to Gnomeregan and bring back High Potency Radioactive Fallout. Be warned, the fallout is unstable and will collapse...",
            zhCN = "到诺莫瑞根去收集高强度辐射尘。要多加小心，这种辐射尘非常不稳定，很快就会分解。 奥齐要求你把沉重的铅瓶也交给他。",
        },
        rewards = {
            xp = 2450,
            money = 2500,
        },
    },
    [2945] = {
        name = {
            enUS = "Grime-Encrusted Ring",
            zhCN = "脏兮兮的戒指",
        },
        level = 34,
        min = 28,
        instances = { "gnomeregan" },
        start = {
            kind = "item",
            id = 9326,
            name = {
                enUS = "Grime-Encrusted Ring",
                zhCN = "脏兮兮的戒指",
            },
        },
        inside = true,
        finish = {
            kind = "object",
            id = 142487,
            name = {
                enUS = "The Sparklematic 5200",
                zhCN = "超级清洁器5200型",
            },
        },
        after = { 2947, 2949 },
        summary = {
            enUS = "Figure out a way to remove the grime from the Grime-Encrusted Ring.",
            zhCN = "想方法把脏兮兮的戒指弄干净。",
        },
        rewards = {
            xp = 2700,
            money = 300,
        },
    },
    [2947] = {
        name = {
            enUS = "Return of the Ring (2947)",
            zhCN = "戒指归来",
        },
        level = 34,
        min = 28,
        faction = "A",
        instances = { "gnomeregan" },
        start = {
            kind = "object",
            id = 142487,
            name = {
                enUS = "The Sparklematic 5200",
                zhCN = "超级清洁器5200型",
            },
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 6826,
            name = {
                enUS = "Talvash del Kissel",
                zhCN = "塔瓦斯德·基瑟尔",
            },
            map = 1455,
            x = 36.38,
            y = 3.61,
        },
        before = { 2945 },
        after = { 2948 },
        summary = {
            enUS = "You may either keep the ring, or you may find the person responsible for the imprint and engravings on the inside of the band.",
            zhCN = "你要么自己留着这枚戒指，要么就按照戒指内侧刻着的名字找到它的主人。",
        },
        rewards = {
            xp = 2700,
        },
    },
    [2949] = {
        name = {
            enUS = "Return of the Ring (2949)",
            zhCN = "戒指归来",
        },
        level = 34,
        min = 28,
        faction = "H",
        instances = { "gnomeregan" },
        start = {
            kind = "object",
            id = 142487,
            name = {
                enUS = "The Sparklematic 5200",
                zhCN = "超级清洁器5200型",
            },
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 3412,
            name = {
                enUS = "Nogg",
                zhCN = "诺格",
            },
            map = 1454,
            x = 75.99,
            y = 25.41,
        },
        before = { 2945 },
        after = { 2950 },
        summary = {
            enUS = "You may either keep the ring, or you may find the person responsible for the imprint and engravings on the inside of the band.",
            zhCN = "你要么自己留着这枚戒指，要么就按照戒指内侧刻着的名字找到它的主人。",
        },
        rewards = {
            xp = 2700,
        },
    },
    [2842] = {
        name = {
            enUS = "Chief Engineer Scooty",
            zhCN = "主工程师斯库提",
        },
        level = 35,
        min = 20,
        faction = "H",
        instances = { "gnomeregan" },
        start = {
            kind = "npc",
            id = 3413,
            name = {
                enUS = "Sovik",
                zhCN = "索维克",
            },
            map = 1454,
            x = 75.5,
            y = 25.4,
        },
        finish = {
            kind = "npc",
            id = 7853,
            name = {
                enUS = "Scooty",
                zhCN = "斯库提",
            },
            map = 1434,
            x = 27.4,
            y = 77.4,
        },
        after = { 2843 },
        summary = {
            enUS = "Speak with Scooty in Booty Bay.",
            zhCN = "和藏宝海湾的斯库提谈一谈。",
        },
        rewards = {
            xp = 280,
        },
    },
    [2948] = {
        name = {
            enUS = "Gnome Improvement",
            zhCN = "侏儒的手艺",
        },
        level = 35,
        min = 28,
        faction = "A",
        instances = { "gnomeregan" },
        start = {
            kind = "npc",
            id = 6826,
            name = {
                enUS = "Talvash del Kissel",
                zhCN = "塔瓦斯德·基瑟尔",
            },
            map = 1455,
            x = 36.38,
            y = 3.61,
        },
        finish = {
            kind = "npc",
            id = 6826,
            name = {
                enUS = "Talvash del Kissel",
                zhCN = "塔瓦斯德·基瑟尔",
            },
            map = 1455,
            x = 36.38,
            y = 3.61,
        },
        before = { 2947 },
        summary = {
            enUS = "Bring the Brilliant Gold Ring, a Silver Bar, a Moss Agate, and 30 silver coins to Talvash del Kissel in Ironforge.",
            zhCN = "将闪亮的金戒指、1块银锭、1块绿玛瑙和30个银币交给铁炉堡的塔瓦斯德·基瑟尔。",
        },
        rewards = {
            xp = 2750,
            items = {
                {
                    id = 9538,
                    count = 1,
                },
            },
        },
    },
    [2843] = {
        name = {
            enUS = "Gnomer-gooooone!",
            zhCN = "出发！诺莫瑞根！",
        },
        level = 35,
        min = 20,
        faction = "H",
        instances = { "gnomeregan" },
        start = {
            kind = "npc",
            id = 7853,
            name = {
                enUS = "Scooty",
                zhCN = "斯库提",
            },
            map = 1434,
            x = 27.6,
            y = 77.48,
        },
        finish = {
            kind = "npc",
            id = 7853,
            name = {
                enUS = "Scooty",
                zhCN = "斯库提",
            },
            map = 1434,
            x = 27.6,
            y = 77.48,
        },
        before = { 2842 },
        summary = {
            enUS = "Wait for Scooty to calibrate the Goblin Transponder.",
            zhCN = "等斯库提调整好地精传送器。",
        },
        rewards = {
            items = {
                {
                    id = 9173,
                    count = 1,
                },
            },
        },
    },
    [2950] = {
        name = {
            enUS = "Nogg's Ring Redo",
            zhCN = "诺格的手艺",
        },
        level = 35,
        min = 28,
        faction = "H",
        instances = { "gnomeregan" },
        start = {
            kind = "npc",
            id = 3412,
            name = {
                enUS = "Nogg",
                zhCN = "诺格",
            },
            map = 1454,
            x = 75.99,
            y = 25.41,
        },
        finish = {
            kind = "npc",
            id = 3412,
            name = {
                enUS = "Nogg",
                zhCN = "诺格",
            },
            map = 1454,
            x = 75.99,
            y = 25.41,
        },
        before = { 2949 },
        summary = {
            enUS = "Bring the Brilliant Gold Ring, a Silver Bar, a Moss Agate, and 30 silver coins to Nogg in Orgrimmar.",
            zhCN = "将闪亮的金戒指、1块银锭、1块绿玛瑙和30个银币交给奥格瑞玛的诺格。",
        },
        rewards = {
            xp = 2750,
            items = {
                {
                    id = 9588,
                    count = 1,
                },
            },
        },
    },
    [2841] = {
        name = {
            enUS = "Rig Wars",
            zhCN = "设备之战",
        },
        level = 35,
        min = 25,
        faction = "H",
        instances = { "gnomeregan" },
        start = {
            kind = "npc",
            id = 3412,
            name = {
                enUS = "Nogg",
                zhCN = "诺格",
            },
            map = 1454,
            x = 75.99,
            y = 25.41,
        },
        finish = {
            kind = "npc",
            id = 3412,
            name = {
                enUS = "Nogg",
                zhCN = "诺格",
            },
            map = 1454,
            x = 75.99,
            y = 25.41,
        },
        summary = {
            enUS = "Retrieve the Rig Blueprints and Thermaplugg's Safe Combination from Gnomeregan and bring them to Nogg in Orgrimmar.",
            zhCN = "从诺莫瑞根拿到钻探设备蓝图和麦克尼尔的保险箱密码，把它们交给奥格瑞玛的诺格。",
        },
        rewards = {
            xp = 8194,
            choices = {
                {
                    id = 9623,
                    count = 1,
                },
                {
                    id = 9624,
                    count = 1,
                },
                {
                    id = 9625,
                    count = 1,
                },
            },
        },
    },
    [2929] = {
        name = {
            enUS = "The Grand Betrayal",
            zhCN = "大叛徒",
        },
        level = 35,
        min = 25,
        faction = "A",
        instances = { "gnomeregan" },
        start = {
            kind = "npc",
            id = 7937,
            name = {
                enUS = "High Tinker Mekkatorque",
                zhCN = "大工匠梅卡托克",
            },
            map = 1455,
            x = 68.75,
            y = 48.97,
        },
        finish = {
            kind = "npc",
            id = 7937,
            name = {
                enUS = "High Tinker Mekkatorque",
                zhCN = "大工匠梅卡托克",
            },
            map = 1455,
            x = 68.75,
            y = 48.97,
        },
        summary = {
            enUS = "Venture to Gnomeregan and kill Mekgineer Thermaplugg. Return to High Tinker Mekkatorque when the task is complete.",
            zhCN = "到诺莫瑞根去杀掉麦克尼尔·瑟玛普拉格。完成任务之后向大工匠梅卡托克报告。",
        },
        rewards = {
            xp = 4950,
            money = 3500,
            choices = {
                {
                    id = 9623,
                    count = 1,
                },
                {
                    id = 9624,
                    count = 1,
                },
                {
                    id = 9625,
                    count = 1,
                },
            },
        },
    },
    [96395] = {
        name = {
            enUS = "An Ancient Grudge",
            zhCN = "远古的宿怨",
        },
        level = 15,
        min = 10,
        faction = "A",
        instances = { "hall-of-thanes" },
        start = {
            kind = "npc",
            id = 265002,
            name = {
                enUS = "Ghostly Attendant",
                zhCN = "鬼魅随从",
            },
        },
        inside = true,
        summary = {
            enUS = "Put the spirit of Faldrim Anvilmar to rest in the Hall of Thanes.",
            zhCN = "让领主大厅中的法德林·安威玛尔之魂安息。",
        },
        objectives = {
            enUS = { "Faldrim Anvilmar" },
            zhCN = { "法德林·安威玛尔" },
        },
        rewards = {
            xp = 2300,
            choices = {
                {
                    id = 279899,
                    count = 1,
                },
                {
                    id = 279900,
                    count = 1,
                },
            },
        },
    },
    [96403] = {
        name = {
            enUS = "Important Heirlooms",
            zhCN = "重要的传家宝",
        },
        level = 15,
        min = 10,
        faction = "A",
        instances = { "hall-of-thanes" },
        start = {
            kind = "npc",
            id = 265003,
            name = {
                enUS = "Thom Filch",
                zhCN = "汤姆·费尔奇",
            },
            map = 1455,
            x = 32.4,
            y = 44.8,
        },
        finish = {
            kind = "npc",
            id = 265003,
            name = {
                enUS = "Thom Filch",
                zhCN = "汤姆·费尔奇",
            },
        },
        summary = {
            enUS = "Collect 8 Dwarven Heirlooms from the Hall of Thanes.",
            zhCN = "在领主大厅收集8件矮人传家宝。",
        },
        objectives = {
            enUS = { "Dwarven Heirloom ×8" },
            zhCN = { "矮人传家宝 ×8" },
        },
        rewards = {
            xp = 2950,
            money = 700,
            choices = {
                {
                    id = 279898,
                    count = 1,
                },
                {
                    id = 280096,
                    count = 1,
                },
            },
            reputation = {
                {
                    name = {
                        enUS = "Gadgetzan",
                        zhCN = "加基森",
                    },
                    value = 100,
                },
            },
        },
    },
    [96394] = {
        name = {
            enUS = "The Restless Dead",
            zhCN = "永不安息的亡者",
        },
        level = 15,
        min = 10,
        faction = "A",
        instances = { "hall-of-thanes" },
        start = {
            kind = "npc",
            id = 264943,
            name = {
                enUS = "Afadra Dunwall",
                zhCN = "阿法德拉·顿沃尔",
            },
            map = 1455,
            x = 33.2,
            y = 47.6,
        },
        finish = {
            kind = "npc",
            id = 264943,
            name = {
                enUS = "Afadra Dunwall",
                zhCN = "阿法德拉·顿沃尔",
            },
        },
        summary = {
            enUS = "Kill 15 Enraged Apparitions, 10 Tormented Souls and put the spirit of Anvilmar to rest.",
            zhCN = "消灭15个狂怒的幽灵和10个受折磨的灵魂，并让安威玛尔之魂安息。",
        },
        objectives = {
            enUS = { "Enraged Apparition ×15", "Tormented Soul ×10" },
            zhCN = { "狂怒的幽灵 ×15", "受折磨的灵魂 ×10" },
        },
        rewards = {
            xp = 2300,
            money = 700,
            choices = {
                {
                    id = 279897,
                    count = 1,
                },
                {
                    id = 280095,
                    count = 1,
                },
            },
            reputation = {
                {
                    name = {
                        enUS = "Ironforge",
                        zhCN = "铁炉堡",
                    },
                    value = 100,
                },
            },
        },
    },
    [96393] = {
        name = {
            enUS = "Old Ironforge Incursion",
            zhCN = "旧铁炉堡入侵",
        },
        level = 16,
        min = 9,
        faction = "A",
        instances = { "hall-of-thanes" },
        start = {
            kind = "npc",
            id = 264936,
            name = {
                enUS = "Earthseer Farsen",
                zhCN = "大地先知法森",
            },
            map = 1426,
            x = 64.8,
            y = 58.5,
        },
        finish = {
            kind = "npc",
            id = 2784,
            name = {
                enUS = "King Magni Bronzebeard",
                zhCN = "国王麦格尼·铜须",
            },
            map = 1455,
            x = 39.09,
            y = 56.2,
        },
        before = { 96391 },
        summary = {
            enUS = "Enter the Hall of Thanes beneath Old Ironforge and claim the Head of Durgen Dirgehammer.",
            zhCN = "进入旧铁炉堡下方的领主大厅，夺取杜根·挽锤的头颅。",
        },
        objectives = {
            enUS = { "Durgen Dirgehammer's Head" },
            zhCN = { "杜根·挽锤的头颅" },
        },
        rewards = {
            xp = 3200,
            money = 800,
            choices = {
                {
                    id = 279894,
                    count = 1,
                },
                {
                    id = 279895,
                    count = 1,
                },
                {
                    id = 279896,
                    count = 1,
                },
            },
            reputation = {
                {
                    name = {
                        enUS = "Ironforge",
                        zhCN = "铁炉堡",
                    },
                    value = 100,
                },
                {
                    name = {
                        enUS = "Gnomeregan Exiles",
                        zhCN = "诺莫瑞根流亡者",
                    },
                    value = 100,
                },
            },
        },
    },
    [98423] = {
        name = {
            enUS = "The Treaty of Understanding",
            zhCN = "谅解条约",
        },
        level = 16,
        min = 9,
        faction = "A",
        instances = { "hall-of-thanes" },
        start = {
            kind = "item",
            id = 281030,
            name = {
                enUS = "Treaty of Understanding",
                zhCN = "谅解条约",
            },
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 2784,
            name = {
                enUS = "King Magni Bronzebeard",
                zhCN = "国王麦格尼·铜须",
            },
            map = 1455,
            x = 39.09,
            y = 56.2,
        },
        summary = {
            enUS = "Bring the Treaty of Understanding to King Magni Bronzebeard in Ironforge.",
            zhCN = "把谅解条约交给铁炉堡的国王麦格尼·铜须。",
        },
        rewards = {
            xp = 2550,
            money = 1600,
            reputation = {
                {
                    name = {
                        enUS = "Ironforge",
                        zhCN = "铁炉堡",
                    },
                    value = 100,
                },
                {
                    name = {
                        enUS = "Gnomeregan Exiles",
                        zhCN = "诺莫瑞根流亡者",
                    },
                    value = 100,
                },
            },
        },
    },
    [7068] = {
        name = {
            enUS = "Shadowshard Fragments (7068)",
            zhCN = "暗影残片",
        },
        level = 42,
        min = 39,
        faction = "H",
        instances = { "maraudon" },
        start = {
            kind = "npc",
            id = 7311,
            name = {
                enUS = "Uthel'nay",
                zhCN = "尤塞尔奈",
            },
            map = 1454,
            x = 39.16,
            y = 86.27,
        },
        finish = {
            kind = "npc",
            id = 7311,
            name = {
                enUS = "Uthel'nay",
                zhCN = "尤塞尔奈",
            },
            map = 1454,
            x = 39.16,
            y = 86.27,
        },
        summary = {
            enUS = "Collect 10 Shadowshard Fragments from Maraudon and return them to Uthel'nay in Orgrimmar.",
            zhCN = "从玛拉顿收集10块暗影残片，然后把它们交给奥格瑞玛的尤塞尔奈。",
        },
        rewards = {
            xp = 6728,
            choices = {
                {
                    id = 17772,
                    count = 1,
                },
                {
                    id = 17773,
                    count = 1,
                },
            },
        },
    },
    [7070] = {
        name = {
            enUS = "Shadowshard Fragments (7070)",
            zhCN = "暗影残片",
        },
        level = 42,
        min = 39,
        faction = "A",
        instances = { "maraudon" },
        start = {
            kind = "npc",
            id = 4967,
            name = {
                enUS = "Archmage Tervosh",
                zhCN = "大法师特沃什",
            },
            map = 1445,
            x = 66.42,
            y = 49.26,
        },
        finish = {
            kind = "npc",
            id = 4967,
            name = {
                enUS = "Archmage Tervosh",
                zhCN = "大法师特沃什",
            },
            map = 1445,
            x = 66.42,
            y = 49.26,
        },
        summary = {
            enUS = "Collect 10 Shadowshard Fragments from Maraudon and return them to Archmage Tervosh in Theramore on the coast of Dustwallow Marsh.",
            zhCN = "从玛拉顿收集10块暗影残片，然后把它们交给尘泥沼泽塞拉摩岛上的大法师特沃什。",
        },
        rewards = {
            xp = 6728,
            choices = {
                {
                    id = 17772,
                    count = 1,
                },
                {
                    id = 17773,
                    count = 1,
                },
            },
        },
    },
    [7028] = {
        name = {
            enUS = "Twisted Evils",
            zhCN = "扭曲的邪恶",
        },
        level = 47,
        min = 41,
        instances = { "maraudon" },
        start = {
            kind = "npc",
            id = 13656,
            name = {
                enUS = "Willow",
                zhCN = "维洛",
            },
            map = 1443,
            x = 62.2,
            y = 39.63,
        },
        finish = {
            kind = "npc",
            id = 13656,
            name = {
                enUS = "Willow",
                zhCN = "维洛",
            },
            map = 1443,
            x = 62.2,
            y = 39.63,
        },
        summary = {
            enUS = "Collect 15 Theradric Crystal Carvings for Willow in Desolace.",
            zhCN = "为凄凉之地的维洛收集25个瑟莱德丝水晶雕像。",
        },
        rewards = {
            xp = 10238,
            choices = {
                {
                    id = 17775,
                    count = 1,
                },
                {
                    id = 17776,
                    count = 1,
                },
                {
                    id = 17777,
                    count = 1,
                },
                {
                    id = 17779,
                    count = 1,
                },
            },
        },
    },
    [7029] = {
        name = {
            enUS = "Vyletongue Corruption (7029)",
            zhCN = "维利塔恩的污染",
        },
        level = 47,
        min = 41,
        faction = "H",
        instances = { "maraudon" },
        start = {
            kind = "npc",
            id = 11823,
            name = {
                enUS = "Vark Battlescar",
                zhCN = "瓦克·战痕",
            },
            map = 1443,
            x = 23.22,
            y = 70.33,
        },
        finish = {
            kind = "npc",
            id = 11823,
            name = {
                enUS = "Vark Battlescar",
                zhCN = "瓦克·战痕",
            },
            map = 1443,
            x = 23.22,
            y = 70.33,
        },
        summary = {
            enUS = "Fill the Coated Cerulean Vial at the orange crystal pool in Maraudon. Use the Filled Cerulean Vial on the Vylestem Vines to force...",
            zhCN = "在玛拉顿里用天蓝水瓶在橙色水晶池中装满水。 在维利斯塔姆藤蔓上使用装满水的天蓝水瓶，使堕落的诺克赛恩幼体出现。 治疗8株植物并杀死那些诺克赛恩幼体，然后向葬影村的瓦克·战痕复命。",
        },
        rewards = {
            xp = 10238,
            choices = {
                {
                    id = 17768,
                    count = 1,
                },
                {
                    id = 17778,
                    count = 1,
                },
                {
                    id = 17770,
                    count = 1,
                },
            },
        },
    },
    [7041] = {
        name = {
            enUS = "Vyletongue Corruption (7041)",
            zhCN = "维利塔恩的污染",
        },
        level = 47,
        min = 41,
        faction = "A",
        instances = { "maraudon" },
        start = {
            kind = "npc",
            id = 11715,
            name = {
                enUS = "Talendria",
                zhCN = "塔琳德莉亚",
            },
            map = 1443,
            x = 68.5,
            y = 8.88,
        },
        finish = {
            kind = "npc",
            id = 11715,
            name = {
                enUS = "Talendria",
                zhCN = "塔琳德莉亚",
            },
            map = 1443,
            x = 68.5,
            y = 8.88,
        },
        summary = {
            enUS = "Fill the Coated Cerulean Vial at the orange crystal pool in Maraudon. Use the Filled Cerulean Vial on the Vylestem Vines to force...",
            zhCN = "在玛拉顿里用天蓝水瓶在橙色水晶池中装满水。 在维利斯塔姆藤蔓上使用装满水的天蓝水瓶，使堕落的诺克赛恩幼体出现。 治疗8株植物并杀死那些诺克赛恩幼体，然后向尼耶尔前哨站的塔琳德莉亚复命。",
        },
        rewards = {
            xp = 10238,
            choices = {
                {
                    id = 17768,
                    count = 1,
                },
                {
                    id = 17778,
                    count = 1,
                },
                {
                    id = 17770,
                    count = 1,
                },
            },
        },
    },
    [7067] = {
        name = {
            enUS = "The Pariah's Instructions",
            zhCN = "贱民的指引",
        },
        level = 48,
        min = 39,
        instances = { "maraudon" },
        start = {
            kind = "npc",
            id = 13717,
            name = {
                enUS = "Centaur Pariah",
                zhCN = "半人马贱民",
            },
            map = 1443,
            x = 44.8,
            y = 86.1,
        },
        finish = {
            kind = "npc",
            id = 13717,
            name = {
                enUS = "Centaur Pariah",
                zhCN = "半人马贱民",
            },
            map = 1443,
            x = 43.4,
            y = 84.8,
        },
        summary = {
            enUS = "Read the Pariah's Instructions. Afterwards, obtain the Amulet of Union from Maraudon and return it to the Centaur Pariah in southern...",
            zhCN = "阅读贱民的指引，然后从玛拉顿得到联合坠饰，将其交给凄凉之地南部的半人马贱民。",
        },
        rewards = {
            xp = 10650,
            money = 14000,
            items = {
                {
                    id = 17774,
                    count = 1,
                },
                {
                    id = 17757,
                    count = 1,
                },
            },
        },
    },
    [7044] = {
        name = {
            enUS = "Legends of Maraudon",
            zhCN = "玛拉顿的传说",
        },
        level = 49,
        min = 41,
        instances = { "maraudon" },
        start = {
            kind = "npc",
            id = 13697,
            name = {
                enUS = "Cavindra",
                zhCN = "凯雯德拉",
            },
            map = 1443,
            x = 32.1,
            y = 63.96,
        },
        finish = {
            kind = "npc",
            id = 13716,
            name = {
                enUS = "Celebras the Redeemed",
                zhCN = "赎罪的塞雷布拉斯",
            },
        },
        after = { 7046 },
        summary = {
            enUS = "Recover the two parts of the Scepter of Celebras: the Celebrian Rod and the Celebrian Diamond. Find a way to speak with Celebras.",
            zhCN = "找回塞雷布拉斯节杖的两个部分：塞雷布拉斯魔棒和塞雷布拉斯钻石。 然后设法和塞雷布拉斯对话。",
        },
        rewards = {
            xp = 3400,
        },
    },
    [7064] = {
        name = {
            enUS = "Corruption of Earth and Seed (7064)",
            zhCN = "大地的污染",
        },
        level = 51,
        min = 45,
        faction = "H",
        instances = { "maraudon" },
        start = {
            kind = "npc",
            id = 13699,
            name = {
                enUS = "Selendra",
                zhCN = "瑟琳德拉",
            },
            map = 1443,
            x = 26.87,
            y = 77.67,
        },
        finish = {
            kind = "npc",
            id = 13699,
            name = {
                enUS = "Selendra",
                zhCN = "瑟琳德拉",
            },
            map = 1443,
            x = 26.87,
            y = 77.67,
        },
        after = { 7066 },
        summary = {
            enUS = "Slay Princess Theradras and return to Selendra near Shadowprey Village in Desolace.",
            zhCN = "杀死瑟莱德丝公主，然后回到凄凉之地葬影村附近的瑟琳德拉那里复命。",
        },
        rewards = {
            xp = 11895,
            choices = {
                {
                    id = 17705,
                    count = 1,
                },
                {
                    id = 17743,
                    count = 1,
                },
                {
                    id = 17753,
                    count = 1,
                },
            },
        },
    },
    [7065] = {
        name = {
            enUS = "Corruption of Earth and Seed (7065)",
            zhCN = "大地的污染",
        },
        level = 51,
        min = 45,
        faction = "A",
        instances = { "maraudon" },
        start = {
            kind = "npc",
            id = 13698,
            name = {
                enUS = "Keeper Marandis",
                zhCN = "守护者玛兰迪斯",
            },
            map = 1443,
            x = 63.83,
            y = 10.67,
        },
        finish = {
            kind = "npc",
            id = 13698,
            name = {
                enUS = "Keeper Marandis",
                zhCN = "守护者玛兰迪斯",
            },
            map = 1443,
            x = 63.83,
            y = 10.67,
        },
        after = { 7066 },
        summary = {
            enUS = "Slay Princess Theradras and return to Keeper Marandis at Nijel's Point in Desolace.",
            zhCN = "杀死瑟莱德丝公主，然后回到凄凉之地尼耶尔前哨站的守护者玛兰迪斯那里复命。",
        },
        rewards = {
            xp = 11895,
            choices = {
                {
                    id = 17705,
                    count = 1,
                },
                {
                    id = 17743,
                    count = 1,
                },
                {
                    id = 17753,
                    count = 1,
                },
            },
        },
    },
    [7066] = {
        name = {
            enUS = "Seed of Life",
            zhCN = "生命之种",
        },
        level = 51,
        min = 45,
        instances = { "maraudon" },
        start = {
            kind = "npc",
            id = 12238,
            name = {
                enUS = "Zaetar's Spirit",
                zhCN = "扎尔塔的灵魂",
            },
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 11832,
            name = {
                enUS = "Keeper Remulos",
                zhCN = "守护者雷姆洛斯",
            },
            map = 1450,
            x = 36.18,
            y = 41.79,
        },
        summary = {
            enUS = "Seek out Remulos in Moonglade and give him the Seed of Life.",
            zhCN = "到月光林地去找到雷姆洛斯，将生命之种交给他。",
        },
        rewards = {
            xp = 6100,
            money = 15000,
        },
        beforeAny = {
            { 7064, 7065 },
        },
    },
    [5726] = {
        name = {
            enUS = "Hidden Enemies (5726)",
            zhCN = "隐藏的敌人",
        },
        level = 12,
        min = 9,
        faction = "H",
        instances = { "ragefire-chasm" },
        start = {
            kind = "npc",
            id = 4949,
            name = {
                enUS = "Thrall",
                zhCN = "萨尔",
            },
            map = 1454,
            x = 31.73,
            y = 37.82,
        },
        finish = {
            kind = "npc",
            id = 4949,
            name = {
                enUS = "Thrall",
                zhCN = "萨尔",
            },
            map = 1454,
            x = 31.73,
            y = 37.82,
        },
        after = { 5727, 5728 },
        summary = {
            enUS = "Bring a Lieutenant's Insignia to Thrall in Orgrimmar.",
            zhCN = "将军官的徽章交给奥格瑞玛的萨尔。",
        },
    },
    [5727] = {
        name = {
            enUS = "Hidden Enemies (5727)",
            zhCN = "隐藏的敌人",
        },
        level = 12,
        min = 9,
        faction = "H",
        instances = { "ragefire-chasm" },
        start = {
            kind = "npc",
            id = 4949,
            name = {
                enUS = "Thrall",
                zhCN = "萨尔",
            },
            map = 1454,
            x = 31.73,
            y = 37.82,
        },
        finish = {
            kind = "npc",
            id = 4949,
            name = {
                enUS = "Thrall",
                zhCN = "萨尔",
            },
            map = 1454,
            x = 31.73,
            y = 37.82,
        },
        before = { 5726 },
        after = { 5728 },
        summary = {
            enUS = "Take the Lieutenant's Insignia to Neeru Fireblade and speak to him. Gauge if he believes you are a member of the Burning Blade and then...",
            zhCN = "将军官的徽章交给尼尔鲁·火刃并与他谈一谈，看看他是否相信你是火刃氏族中的一员，然后回到奥格瑞玛的萨尔那里。",
        },
    },
    [5729] = {
        name = {
            enUS = "Hidden Enemies (5729)",
            zhCN = "隐藏的敌人",
        },
        level = 15,
        min = 9,
        faction = "H",
        instances = { "ragefire-chasm" },
        start = {
            kind = "npc",
            id = 4949,
            name = {
                enUS = "Thrall",
                zhCN = "萨尔",
            },
            map = 1454,
            x = 31.73,
            y = 37.82,
        },
        finish = {
            kind = "npc",
            id = 3216,
            name = {
                enUS = "Neeru Fireblade",
                zhCN = "尼尔鲁·火刃",
            },
            map = 1454,
            x = 49.47,
            y = 50.59,
        },
        before = { 5728 },
        after = { 5730 },
        summary = {
            enUS = "Speak to Neeru Fireblade in Orgrimmar.",
            zhCN = "与奥格瑞玛的尼尔鲁·火刃谈一谈。",
        },
    },
    [5723] = {
        name = {
            enUS = "Testing an Enemy's Strength",
            zhCN = "试探敌人",
        },
        level = 15,
        min = 9,
        faction = "H",
        instances = { "ragefire-chasm" },
        start = {
            kind = "npc",
            id = 11833,
            name = {
                enUS = "Rahauro",
                zhCN = "拉哈罗",
            },
            map = 1456,
            x = 70.14,
            y = 29.52,
        },
        finish = {
            kind = "npc",
            id = 11833,
            name = {
                enUS = "Rahauro",
                zhCN = "拉哈罗",
            },
            map = 1456,
            x = 70.14,
            y = 29.52,
        },
        summary = {
            enUS = "Search Orgrimmar for Ragefire Chasm, then kill 8 Ragefire Troggs and 8 Ragefire Shaman before returning to Rahauro in Thunder Bluff.",
            zhCN = "在奥格瑞玛找到怒焰裂谷，杀掉8个怒焰穴居人和8个怒焰萨满祭司，然后向雷霆崖的拉哈罗复命。",
        },
        objectives = {
            enUS = { "Ragefire Trogg ×8", "Ragefire Shaman ×8" },
            zhCN = { "怒焰穴居人 ×8", "怒焰萨满祭司 ×8" },
        },
        rewards = {
            xp = 2150,
            money = 700,
            reputation = {
                {
                    name = {
                        enUS = "Thunder Bluff",
                        zhCN = "雷霆崖",
                    },
                    value = 100,
                },
            },
        },
    },
    [5728] = {
        name = {
            enUS = "Hidden Enemies",
            zhCN = "隐藏的敌人",
        },
        level = 16,
        min = 9,
        faction = "H",
        instances = { "ragefire-chasm" },
        start = {
            kind = "npc",
            id = 4949,
            name = {
                enUS = "Thrall",
                zhCN = "萨尔",
            },
            map = 1454,
            x = 31.73,
            y = 37.82,
        },
        finish = {
            kind = "npc",
            id = 4949,
            name = {
                enUS = "Thrall",
                zhCN = "萨尔",
            },
            map = 1454,
            x = 31.73,
            y = 37.82,
        },
        before = { 5727, 5726 },
        after = { 5730, 5729 },
        summary = {
            enUS = "Kill Bazzalan and Jergosh the Invoker before returning to Thrall in Orgrimmar.",
            zhCN = "杀死巴扎兰和祈求者耶戈什，然后回到奥格瑞玛的萨尔那里。",
        },
        objectives = {
            enUS = { "Bazzalan", "Jergosh the Invoker" },
            zhCN = { "巴扎兰", "祈求者耶戈什" },
        },
        rewards = {
            xp = 2350,
            money = 800,
            reputation = {
                {
                    name = {
                        enUS = "Orgrimmar",
                        zhCN = "奥格瑞玛",
                    },
                    value = 100,
                },
            },
            extraItems = {
                {
                    id = 15443,
                    followUp = true,
                },
                {
                    id = 15445,
                    followUp = true,
                },
                {
                    id = 15424,
                    followUp = true,
                },
                {
                    id = 15444,
                    followUp = true,
                },
            },
        },
    },
    [5730] = {
        name = {
            enUS = "Hidden Enemies (5730)",
            zhCN = "隐藏的敌人",
        },
        level = 16,
        min = 9,
        faction = "H",
        instances = { "ragefire-chasm" },
        start = {
            kind = "npc",
            id = 3216,
            name = {
                enUS = "Neeru Fireblade",
                zhCN = "尼尔鲁·火刃",
            },
            map = 1454,
            x = 49.47,
            y = 50.59,
        },
        finish = {
            kind = "npc",
            id = 4949,
            name = {
                enUS = "Thrall",
                zhCN = "萨尔",
            },
            map = 1454,
            x = 31.73,
            y = 37.82,
        },
        before = { 5729 },
        summary = {
            enUS = "Speak to Thrall in Orgrimmar and tell him what you've learned.",
            zhCN = "与奥格瑞玛的萨尔谈一谈，告诉他你了解到的东西。",
        },
        rewards = {
            xp = 1450,
            choices = {
                {
                    id = 15443,
                    count = 1,
                },
                {
                    id = 15445,
                    count = 1,
                },
                {
                    id = 15424,
                    count = 1,
                },
                {
                    id = 15444,
                    count = 1,
                },
            },
        },
    },
    [5724] = {
        name = {
            enUS = "Returning the Lost Satchel",
            zhCN = "归还背包",
        },
        level = 16,
        min = 9,
        faction = "H",
        instances = { "ragefire-chasm" },
        start = {
            kind = "npc",
            id = 11834,
            name = {
                enUS = "Maur Grimtotem",
                zhCN = "玛尔·恐怖图腾",
            },
            map = 2437,
            x = 58.6,
            y = 39.8,
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 11833,
            name = {
                enUS = "Rahauro",
                zhCN = "拉哈罗",
            },
            map = 1456,
            x = 70.14,
            y = 29.52,
        },
        before = { 5722 },
        summary = {
            enUS = "Take the Grimtotem Satchel to Rahauro in Thunder Bluff.",
            zhCN = "将恐怖图腾背包交给雷霆崖的拉哈罗。",
        },
        objectives = {
            enUS = { "Grimtotem Satchel" },
            zhCN = { "恐怖图腾背包" },
        },
        rewards = {
            xp = 2950,
            choices = {
                {
                    id = 15452,
                    count = 1,
                },
                {
                    id = 15453,
                    count = 1,
                },
                {
                    id = 270003,
                    count = 1,
                },
            },
            reputation = {
                {
                    name = {
                        enUS = "Thunder Bluff",
                        zhCN = "雷霆崖",
                    },
                    value = 150,
                },
            },
        },
    },
    [5722] = {
        name = {
            enUS = "Searching for the Lost Satchel",
            zhCN = "寻找背包",
        },
        level = 16,
        min = 9,
        faction = "H",
        instances = { "ragefire-chasm" },
        start = {
            kind = "npc",
            id = 11833,
            name = {
                enUS = "Rahauro",
                zhCN = "拉哈罗",
            },
            map = 1456,
            x = 70.14,
            y = 29.52,
        },
        finish = {
            kind = "npc",
            id = 11834,
            name = {
                enUS = "Maur Grimtotem",
                zhCN = "玛尔·恐怖图腾",
            },
        },
        after = { 5724 },
        summary = {
            enUS = "Search Ragefire Chasm for Maur Grimtotem's corpse and search it for any items of interest.",
            zhCN = "在怒焰裂谷搜寻玛尔·恐怖图腾的尸体以及他留下的东西。",
        },
        rewards = {
            xp = 1800,
        },
    },
    [5761] = {
        name = {
            enUS = "Slaying the Beast",
            zhCN = "饥饿者塔拉加曼",
        },
        level = 16,
        min = 9,
        faction = "H",
        instances = { "ragefire-chasm" },
        start = {
            kind = "npc",
            id = 3216,
            name = {
                enUS = "Neeru Fireblade",
                zhCN = "尼尔鲁·火刃",
            },
            map = 1454,
            x = 49.47,
            y = 50.59,
        },
        finish = {
            kind = "npc",
            id = 3216,
            name = {
                enUS = "Neeru Fireblade",
                zhCN = "尼尔鲁·火刃",
            },
            map = 1454,
            x = 49.47,
            y = 50.59,
        },
        summary = {
            enUS = "Enter Ragefire Chasm and slay Taragaman the Hungerer, then bring his heart back to Neeru Fireblade in Orgrimmar.",
            zhCN = "进入怒焰裂谷，杀死饥饿者塔拉加曼，然后把他的心脏交给奥格瑞玛的尼尔鲁·火刃。",
        },
        objectives = {
            enUS = { "Taragaman the Hungerer's Heart" },
            zhCN = { "塔拉加曼的心脏" },
        },
        rewards = {
            xp = 2350,
            money = 800,
        },
    },
    [5725] = {
        name = {
            enUS = "The Power to Destroy...",
            zhCN = "毁灭之力",
        },
        level = 16,
        min = 9,
        faction = "H",
        instances = { "ragefire-chasm" },
        start = {
            kind = "npc",
            id = 2425,
            name = {
                enUS = "Varimathras",
                zhCN = "瓦里玛萨斯",
            },
            map = 1458,
            x = 56.25,
            y = 92.2,
        },
        finish = {
            kind = "npc",
            id = 2425,
            name = {
                enUS = "Varimathras",
                zhCN = "瓦里玛萨斯",
            },
            map = 1458,
            x = 56.25,
            y = 92.2,
        },
        summary = {
            enUS = "Bring the books Spells of Shadow and Incantations from the Nether to Varimathras in Undercity.",
            zhCN = "将《暗影法术研究》和《扭曲虚空的魔法》这两本书交给幽暗城的瓦里玛萨斯。",
        },
        objectives = {
            enUS = { "Spells of Shadow", "Incantations from the Nether" },
            zhCN = { "暗影法术研究", "扭曲虚空的魔法" },
        },
        rewards = {
            xp = 2950,
            choices = {
                {
                    id = 15449,
                    count = 1,
                },
                {
                    id = 15450,
                    count = 1,
                },
                {
                    id = 15451,
                    count = 1,
                },
            },
            reputation = {
                {
                    name = {
                        enUS = "Undercity",
                        zhCN = "幽暗城",
                    },
                    value = 150,
                },
            },
        },
    },
    [6626] = {
        name = {
            enUS = "A Host of Evil",
            zhCN = "邪恶之地",
        },
        level = 35,
        min = 28,
        instances = { "razorfen-downs" },
        start = {
            kind = "npc",
            id = 12866,
            name = {
                enUS = "Myriam Moonsinger",
                zhCN = "麦雷姆·月歌",
            },
            map = 1413,
            x = 49.01,
            y = 94.94,
        },
        finish = {
            kind = "npc",
            id = 12866,
            name = {
                enUS = "Myriam Moonsinger",
                zhCN = "麦雷姆·月歌",
            },
            map = 1413,
            x = 49.01,
            y = 94.94,
        },
        summary = {
            enUS = "Kill 8 Razorfen Battleguard, 8 Razorfen Thornweavers, and 8 Death's Head Cultists and return to Myriam Moonsinger near the entrance to Razorfen...",
            zhCN = "杀掉8个剃刀沼泽护卫者、8个剃刀沼泽织棘者和8个亡首教徒，然后向剃刀高地入口处的麦雷姆·月歌复命。",
        },
        rewards = {
            xp = 3450,
            money = 7500,
        },
    },
    [3525] = {
        name = {
            enUS = "Extinguishing the Idol",
            zhCN = "封印神像",
        },
        level = 37,
        min = 32,
        instances = { "razorfen-downs" },
        start = {
            kind = "npc",
            id = 8516,
            name = {
                enUS = "Belnistrasz",
                zhCN = "奔尼斯特拉兹",
            },
            map = 722,
            x = 75.4,
            y = 8.7,
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 8516,
            name = {
                enUS = "Belnistrasz",
                zhCN = "奔尼斯特拉兹",
            },
        },
        before = { 3523 },
        summary = {
            enUS = "Escort Belnistrasz to the Quilboar's idol in Razorfen Downs. Protect Belnistrasz while he performs the ritual to shut down the idol.",
            zhCN = "保护奔尼斯特拉兹来到剃刀高地的野猪人神像处。 当他在进行仪式封印神像时保护他。",
        },
        rewards = {
            xp = 10094,
            items = {
                {
                    id = 10710,
                    count = 1,
                },
            },
        },
    },
    [3523] = {
        name = {
            enUS = "Scourge of the Downs",
            zhCN = "剃刀高地的亡灵天灾",
        },
        level = 37,
        min = 32,
        instances = { "razorfen-downs" },
        start = {
            kind = "npc",
            id = 8516,
            name = {
                enUS = "Belnistrasz",
                zhCN = "奔尼斯特拉兹",
            },
            map = 722,
            x = 75.4,
            y = 8.7,
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 8516,
            name = {
                enUS = "Belnistrasz",
                zhCN = "奔尼斯特拉兹",
            },
        },
        after = { 3525 },
        summary = {
            enUS = "If you agree to aid Belnistrasz, speak with him again and hand the Oathstone he gave you back to him.",
            zhCN = "如果你同意帮助奔尼斯特拉兹，就再跟他谈谈，并将誓言石还给他。",
        },
        rewards = {
            xp = 285,
        },
    },
    [3341] = {
        name = {
            enUS = "Bring the End",
            zhCN = "寒冰之王",
        },
        level = 42,
        min = 37,
        faction = "H",
        instances = { "razorfen-downs" },
        start = {
            kind = "npc",
            id = 2308,
            name = {
                enUS = "Andrew Brownell",
                zhCN = "安德鲁·布隆奈尔",
            },
            map = 1458,
            x = 74.05,
            y = 33.31,
        },
        finish = {
            kind = "npc",
            id = 2308,
            name = {
                enUS = "Andrew Brownell",
                zhCN = "安德鲁·布隆奈尔",
            },
            map = 1458,
            x = 74.05,
            y = 33.31,
        },
        summary = {
            enUS = "Andrew Brownell wants you to kill Amnennar the Coldbringer and return his skull.",
            zhCN = "安德鲁·布隆奈尔要你杀了寒冰之王亚门纳尔并将其头骨带回来。",
        },
        rewards = {
            xp = 9030,
            items = {
                {
                    id = 10823,
                    count = 1,
                },
            },
            choices = {
                {
                    id = 10824,
                    count = 1,
                },
                {
                    id = 270081,
                    count = 1,
                },
            },
        },
    },
    [3636] = {
        name = {
            enUS = "Bring the Light",
            zhCN = "与圣光同在",
        },
        level = 42,
        min = 39,
        faction = "A",
        instances = { "razorfen-downs" },
        start = {
            kind = "npc",
            id = 1284,
            name = {
                enUS = "Archbishop Benedictus",
                zhCN = "大主教本尼迪塔斯",
            },
            map = 1453,
            x = 50.0,
            y = 45.9,
        },
        finish = {
            kind = "npc",
            id = 1284,
            name = {
                enUS = "Archbishop Benedictus",
                zhCN = "大主教本尼迪塔斯",
            },
            map = 1453,
            x = 50.0,
            y = 45.9,
        },
        summary = {
            enUS = "Archbishop Bendictus wants you to slay Amnennar the Coldbringer in Razorfen Downs.",
            zhCN = "大主教本尼迪塔斯要你去杀死剃刀高地的寒冰之王亚门纳尔。",
        },
        rewards = {
            xp = 10212,
            items = {
                {
                    id = 10823,
                    count = 1,
                },
            },
            choices = {
                {
                    id = 10824,
                    count = 1,
                },
                {
                    id = 270081,
                    count = 1,
                },
            },
        },
    },
    [1221] = {
        name = {
            enUS = "Blueleaf Tubers",
            zhCN = "蓝叶薯",
        },
        level = 26,
        min = 20,
        instances = { "razorfen-kraul" },
        start = {
            kind = "npc",
            id = 3446,
            name = {
                enUS = "Mebok Mizzyrix",
                zhCN = "麦伯克·米希瑞克斯",
            },
            map = 1413,
            x = 62.37,
            y = 37.62,
        },
        finish = {
            kind = "npc",
            id = 3446,
            name = {
                enUS = "Mebok Mizzyrix",
                zhCN = "麦伯克·米希瑞克斯",
            },
            map = 1413,
            x = 62.37,
            y = 37.62,
        },
        summary = {
            enUS = "Grab a Crate with Holes. Grab a Snufflenose Command Stick. Grab and read the Snufflenose Owner's Manual. In Razorfen Kraul, use the Crate with Holes to summon a Snufflenose Gopher, and use the Command Stick on the gopher to make it search for Tubers. Bring 6 Blueleaf Tubers, the Snufflenose Command Stick and the Crate with Holes to Mebok Mizzyrix in Ratchet.",
            zhCN = "找到一个开孔的箱子。 找到一根地鼠指挥棒。 找到并阅读《地鼠指挥手册》。 在剃刀沼泽里用开孔的箱子召唤一只地鼠，然后用指挥棒驱使它去搜寻蓝叶薯。 把地鼠指挥棒、开孔的箱子和6块蓝叶薯交给棘齿城的麦伯克·米希瑞克斯。",
        },
        objectives = {
            enUS = { "Blueleaf Tuber ×6", "Crate With Holes", "Snufflenose Owner's Manual", "Snufflenose Command Stick" },
            zhCN = { "蓝叶薯 ×6", "开孔的箱子", "地鼠训练手册", "地鼠指挥棒" },
        },
        rewards = {
            xp = 5000,
            items = {
                {
                    id = 6755,
                    count = 1,
                },
            },
            reputation = {
                {
                    name = {
                        enUS = "Ratchet",
                        zhCN = "棘齿城",
                    },
                    value = 100,
                },
            },
        },
    },
    [1701] = {
        name = {
            enUS = "Fire Hardened Mail",
            zhCN = "弗伦的铠甲",
        },
        level = 28,
        min = 20,
        faction = "A",
        instances = { "razorfen-kraul" },
        classes = { "WARRIOR" },
        start = {
            kind = "npc",
            id = 5413,
            name = {
                enUS = "Furen Longbeard",
                zhCN = "弗伦·长须",
            },
            map = 1453,
            x = 64.7,
            y = 37.3,
        },
        finish = {
            kind = "npc",
            id = 5413,
            name = {
                enUS = "Furen Longbeard",
                zhCN = "弗伦·长须",
            },
            map = 1453,
            x = 64.7,
            y = 37.3,
        },
        before = { 1698, 1699, 1702 },
        summary = {
            enUS = "Gather the materials Furen Longbeard requires, and bring them to him in Stormwind.",
            zhCN = "收集必需的材料，将它们交给暴风城的弗伦·长须。",
        },
        rewards = {
            xp = 2300,
        },
    },
    [1838] = {
        name = {
            enUS = "Brutal Armor",
            zhCN = "野蛮护甲",
        },
        level = 30,
        min = 20,
        faction = "H",
        instances = { "razorfen-kraul" },
        classes = { "WARRIOR" },
        start = {
            kind = "npc",
            id = 5878,
            name = {
                enUS = "Thun'grim Firegaze",
                zhCN = "索恩格瑞姆·火眼",
            },
            map = 1413,
            x = 57.23,
            y = 30.34,
        },
        finish = {
            kind = "npc",
            id = 5878,
            name = {
                enUS = "Thun'grim Firegaze",
                zhCN = "索恩格瑞姆·火眼",
            },
            map = 1413,
            x = 57.23,
            y = 30.34,
        },
        before = { 1823, 1824 },
        summary = {
            enUS = "Bring to Thun'grim Firegaze 15 Smoky Iron Ingots, 10 Powdered Azurite, 10 Iron Bars and a Vial of Phlogiston.",
            zhCN = "为索恩格瑞姆收集15根烟雾铁锭、10份蓝铜粉、10块铁锭和1瓶燃素。",
        },
        rewards = {
            xp = 3650,
        },
    },
    [1142] = {
        name = {
            enUS = "Mortality Wanes",
            zhCN = "临终遗言",
        },
        level = 30,
        min = 25,
        faction = "A",
        instances = { "razorfen-kraul" },
        start = {
            kind = "npc",
            id = 4510,
            name = {
                enUS = "Heralath Fallowbrook",
                zhCN = "赫尔拉斯·静水",
            },
            map = 491,
            x = 37.8,
            y = 32.6,
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 4521,
            name = {
                enUS = "Treshala Fallowbrook",
                zhCN = "塔莎拉·静水",
            },
            map = 1457,
            x = 69.54,
            y = 67.75,
        },
        summary = {
            enUS = "Find and return Treshala's Pendant to Treshala Fallowbrook in Darnassus.",
            zhCN = "将塔莎拉的坠饰带给达纳苏斯的塔莎拉·静水。",
        },
        rewards = {
            xp = 7244,
            choices = {
                {
                    id = 6751,
                    count = 1,
                },
                {
                    id = 6752,
                    count = 1,
                },
                {
                    id = 270047,
                    count = 1,
                },
            },
        },
    },
    [1144] = {
        name = {
            enUS = "Willix the Importer",
            zhCN = "进口商威利克斯",
        },
        level = 30,
        min = 23,
        instances = { "razorfen-kraul" },
        start = {
            kind = "npc",
            id = 4508,
            name = {
                enUS = "Willix the Importer",
                zhCN = "进口商威利克斯",
            },
            map = 491,
            x = 37.5,
            y = 31.1,
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 4508,
            name = {
                enUS = "Willix the Importer",
                zhCN = "进口商威利克斯",
            },
        },
        summary = {
            enUS = "Escort Willix the Importer out of Razorfen Kraul.",
            zhCN = "护送进口商威利克斯逃出剃刀沼泽。",
        },
        rewards = {
            xp = 7250,
            choices = {
                {
                    id = 6748,
                    count = 1,
                },
                {
                    id = 6750,
                    count = 1,
                },
                {
                    id = 6749,
                    count = 1,
                },
                {
                    id = 274078,
                    count = 1,
                },
            },
            reputation = {
                {
                    name = {
                        enUS = "Ratchet",
                        zhCN = "棘齿城",
                    },
                    value = 150,
                },
            },
        },
    },
    [1109] = {
        name = {
            enUS = "Going, Going, Guano!",
            zhCN = "蝙蝠的粪便",
        },
        level = 33,
        min = 30,
        faction = "H",
        instances = { "razorfen-kraul" },
        start = {
            kind = "npc",
            id = 2055,
            name = {
                enUS = "Master Apothecary Faranell",
                zhCN = "大药剂师法拉尼尔",
            },
            map = 1458,
            x = 48.82,
            y = 69.28,
        },
        finish = {
            kind = "npc",
            id = 2055,
            name = {
                enUS = "Master Apothecary Faranell",
                zhCN = "大药剂师法拉尼尔",
            },
            map = 1458,
            x = 48.82,
            y = 69.28,
        },
        after = { 1113 },
        summary = {
            enUS = "Bring 1 pile of Kraul Guano to Master Apothecary Faranell in the Undercity.",
            zhCN = "帮幽暗城的大药剂师法拉尼尔带回一堆沼泽蝙蝠的粪便。",
        },
        rewards = {
            xp = 3300,
        },
    },
    [1102] = {
        name = {
            enUS = "A Vengeful Fate",
            zhCN = "奥尔德的报复",
        },
        level = 34,
        min = 29,
        faction = "H",
        instances = { "razorfen-kraul" },
        start = {
            kind = "npc",
            id = 4451,
            name = {
                enUS = "Auld Stonespire",
                zhCN = "奥尔德·石塔",
            },
            map = 1456,
            x = 35.97,
            y = 59.92,
        },
        finish = {
            kind = "npc",
            id = 4451,
            name = {
                enUS = "Auld Stonespire",
                zhCN = "奥尔德·石塔",
            },
            map = 1456,
            x = 35.97,
            y = 59.92,
        },
        summary = {
            enUS = "Bring Razorflank's Heart to Auld Stonespire in Thunder Bluff.",
            zhCN = "把卡尔加·刺肋的心脏交给雷霆崖的奥尔德·石塔。",
        },
        rewards = {
            xp = 8505,
            items = {
                {
                    id = 274084,
                    count = 1,
                },
            },
            choices = {
                {
                    id = 4197,
                    count = 1,
                },
                {
                    id = 6742,
                    count = 1,
                },
                {
                    id = 6725,
                    count = 1,
                },
            },
        },
    },
    [1100] = {
        name = {
            enUS = "Lonebrow's Journal",
            zhCN = "亨里格的日记",
        },
        level = 34,
        min = 29,
        faction = "A",
        instances = { "razorfen-kraul" },
        start = {
            kind = "item",
            id = 5791,
            name = {
                enUS = "Henrig Lonebrow's Journal",
                zhCN = "亨里格·独眉的日记",
            },
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 4048,
            name = {
                enUS = "Falfindel Waywarder",
                zhCN = "法芬德尔",
            },
            map = 1444,
            x = 89.64,
            y = 46.57,
        },
        after = { 1101 },
        summary = {
            enUS = "Read Henrig Lonebrow's Journal.",
            zhCN = "阅读亨里格·独眉的日记。",
        },
    },
    [1101] = {
        name = {
            enUS = "The Crone of the Kraul",
            zhCN = "卡尔加·刺肋",
        },
        level = 34,
        min = 29,
        faction = "A",
        instances = { "razorfen-kraul" },
        start = {
            kind = "npc",
            id = 4048,
            name = {
                enUS = "Falfindel Waywarder",
                zhCN = "法芬德尔",
            },
            map = 1444,
            x = 89.64,
            y = 46.57,
        },
        finish = {
            kind = "npc",
            id = 4048,
            name = {
                enUS = "Falfindel Waywarder",
                zhCN = "法芬德尔",
            },
            map = 1444,
            x = 89.64,
            y = 46.57,
        },
        before = { 1100 },
        summary = {
            enUS = "Bring Razorflank's Medallion to Falfindel Waywarder in Thalanaar.",
            zhCN = "把卡尔加·刺肋的徽章交给萨兰纳尔的法芬德尔。",
        },
        rewards = {
            xp = 7956,
            items = {
                {
                    id = 274084,
                    count = 1,
                },
            },
            choices = {
                {
                    id = 4197,
                    count = 1,
                },
                {
                    id = 6742,
                    count = 1,
                },
                {
                    id = 6725,
                    count = 1,
                },
            },
        },
    },
    [6521] = {
        name = {
            enUS = "An Unholy Alliance (6521)",
            zhCN = "邪恶的盟友",
        },
        level = 36,
        min = 28,
        faction = "H",
        instances = { "razorfen-kraul" },
        start = {
            kind = "npc",
            id = 2425,
            name = {
                enUS = "Varimathras",
                zhCN = "瓦里玛萨斯",
            },
            map = 1458,
            x = 56.25,
            y = 92.2,
        },
        finish = {
            kind = "npc",
            id = 2425,
            name = {
                enUS = "Varimathras",
                zhCN = "瓦里玛萨斯",
            },
            map = 1458,
            x = 56.25,
            y = 92.2,
        },
        before = { 6522 },
        summary = {
            enUS = "Bring Ambassador Malcin's Head to Varimathras in the Undercity.",
            zhCN = "把玛克林大使的头颅交给幽暗城的瓦里玛萨斯。",
        },
        rewards = {
            xp = 7350,
            money = 2000,
            choices = {
                {
                    id = 17039,
                    count = 1,
                },
                {
                    id = 17042,
                    count = 1,
                },
                {
                    id = 17043,
                    count = 1,
                },
                {
                    id = 270054,
                    count = 1,
                },
            },
        },
    },
    [6522] = {
        name = {
            enUS = "An Unholy Alliance (6522)",
            zhCN = "邪恶的盟友",
        },
        level = 36,
        min = 28,
        faction = "H",
        instances = { "razorfen-kraul" },
        start = {
            kind = "item",
            id = 17008,
            name = {
                enUS = "Small Scroll",
                zhCN = "小卷轴",
            },
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 2425,
            name = {
                enUS = "Varimathras",
                zhCN = "瓦里玛萨斯",
            },
            map = 1458,
            x = 56.25,
            y = 92.2,
        },
        after = { 6521 },
        summary = {
            enUS = "Take the Small Scroll to Varimathras in the Undercity.",
            zhCN = "把小卷轴交给幽暗城的瓦里玛萨斯。",
        },
        rewards = {
            xp = 2800,
            money = 4000,
        },
    },
    [95250] = {
        name = {
            enUS = "Abominable Creatures",
            zhCN = "憎恶生物",
        },
        level = 21,
        min = 16,
        faction = "A",
        instances = { "ruins-of-lordaeron" },
        start = {
            kind = "npc",
            id = 265701,
            name = {
                enUS = "Captain Truman",
                zhCN = "图曼上尉",
            },
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 265701,
            name = {
                enUS = "Captain Truman",
                zhCN = "图曼上尉",
            },
        },
        summary = {
            enUS = "Collect the Head of the Baron in the Ruins of Lordaeron and bring it back to Captain Truman.",
            zhCN = "在洛丹伦废墟取得男爵的头颅，并将其交给图曼上尉。",
        },
        objectives = {
            enUS = { "Head of the Baron" },
            zhCN = { "男爵的头颅" },
        },
        rewards = {
            xp = 3900,
            choices = {
                {
                    id = 279864,
                    count = 1,
                },
                {
                    id = 279865,
                    count = 1,
                },
                {
                    id = 279867,
                    count = 1,
                },
            },
        },
    },
    [97288] = {
        name = {
            enUS = "Unending Torment",
            zhCN = "无尽的折磨",
        },
        level = 21,
        min = 15,
        faction = "H",
        instances = { "ruins-of-lordaeron" },
        newInForeverChain = true,
        start = {
            kind = "item",
            id = 280438,
            name = {
                enUS = "Abominable Head",
                zhCN = "憎恶头颅",
            },
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 2055,
            name = {
                enUS = "Master Apothecary Faranell",
                zhCN = "大药剂师法拉尼尔",
            },
            map = 1458,
            x = 48.82,
            y = 69.28,
        },
        after = { 97289, 97290, 97291, 97292 },
        summary = {
            enUS = "Deliver the Abominable Head to Master Apothecary Faranell in the Undercity.",
            zhCN = "把憎恶头颅交给幽暗城的大药剂师法拉尼尔。",
        },
        objectives = {
            enUS = { "Abominable Head" },
            zhCN = { "憎恶头颅" },
        },
        rewards = {
            xp = 3450,
            money = 1300,
            extraItems = {
                {
                    id = 279864,
                },
                {
                    id = 279865,
                },
                {
                    id = 279867,
                },
            },
        },
    },
    [92401] = {
        name = {
            enUS = "A Frightened Request",
            zhCN = "惊恐的求援",
        },
        level = 22,
        min = 15,
        faction = "H",
        instances = { "ruins-of-lordaeron" },
        start = {
            kind = "npc",
            id = 250686,
            name = {
                enUS = "Tabitha Heartweaver",
                zhCN = "塔比莎·织心",
            },
            map = 1421,
            x = 44.5,
            y = 43.0,
        },
        finish = {
            kind = "npc",
            id = 250686,
            name = {
                enUS = "Tabitha Heartweaver",
                zhCN = "塔比莎·织心",
            },
            map = 1421,
            x = 44.5,
            y = 43.0,
        },
        summary = {
            enUS = "Investigate the disappearance of Edward Heartweaver in the Ruins of Lordaeron.",
            zhCN = "调查爱德华·织心在洛丹伦废墟失踪一事。",
        },
        objectives = {
            enUS = { "Investigate the disappearance of Edward Heartweaver in the Ruins of Lordaeron." },
            zhCN = { "调查爱德华·织心在洛丹伦废墟失踪一事。" },
        },
        rewards = {
            xp = 4600,
            choices = {
                {
                    id = 251485,
                    count = 1,
                },
                {
                    id = 251486,
                    count = 1,
                },
            },
            reputation = {
                {
                    name = {
                        enUS = "Undercity",
                        zhCN = "幽暗城",
                    },
                    value = 150,
                },
            },
        },
    },
    [95195] = {
        name = {
            enUS = "Bloodied Insignia",
            zhCN = "血污徽章",
        },
        level = 22,
        min = 16,
        faction = "A",
        instances = { "ruins-of-lordaeron" },
        start = {
            kind = "item",
            id = 268535,
            name = {
                enUS = "Bloodied Insignia",
                zhCN = "血污徽章",
            },
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 466,
            name = {
                enUS = "General Marcus Jonathan",
                zhCN = "马库斯·乔纳森将军",
            },
            map = 1453,
            x = 69.0,
            y = 82.8,
        },
        summary = {
            enUS = "Collect 10 Bloodied Insignias and take them to General Marcus Jonathan in Stormwind City.",
            zhCN = "收集10枚血污徽章，并将它们交给暴风城的马库斯·乔纳森将军。",
        },
        objectives = {
            enUS = { "Bloodied Insignia ×10" },
            zhCN = { "血污徽章 ×10" },
        },
        rewards = {
            xp = 6200,
            money = 4500,
            choices = {
                {
                    id = 279868,
                    count = 1,
                },
                {
                    id = 279869,
                    count = 1,
                },
            },
        },
    },
    [95189] = {
        name = {
            enUS = "Crest of Lordaeron",
            zhCN = "洛丹伦纹章",
        },
        level = 22,
        min = 16,
        faction = "A",
        instances = { "ruins-of-lordaeron" },
        start = {
            kind = "item",
            id = 268579,
            name = {
                enUS = "Crest of Lordaeron",
                zhCN = "洛丹伦纹章",
            },
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 15991,
            name = {
                enUS = "Lady Dena Kennedy",
                zhCN = "德娜·肯尼迪",
            },
            map = 1453,
            x = 69.0,
            y = 29.9,
        },
        summary = {
            enUS = "Return the Crest of Lordaeron to Lady Dena Kennedy in Stormwind City.",
            zhCN = "把洛丹伦纹章交给暴风城的德娜·肯尼迪。",
        },
        objectives = {
            enUS = { "Crest of Lordaeron" },
            zhCN = { "洛丹伦纹章" },
        },
        rewards = {
            xp = 6200,
            choices = {
                {
                    id = 280567,
                    count = 1,
                },
            },
            extraItems = {
                {
                    id = 279864,
                },
                {
                    id = 279865,
                },
            },
        },
    },
    [95204] = {
        name = {
            enUS = "Crest of Lordaeron",
            zhCN = "洛丹伦纹章",
        },
        level = 22,
        min = 16,
        faction = "H",
        instances = { "ruins-of-lordaeron" },
        start = {
            kind = "item",
            id = 275521,
            name = {
                enUS = "Crest of Lordaeron",
                zhCN = "洛丹伦纹章",
            },
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 7825,
            name = {
                enUS = "Oran Snakewrithe",
                zhCN = "奥兰·斯内克威瑟",
            },
            map = 1458,
            x = 73.06,
            y = 32.85,
        },
        summary = {
            enUS = "Bring the Crest of Lordaeron to Oran Snakewrithe in Undercity.",
            zhCN = "把洛丹伦纹章交给幽暗城的奥兰·斯内克威瑟。",
        },
        objectives = {
            enUS = { "Crest of Lordaeron" },
            zhCN = { "洛丹伦纹章" },
        },
        rewards = {
            xp = 5450,
            choices = {
                {
                    id = 280567,
                    count = 1,
                },
            },
        },
    },
    [92421] = {
        name = {
            enUS = "Light's Justice",
            zhCN = "圣光的正义",
        },
        level = 22,
        min = 15,
        faction = "H",
        instances = { "ruins-of-lordaeron" },
        start = {
            kind = "npc",
            id = 266484,
            name = {
                enUS = "Morbin Lightbane",
                zhCN = "莫宾·圣光之灾",
            },
            map = 1458,
            x = 58.1,
            y = 89.0,
        },
        finish = {
            kind = "npc",
            id = 266484,
            name = {
                enUS = "Morbin Lightbane",
                zhCN = "莫宾·圣光之灾",
            },
            map = 1458,
            x = 58.1,
            y = 89.0,
        },
        summary = {
            enUS = "Collect 25 Intact Limbs within The Ruins of Lordaeron for Morbin Lightbane in the Undercity.",
            zhCN = "在洛丹伦废墟收集25条完好的肢体，交给幽暗城的莫宾·圣光之灾。",
        },
        objectives = {
            enUS = { "Intact Limbs ×25" },
            zhCN = { "完好的肢体 ×25" },
        },
        rewards = {
            xp = 4600,
            money = 4500,
            choices = {
                {
                    id = 279874,
                    count = 1,
                },
                {
                    id = 279875,
                    count = 1,
                },
            },
            reputation = {
                {
                    name = {
                        enUS = "Undercity",
                        zhCN = "幽暗城",
                    },
                    value = 150,
                },
            },
            extraItems = {
                {
                    id = 279864,
                },
                {
                    id = 279865,
                },
            },
        },
    },
    [92415] = {
        name = {
            enUS = "Remember That I Love You",
            zhCN = "记住我爱你",
        },
        level = 22,
        min = 15,
        faction = "A",
        instances = { "ruins-of-lordaeron" },
        start = {
            kind = "item",
            id = 251270,
            name = {
                enUS = "Blood-Stained Parchment",
                zhCN = "染血的羊皮纸",
            },
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 14450,
            name = {
                enUS = "Orphan Matron Nightingale",
                zhCN = "孤儿监护员奈丁加尔",
            },
            map = 1453,
            x = 56.3,
            y = 54.0,
        },
        summary = {
            enUS = "Bring the Blood-Stained Letter to Orphan Matron Nightingale in Stormwind City.",
            zhCN = "把染血的信交给暴风城的孤儿监护员奈丁加尔。",
        },
        objectives = {
            enUS = { "Blood-Stained Letter" },
            zhCN = { "染血的信" },
        },
        rewards = {
            xp = 6200,
            reputation = {
                {
                    name = {
                        enUS = "Undercity",
                        zhCN = "幽暗城",
                    },
                    value = 150,
                },
            },
            extraItems = {
                {
                    id = 279870,
                },
                {
                    id = 279864,
                },
                {
                    id = 279865,
                },
            },
        },
    },
    [95216] = {
        name = {
            enUS = "The New Plague",
            zhCN = "新的瘟疫",
        },
        level = 22,
        min = 16,
        faction = "H",
        instances = { "ruins-of-lordaeron" },
        newInForeverChain = true,
        start = {
            kind = "npc",
            id = 11835,
            name = {
                enUS = "Theodore Griffs",
                zhCN = "萨多雷·格雷夫",
            },
            map = 1458,
            x = 46.31,
            y = 71.91,
        },
        finish = {
            kind = "npc",
            id = 11835,
            name = {
                enUS = "Theodore Griffs",
                zhCN = "萨多雷·格雷夫",
            },
            map = 1458,
            x = 46.31,
            y = 71.91,
        },
        before = { 447, 450, 451 },
        summary = {
            enUS = "Collect the Highly Toxic Strain from Witherfang in Ruins of Lordaeron for Theodore Griffs in Undercity.",
            zhCN = "从洛丹伦废墟的枯牙身上取得剧毒的毒株，交给幽暗城的萨多雷·格雷夫。",
        },
        objectives = {
            enUS = { "Highly Toxic Strain" },
            zhCN = { "剧毒的毒株" },
        },
        rewards = {
            xp = 5450,
            money = 125,
            choices = {
                {
                    id = 279876,
                    count = 1,
                },
                {
                    id = 279877,
                    count = 1,
                },
            },
            extraItems = {
                {
                    id = 279864,
                },
                {
                    id = 279865,
                },
            },
        },
    },
    [92422] = {
        name = {
            enUS = "The Wrath of Rath'mael",
            zhCN = "拉斯玛尔之怒",
        },
        level = 22,
        min = 15,
        faction = "H",
        instances = { "ruins-of-lordaeron" },
        newInForeverChain = true,
        start = {
            kind = "npc",
            id = 251001,
            name = {
                enUS = "Deathguard Kristof",
                zhCN = "亡灵卫兵克里斯托弗",
            },
            map = 1420,
            x = 65.2,
            y = 60.2,
        },
        finish = {
            kind = "npc",
            id = 251001,
            name = {
                enUS = "Deathguard Kristof",
                zhCN = "亡灵卫兵克里斯托弗",
            },
            map = 1420,
            x = 65.2,
            y = 60.2,
        },
        before = { 356, 99156 },
        summary = {
            enUS = "Kill Rath'mael in the Ruins of Lordaeron for Deathguard Kristof in Brill.",
            zhCN = "为布瑞尔的亡灵卫兵克里斯托弗消灭洛丹伦废墟中的拉斯玛尔。",
        },
        objectives = {
            enUS = { "Rath'mael" },
            zhCN = { "拉斯玛尔" },
        },
        rewards = {
            xp = 4600,
            choices = {
                {
                    id = 251533,
                    count = 1,
                },
                {
                    id = 251534,
                    count = 1,
                },
            },
            reputation = {
                {
                    name = {
                        enUS = "Undercity",
                        zhCN = "幽暗城",
                    },
                    value = 150,
                },
            },
            extraItems = {
                {
                    id = 279864,
                },
                {
                    id = 279865,
                },
            },
        },
    },
    [1113] = {
        name = {
            enUS = "Hearts of Zeal",
            zhCN = "狂热之心",
        },
        level = 33,
        min = 30,
        faction = "H",
        instances = { "scarlet-monastery" },
        sectionSlugs = { "armory", "library", "cathedral", "graveyard" },
        start = {
            kind = "npc",
            id = 2055,
            name = {
                enUS = "Master Apothecary Faranell",
                zhCN = "大药剂师法拉尼尔",
            },
            map = 1458,
            x = 48.82,
            y = 69.28,
        },
        finish = {
            kind = "npc",
            id = 2055,
            name = {
                enUS = "Master Apothecary Faranell",
                zhCN = "大药剂师法拉尼尔",
            },
            map = 1458,
            x = 48.82,
            y = 69.28,
        },
        before = { 1109 },
        summary = {
            enUS = "Master Apothecary Faranell in the Undercity wants 20 Hearts of Zeal.",
            zhCN = "幽暗城的大药剂师法拉尼尔需要20颗狂热之心。",
        },
        rewards = {
            xp = 3300,
        },
    },
    [1051] = {
        name = {
            enUS = "Vorrel's Revenge",
            zhCN = "沃瑞尔的复仇",
        },
        level = 33,
        min = 25,
        faction = "H",
        instances = { "scarlet-monastery" },
        sectionSlugs = { "armory", "library", "cathedral", "graveyard" },
        start = {
            kind = "npc",
            id = 3981,
            name = {
                enUS = "Vorrel Sengutz",
                zhCN = "沃瑞尔·森加斯",
            },
            map = 796,
            x = 37.1,
            y = 21.5,
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 3982,
            name = {
                enUS = "Monika Sengutz",
                zhCN = "莫尼卡·森古特斯",
            },
            map = 1424,
            x = 62.67,
            y = 18.88,
        },
        summary = {
            enUS = "Return Vorrel Sengutz's wedding ring to Monika Sengutz in Tarren Mill.",
            zhCN = "把沃瑞尔·森加斯的结婚戒指还给塔伦米尔的莫尼卡·森古特斯。",
        },
        rewards = {
            xp = 3300,
            items = {
                {
                    id = 7751,
                    count = 1,
                },
            },
            choices = {
                {
                    id = 7750,
                    count = 1,
                },
                {
                    id = 4643,
                    count = 1,
                },
            },
        },
    },
    [1160] = {
        name = {
            enUS = "Test of Lore (1160)",
            zhCN = "知识试炼",
        },
        level = 36,
        min = 25,
        faction = "H",
        instances = { "scarlet-monastery" },
        sectionSlugs = { "armory", "library", "cathedral", "graveyard" },
        start = {
            kind = "npc",
            id = 4488,
            name = {
                enUS = "Parqual Fintallas",
                zhCN = "帕科瓦·芬塔拉斯",
            },
            map = 1458,
            x = 57.8,
            y = 65.42,
        },
        finish = {
            kind = "npc",
            id = 4488,
            name = {
                enUS = "Parqual Fintallas",
                zhCN = "帕科瓦·芬塔拉斯",
            },
            map = 1458,
            x = 57.8,
            y = 65.42,
        },
        before = { 1149, 1150, 1151, 1152, 1154, 6627, 1159 },
        after = { 1394 },
        summary = {
            enUS = "Find The Beginnings of the Undead Threat, and return it to Parqual Fintallas in Undercity.",
            zhCN = "找到《亡灵的起源》，把它交给幽暗城的帕科瓦·芬塔拉斯。",
        },
        rewards = {
            xp = 2100,
        },
    },
    [1049] = {
        name = {
            enUS = "Compendium of the Fallen",
            zhCN = "堕落者纲要",
        },
        level = 38,
        min = 28,
        faction = "H",
        instances = { "scarlet-monastery" },
        sectionSlugs = { "armory", "library", "cathedral", "graveyard" },
        start = {
            kind = "npc",
            id = 3978,
            name = {
                enUS = "Sage Truthseeker",
                zhCN = "圣者图希克",
            },
            map = 1456,
            x = 34.4,
            y = 46.87,
        },
        finish = {
            kind = "npc",
            id = 3978,
            name = {
                enUS = "Sage Truthseeker",
                zhCN = "圣者图希克",
            },
            map = 1456,
            x = 34.4,
            y = 46.87,
        },
        summary = {
            enUS = "Retrieve the Compendium of the Fallen from the Monastery in Tirisfal Glades and return to Sage Truthseeker in Thunder Bluff.",
            zhCN = "从血色修道院里找到《堕落者纲要》，把它交给雷霆崖的圣者图希克。",
        },
        rewards = {
            xp = 8431,
            choices = {
                {
                    id = 7747,
                    count = 1,
                },
                {
                    id = 17508,
                    count = 1,
                },
                {
                    id = 7749,
                    count = 1,
                },
            },
        },
        races = { "Orc", "Tauren", "Troll" },
    },
    [1050] = {
        name = {
            enUS = "Mythology of the Titans",
            zhCN = "泰坦神话",
        },
        level = 38,
        min = 28,
        faction = "A",
        instances = { "scarlet-monastery" },
        sectionSlugs = { "armory", "library", "cathedral", "graveyard" },
        start = {
            kind = "npc",
            id = 3979,
            name = {
                enUS = "Librarian Mae Paledust",
                zhCN = "图书馆员麦伊·苍尘",
            },
            map = 1455,
            x = 74.97,
            y = 12.48,
        },
        finish = {
            kind = "npc",
            id = 3979,
            name = {
                enUS = "Librarian Mae Paledust",
                zhCN = "图书馆员麦伊·苍尘",
            },
            map = 1455,
            x = 74.97,
            y = 12.48,
        },
        summary = {
            enUS = "Retrieve Mythology of the Titans from the Monastery and bring it to Librarian Mae Paledust in Ironforge.",
            zhCN = "从修道院拿回《泰坦神话》，把它交给铁炉堡的图书馆员麦伊·苍尘。",
        },
        rewards = {
            xp = 8875,
            items = {
                {
                    id = 7746,
                    count = 1,
                },
            },
        },
    },
    [261] = {
        name = {
            enUS = "Down the Scarlet Path (261)",
            zhCN = "血色之路",
        },
        level = 39,
        min = 34,
        faction = "A",
        instances = { "scarlet-monastery" },
        sectionSlugs = { "unassigned" },
        start = {
            kind = "npc",
            id = 1182,
            name = {
                enUS = "Brother Anton",
                zhCN = "安东修士",
            },
            map = 1443,
            x = 66.52,
            y = 7.91,
        },
        finish = {
            kind = "npc",
            id = 1182,
            name = {
                enUS = "Brother Anton",
                zhCN = "安东修士",
            },
            map = 1443,
            x = 66.52,
            y = 7.91,
        },
        after = { 1052, 1053 },
        summary = {
            enUS = "Destroy 30 Undead Ravagers, then return to Brother Anton at Nijel's Point.",
            zhCN = "杀掉30个亡灵劫掠者，然后向尼耶尔前哨站的安东修士复命。",
        },
    },
    [1052] = {
        name = {
            enUS = "Down the Scarlet Path (1052)",
            zhCN = "血色之路",
        },
        level = 40,
        min = 34,
        faction = "A",
        instances = { "scarlet-monastery" },
        sectionSlugs = { "unassigned" },
        start = {
            kind = "npc",
            id = 1182,
            name = {
                enUS = "Brother Anton",
                zhCN = "安东修士",
            },
            map = 1443,
            x = 66.52,
            y = 7.91,
        },
        finish = {
            kind = "npc",
            id = 3980,
            name = {
                enUS = "Raleigh the Devout",
                zhCN = "虔诚的莱雷恩",
            },
            map = 1424,
            x = 51.47,
            y = 58.35,
        },
        before = { 261 },
        after = { 1053 },
        summary = {
            enUS = "Take Brother Anton's Letter of Commendation to Raleigh the Devout in Southshore.",
            zhCN = "将安东修士的表彰信带给南海镇的虔诚的莱雷恩。",
        },
    },
    [1053] = {
        name = {
            enUS = "In the Name of the Light",
            zhCN = "以圣光之名",
        },
        level = 40,
        min = 34,
        faction = "A",
        instances = { "scarlet-monastery" },
        sectionSlugs = { "armory", "library", "cathedral", "graveyard" },
        start = {
            kind = "npc",
            id = 3980,
            name = {
                enUS = "Raleigh the Devout",
                zhCN = "虔诚的莱雷恩",
            },
            map = 1424,
            x = 51.47,
            y = 58.35,
        },
        finish = {
            kind = "npc",
            id = 3980,
            name = {
                enUS = "Raleigh the Devout",
                zhCN = "虔诚的莱雷恩",
            },
            map = 1424,
            x = 51.47,
            y = 58.35,
        },
        before = { 6141, 261, 1052 },
        summary = {
            enUS = "Kill High Inquisitor Whitemane, Scarlet Commander Mograine, Herod, the Scarlet Champion and Houndmaster Loksey and then report back to...",
            zhCN = "杀死大检察官怀特迈恩，血色十字军指挥官莫格莱尼，十字军的勇士赫洛德和驯犬者洛克希并向南海镇的莱雷恩复命。",
        },
        rewards = {
            xp = 15275,
            choices = {
                {
                    id = 6829,
                    count = 1,
                },
                {
                    id = 6830,
                    count = 1,
                },
                {
                    id = 6831,
                    count = 1,
                },
                {
                    id = 11262,
                    count = 1,
                },
            },
        },
    },
    [1951] = {
        name = {
            enUS = "Rituals of Power",
            zhCN = "能量仪祭",
        },
        level = 40,
        min = 30,
        instances = { "scarlet-monastery" },
        sectionSlugs = { "library", "armory", "cathedral", "graveyard" },
        classes = { "MAGE" },
        start = {
            kind = "npc",
            id = 6548,
            name = {
                enUS = "Magus Tirth",
                zhCN = "大法师提尔斯",
            },
            map = 1441,
            x = 78.29,
            y = 75.7,
        },
        finish = {
            kind = "npc",
            id = 6546,
            name = {
                enUS = "Tabetha",
                zhCN = "塔贝萨",
            },
            map = 1445,
            x = 46.06,
            y = 57.09,
        },
        before = { 1947, 1949, 1950 },
        after = { 1952 },
        summary = {
            enUS = "Bring the book Rituals of Power to Tabetha in Dustwallow Marsh.",
            zhCN = "将《能量仪祭》交给尘泥沼泽的塔贝萨。",
        },
        rewards = {
            xp = 6300,
        },
    },
    [1048] = {
        name = {
            enUS = "Into The Scarlet Monastery",
            zhCN = "深入血色修道院",
        },
        level = 42,
        min = 33,
        faction = "H",
        instances = { "scarlet-monastery" },
        sectionSlugs = { "armory", "library", "cathedral", "graveyard" },
        start = {
            kind = "npc",
            id = 2425,
            name = {
                enUS = "Varimathras",
                zhCN = "瓦里玛萨斯",
            },
            map = 1458,
            x = 56.25,
            y = 92.2,
        },
        finish = {
            kind = "npc",
            id = 2425,
            name = {
                enUS = "Varimathras",
                zhCN = "瓦里玛萨斯",
            },
            map = 1458,
            x = 56.25,
            y = 92.2,
        },
        summary = {
            enUS = "Kill High Inquisitor Whitemane, Scarlet Commander Mograine, Herod, the Scarlet Champion and Houndmaster Loksey and then report back...",
            zhCN = "杀掉大检察官怀特迈恩、血色十字军指挥官莫格莱尼、血色十字军勇士赫洛德和驯犬者洛克希，然后向幽暗城的瓦里玛萨斯回报。",
        },
        rewards = {
            xp = 12231,
            choices = {
                {
                    id = 6802,
                    count = 1,
                },
                {
                    id = 6803,
                    count = 1,
                },
                {
                    id = 10711,
                    count = 1,
                },
            },
        },
    },
    [5341] = {
        name = {
            enUS = "Barov Family Fortune (5341)",
            zhCN = "巴罗夫家族的宝藏",
        },
        level = 60,
        min = 52,
        faction = "H",
        instances = { "scholomance" },
        start = {
            kind = "npc",
            id = 11022,
            name = {
                enUS = "Alexi Barov",
                zhCN = "阿莱克斯·巴罗夫",
            },
            map = 1420,
            x = 83.06,
            y = 71.6,
        },
        finish = {
            kind = "npc",
            id = 11022,
            name = {
                enUS = "Alexi Barov",
                zhCN = "阿莱克斯·巴罗夫",
            },
            map = 1420,
            x = 83.06,
            y = 71.6,
        },
        after = { 5342 },
        summary = {
            enUS = "Venture to the Scholomance and recover the Barov family fortune. Four deeds make up this fortune: The Deed to Caer Darrow; The Deed...",
            zhCN = "到通灵学院中去取得巴罗夫家族的宝藏。这份宝藏包括四份地契：凯尔达隆地契、布瑞尔地契、塔伦米尔地契，还有南海镇地契。完成任务之后就回到阿莱克斯·巴罗夫那儿去。",
        },
        rewards = {
            xp = 6600,
            money = 18000,
        },
    },
    [5343] = {
        name = {
            enUS = "Barov Family Fortune (5343)",
            zhCN = "巴罗夫家族的宝藏",
        },
        level = 60,
        min = 52,
        faction = "A",
        instances = { "scholomance" },
        start = {
            kind = "npc",
            id = 11023,
            name = {
                enUS = "Weldon Barov",
                zhCN = "维尔顿·巴罗夫",
            },
            map = 1422,
            x = 43.45,
            y = 83.73,
        },
        finish = {
            kind = "npc",
            id = 11023,
            name = {
                enUS = "Weldon Barov",
                zhCN = "维尔顿·巴罗夫",
            },
            map = 1422,
            x = 43.45,
            y = 83.73,
        },
        after = { 5344 },
        summary = {
            enUS = "Venture to the Scholomance and recover the Barov family fortune. Four deeds make up this fortune: The Deed to Caer Darrow; The Deed...",
            zhCN = "到通灵学院中去取得巴罗夫家族的宝藏。这份宝藏包括四份地契：凯尔达隆地契、布瑞尔地契、塔伦米尔地契，还有南海镇地契。完成任务之后就回到维尔顿·巴罗夫那儿去。",
        },
        rewards = {
            xp = 6600,
            money = 18000,
        },
    },
    [4771] = {
        name = {
            enUS = "Dawn's Gambit",
            zhCN = "黎明先锋",
        },
        level = 60,
        min = 57,
        instances = { "scholomance" },
        start = {
            kind = "npc",
            id = 11035,
            name = {
                enUS = "Betina Bigglezink",
                zhCN = "贝蒂娜·比格辛克",
            },
            map = 1423,
            x = 71.66,
            y = 49.94,
        },
        finish = {
            kind = "npc",
            id = 11035,
            name = {
                enUS = "Betina Bigglezink",
                zhCN = "贝蒂娜·比格辛克",
            },
            map = 1423,
            x = 71.66,
            y = 49.94,
        },
        before = { 4726, 4808, 4809, 4810, 4734, 4735, 5522, 5531 },
        summary = {
            enUS = "Place Dawn's Gambit in the Viewing Room of the Scholomance. Defeat Vectus, then return to Betina Bigglezink.",
            zhCN = "将黎明先锋放在通灵学院的观察室里。打败维克图斯，然后回到贝蒂娜·比格辛克那里去。",
        },
        rewards = {
            xp = 23631,
            money = 27000,
            choices = {
                {
                    id = 15853,
                    count = 1,
                },
                {
                    id = 15854,
                    count = 1,
                },
            },
        },
    },
    [5382] = {
        name = {
            enUS = "Doctor Theolen Krastinov, the Butcher",
            zhCN = "瑟尔林·卡斯迪诺夫教授",
        },
        level = 60,
        min = 55,
        instances = { "scholomance" },
        start = {
            kind = "npc",
            id = 11216,
            name = {
                enUS = "Eva Sarkhoff",
                zhCN = "艾瓦·萨克霍夫",
            },
            map = 1422,
            x = 70.22,
            y = 73.71,
        },
        finish = {
            kind = "npc",
            id = 11216,
            name = {
                enUS = "Eva Sarkhoff",
                zhCN = "艾瓦·萨克霍夫",
            },
            map = 1422,
            x = 70.22,
            y = 73.71,
        },
        after = { 5515, 5384, 5461, 5462, 5466 },
        summary = {
            enUS = "Find Doctor Theolen Krastinov inside the Scholomance. Destroy him, then burn the Remains of Eva Sarkhoff and the Remains...",
            zhCN = "在通灵学院中找到瑟尔林·卡斯迪诺夫教授。杀死他，并烧毁艾瓦·萨克霍夫和卢森·萨克霍夫的遗体。任务完成后就回到艾瓦·萨克霍夫那儿。",
        },
        rewards = {
            xp = 6600,
        },
    },
    [5384] = {
        name = {
            enUS = "Kirtonos the Herald",
            zhCN = "传令官基尔图诺斯",
        },
        level = 60,
        min = 55,
        instances = { "scholomance" },
        start = {
            kind = "npc",
            id = 11216,
            name = {
                enUS = "Eva Sarkhoff",
                zhCN = "艾瓦·萨克霍夫",
            },
            map = 1422,
            x = 70.22,
            y = 73.71,
        },
        finish = {
            kind = "npc",
            id = 11216,
            name = {
                enUS = "Eva Sarkhoff",
                zhCN = "艾瓦·萨克霍夫",
            },
            map = 1422,
            x = 70.22,
            y = 73.71,
        },
        before = { 5382, 5515 },
        after = { 5461, 5462, 5463, 5464, 5466 },
        summary = {
            enUS = "Return to the Scholomance with the Blood of Innocents. Find the porch and place the Blood of Innocents in the brazier. Kirtonos will come to...",
            zhCN = "带着无辜者之血回到通灵学院，将它放在门廊的火盆下面，基尔图诺斯会前来吞噬你的灵魂。 勇敢地战斗吧，不要退缩！杀死基尔图诺斯，然后回到艾瓦·萨克霍夫那儿。",
        },
        rewards = {
            xp = 19712,
            items = {
                {
                    id = 13544,
                    count = 1,
                },
            },
            choices = {
                {
                    id = 15805,
                    count = 1,
                },
                {
                    id = 15806,
                    count = 1,
                },
            },
        },
    },
    [8258] = {
        name = {
            enUS = "The Darkreaver Menace",
            zhCN = "达克雷尔的威胁",
        },
        level = 60,
        min = 58,
        faction = "H",
        instances = { "scholomance" },
        classes = { "SHAMAN" },
        start = {
            kind = "npc",
            id = 13417,
            name = {
                enUS = "Sagorne Creststrider",
                zhCN = "萨格尼",
            },
            map = 1454,
            x = 38.66,
            y = 35.92,
        },
        finish = {
            kind = "npc",
            id = 13417,
            name = {
                enUS = "Sagorne Creststrider",
                zhCN = "萨格尼",
            },
            map = 1454,
            x = 38.66,
            y = 35.92,
        },
        before = { 7667 },
        summary = {
            enUS = "Use the Divination Scryer in the heart of the Great Ossuary's basement in the Scholomance. Doing so will bring forth spirits you must...",
            zhCN = "在斯坦索姆地下室的尸骨储藏所的中心使用预言水晶球。然后你必须与被召唤出来的幽灵作战。击败这些幽灵之后，死亡骑士达克雷尔才会出现，你的任务就是击败他。 把死亡骑士达克雷尔的头颅交给奥格瑞玛智慧谷的萨格尼。",
        },
        rewards = {
            xp = 19900,
            choices = {
                {
                    id = 20134,
                    count = 1,
                },
                {
                    id = 20133,
                    count = 1,
                },
            },
        },
    },
    [5505] = {
        name = {
            enUS = "The Key to Scholomance (5505)",
            zhCN = "通灵学院的钥匙",
        },
        level = 60,
        min = 55,
        faction = "A",
        instances = { "scholomance" },
        start = {
            kind = "npc",
            id = 11056,
            name = {
                enUS = "Alchemist Arbington",
                zhCN = "化学家阿尔比顿",
            },
            map = 1422,
            x = 42.66,
            y = 83.77,
        },
        finish = {
            kind = "npc",
            id = 11056,
            name = {
                enUS = "Alchemist Arbington",
                zhCN = "化学家阿尔比顿",
            },
            map = 1422,
            x = 42.66,
            y = 83.77,
        },
        before = { 5803 },
        summary = {
            enUS = "Western Plaguelands Level 60. View quest details and related records.",
            zhCN = "完成骷髅钥匙的锻造，领取通灵学院钥匙。",
        },
        rewards = {
            xp = 9950,
            items = {
                {
                    id = 13704,
                    count = 1,
                },
            },
        },
    },
    [5511] = {
        name = {
            enUS = "The Key to Scholomance (5511)",
            zhCN = "通灵学院的钥匙",
        },
        level = 60,
        min = 55,
        faction = "H",
        instances = { "scholomance" },
        start = {
            kind = "npc",
            id = 10837,
            name = {
                enUS = "High Executor Derrington",
                zhCN = "高级执行官德灵顿",
            },
            map = 1420,
            x = 83.13,
            y = 68.94,
        },
        finish = {
            kind = "npc",
            id = 10837,
            name = {
                enUS = "High Executor Derrington",
                zhCN = "高级执行官德灵顿",
            },
            map = 1420,
            x = 83.13,
            y = 68.94,
        },
        before = { 5804 },
        summary = {
            enUS = "Western Plaguelands Level 60. View quest details and related records.",
            zhCN = "完成骷髅钥匙的锻造，领取通灵学院钥匙。",
        },
        rewards = {
            xp = 9950,
            items = {
                {
                    id = 13704,
                    count = 1,
                },
            },
        },
    },
    [5466] = {
        name = {
            enUS = "The Lich, Ras Frostwhisper",
            zhCN = "巫妖莱斯·霜语",
        },
        level = 60,
        min = 57,
        instances = { "scholomance" },
        start = {
            kind = "npc",
            id = 11286,
            name = {
                enUS = "Magistrate Marduke",
                zhCN = "马杜克镇长",
            },
            map = 1422,
            x = 70.57,
            y = 74.11,
        },
        finish = {
            kind = "npc",
            id = 11286,
            name = {
                enUS = "Magistrate Marduke",
                zhCN = "马杜克镇长",
            },
            map = 1422,
            x = 70.57,
            y = 74.11,
        },
        before = { 5382, 5515, 5384, 5461, 5462, 5463, 5464, 5465 },
        summary = {
            enUS = "Find Ras Frostwhisper in the Scholomance. When you have found him, use the Soulbound Keepsake on his undead visage. Should you...",
            zhCN = "在通灵学院里找到莱斯·霜语。当你找到他之后，使用禁锢灵魂的遗物破除其亡灵的外壳。如果你成功地破除了他的不死之身，就杀掉他并拿到莱斯·霜语的头颅。把那个头颅交给马杜克镇长。",
        },
        rewards = {
            xp = 23631,
            items = {
                {
                    id = 14002,
                    count = 1,
                },
            },
            choices = {
                {
                    id = 13982,
                    count = 1,
                },
                {
                    id = 13986,
                    count = 1,
                },
                {
                    id = 13984,
                    count = 1,
                },
            },
        },
    },
    [1098] = {
        name = {
            enUS = "Deathstalkers in Shadowfang",
            zhCN = "影牙城堡里的亡灵哨兵",
        },
        level = 25,
        min = 18,
        faction = "H",
        instances = { "shadowfang-keep" },
        start = {
            kind = "npc",
            id = 1952,
            name = {
                enUS = "High Executor Hadrec",
                zhCN = "高级执行官哈德瑞克",
            },
            map = 1421,
            x = 43.42,
            y = 40.86,
        },
        finish = {
            kind = "npc",
            id = 4444,
            name = {
                enUS = "Deathstalker Vincent",
                zhCN = "亡灵哨兵文森特",
            },
        },
        summary = {
            enUS = "Find the Deathstalker Adamant and Deathstalker Vincent.",
            zhCN = "找到亡灵哨兵阿达曼特和亡灵哨兵文森特。",
        },
        rewards = {
            xp = 5350,
            money = 1800,
            items = {
                {
                    id = 3324,
                    count = 1,
                },
                {
                    id = 270023,
                    count = 1,
                },
                {
                    id = 270024,
                    count = 1,
                },
            },
            reputation = {
                {
                    name = {
                        enUS = "Undercity",
                        zhCN = "幽暗城",
                    },
                    value = 100,
                },
            },
        },
    },
    [1740] = {
        name = {
            enUS = "The Orb of Soran'ruk",
            zhCN = "索兰鲁克宝珠",
        },
        level = 25,
        min = 20,
        instances = { "shadowfang-keep", "blackfathom-deeps" },
        classes = { "WARLOCK" },
        start = {
            kind = "npc",
            id = 6247,
            name = {
                enUS = "Doan Karhan",
                zhCN = "杜安·卡汉",
            },
            map = 1413,
            x = 49.31,
            y = 57.21,
        },
        finish = {
            kind = "npc",
            id = 6247,
            name = {
                enUS = "Doan Karhan",
                zhCN = "杜安·卡汉",
            },
            map = 1413,
            x = 49.31,
            y = 57.21,
        },
        summary = {
            enUS = "Find 3 Soran'ruk Fragments and 1 Large Soran'ruk Fragment and return them to Doan Karhan in the Barrens.",
            zhCN = "找到3块索兰鲁克宝珠的碎片和1块索兰鲁克宝珠的大碎片，把它们交给贫瘠之地的杜安·卡汉。",
        },
        objectives = {
            enUS = { "Soran'ruk Fragment ×3", "Large Soran'ruk Fragment" },
            zhCN = { "索兰鲁克宝珠的碎片 ×3", "索兰鲁克宝珠的大碎片" },
        },
        rewards = {
            xp = 5100,
            choices = {
                {
                    id = 6898,
                    count = 1,
                },
                {
                    id = 15109,
                    count = 1,
                },
            },
        },
    },
    [1013] = {
        name = {
            enUS = "The Book of Ur",
            zhCN = "乌尔之书",
        },
        level = 26,
        min = 16,
        faction = "H",
        instances = { "shadowfang-keep" },
        start = {
            kind = "npc",
            id = 2934,
            name = {
                enUS = "Keeper Bel'dugur",
                zhCN = "看守者贝尔杜加",
            },
            map = 1458,
            x = 53.74,
            y = 54.46,
        },
        finish = {
            kind = "npc",
            id = 2934,
            name = {
                enUS = "Keeper Bel'dugur",
                zhCN = "看守者贝尔杜加",
            },
            map = 1458,
            x = 53.74,
            y = 54.46,
        },
        summary = {
            enUS = "Bring the Book of Ur to Keeper Bel'dugur at the Apothecarium in the Undercity.",
            zhCN = "把乌尔之书交给幽暗城炼金区里的看守者贝尔杜加。",
        },
        objectives = {
            enUS = { "The Book of Ur" },
            zhCN = { "乌尔之书" },
        },
        rewards = {
            xp = 5600,
            money = 1400,
            choices = {
                {
                    id = 6335,
                    count = 1,
                },
                {
                    id = 4534,
                    count = 1,
                },
                {
                    id = 270030,
                    count = 1,
                },
            },
            reputation = {
                {
                    name = {
                        enUS = "Undercity",
                        zhCN = "幽暗城",
                    },
                    value = 100,
                },
            },
        },
    },
    [1014] = {
        name = {
            enUS = "Arugal Must Die",
            zhCN = "除掉阿鲁高",
        },
        level = 27,
        min = 18,
        faction = "H",
        instances = { "shadowfang-keep" },
        start = {
            kind = "npc",
            id = 1938,
            name = {
                enUS = "Dalar Dawnweaver",
                zhCN = "达拉尔·道恩维沃尔",
            },
            map = 1421,
            x = 44.2,
            y = 39.81,
        },
        finish = {
            kind = "npc",
            id = 1938,
            name = {
                enUS = "Dalar Dawnweaver",
                zhCN = "达拉尔·道恩维沃尔",
            },
            map = 1421,
            x = 44.2,
            y = 39.81,
        },
        summary = {
            enUS = "Kill Arugal and bring his head to Dalar Dawnweaver at the Sepulcher.",
            zhCN = "杀死阿鲁高，把他的头带给瑟伯切尔的达拉尔·道恩维沃尔。",
        },
        objectives = {
            enUS = { "Head of Arugal" },
            zhCN = { "阿鲁高的头颅" },
        },
        rewards = {
            xp = 8850,
            items = {
                {
                    id = 6414,
                    count = 1,
                },
            },
            reputation = {
                {
                    name = {
                        enUS = "Undercity",
                        zhCN = "幽暗城",
                    },
                    value = 200,
                },
            },
        },
    },
    [386] = {
        name = {
            enUS = "What Comes Around...",
            zhCN = "伸张正义",
        },
        level = 25,
        min = 22,
        faction = "A",
        instances = { "stockade" },
        start = {
            kind = "npc",
            id = 859,
            name = {
                enUS = "Guard Berton",
                zhCN = "卫兵伯尔顿",
            },
            map = 1433,
            x = 21.17,
            y = 46.58,
        },
        finish = {
            kind = "npc",
            id = 859,
            name = {
                enUS = "Guard Berton",
                zhCN = "卫兵伯尔顿",
            },
            map = 1433,
            x = 21.17,
            y = 46.58,
        },
        summary = {
            enUS = "Bring the head of Targorr the Dread to Guard Berton in Lakeshire.",
            zhCN = "把塔格尔的头颅带给湖畔镇的卫兵伯尔顿。",
        },
        objectives = {
            enUS = { "Head of Targorr" },
            zhCN = { "塔格尔的头颅" },
        },
        rewards = {
            xp = 4200,
            choices = {
                {
                    id = 3400,
                    count = 1,
                },
                {
                    id = 1317,
                    count = 1,
                },
                {
                    id = 270027,
                    count = 1,
                },
            },
            reputation = {
                {
                    name = {
                        enUS = "Stormwind",
                        zhCN = "暴风城",
                    },
                    value = 100,
                },
            },
        },
    },
    [377] = {
        name = {
            enUS = "Crime and Punishment",
            zhCN = "罪与罚",
        },
        level = 26,
        min = 22,
        faction = "A",
        instances = { "stockade" },
        start = {
            kind = "npc",
            id = 270,
            name = {
                enUS = "Councilman Millstipe",
                zhCN = "议员米尔斯迪普",
            },
            map = 1431,
            x = 71.92,
            y = 47.79,
        },
        finish = {
            kind = "npc",
            id = 270,
            name = {
                enUS = "Councilman Millstipe",
                zhCN = "议员米尔斯迪普",
            },
            map = 1431,
            x = 71.92,
            y = 47.79,
        },
        summary = {
            enUS = "Councilman Millstipe of Darkshire wants you to bring him the hand of Dextren Ward.",
            zhCN = "夜色镇的米尔斯迪普议员要你杀死迪克斯特·瓦德，并把他的手带回来作为证明。",
        },
        objectives = {
            enUS = { "Hand of Dextren Ward" },
            zhCN = { "迪克斯特·瓦德的手掌" },
        },
        rewards = {
            xp = 4400,
            choices = {
                {
                    id = 2033,
                    count = 1,
                },
                {
                    id = 2906,
                    count = 1,
                },
                {
                    id = 270029,
                    count = 1,
                },
            },
            reputation = {
                {
                    name = {
                        enUS = "Stormwind",
                        zhCN = "暴风城",
                    },
                    value = 100,
                },
            },
        },
    },
    [387] = {
        name = {
            enUS = "Quell the Uprising",
            zhCN = "镇压暴动",
        },
        level = 26,
        min = 22,
        faction = "A",
        instances = { "stockade" },
        start = {
            kind = "npc",
            id = 1719,
            name = {
                enUS = "Warden Thelwater",
                zhCN = "典狱官塞尔沃特",
            },
            map = 1453,
            x = 51.8,
            y = 69.3,
        },
        finish = {
            kind = "npc",
            id = 1719,
            name = {
                enUS = "Warden Thelwater",
                zhCN = "典狱官塞尔沃特",
            },
            map = 1453,
            x = 51.8,
            y = 69.3,
        },
        summary = {
            enUS = "Warden Thelwater of Stormwind wants you to kill 10 Defias Prisoners, 8 Defias Convicts, and 8 Defias Insurgents in The Stockade.",
            zhCN = "暴风城的典狱官塞尔沃特要求你杀死监狱中的10名迪菲亚囚徒、8名迪菲亚罪犯和8名迪菲亚叛军。",
        },
        objectives = {
            enUS = { "Defias Prisoner ×10", "Defias Convict ×8", "Defias Insurgent ×8" },
            zhCN = { "迪菲亚囚徒 ×10", "迪菲亚罪犯 ×8", "迪菲亚叛军 ×8" },
        },
        rewards = {
            xp = 5550,
            money = 4000,
            reputation = {
                {
                    name = {
                        enUS = "Stormwind",
                        zhCN = "暴风城",
                    },
                    value = 150,
                },
            },
        },
    },
    [388] = {
        name = {
            enUS = "The Color of Blood",
            zhCN = "鲜血的颜色",
        },
        level = 26,
        min = 22,
        faction = "A",
        instances = { "stockade" },
        start = {
            kind = "npc",
            id = 1721,
            name = {
                enUS = "Nikova Raskol",
                zhCN = "尼科瓦·拉斯克",
            },
            map = 1453,
            x = 76.5,
            y = 60.2,
        },
        finish = {
            kind = "npc",
            id = 1721,
            name = {
                enUS = "Nikova Raskol",
                zhCN = "尼科瓦·拉斯克",
            },
            map = 1453,
            x = 72.6,
            y = 55.5,
        },
        summary = {
            enUS = "Nikova Raskol of Stormwind wants you to collect 10 Red Wool Bandanas.",
            zhCN = "暴风城的尼科瓦·拉斯克要你取得10条红色毛纺面罩。",
        },
        objectives = {
            enUS = { "Red Wool Bandana ×10" },
            zhCN = { "红色毛纺面罩 ×10" },
        },
        rewards = {
            xp = 5550,
            money = 4000,
            reputation = {
                {
                    name = {
                        enUS = "Stormwind",
                        zhCN = "暴风城",
                    },
                    value = 150,
                },
            },
        },
    },
    [378] = {
        name = {
            enUS = "The Fury Runs Deep",
            zhCN = "卡姆·深怒",
        },
        level = 27,
        min = 22,
        faction = "A",
        instances = { "stockade" },
        start = {
            kind = "npc",
            id = 1074,
            name = {
                enUS = "Motley Garmason",
                zhCN = "莫特雷·加玛森",
            },
            map = 1437,
            x = 49.67,
            y = 18.23,
        },
        finish = {
            kind = "npc",
            id = 1074,
            name = {
                enUS = "Motley Garmason",
                zhCN = "莫特雷·加玛森",
            },
            map = 1437,
            x = 49.67,
            y = 18.23,
        },
        before = { 303 },
        summary = {
            enUS = "Motley Garmason wants Kam Deepfury's head brought to him at Dun Modr.",
            zhCN = "丹莫德的莫特雷·加玛森要求你把卡姆·深怒的头颅交给他。",
        },
        rewards = {
            xp = 5775,
            choices = {
                {
                    id = 3562,
                    count = 1,
                },
                {
                    id = 1264,
                    count = 1,
                },
                {
                    id = 270036,
                    count = 1,
                },
            },
        },
    },
    [391] = {
        name = {
            enUS = "The Stockade Riots",
            zhCN = "监狱暴动",
        },
        level = 29,
        min = 16,
        faction = "A",
        instances = { "stockade" },
        start = {
            kind = "npc",
            id = 1719,
            name = {
                enUS = "Warden Thelwater",
                zhCN = "典狱官塞尔沃特",
            },
            map = 1453,
            x = 51.8,
            y = 69.3,
        },
        finish = {
            kind = "npc",
            id = 1719,
            name = {
                enUS = "Warden Thelwater",
                zhCN = "典狱官塞尔沃特",
            },
            map = 1453,
            x = 51.8,
            y = 69.3,
        },
        before = { 373, 389 },
        after = { 392, 393, 350, 2745 },
        summary = {
            enUS = "Kill Bazil Thredd and bring his head back to Warden Thelwater at the Stockade.",
            zhCN = "杀死巴基尔·斯瑞德，把他的头带给监狱的典狱官塞尔沃特。",
        },
        objectives = {
            enUS = { "Head of Bazil Thredd" },
            zhCN = { "巴基尔·斯瑞德的头颅" },
        },
        rewards = {
            xp = 4950,
            money = 2500,
            reputation = {
                {
                    name = {
                        enUS = "Stormwind",
                        zhCN = "暴风城",
                    },
                    value = 100,
                },
            },
        },
    },
    [5542] = {
        name = {
            enUS = "Demon Dogs",
            zhCN = "恶魔之犬",
        },
        level = 56,
        min = 52,
        instances = { "stratholme" },
        sectionSlugs = { "unassigned" },
        start = {
            kind = "npc",
            id = 1855,
            name = {
                enUS = "Tirion Fordring",
                zhCN = "提里奥·弗丁",
            },
            map = 1423,
            x = 5.16,
            y = 35.57,
        },
        finish = {
            kind = "npc",
            id = 1855,
            name = {
                enUS = "Tirion Fordring",
                zhCN = "提里奥·弗丁",
            },
            map = 1423,
            x = 5.16,
            y = 35.57,
        },
        after = { 5848, 5742 },
        summary = {
            enUS = "Slay 20 Plaguehound Runts, 5 Plaguehounds and 5 Frenzied Plaguehounds. Return to Tirion Fordring when the task is complete.",
            zhCN = "杀掉20条瘟疫幼犬、5条瘟疫犬和5条狂怒的瘟疫犬。任务完成之后向提里奥·弗丁复命。",
        },
    },
    [5845] = {
        name = {
            enUS = "Of Lost Honor",
            zhCN = "失落的荣耀",
        },
        level = 58,
        min = 52,
        instances = { "stratholme" },
        sectionSlugs = { "unassigned" },
        start = {
            kind = "npc",
            id = 1855,
            name = {
                enUS = "Tirion Fordring",
                zhCN = "提里奥·弗丁",
            },
            map = 1423,
            x = 5.16,
            y = 35.57,
        },
        finish = {
            kind = "npc",
            id = 1855,
            name = {
                enUS = "Tirion Fordring",
                zhCN = "提里奥·弗丁",
            },
            map = 1423,
            x = 5.16,
            y = 35.57,
        },
        before = { 5781 },
        after = { 5848, 5846 },
        summary = {
            enUS = "Travel to Northdale, in the northeastern region of the Eastern Plaguelands, and recover the Symbol of Lost Honor. Return to Tirion Fordring upon...",
            zhCN = "到东瘟疫之地东北部的北谷去，找到失落荣耀的象征。完成目标之后向提里奥·弗丁复命。",
        },
    },
    [5263] = {
        name = {
            enUS = "Above and Beyond",
            zhCN = "超越",
        },
        level = 60,
        min = 55,
        instances = { "stratholme" },
        sectionSlugs = { "service-gate", "main-gate" },
        start = {
            kind = "npc",
            id = 11039,
            name = {
                enUS = "Duke Nicholas Zverenhoff",
                zhCN = "尼古拉斯·瑟伦霍夫公爵",
            },
            map = 1423,
            x = 71.63,
            y = 50.09,
        },
        finish = {
            kind = "npc",
            id = 11039,
            name = {
                enUS = "Duke Nicholas Zverenhoff",
                zhCN = "尼古拉斯·瑟伦霍夫公爵",
            },
            map = 1423,
            x = 71.63,
            y = 50.09,
        },
        before = { 5251, 5262 },
        after = { 5264, 5265 },
        summary = {
            enUS = "Venture to Stratholme and destroy Baron Rivendare. Take his head and return to Duke Nicholas Zverenhoff.",
            zhCN = "到斯坦索姆去杀掉瑞文戴尔男爵，把他的头颅交给尼古拉斯·瑟伦霍夫公爵。",
        },
        rewards = {
            xp = 8300,
        },
    },
    [5125] = {
        name = {
            enUS = "Aurius' Reckoning",
            zhCN = "奥里克斯的清算",
        },
        level = 60,
        min = 55,
        instances = { "stratholme" },
        sectionSlugs = { "service-gate", "main-gate" },
        start = {
            kind = "npc",
            id = 10917,
            name = {
                enUS = "Aurius",
                zhCN = "奥里克斯",
            },
            map = 2017,
            x = 72.9,
            y = 61.7,
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 10917,
            name = {
                enUS = "Aurius",
                zhCN = "奥里克斯",
            },
        },
        before = { 5122 },
        summary = {
            enUS = "Stratholme Level 60. View quest details and related records.",
            zhCN = "消灭瑞文戴尔男爵，完成奥里克斯的清算。",
        },
        rewards = {
            xp = 21890,
            choices = {
                {
                    id = 17044,
                    count = 1,
                },
                {
                    id = 17045,
                    count = 1,
                },
            },
        },
    },
    [4941] = {
        name = {
            enUS = "Eitrigg's Wisdom",
            zhCN = "伊崔格的智慧",
        },
        level = 60,
        min = 55,
        faction = "H",
        instances = { "stratholme" },
        sectionSlugs = { "unassigned" },
        start = {
            kind = "npc",
            id = 9077,
            name = {
                enUS = "Warlord Goretooth",
                zhCN = "军官高图斯",
            },
            map = 1418,
            x = 5.81,
            y = 47.52,
        },
        finish = {
            kind = "npc",
            id = 4949,
            name = {
                enUS = "Thrall",
                zhCN = "萨尔",
            },
            map = 1454,
            x = 31.73,
            y = 37.82,
        },
        before = { 4903 },
        after = { 4974 },
        summary = {
            enUS = "Speak with Eitrigg in Orgrimmar. When you have discussed matters with Eitrigg, seek council from Thrall. You recall having seen Eitrigg in...",
            zhCN = "和奥格瑞玛的伊崔格谈一谈。讨论完毕后，咨询萨尔的意见。 你回忆起曾在萨尔的大厅中见过伊崔格。",
        },
    },
    [5243] = {
        name = {
            enUS = "Houses of the Holy",
            zhCN = "神圣之屋",
        },
        level = 60,
        min = 55,
        instances = { "stratholme" },
        sectionSlugs = { "service-gate", "main-gate" },
        start = {
            kind = "npc",
            id = 11036,
            name = {
                enUS = "Leonid Barthalomew the Revered",
                zhCN = "莱尼德·巴萨罗梅",
            },
            map = 1423,
            x = 71.89,
            y = 48.29,
        },
        finish = {
            kind = "npc",
            id = 11036,
            name = {
                enUS = "Leonid Barthalomew the Revered",
                zhCN = "莱尼德·巴萨罗梅",
            },
            map = 1423,
            x = 71.89,
            y = 48.29,
        },
        summary = {
            enUS = "Travel to Stratholme, in the north. Search the supply crates that litter the city and recover 5 Stratholme Holy Water. Return to Leonid...",
            zhCN = "到北方的斯坦索姆去，寻找散落在城市中的补给箱，并收集5瓶斯坦索姆圣水。当你找到足够的圣水之后就回去向莱尼德·巴萨罗梅复命。",
        },
        rewards = {
            xp = 14520,
            money = 18000,
            items = {
                {
                    id = 3928,
                    count = 1,
                },
                {
                    id = 6149,
                    count = 1,
                },
            },
            choices = {
                {
                    id = 13216,
                    count = 1,
                },
                {
                    id = 13217,
                    count = 1,
                },
            },
        },
    },
    [5213] = {
        name = {
            enUS = "The Active Agent",
            zhCN = "活跃的探子",
        },
        level = 60,
        min = 55,
        instances = { "stratholme" },
        sectionSlugs = { "service-gate", "main-gate" },
        start = {
            kind = "npc",
            id = 11035,
            name = {
                enUS = "Betina Bigglezink",
                zhCN = "贝蒂娜·比格辛克",
            },
            map = 1423,
            x = 71.66,
            y = 49.94,
        },
        finish = {
            kind = "npc",
            id = 11035,
            name = {
                enUS = "Betina Bigglezink",
                zhCN = "贝蒂娜·比格辛克",
            },
            map = 1423,
            x = 71.66,
            y = 49.94,
        },
        before = { 5212 },
        summary = {
            enUS = "Travel to Stratholme and search the ziggurats. Find and return new Scourge Data to Betina Bigglezink.",
            zhCN = "到斯坦索姆去探索那里的通灵塔。找到新的天灾军团档案，把它交给贝蒂娜·比格辛克。",
        },
        rewards = {
            xp = 6600,
            choices = {
                {
                    id = 13209,
                    count = 1,
                },
                {
                    id = 19812,
                    count = 1,
                },
            },
        },
    },
    [5251] = {
        name = {
            enUS = "The Archivist",
            zhCN = "档案管理员",
        },
        level = 60,
        min = 55,
        instances = { "stratholme" },
        sectionSlugs = { "service-gate", "main-gate" },
        start = {
            kind = "npc",
            id = 11039,
            name = {
                enUS = "Duke Nicholas Zverenhoff",
                zhCN = "尼古拉斯·瑟伦霍夫公爵",
            },
            map = 1423,
            x = 71.63,
            y = 50.09,
        },
        finish = {
            kind = "npc",
            id = 11039,
            name = {
                enUS = "Duke Nicholas Zverenhoff",
                zhCN = "尼古拉斯·瑟伦霍夫公爵",
            },
            map = 1423,
            x = 71.63,
            y = 50.09,
        },
        after = { 5262, 5263, 5264, 5265 },
        summary = {
            enUS = "Travel to Stratholme and find Archivist Galford of the Scarlet Crusade. Destroy him and burn down the Scarlet Archive.",
            zhCN = "在斯坦索姆城中找到血色十字军的档案管理员加尔福特，杀掉他，然后烧毁血色十字军档案。",
        },
        rewards = {
            xp = 8300,
            money = 18000,
        },
    },
    [5212] = {
        name = {
            enUS = "The Flesh Does Not Lie",
            zhCN = "血肉不会撒谎",
        },
        level = 60,
        min = 55,
        instances = { "stratholme" },
        sectionSlugs = { "service-gate", "main-gate" },
        start = {
            kind = "npc",
            id = 11035,
            name = {
                enUS = "Betina Bigglezink",
                zhCN = "贝蒂娜·比格辛克",
            },
            map = 1423,
            x = 71.66,
            y = 49.94,
        },
        finish = {
            kind = "npc",
            id = 11035,
            name = {
                enUS = "Betina Bigglezink",
                zhCN = "贝蒂娜·比格辛克",
            },
            map = 1423,
            x = 71.66,
            y = 49.94,
        },
        after = { 5213 },
        summary = {
            enUS = "Recover 10 Plagued Flesh Samples from Stratholme and return them to Betina Bigglezink. You suspect that any creature in Stratholme would...",
            zhCN = "从斯坦索姆找回20个瘟疫肉块，并把它们交给贝蒂娜·比格辛克。你觉得斯坦索姆中的生灵都不大可能长着肉……",
        },
        rewards = {
            xp = 6600,
            money = 18000,
        },
    },
    [5214] = {
        name = {
            enUS = "The Great Ezra Grimm",
            zhCN = "了不起的艾兹拉·格里姆",
        },
        level = 60,
        min = 55,
        instances = { "stratholme" },
        sectionSlugs = { "service-gate", "main-gate" },
        start = {
            kind = "npc",
            id = 11033,
            name = {
                enUS = "Smokey LaRue",
                zhCN = "烟鬼拉鲁恩",
            },
            map = 1423,
            x = 70.88,
            y = 48.43,
        },
        finish = {
            kind = "npc",
            id = 11033,
            name = {
                enUS = "Smokey LaRue",
                zhCN = "烟鬼拉鲁恩",
            },
            map = 1423,
            x = 70.88,
            y = 48.43,
        },
        summary = {
            enUS = "Find Fras Siabi's smoke shop in Stratholme and recover a box of Siabi's Premium Tobacco. Return to Smokey LaRue when the job is done.",
            zhCN = "找到艾兹拉·格里姆在斯坦索姆的烟草店，并从中找回一盒格里姆的优质香烟，把它交给烟鬼拉鲁恩。",
        },
        rewards = {
            xp = 17430,
            items = {
                {
                    id = 13171,
                    count = 1,
                },
            },
        },
    },
    [5281] = {
        name = {
            enUS = "The Restless Souls (5281)",
            zhCN = "永不安息的灵魂",
        },
        level = 60,
        min = 55,
        instances = { "stratholme" },
        sectionSlugs = { "unassigned" },
        start = {
            kind = "npc",
            id = 11038,
            name = {
                enUS = "Caretaker Alen",
                zhCN = "护理者奥林",
            },
            map = 1423,
            x = 69.93,
            y = 53.72,
        },
        finish = {
            kind = "npc",
            id = 11140,
            name = {
                enUS = "Egan",
                zhCN = "埃根",
            },
            map = 1423,
            x = 11.36,
            y = 26.6,
        },
        after = { 5282 },
        summary = {
            enUS = "Find Egan. You only know that he was last seen around Stratholme.",
            zhCN = "找到埃根。你只知道他在斯坦索姆附近。",
        },
    },
    [5282] = {
        name = {
            enUS = "The Restless Souls (5282)",
            zhCN = "永不安息的灵魂",
        },
        level = 60,
        min = 55,
        instances = { "stratholme" },
        sectionSlugs = { "service-gate", "main-gate" },
        start = {
            kind = "npc",
            id = 11140,
            name = {
                enUS = "Egan",
                zhCN = "埃根",
            },
            map = 1423,
            x = 11.36,
            y = 26.6,
        },
        finish = {
            kind = "npc",
            id = 11140,
            name = {
                enUS = "Egan",
                zhCN = "埃根",
            },
            map = 1423,
            x = 11.36,
            y = 26.6,
        },
        before = { 5281 },
        summary = {
            enUS = "Use Egan's Blaster on the ghostly and spectral citizens of Stratholme. When the restless souls break free from their ghostly shells,...",
            zhCN = "对斯坦索姆城中的鬼魂使用埃根的冲击器。当那些永不安息的灵魂挣脱他们的外壳时，再次使用埃根的冲击器——他们就可以获得自由了！ 解放15个永不安息的灵魂，然后回到埃根那里去。",
        },
        rewards = {
            xp = 17430,
            money = 18000,
            items = {
                {
                    id = 13315,
                    count = 1,
                },
            },
        },
    },
    [5262] = {
        name = {
            enUS = "The Truth Comes Crashing Down",
            zhCN = "可怕的真相",
        },
        level = 60,
        min = 55,
        instances = { "stratholme" },
        sectionSlugs = { "service-gate", "main-gate" },
        start = {
            kind = "item",
            id = 13250,
            name = {
                enUS = "Head of Balnazzar",
                zhCN = "巴纳扎尔的头颅",
            },
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 11039,
            name = {
                enUS = "Duke Nicholas Zverenhoff",
                zhCN = "尼古拉斯·瑟伦霍夫公爵",
            },
            map = 1423,
            x = 71.63,
            y = 50.09,
        },
        before = { 5251 },
        after = { 5263, 5264, 5265 },
        summary = {
            enUS = "Take the Head of Balnazzar to Duke Nicholas Zverenhoff in the Eastern Plaguelands.",
            zhCN = "将巴纳扎尔的头颅交给东瘟疫之地的尼古拉斯·瑟伦霍夫公爵。",
        },
        rewards = {
            xp = 8300,
        },
    },
    [1475] = {
        name = {
            enUS = "Into The Temple of Atal'Hakkar",
            zhCN = "进入阿塔哈卡神庙",
        },
        level = 50,
        min = 41,
        faction = "A",
        instances = { "temple-of-atalhakkar" },
        start = {
            kind = "npc",
            id = 5384,
            name = {
                enUS = "Brohann Caskbelly",
                zhCN = "布罗哈恩·铁桶",
            },
            map = 1453,
            x = 70.2,
            y = 40.7,
        },
        finish = {
            kind = "npc",
            id = 5384,
            name = {
                enUS = "Brohann Caskbelly",
                zhCN = "布罗哈恩·铁桶",
            },
            map = 1453,
            x = 70.2,
            y = 40.7,
        },
        before = { 1448, 1449, 1450, 1451, 1452, 1469 },
        summary = {
            enUS = "Gather 10 Atal'ai Tablets for Brohann Caskbelly in Stormwind.",
            zhCN = "为暴风城的布罗哈恩·铁桶收集10块阿塔莱石板。",
        },
        rewards = {
            xp = 13845,
            items = {
                {
                    id = 1490,
                    count = 1,
                },
            },
        },
    },
    [4787] = {
        name = {
            enUS = "The Ancient Egg",
            zhCN = "远古之卵",
        },
        level = 50,
        min = 40,
        instances = { "temple-of-atalhakkar" },
        start = {
            kind = "npc",
            id = 8579,
            name = {
                enUS = "Yeh'kinya",
                zhCN = "叶基亚",
            },
            map = 1446,
            x = 66.99,
            y = 22.36,
        },
        finish = {
            kind = "npc",
            id = 8579,
            name = {
                enUS = "Yeh'kinya",
                zhCN = "叶基亚",
            },
            map = 1446,
            x = 66.99,
            y = 22.36,
        },
        before = { 3527 },
        after = { 4788, 3528 },
        summary = {
            enUS = "Bring the Ancient Egg to Yeh'kinya in Tanaris.",
            zhCN = "将远古之卵交给塔纳利斯的叶基亚。",
        },
    },
    [1445] = {
        name = {
            enUS = "The Temple of Atal'Hakkar",
            zhCN = "阿塔哈卡神庙",
        },
        level = 50,
        min = 38,
        faction = "H",
        instances = { "temple-of-atalhakkar" },
        start = {
            kind = "npc",
            id = 1443,
            name = {
                enUS = "Fel'zerul",
                zhCN = "费泽鲁尔",
            },
            map = 1435,
            x = 47.93,
            y = 54.78,
        },
        finish = {
            kind = "npc",
            id = 1443,
            name = {
                enUS = "Fel'zerul",
                zhCN = "费泽鲁尔",
            },
            map = 1435,
            x = 47.93,
            y = 54.78,
        },
        before = { 1424, 1429, 1444 },
        summary = {
            enUS = "Collect 20 Fetishes of Hakkar and bring them to Fel'Zerul in Stonard.",
            zhCN = "收集20个哈卡神像，把它们带给斯通纳德的费泽鲁尔。",
        },
        rewards = {
            xp = 10620,
            items = {
                {
                    id = 1490,
                    count = 1,
                },
            },
        },
    },
    [3446] = {
        name = {
            enUS = "Into the Depths",
            zhCN = "深入神庙",
        },
        level = 51,
        min = 46,
        instances = { "temple-of-atalhakkar" },
        start = {
            kind = "npc",
            id = 7771,
            name = {
                enUS = "Marvon Rivetseeker",
                zhCN = "玛尔冯·瑞文斯克",
            },
            map = 1446,
            x = 52.71,
            y = 45.92,
        },
        finish = {
            kind = "object",
            id = 148836,
            name = {
                enUS = "Altar of Hakkar",
                zhCN = "哈卡祭坛",
            },
        },
        before = { 3444 },
        after = { 3447 },
        summary = {
            enUS = "Find the Altar of Hakkar in the Sunken Temple in Swamp of Sorrows.",
            zhCN = "在悲伤沼泽沉没的神庙中找到哈卡祭坛。",
        },
        rewards = {
            xp = 4900,
        },
    },
    [3447] = {
        name = {
            enUS = "Secret of the Circle",
            zhCN = "雕像群的秘密",
        },
        level = 51,
        min = 46,
        instances = { "temple-of-atalhakkar" },
        start = {
            kind = "npc",
            id = 7771,
            name = {
                enUS = "Marvon Rivetseeker",
                zhCN = "玛尔冯·瑞文斯克",
            },
            map = 1446,
            x = 52.71,
            y = 45.92,
        },
        finish = {
            kind = "object",
            id = 148838,
            name = {
                enUS = "Idol of Hakkar",
                zhCN = "哈卡神像",
            },
        },
        before = { 3444, 3446 },
        summary = {
            enUS = "Travel into the Sunken Temple and discover the secret hidden in the circle of statues.",
            zhCN = "到沉没的神庙去，揭开雕像群中隐藏的秘密。",
        },
        rewards = {
            xp = 11895,
            items = {
                {
                    id = 10773,
                    count = 1,
                },
            },
        },
    },
    [4143] = {
        name = {
            enUS = "Haze of Evil",
            zhCN = "邪恶之雾",
        },
        level = 52,
        min = 47,
        faction = "A",
        instances = { "temple-of-atalhakkar" },
        start = {
            kind = "npc",
            id = 7775,
            name = {
                enUS = "Gregan Brewspewer",
                zhCN = "格雷甘·山酒",
            },
            map = 1444,
            x = 45.12,
            y = 25.57,
        },
        finish = {
            kind = "npc",
            id = 9119,
            name = {
                enUS = "Muigin",
                zhCN = "穆尔金",
            },
            map = 1449,
            x = 42.94,
            y = 9.64,
        },
        before = { 4141, 4142 },
        after = { 4144 },
        summary = {
            enUS = "Collect 5 samples of Atal'ai Haze, then return to Muigin in Un'Goro Crater.",
            zhCN = "收集5份阿塔莱之雾的样本，然后向安戈洛环形山的穆尔金复命。",
        },
        rewards = {
            xp = 9950,
        },
    },
    [4146] = {
        name = {
            enUS = "Zapper Fuel",
            zhCN = "除草器的燃料",
        },
        level = 52,
        min = 47,
        faction = "H",
        instances = { "temple-of-atalhakkar" },
        start = {
            kind = "npc",
            id = 8496,
            name = {
                enUS = "Liv Rizzlefix",
                zhCN = "莉芙·雷兹菲克斯",
            },
            map = 1413,
            x = 62.45,
            y = 38.73,
        },
        finish = {
            kind = "npc",
            id = 9118,
            name = {
                enUS = "Larion",
                zhCN = "拉瑞安",
            },
            map = 1449,
            x = 45.54,
            y = 8.72,
        },
        before = { 4145, 4147 },
        summary = {
            enUS = "Deliver the Unloaded Zapper and 5 samples of Atal'ai Haze to Larion in Marshal's Refuge.",
            zhCN = "收集5份阿塔莱之雾的样本，然后将它们送到马绍尔营地的拉瑞安那里。",
        },
        rewards = {
            xp = 5100,
        },
    },
    [1446] = {
        name = {
            enUS = "Jammal'an the Prophet",
            zhCN = "预言者迦玛兰",
        },
        level = 53,
        min = 38,
        instances = { "temple-of-atalhakkar" },
        start = {
            kind = "npc",
            id = 5598,
            name = {
                enUS = "Atal'ai Exile",
                zhCN = "阿塔莱流放者",
            },
            map = 1425,
            x = 33.75,
            y = 75.21,
        },
        finish = {
            kind = "npc",
            id = 5598,
            name = {
                enUS = "Atal'ai Exile",
                zhCN = "阿塔莱流放者",
            },
            map = 1425,
            x = 33.75,
            y = 75.21,
        },
        summary = {
            enUS = "The Atal'ai Exile in The Hinterlands wants the Head of Jammal'an.",
            zhCN = "辛特兰的阿塔莱流放者要你给他带回迦玛兰的头。",
        },
        rewards = {
            xp = 12773,
            choices = {
                {
                    id = 11123,
                    count = 1,
                },
                {
                    id = 11124,
                    count = 1,
                },
                {
                    id = 270115,
                    count = 1,
                },
            },
        },
    },
    [3528] = {
        name = {
            enUS = "The God Hakkar",
            zhCN = "神灵哈卡",
        },
        level = 53,
        min = 40,
        instances = { "temple-of-atalhakkar" },
        start = {
            kind = "npc",
            id = 8579,
            name = {
                enUS = "Yeh'kinya",
                zhCN = "叶基亚",
            },
            map = 1446,
            x = 66.99,
            y = 22.36,
        },
        finish = {
            kind = "npc",
            id = 8579,
            name = {
                enUS = "Yeh'kinya",
                zhCN = "叶基亚",
            },
            map = 1446,
            x = 66.99,
            y = 22.36,
        },
        before = { 3520, 3527, 4787 },
        after = { 5065, 4788, 8181, 8182 },
        summary = {
            enUS = "Bring the Filled Egg of Hakkar to Yeh'kinya in Tanaris.",
            zhCN = "将装满的哈卡之卵交给塔纳利斯的叶基亚。",
        },
        rewards = {
            xp = 15405,
            money = 24000,
            choices = {
                {
                    id = 10749,
                    count = 1,
                },
                {
                    id = 10750,
                    count = 1,
                },
                {
                    id = 10751,
                    count = 1,
                },
                {
                    id = 270117,
                    count = 1,
                },
            },
        },
    },
    [3373] = {
        name = {
            enUS = "The Essence of Eranikus (3373)",
            zhCN = "伊兰尼库斯精华",
        },
        level = 55,
        min = 48,
        instances = { "temple-of-atalhakkar" },
        start = {
            kind = "item",
            id = 10454,
            name = {
                enUS = "Essence of Eranikus",
                zhCN = "伊兰尼库斯精华",
            },
        },
        inside = true,
        finish = {
            kind = "object",
            id = 148512,
            name = {
                enUS = "Essence Font",
                zhCN = "精华之泉",
            },
        },
        after = { 3374, 3512 },
        summary = {
            enUS = "Place the Essence of Eranikus in the Essence Font located in this lair in the Sunken Temple.",
            zhCN = "把伊兰尼库斯精华放在精华之泉里，精华之泉就在沉没的神庙中，伊兰尼库斯的巢穴里。",
        },
        rewards = {
            xp = 5460,
            items = {
                {
                    id = 10455,
                    count = 1,
                },
            },
        },
    },
    [3374] = {
        name = {
            enUS = "The Essence of Eranikus (3374)",
            zhCN = "伊兰尼库斯精华",
        },
        level = 55,
        min = 48,
        instances = { "temple-of-atalhakkar" },
        start = {
            kind = "item",
            id = 10589,
            name = {
                enUS = "Oathstone of Ysera's Dragonflight",
                zhCN = "伊瑟拉巨龙军团的誓言石",
            },
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 5353,
            name = {
                enUS = "Itharius",
                zhCN = "伊萨里奥斯",
            },
            map = 1435,
            x = 13.67,
            y = 71.72,
        },
        before = { 3373 },
        summary = {
            enUS = "Bring the Oathstone of Ysera's Dragonflight and the Chained Essence of Eranikus to Itharius in the Swamp of Sorrows. It is there...",
            zhCN = "把伊瑟拉巨龙军团的誓言石和被禁锢的伊兰尼库斯精华交给悲伤沼泽的伊萨里奥斯。在那里你可以决定是否要帮助伊瑟拉的绿龙军团。",
        },
    },
    [720] = {
        name = {
            enUS = "A Sign of Hope (720)",
            zhCN = "一线希望",
        },
        level = 35,
        min = 35,
        faction = "A",
        instances = { "uldaman" },
        start = {
            kind = "object",
            id = 2868,
            name = {
                enUS = "Crumpled Map",
                zhCN = "弄皱的地图",
            },
            map = 1418,
            x = 53.03,
            y = 33.94,
        },
        finish = {
            kind = "npc",
            id = 2910,
            name = {
                enUS = "Prospector Ryedol",
                zhCN = "勘察员雷杜尔",
            },
            map = 1418,
            x = 53.42,
            y = 43.39,
        },
        after = { 721, 722, 1139 },
        summary = {
            enUS = "Find Prospector Ryedol and let him know Hammertoe Grez is alive.",
            zhCN = "找到勘察员雷杜尔，告诉他铁趾格雷兹还活着。",
        },
    },
    [721] = {
        name = {
            enUS = "A Sign of Hope (721)",
            zhCN = "一线希望",
        },
        level = 35,
        min = 35,
        faction = "A",
        instances = { "uldaman" },
        start = {
            kind = "npc",
            id = 2910,
            name = {
                enUS = "Prospector Ryedol",
                zhCN = "勘察员雷杜尔",
            },
            map = 1418,
            x = 53.42,
            y = 43.39,
        },
        finish = {
            kind = "npc",
            id = 2909,
            name = {
                enUS = "Hammertoe Grez",
                zhCN = "铁趾格雷兹",
            },
            map = 1418,
            x = 37.9,
            y = 10.59,
        },
        before = { 720 },
        after = { 722, 723, 724, 725, 1139 },
        summary = {
            enUS = "Find Hammertoe Grez in Uldaman.",
            zhCN = "在奥达曼找到铁趾格雷兹。",
        },
        rewards = {
            xp = 4800,
        },
    },
    [2418] = {
        name = {
            enUS = "Power Stones",
            zhCN = "能量石",
        },
        level = 36,
        min = 30,
        instances = { "uldaman" },
        start = {
            kind = "npc",
            id = 2817,
            name = {
                enUS = "Rigglefuzz",
                zhCN = "里格弗兹",
            },
            map = 1418,
            x = 42.39,
            y = 52.93,
        },
        finish = {
            kind = "npc",
            id = 2817,
            name = {
                enUS = "Rigglefuzz",
                zhCN = "里格弗兹",
            },
            map = 1418,
            x = 42.39,
            y = 52.93,
        },
        summary = {
            enUS = "Bring 8 Dentrium Power Stones and 8 An'Alleum Power Stones to Rigglefuzz in the Badlands.",
            zhCN = "给荒芜之地的里格弗兹带去8块德提亚姆能量石和8块安纳洛姆能量石。",
        },
        rewards = {
            xp = 3500,
            choices = {
                {
                    id = 9522,
                    count = 1,
                },
                {
                    id = 10358,
                    count = 1,
                },
                {
                    id = 10359,
                    count = 1,
                },
                {
                    id = 270055,
                    count = 1,
                },
            },
        },
    },
    [707] = {
        name = {
            enUS = "Ironband Wants You!",
            zhCN = "铁环挖掘场需要你！",
        },
        level = 37,
        min = 30,
        faction = "A",
        instances = { "uldaman" },
        start = {
            kind = "npc",
            id = 1356,
            name = {
                enUS = "Prospector Stormpike",
                zhCN = "勘察员塔伯斯·雷矛",
            },
            map = 1455,
            x = 74.64,
            y = 11.74,
        },
        finish = {
            kind = "npc",
            id = 1344,
            name = {
                enUS = "Prospector Ironband",
                zhCN = "勘察员基恩萨·铁环",
            },
            map = 1432,
            x = 65.93,
            y = 65.62,
        },
        after = { 704, 738 },
        summary = {
            enUS = "Speak with Prospector Ironband at Ironband's Excavation Site in Loch Modan.",
            zhCN = "和洛克莫丹铁环挖掘场的勘察员基恩萨·铁环谈一谈。",
        },
    },
    [704] = {
        name = {
            enUS = "Agmond's Fate",
            zhCN = "阿戈莫德的命运",
        },
        level = 38,
        min = 30,
        faction = "A",
        instances = { "uldaman" },
        start = {
            kind = "npc",
            id = 1344,
            name = {
                enUS = "Prospector Ironband",
                zhCN = "勘察员基恩萨·铁环",
            },
            map = 1432,
            x = 65.93,
            y = 65.62,
        },
        finish = {
            kind = "npc",
            id = 1344,
            name = {
                enUS = "Prospector Ironband",
                zhCN = "勘察员基恩萨·铁环",
            },
            map = 1432,
            x = 65.93,
            y = 65.62,
        },
        before = { 707, 738, 739 },
        summary = {
            enUS = "Bring 4 Carved Stone Urns to Prospector Ironband in Loch Modan.",
            zhCN = "收集4个雕纹石罐，把它们交给洛克莫丹的勘察员基恩萨·铁环。",
        },
        rewards = {
            xp = 4988,
            choices = {
                {
                    id = 4980,
                    count = 1,
                },
                {
                    id = 270059,
                    count = 1,
                },
                {
                    id = 270060,
                    count = 1,
                },
            },
        },
    },
    [738] = {
        name = {
            enUS = "Find Agmond",
            zhCN = "寻找阿戈莫德",
        },
        level = 38,
        min = 30,
        faction = "A",
        instances = { "uldaman" },
        start = {
            kind = "npc",
            id = 1344,
            name = {
                enUS = "Prospector Ironband",
                zhCN = "勘察员基恩萨·铁环",
            },
            map = 1432,
            x = 65.93,
            y = 65.62,
        },
        finish = {
            kind = "object",
            id = 2875,
            name = {
                enUS = "Battered Dwarven Skeleton",
                zhCN = "残破的矮人骸骨",
            },
            map = 1418,
            x = 50.89,
            y = 62.4,
        },
        before = { 707 },
        after = { 704, 739 },
        summary = {
            enUS = "Find Agmond.",
            zhCN = "找到阿戈莫德。",
        },
        rewards = {
            xp = 1450,
            money = 400,
            items = {
                {
                    id = 4982,
                    count = 1,
                },
                {
                    id = 1529,
                    count = 1,
                },
                {
                    id = 2776,
                    count = 1,
                },
            },
        },
    },
    [722] = {
        name = {
            enUS = "Amulet of Secrets",
            zhCN = "铁趾的护符",
        },
        level = 40,
        min = 35,
        faction = "A",
        instances = { "uldaman" },
        start = {
            kind = "npc",
            id = 2909,
            name = {
                enUS = "Hammertoe Grez",
                zhCN = "铁趾格雷兹",
            },
            map = 1418,
            x = 37.9,
            y = 10.59,
        },
        finish = {
            kind = "npc",
            id = 2909,
            name = {
                enUS = "Hammertoe Grez",
                zhCN = "铁趾格雷兹",
            },
            map = 1418,
            x = 37.9,
            y = 10.59,
        },
        before = { 720, 721 },
        after = { 723, 724, 725, 726, 1139 },
        summary = {
            enUS = "Find Hammertoe's Amulet and return it to him in Uldaman.",
            zhCN = "找到铁趾的护符，把它交给奥达曼的铁趾。",
        },
        rewards = {
            xp = 3150,
        },
    },
    [1956] = {
        name = {
            enUS = "Power in Uldaman",
            zhCN = "奥达曼的能量源",
        },
        level = 40,
        min = 35,
        instances = { "uldaman" },
        classes = { "MAGE" },
        start = {
            kind = "npc",
            id = 6546,
            name = {
                enUS = "Tabetha",
                zhCN = "塔贝萨",
            },
            map = 1445,
            x = 46.06,
            y = 57.09,
        },
        finish = {
            kind = "npc",
            id = 6546,
            name = {
                enUS = "Tabetha",
                zhCN = "塔贝萨",
            },
            map = 1445,
            x = 46.06,
            y = 57.09,
        },
        before = { 1953, 1954, 1955 },
        after = { 1957, 1958 },
        summary = {
            enUS = "Retrieve an Obsidian Power Source and bring it to Tabetha in Dustwallow Marsh.",
            zhCN = "找到一个黑曜石能量源，将其交给尘泥沼泽的塔贝萨。",
        },
        rewards = {
            xp = 7800,
        },
    },
    [723] = {
        name = {
            enUS = "Prospect of Faith (723)",
            zhCN = "铁趾的遗愿",
        },
        level = 40,
        min = 35,
        faction = "A",
        instances = { "uldaman" },
        start = {
            kind = "npc",
            id = 2909,
            name = {
                enUS = "Hammertoe Grez",
                zhCN = "铁趾格雷兹",
            },
            map = 1418,
            x = 37.9,
            y = 10.59,
        },
        finish = {
            kind = "npc",
            id = 2910,
            name = {
                enUS = "Prospector Ryedol",
                zhCN = "勘察员雷杜尔",
            },
            map = 1418,
            x = 53.42,
            y = 43.39,
        },
        before = { 722 },
        after = { 724, 1139 },
        summary = {
            enUS = "Take Hammertoe's Amulet to Prospector Ryedol in the Badlands.",
            zhCN = "把铁趾的护符交给荒芜之地的勘察员雷杜恩。",
        },
    },
    [724] = {
        name = {
            enUS = "Prospect of Faith (724)",
            zhCN = "铁趾的遗愿",
        },
        level = 40,
        min = 35,
        faction = "A",
        instances = { "uldaman" },
        start = {
            kind = "npc",
            id = 2910,
            name = {
                enUS = "Prospector Ryedol",
                zhCN = "勘察员雷杜尔",
            },
            map = 1418,
            x = 53.42,
            y = 43.39,
        },
        finish = {
            kind = "npc",
            id = 2916,
            name = {
                enUS = "Historian Karnik",
                zhCN = "史学家卡尼克",
            },
            map = 1455,
            x = 77.54,
            y = 11.82,
        },
        before = { 723 },
        after = { 1139 },
        summary = {
            enUS = "Take Hammertoe's Amulet to Historian Karnik in Ironforge.",
            zhCN = "把铁趾的护符交给铁炉堡的史学家卡尼克。",
        },
    },
    [709] = {
        name = {
            enUS = "Solution to Doom",
            zhCN = "化解灾难",
        },
        level = 40,
        min = 30,
        instances = { "uldaman" },
        start = {
            kind = "npc",
            id = 2785,
            name = {
                enUS = "Theldurin the Lost",
                zhCN = "迷失者塞尔杜林",
            },
            map = 1418,
            x = 51.39,
            y = 76.87,
        },
        finish = {
            kind = "npc",
            id = 2785,
            name = {
                enUS = "Theldurin the Lost",
                zhCN = "迷失者塞尔杜林",
            },
            map = 1418,
            x = 51.39,
            y = 76.87,
        },
        after = { 727, 728 },
        summary = {
            enUS = "Bring the Tablet of Ryun'eh to Theldurin the Lost.",
            zhCN = "把雷乌纳石板带给迷失者塞尔杜林。",
        },
        rewards = {
            xp = 6143,
            choices = {
                {
                    id = 4746,
                    count = 1,
                },
                {
                    id = 270074,
                    count = 1,
                },
                {
                    id = 270075,
                    count = 1,
                },
            },
        },
    },
    [2240] = {
        name = {
            enUS = "The Hidden Chamber",
            zhCN = "密室",
        },
        level = 40,
        min = 35,
        faction = "A",
        instances = { "uldaman" },
        start = {
            kind = "npc",
            id = 6906,
            name = {
                enUS = "Baelog",
                zhCN = "巴尔洛戈",
            },
            map = 1337,
            x = 65.1,
            y = 94.4,
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 1356,
            name = {
                enUS = "Prospector Stormpike",
                zhCN = "勘察员塔伯斯·雷矛",
            },
            map = 1455,
            x = 74.64,
            y = 11.74,
        },
        before = { 2398 },
        summary = {
            enUS = "Read Baelog's Journal, explore the hidden chamber, then report to Prospector Stormpike.",
            zhCN = "阅读巴尔洛戈的日记，探索密室，然后向铁炉堡的勘察员塔伯斯·雷矛汇报。",
        },
        rewards = {
            xp = 6825,
            choices = {
                {
                    id = 9626,
                    count = 1,
                },
                {
                    id = 9627,
                    count = 1,
                },
                {
                    id = 270078,
                    count = 1,
                },
            },
        },
    },
    [2398] = {
        name = {
            enUS = "The Lost Dwarves",
            zhCN = "失踪的矮人",
        },
        level = 40,
        min = 35,
        faction = "A",
        instances = { "uldaman" },
        start = {
            kind = "npc",
            id = 1356,
            name = {
                enUS = "Prospector Stormpike",
                zhCN = "勘察员塔伯斯·雷矛",
            },
            map = 1455,
            x = 74.64,
            y = 11.74,
        },
        finish = {
            kind = "npc",
            id = 6906,
            name = {
                enUS = "Baelog",
                zhCN = "巴尔洛戈",
            },
        },
        after = { 2240 },
        summary = {
            enUS = "Find Baelog in Uldaman.",
            zhCN = "在奥达曼找到巴尔洛戈。",
        },
        rewards = {
            xp = 550,
        },
    },
    [2199] = {
        name = {
            enUS = "Lore for a Price",
            zhCN = "昂贵的知识",
        },
        level = 41,
        min = 37,
        faction = "A",
        instances = { "uldaman" },
        start = {
            kind = "npc",
            id = 6826,
            name = {
                enUS = "Talvash del Kissel",
                zhCN = "塔瓦斯德·基瑟尔",
            },
            map = 1455,
            x = 36.38,
            y = 3.61,
        },
        finish = {
            kind = "npc",
            id = 6826,
            name = {
                enUS = "Talvash del Kissel",
                zhCN = "塔瓦斯德·基瑟尔",
            },
            map = 1455,
            x = 36.38,
            y = 3.61,
        },
        before = { 2198 },
        after = { 2200, 2201, 2204, 2361 },
        summary = {
            enUS = "Bring five silver bars to Talvash del Kissel in Ironforge.",
            zhCN = "给铁炉堡的塔瓦斯德·基瑟尔带去五块银锭。",
        },
        rewards = {
            xp = 2450,
        },
    },
    [2283] = {
        name = {
            enUS = "Necklace Recovery",
            zhCN = "搜寻项链",
        },
        level = 41,
        min = 37,
        faction = "H",
        instances = { "uldaman" },
        start = {
            kind = "npc",
            id = 6986,
            name = {
                enUS = "Dran Droffers",
                zhCN = "德兰·杜佛斯",
            },
            map = 1454,
            x = 59.49,
            y = 36.57,
        },
        finish = {
            kind = "npc",
            id = 6986,
            name = {
                enUS = "Dran Droffers",
                zhCN = "德兰·杜佛斯",
            },
            map = 1454,
            x = 59.49,
            y = 36.57,
        },
        after = { 2284, 2318, 2338, 2339 },
        summary = {
            enUS = "Look for a valuable necklace within the Uldaman dig site and bring it back to Dran Droffers in Orgrimmar. The necklace may be damaged.",
            zhCN = "在奥达曼挖掘场中寻找一条珍贵的项链，然后将其交给奥格瑞玛的德兰·杜佛斯。项链有可能已经损坏。",
        },
        rewards = {
            xp = 2450,
        },
    },
    [2284] = {
        name = {
            enUS = "Necklace Recovery, Take 2",
            zhCN = "搜寻项链，再来一次",
        },
        level = 41,
        min = 37,
        faction = "H",
        instances = { "uldaman" },
        start = {
            kind = "npc",
            id = 6986,
            name = {
                enUS = "Dran Droffers",
                zhCN = "德兰·杜佛斯",
            },
            map = 1454,
            x = 59.49,
            y = 36.57,
        },
        finish = {
            kind = "npc",
            id = 6912,
            name = {
                enUS = "Remains of a Paladin",
                zhCN = "圣骑士的遗体",
            },
        },
        before = { 2283 },
        after = { 2318, 2338, 2339, 2340 },
        summary = {
            enUS = "Find a clue as to the gems' whereabouts in the depths of Uldaman.",
            zhCN = "在奥达曼里找寻宝石的线索。",
        },
        rewards = {
            xp = 4800,
        },
    },
    [2198] = {
        name = {
            enUS = "The Shattered Necklace",
            zhCN = "破碎的项链",
        },
        level = 41,
        min = 37,
        faction = "A",
        instances = { "uldaman" },
        start = {
            kind = "item",
            id = 7666,
            name = {
                enUS = "Shattered Necklace",
                zhCN = "破碎的项链",
            },
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 6826,
            name = {
                enUS = "Talvash del Kissel",
                zhCN = "塔瓦斯德·基瑟尔",
            },
            map = 1455,
            x = 36.38,
            y = 3.61,
        },
        after = { 2199, 2200, 2201, 2204, 2361 },
        summary = {
            enUS = "Search for the original creator of the shattered necklace to learn of its potential value.",
            zhCN = "找到破碎的项链的来源，从而了解其潜在的价值。",
        },
        rewards = {
            xp = 3300,
        },
    },
    [2200] = {
        name = {
            enUS = "Back to Uldaman",
            zhCN = "回到奥达曼",
        },
        level = 42,
        min = 37,
        faction = "A",
        instances = { "uldaman" },
        start = {
            kind = "npc",
            id = 6826,
            name = {
                enUS = "Talvash del Kissel",
                zhCN = "塔瓦斯德·基瑟尔",
            },
            map = 1455,
            x = 36.38,
            y = 3.61,
        },
        finish = {
            kind = "npc",
            id = 6912,
            name = {
                enUS = "Remains of a Paladin",
                zhCN = "圣骑士的遗体",
            },
        },
        before = { 2198, 2199 },
        after = { 2201, 2204, 2361 },
        summary = {
            enUS = "Search for clues as to the current disposition of Talvash's necklace within Uldaman. The slain paladin he mentioned was the person who had it last.",
            zhCN = "去奥达曼寻找塔瓦斯的魔法项链，被杀的圣骑士是最后一个拿着它的人。",
        },
        rewards = {
            xp = 4450,
        },
    },
    [739] = {
        name = {
            enUS = "Murdaloc",
            zhCN = "莫达洛克",
        },
        level = 42,
        min = 30,
        faction = "A",
        instances = { "uldaman" },
        start = {
            kind = "object",
            id = 2875,
            name = {
                enUS = "Battered Dwarven Skeleton",
                zhCN = "残破的矮人骸骨",
            },
            map = 1418,
            x = 50.89,
            y = 62.4,
        },
        finish = {
            kind = "npc",
            id = 1344,
            name = {
                enUS = "Prospector Ironband",
                zhCN = "勘察员基恩萨·铁环",
            },
            map = 1432,
            x = 65.93,
            y = 65.62,
        },
        before = { 738 },
        after = { 704 },
        summary = {
            enUS = "Slay Agmond's killer, Murdaloc. Slay 12 Stonevault Bonesnappers. Report to Prospector Ironband in Loch Modan.",
            zhCN = "干掉杀害阿戈莫德的凶手：莫达洛克。 顺便杀掉12个石窟断骨者。 然后向洛克莫丹的勘察员基恩萨·铁环报告。",
        },
        rewards = {
            xp = 3450,
            items = {
                {
                    id = 4983,
                    count = 1,
                },
            },
        },
    },
    [2318] = {
        name = {
            enUS = "Translating the Journal (2318)",
            zhCN = "翻译日记",
        },
        level = 42,
        min = 37,
        faction = "H",
        instances = { "uldaman" },
        start = {
            kind = "npc",
            id = 6912,
            name = {
                enUS = "Remains of a Paladin",
                zhCN = "圣骑士的遗体",
            },
            map = 1337,
            x = 59,
            y = 63.6,
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 6868,
            name = {
                enUS = "Jarkal Mossmeld",
                zhCN = "加卡尔",
            },
            map = 1418,
            x = 2.42,
            y = 46.06,
        },
        before = { 2283, 2284 },
        after = { 2338, 2339, 2340, 2341 },
        summary = {
            enUS = "Find someone who can translate the paladin's journal. The closest location that might have someone is Kargath, in the Badlands.",
            zhCN = "在荒芜之地的卡加斯哨所里寻找一个可以帮你翻译圣骑士日记的人。",
        },
        rewards = {
            xp = 6750,
        },
    },
    [2338] = {
        name = {
            enUS = "Translating the Journal (2338)",
            zhCN = "翻译日记",
        },
        level = 42,
        min = 37,
        faction = "H",
        instances = { "uldaman" },
        start = {
            kind = "npc",
            id = 6868,
            name = {
                enUS = "Jarkal Mossmeld",
                zhCN = "加卡尔",
            },
            map = 1418,
            x = 2.42,
            y = 46.06,
        },
        finish = {
            kind = "npc",
            id = 6868,
            name = {
                enUS = "Jarkal Mossmeld",
                zhCN = "加卡尔",
            },
            map = 1418,
            x = 2.42,
            y = 46.06,
        },
        before = { 2283, 2284, 2318 },
        after = { 2339, 2340, 2341 },
        summary = {
            enUS = "Let Jarkal borrow the necklace. In exchange, he will translate the journal for you.",
            zhCN = "将项链借给加卡尔。作为交换，他将帮你翻译日记。",
        },
        rewards = {
            xp = 345,
        },
    },
    [17] = {
        name = {
            enUS = "Uldaman Reagent Run (17)",
            zhCN = "奥达曼的蘑菇",
        },
        level = 42,
        min = 38,
        faction = "A",
        instances = { "uldaman" },
        start = {
            kind = "npc",
            id = 1470,
            name = {
                enUS = "Ghak Healtouch",
                zhCN = "加克",
            },
            map = 1432,
            x = 37.07,
            y = 49.38,
        },
        finish = {
            kind = "npc",
            id = 1470,
            name = {
                enUS = "Ghak Healtouch",
                zhCN = "加克",
            },
            map = 1432,
            x = 37.07,
            y = 49.38,
        },
        before = { 2500 },
        summary = {
            enUS = "Bring 12 Magenta Fungus Caps to Ghak Healtouch in Thelsamar.",
            zhCN = "收集12颗紫色蘑菇，把它们交给塞尔萨玛的加克。",
        },
        rewards = {
            xp = 6038,
            money = 5500,
            items = {
                {
                    id = 250947,
                    count = 1,
                },
            },
            extraItems = {
                {
                    id = 9030,
                },
            },
        },
    },
    [2202] = {
        name = {
            enUS = "Uldaman Reagent Run (2202)",
            zhCN = "奥达曼的蘑菇",
        },
        level = 42,
        min = 36,
        faction = "H",
        instances = { "uldaman" },
        start = {
            kind = "npc",
            id = 6868,
            name = {
                enUS = "Jarkal Mossmeld",
                zhCN = "加卡尔",
            },
            map = 1418,
            x = 2.42,
            y = 46.06,
        },
        finish = {
            kind = "npc",
            id = 6868,
            name = {
                enUS = "Jarkal Mossmeld",
                zhCN = "加卡尔",
            },
            map = 1418,
            x = 2.42,
            y = 46.06,
        },
        before = { 2258 },
        after = { 2203 },
        summary = {
            enUS = "Bring 12 Magenta Fungus Caps to Jarkal Mossmeld in Kargath.",
            zhCN = "收集12颗紫色蘑菇，把它们交给卡加斯的加卡尔。",
        },
        rewards = {
            xp = 6728,
            money = 5500,
            items = {
                {
                    id = 250947,
                    count = 1,
                },
            },
            extraItems = {
                {
                    id = 9030,
                },
            },
        },
    },
    [2201] = {
        name = {
            enUS = "Find the Gems",
            zhCN = "寻找宝石",
        },
        level = 43,
        min = 37,
        faction = "A",
        instances = { "uldaman" },
        start = {
            kind = "npc",
            id = 6912,
            name = {
                enUS = "Remains of a Paladin",
                zhCN = "圣骑士的遗体",
            },
            map = 1337,
            x = 59,
            y = 63.6,
        },
        inside = true,
        finish = {
            kind = "object",
            id = 112877,
            name = {
                enUS = "Talvash's Scrying Bowl",
                zhCN = "塔瓦斯德的占卜之碗",
            },
        },
        before = { 2198, 2199, 2200 },
        after = { 2204, 2361 },
        summary = {
            enUS = "Find the ruby, sapphire, and topaz that are scattered throughout Uldaman. Once acquired, contact Talvash del Kissel remotely by using the Phial of...",
            zhCN = "在奥达曼寻找红宝石、蓝宝石和黄宝石的下落。找到它们之后，通过塔瓦斯德给你的占卜之瓶和他进行联系。",
        },
        rewards = {
            xp = 3600,
        },
    },
    [1360] = {
        name = {
            enUS = "Reclaimed Treasures (1360)",
            zhCN = "失而复得",
        },
        level = 43,
        min = 33,
        faction = "A",
        instances = { "uldaman" },
        start = {
            kind = "npc",
            id = 6294,
            name = {
                enUS = "Krom Stoutarm",
                zhCN = "克罗姆·粗臂",
            },
            map = 1455,
            x = 74.19,
            y = 9.39,
        },
        finish = {
            kind = "npc",
            id = 6294,
            name = {
                enUS = "Krom Stoutarm",
                zhCN = "克罗姆·粗臂",
            },
            map = 1455,
            x = 74.19,
            y = 9.39,
        },
        summary = {
            enUS = "Get Krom Stoutarm's treasured possession from his chest in the North Common Hall of Uldaman, and bring it to him in Ironforge.",
            zhCN = "到奥达曼的北部大厅去找到克罗姆·粗臂的箱子，从里面拿出他的宝贵财产，然后回到铁炉堡把东西交给他。",
        },
        rewards = {
            xp = 3600,
            money = 6000,
        },
    },
    [2342] = {
        name = {
            enUS = "Reclaimed Treasures (2342)",
            zhCN = "寻找宝物",
        },
        level = 43,
        min = 33,
        faction = "H",
        instances = { "uldaman" },
        start = {
            kind = "npc",
            id = 5651,
            name = {
                enUS = "Patrick Garrett",
                zhCN = "帕特里克·加瑞特",
            },
            map = 1458,
            x = 62.32,
            y = 48.61,
        },
        finish = {
            kind = "npc",
            id = 5651,
            name = {
                enUS = "Patrick Garrett",
                zhCN = "帕特里克·加瑞特",
            },
            map = 1458,
            x = 62.32,
            y = 48.61,
        },
        summary = {
            enUS = "Get Patrick Garrett's family treasure from their family chest in the South Common Hall of Uldaman, and bring it to him in the Undercity.",
            zhCN = "从奥达曼南部大厅的箱子中找到加勒特的家族宝藏，然后把它交给幽暗城的帕特里克·加瑞特。",
        },
        rewards = {
            xp = 3600,
            money = 6000,
        },
    },
    [2339] = {
        name = {
            enUS = "Find the Gems and Power Source",
            zhCN = "寻找宝贝",
        },
        level = 44,
        min = 37,
        faction = "H",
        instances = { "uldaman" },
        start = {
            kind = "npc",
            id = 6868,
            name = {
                enUS = "Jarkal Mossmeld",
                zhCN = "加卡尔",
            },
            map = 1418,
            x = 2.42,
            y = 46.06,
        },
        finish = {
            kind = "npc",
            id = 6868,
            name = {
                enUS = "Jarkal Mossmeld",
                zhCN = "加卡尔",
            },
            map = 1418,
            x = 2.42,
            y = 46.06,
        },
        before = { 2283, 2284, 2318, 2338 },
        after = { 2340, 2341 },
        summary = {
            enUS = "Recover all three gems and a power source for the necklace from Uldaman, and then bring them to Jarkal Mossmeld in Kargath....",
            zhCN = "从奥达曼找回项链上的所有三块宝石和能量源，然后把它们交给卡加斯的加卡尔。 红宝石被藏在暗影矮人层层设防的地区。 黄宝石藏在石腭怪活动地区的一个瓮中。 蓝宝石在格瑞姆洛克手中，他是石腭怪的领袖。 能量源可能在奥达曼的某个最强生物的手中。",
        },
        rewards = {
            xp = 3750,
        },
    },
    [2361] = {
        name = {
            enUS = "Restoring the Necklace (2361)",
            zhCN = "修复项链",
        },
        level = 44,
        min = 37,
        faction = "A",
        instances = { "uldaman" },
        start = {
            kind = "npc",
            id = 6826,
            name = {
                enUS = "Talvash del Kissel",
                zhCN = "塔瓦斯德·基瑟尔",
            },
            map = 1455,
            x = 36.38,
            y = 3.61,
        },
        finish = {
            kind = "npc",
            id = 6826,
            name = {
                enUS = "Talvash del Kissel",
                zhCN = "塔瓦斯德·基瑟尔",
            },
            map = 1455,
            x = 36.38,
            y = 3.61,
        },
        before = { 2198, 2199, 2200, 2201, 2204 },
        summary = {
            enUS = "Uldaman Level 44. View quest details and related records.",
            zhCN = "领取修复完成的项链。",
        },
        rewards = {
            xp = 5600,
            items = {
                {
                    id = 7673,
                    count = 1,
                },
            },
        },
    },
    [1139] = {
        name = {
            enUS = "The Lost Tablets of Will",
            zhCN = "意志石板",
        },
        level = 45,
        min = 35,
        faction = "A",
        instances = { "uldaman" },
        start = {
            kind = "npc",
            id = 2918,
            name = {
                enUS = "Advisor Belgrum",
                zhCN = "顾问贝尔格拉姆",
            },
            map = 1455,
            x = 77.34,
            y = 9.71,
        },
        finish = {
            kind = "npc",
            id = 2918,
            name = {
                enUS = "Advisor Belgrum",
                zhCN = "顾问贝尔格拉姆",
            },
            map = 1455,
            x = 77.34,
            y = 9.71,
        },
        before = { 720, 721, 722, 723, 724, 725, 726, 762 },
        summary = {
            enUS = "Find the Tablet of Will, and return them to Advisor Belgrum in Ironforge.",
            zhCN = "找到意志石板，把它们交给铁炉堡的顾问贝尔格拉姆。",
        },
        rewards = {
            xp = 10238,
            money = 13000,
            choices = {
                {
                    id = 6723,
                    count = 1,
                },
                {
                    id = 270095,
                    count = 1,
                },
            },
        },
    },
    [2279] = {
        name = {
            enUS = "The Platinum Discs (2279)",
            zhCN = "白金圆盘",
        },
        level = 47,
        min = 40,
        faction = "A",
        instances = { "uldaman" },
        start = {
            kind = "object",
            id = 131474,
            name = {
                enUS = "The Discs of Norgannon",
                zhCN = "诺甘农圆盘",
            },
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 5387,
            name = {
                enUS = "High Explorer Magellas",
                zhCN = "资深探险家麦格拉斯",
            },
            map = 1455,
            x = 69.93,
            y = 18.55,
        },
        before = { 2278 },
        after = { 2439 },
        summary = {
            enUS = "Take the miniature version of the Discs of Norgannon to the Explorers' League in Ironforge.",
            zhCN = "把迷你版的诺甘农圆盘带到铁炉堡的探险者协会去。",
        },
        rewards = {
            xp = 5250,
        },
    },
    [2280] = {
        name = {
            enUS = "The Platinum Discs (2280)",
            zhCN = "白金圆盘",
        },
        level = 47,
        min = 40,
        faction = "H",
        instances = { "uldaman" },
        start = {
            kind = "object",
            id = 131474,
            name = {
                enUS = "The Discs of Norgannon",
                zhCN = "诺甘农圆盘",
            },
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 3978,
            name = {
                enUS = "Sage Truthseeker",
                zhCN = "圣者图希克",
            },
            map = 1456,
            x = 34.4,
            y = 46.87,
        },
        before = { 2278 },
        after = { 2440, 2965, 2966, 2954 },
        summary = {
            enUS = "Take the miniature version of the Discs of Norgannon to the one of the sages in Thunder Bluff.",
            zhCN = "把迷你版的诺甘农圆盘带到雷霆崖的贤者那里。",
        },
        rewards = {
            xp = 5250,
        },
    },
    [2439] = {
        name = {
            enUS = "The Platinum Discs (2439)",
            zhCN = "白金圆盘",
        },
        level = 47,
        min = 40,
        faction = "A",
        instances = { "uldaman" },
        start = {
            kind = "npc",
            id = 5387,
            name = {
                enUS = "High Explorer Magellas",
                zhCN = "资深探险家麦格拉斯",
            },
            map = 1455,
            x = 69.93,
            y = 18.55,
        },
        finish = {
            kind = "npc",
            id = 7292,
            name = {
                enUS = "Dinita Stonemantle",
                zhCN = "丁尼塔·石衣",
            },
            map = 1455,
            x = 33.88,
            y = 59.15,
        },
        before = { 2279 },
        summary = {
            enUS = "Take your reward voucher to Dinita Stonemantle in the Vault of Ironforge.",
            zhCN = "把你的报酬凭证交给铁炉堡银行的丁尼塔·石衣。",
        },
        rewards = {
            xp = 420,
            items = {
                {
                    id = 9587,
                    count = 1,
                },
            },
            choices = {
                {
                    id = 3928,
                    count = 1,
                },
                {
                    id = 6149,
                    count = 1,
                },
            },
        },
    },
    [2440] = {
        name = {
            enUS = "The Platinum Discs (2440)",
            zhCN = "白金圆盘",
        },
        level = 47,
        min = 40,
        faction = "H",
        instances = { "uldaman" },
        start = {
            kind = "npc",
            id = 3978,
            name = {
                enUS = "Sage Truthseeker",
                zhCN = "圣者图希克",
            },
            map = 1456,
            x = 34.4,
            y = 46.87,
        },
        finish = {
            kind = "npc",
            id = 3009,
            name = {
                enUS = "Bena Winterhoof",
                zhCN = "本娜·冰蹄",
            },
            map = 1456,
            x = 46.62,
            y = 33.17,
        },
        before = { 2280 },
        summary = {
            enUS = "Take the reward voucher to Bena Winterhoof in Thunder Bluff.",
            zhCN = "把报酬凭证交给雷霆崖的本娜·冰蹄。",
        },
        rewards = {
            xp = 420,
            items = {
                {
                    id = 9587,
                    count = 1,
                },
            },
            choices = {
                {
                    id = 3928,
                    count = 1,
                },
                {
                    id = 6149,
                    count = 1,
                },
            },
        },
    },
    [886] = {
        name = {
            enUS = "The Barrens Oases",
            zhCN = "贫瘠之地的绿洲",
        },
        level = 10,
        min = 10,
        faction = "H",
        instances = { "wailing-caverns" },
        start = {
            kind = "npc",
            id = 5769,
            name = {
                enUS = "Arch Druid Hamuul Runetotem",
                zhCN = "大德鲁伊哈缪尔·符文图腾",
            },
            map = 1456,
            x = 78.62,
            y = 28.56,
        },
        finish = {
            kind = "npc",
            id = 3448,
            name = {
                enUS = "Tonga Runetotem",
                zhCN = "图加·符文图腾",
            },
            map = 1413,
            x = 52.26,
            y = 31.93,
        },
        after = { 914 },
        summary = {
            enUS = "Speak with Tonga Runetotem at the Crossroads.",
            zhCN = "和十字路口的图加·符文图腾谈一谈。",
        },
    },
    [870] = {
        name = {
            enUS = "The Forgotten Pools",
            zhCN = "遗忘之池",
        },
        level = 13,
        min = 10,
        faction = "H",
        instances = { "wailing-caverns" },
        start = {
            kind = "npc",
            id = 3448,
            name = {
                enUS = "Tonga Runetotem",
                zhCN = "图加·符文图腾",
            },
            map = 1413,
            x = 52.26,
            y = 31.93,
        },
        finish = {
            kind = "npc",
            id = 3448,
            name = {
                enUS = "Tonga Runetotem",
                zhCN = "图加·符文图腾",
            },
            map = 1413,
            x = 52.26,
            y = 31.93,
        },
        after = { 877, 914 },
        summary = {
            enUS = "Report back to Tonga Runetotem with your findings.",
            zhCN = "向图加·符文图腾报告你的发现。",
        },
    },
    [880] = {
        name = {
            enUS = "Altered Beings",
            zhCN = "变异的生物",
        },
        level = 16,
        min = 10,
        faction = "H",
        instances = { "wailing-caverns" },
        start = {
            kind = "npc",
            id = 3448,
            name = {
                enUS = "Tonga Runetotem",
                zhCN = "图加·符文图腾",
            },
            map = 1413,
            x = 52.26,
            y = 31.93,
        },
        finish = {
            kind = "npc",
            id = 3448,
            name = {
                enUS = "Tonga Runetotem",
                zhCN = "图加·符文图腾",
            },
            map = 1413,
            x = 52.26,
            y = 31.93,
        },
        before = { 877 },
        after = { 1489, 914 },
        summary = {
            enUS = "Bring 8 Altered Snapjaw Shells to Tonga Runetotem at the Crossroads.",
            zhCN = "收集8块变异的钳嘴龟壳，把它们交给十字路口的图加。",
        },
    },
    [1489] = {
        name = {
            enUS = "Hamuul Runetotem",
            zhCN = "哈缪尔·符文图腾",
        },
        level = 16,
        min = 12,
        faction = "H",
        instances = { "wailing-caverns" },
        start = {
            kind = "npc",
            id = 3448,
            name = {
                enUS = "Tonga Runetotem",
                zhCN = "图加·符文图腾",
            },
            map = 1413,
            x = 52.26,
            y = 31.93,
        },
        finish = {
            kind = "npc",
            id = 5769,
            name = {
                enUS = "Arch Druid Hamuul Runetotem",
                zhCN = "大德鲁伊哈缪尔·符文图腾",
            },
            map = 1456,
            x = 78.62,
            y = 28.56,
        },
        before = { 880 },
        after = { 1490, 914 },
        summary = {
            enUS = "Speak with Hamuul Runetotem",
            zhCN = "和哈缪尔·符文图腾谈一谈。",
        },
        rewards = {
            xp = 290,
            reputation = {
                {
                    name = {
                        enUS = "Thunder Bluff",
                        zhCN = "雷霆崖",
                    },
                    value = 25,
                },
            },
        },
    },
    [1490] = {
        name = {
            enUS = "Nara Wildmane",
            zhCN = "纳拉·蛮鬃",
        },
        level = 16,
        min = 12,
        faction = "H",
        instances = { "wailing-caverns" },
        start = {
            kind = "npc",
            id = 5769,
            name = {
                enUS = "Arch Druid Hamuul Runetotem",
                zhCN = "大德鲁伊哈缪尔·符文图腾",
            },
            map = 1456,
            x = 78.62,
            y = 28.56,
        },
        finish = {
            kind = "npc",
            id = 5770,
            name = {
                enUS = "Nara Wildmane",
                zhCN = "纳拉·蛮鬃",
            },
            map = 1456,
            x = 75.65,
            y = 31.61,
        },
        before = { 1489 },
        after = { 914 },
        summary = {
            enUS = "Speak with Nara Wildmane.",
            zhCN = "和纳拉·蛮鬃谈一谈。",
        },
        rewards = {
            xp = 120,
            reputation = {
                {
                    name = {
                        enUS = "Thunder Bluff",
                        zhCN = "雷霆崖",
                    },
                    value = 10,
                },
            },
        },
    },
    [877] = {
        name = {
            enUS = "The Stagnant Oasis",
            zhCN = "死水绿洲",
        },
        level = 16,
        min = 10,
        faction = "H",
        instances = { "wailing-caverns" },
        start = {
            kind = "npc",
            id = 3448,
            name = {
                enUS = "Tonga Runetotem",
                zhCN = "图加·符文图腾",
            },
            map = 1413,
            x = 52.26,
            y = 31.93,
        },
        finish = {
            kind = "npc",
            id = 3448,
            name = {
                enUS = "Tonga Runetotem",
                zhCN = "图加·符文图腾",
            },
            map = 1413,
            x = 52.26,
            y = 31.93,
        },
        before = { 870 },
        after = { 880, 914 },
        summary = {
            enUS = "Return to Tonga at The Crossroads, after investigating the Stagnant Oasis.",
            zhCN = "调查死水绿洲，然后返回十字路口向图加·符文图腾报告。",
        },
    },
    [1486] = {
        name = {
            enUS = "Deviate Hides",
            zhCN = "变异皮革",
        },
        level = 17,
        min = 13,
        instances = { "wailing-caverns" },
        start = {
            kind = "npc",
            id = 5767,
            name = {
                enUS = "Nalpak",
                zhCN = "纳尔帕克",
            },
            map = 1413,
            x = 45.99,
            y = 35.66,
        },
        finish = {
            kind = "npc",
            id = 5767,
            name = {
                enUS = "Nalpak",
                zhCN = "纳尔帕克",
            },
            map = 1413,
            x = 45.99,
            y = 35.66,
        },
        summary = {
            enUS = "Nalpak in the Wailing Caverns wants 20 Deviate Hides.",
            zhCN = "哀嚎洞穴的纳尔帕克想要20张变异皮革。",
        },
        objectives = {
            enUS = { "Deviate Hide ×20" },
            zhCN = { "变异皮革 ×20" },
        },
        rewards = {
            xp = 3100,
            money = 1800,
            items = {
                {
                    id = 918,
                    count = 1,
                },
                {
                    id = 6480,
                    count = 1,
                },
            },
        },
    },
    [865] = {
        name = {
            enUS = "Raptor Horns",
            zhCN = "迅猛龙角",
        },
        level = 18,
        min = 13,
        instances = { "wailing-caverns" },
        start = {
            kind = "npc",
            id = 3446,
            name = {
                enUS = "Mebok Mizzyrix",
                zhCN = "麦伯克·米希瑞克斯",
            },
            map = 1413,
            x = 62.37,
            y = 37.62,
        },
        finish = {
            kind = "npc",
            id = 3446,
            name = {
                enUS = "Mebok Mizzyrix",
                zhCN = "麦伯克·米希瑞克斯",
            },
            map = 1413,
            x = 62.37,
            y = 37.62,
        },
        after = { 1491 },
        summary = {
            enUS = "Gather 5 Intact Raptor Horns from Sunscale Scytheclaws, and bring them to Mebok Mizzyrix in Ratchet.",
            zhCN = "从赤鳞镰爪龙身上收集5根完整的迅猛龙角，把它们交给棘齿城的米希瑞克斯。",
        },
        rewards = {
            xp = 1350,
            items = {
                {
                    id = 5342,
                    count = 1,
                },
                {
                    id = 5343,
                    count = 1,
                },
            },
        },
    },
    [962] = {
        name = {
            enUS = "Serpentbloom",
            zhCN = "毒蛇花",
        },
        level = 18,
        min = 14,
        faction = "H",
        instances = { "wailing-caverns" },
        start = {
            kind = "npc",
            id = 3419,
            name = {
                enUS = "Apothecary Zamah",
                zhCN = "药剂师扎玛",
            },
            map = 1456,
            x = 22.81,
            y = 20.89,
        },
        finish = {
            kind = "npc",
            id = 3419,
            name = {
                enUS = "Apothecary Zamah",
                zhCN = "药剂师扎玛",
            },
            map = 1456,
            x = 22.81,
            y = 20.89,
        },
        summary = {
            enUS = "Apothecary Zamah in Thunder Bluff wants you to collect 10 Serpentbloom.",
            zhCN = "为雷霆崖的药剂师扎玛收集10朵毒蛇花。",
        },
        objectives = {
            enUS = { "Serpentbloom ×10" },
            zhCN = { "毒蛇花 ×10" },
        },
        rewards = {
            xp = 3300,
            money = 2000,
            choices = {
                {
                    id = 10919,
                    count = 1,
                },
                {
                    id = 270008,
                    count = 1,
                },
                {
                    id = 270009,
                    count = 1,
                },
            },
            reputation = {
                {
                    name = {
                        enUS = "Undercity",
                        zhCN = "幽暗城",
                    },
                    value = 150,
                },
            },
        },
    },
    [1491] = {
        name = {
            enUS = "Smart Drinks",
            zhCN = "智慧饮料",
        },
        level = 18,
        min = 13,
        instances = { "wailing-caverns" },
        start = {
            kind = "npc",
            id = 3446,
            name = {
                enUS = "Mebok Mizzyrix",
                zhCN = "麦伯克·米希瑞克斯",
            },
            map = 1413,
            x = 62.37,
            y = 37.62,
        },
        finish = {
            kind = "npc",
            id = 3446,
            name = {
                enUS = "Mebok Mizzyrix",
                zhCN = "麦伯克·米希瑞克斯",
            },
            map = 1413,
            x = 62.37,
            y = 37.62,
        },
        before = { 865 },
        summary = {
            enUS = "Bring 6 portions of Wailing Essence to Mebok Mizzyrix in Ratchet.",
            zhCN = "收集6份哀嚎香精，把它们交给棘齿城的麦伯克·米希瑞克斯。",
        },
        objectives = {
            enUS = { "Wailing Essence ×6" },
            zhCN = { "哀嚎香精 ×6" },
        },
        rewards = {
            xp = 2650,
            money = 1000,
            reputation = {
                {
                    name = {
                        enUS = "Ratchet",
                        zhCN = "棘齿城",
                    },
                    value = 100,
                },
            },
        },
    },
    [959] = {
        name = {
            enUS = "Trouble at the Docks",
            zhCN = "港口的麻烦",
        },
        level = 18,
        min = 14,
        instances = { "wailing-caverns" },
        start = {
            kind = "npc",
            id = 3665,
            name = {
                enUS = "Crane Operator Bigglefuzz",
                zhCN = "起重机操作员比戈弗兹",
            },
            map = 1413,
            x = 63.09,
            y = 37.61,
        },
        finish = {
            kind = "npc",
            id = 3665,
            name = {
                enUS = "Crane Operator Bigglefuzz",
                zhCN = "起重机操作员比戈弗兹",
            },
            map = 1413,
            x = 63.09,
            y = 37.61,
        },
        summary = {
            enUS = "Crane Operator Bigglefuzz in Ratchet wants you to retrieve the bottle of 99-Year-Old Port from Mad Magglish who is hiding in the Wailing Caverns.",
            zhCN = "棘齿城的起重机操作员比戈弗兹让你从疯狂的马格利什那儿取回一瓶99年波尔多陈酿，疯狂的马格利什就藏在哀嚎洞穴里。",
        },
        objectives = {
            enUS = { "99-Year-Old Port" },
            zhCN = { "99年波尔多陈酿" },
        },
        rewards = {
            xp = 2650,
            money = 1000,
            reputation = {
                {
                    name = {
                        enUS = "Ratchet",
                        zhCN = "棘齿城",
                    },
                    value = 100,
                },
            },
        },
    },
    [1487] = {
        name = {
            enUS = "Deviate Eradication",
            zhCN = "清除变异者",
        },
        level = 21,
        min = 15,
        instances = { "wailing-caverns" },
        start = {
            kind = "npc",
            id = 5768,
            name = {
                enUS = "Ebru",
                zhCN = "厄布鲁",
            },
            map = 1413,
            x = 46.01,
            y = 35.74,
        },
        finish = {
            kind = "npc",
            id = 5768,
            name = {
                enUS = "Ebru",
                zhCN = "厄布鲁",
            },
            map = 1413,
            x = 46.01,
            y = 35.74,
        },
        summary = {
            enUS = "Ebru in the Wailing Caverns wants you to kill 7 Deviate Ravagers, 7 Deviate Vipers, 7 Deviate Shamblers and 7 Deviate Dreadfangs.",
            zhCN = "哀嚎洞穴的厄布鲁要求你杀掉7只变异破坏者、7只剧毒飞蛇、7只变异蹒跚者和7只变异尖牙风蛇。",
        },
        objectives = {
            enUS = { "Deviate Ravager ×7", "Deviate Viper ×7", "Deviate Shambler ×7", "Deviate Dreadfang ×7" },
            zhCN = { "变异破坏者 ×7", "剧毒飞蛇 ×7", "变异蹒跚者 ×7", "变异尖牙风蛇 ×7" },
        },
        rewards = {
            xp = 4000,
            money = 2500,
            choices = {
                {
                    id = 6476,
                    count = 1,
                },
                {
                    id = 8071,
                    count = 1,
                },
                {
                    id = 6481,
                    count = 1,
                },
            },
        },
    },
    [914] = {
        name = {
            enUS = "Leaders of the Fang",
            zhCN = "尖牙德鲁伊",
        },
        level = 22,
        min = 11,
        faction = "H",
        instances = { "wailing-caverns" },
        start = {
            kind = "npc",
            id = 5770,
            name = {
                enUS = "Nara Wildmane",
                zhCN = "纳拉·蛮鬃",
            },
            map = 1456,
            x = 75.65,
            y = 31.61,
        },
        finish = {
            kind = "npc",
            id = 5770,
            name = {
                enUS = "Nara Wildmane",
                zhCN = "纳拉·蛮鬃",
            },
            map = 1456,
            x = 75.65,
            y = 31.61,
        },
        before = { 886, 870, 877, 880, 1489, 1490 },
        summary = {
            enUS = "Bring the Gems of Cobrahn, Anacondra, Pythas and Serpentis to Nara Wildmane in Thunder Bluff.",
            zhCN = "将考布莱恩宝石、安娜科德拉宝石、皮萨斯宝石和瑟芬迪斯宝石交给雷霆崖的纳拉·蛮鬃。",
        },
        objectives = {
            enUS = { "Gem of Cobrahn", "Gem of Anacondra", "Gem of Pythas", "Gem of Serpentis" },
            zhCN = { "考布莱恩宝石", "安娜科德拉宝石", "皮萨斯宝石", "瑟芬迪斯宝石" },
        },
        rewards = {
            xp = 4300,
            choices = {
                {
                    id = 6505,
                    count = 1,
                },
                {
                    id = 6504,
                    count = 1,
                },
                {
                    id = 270018,
                    count = 1,
                },
            },
            reputation = {
                {
                    name = {
                        enUS = "Thunder Bluff",
                        zhCN = "雷霆崖",
                    },
                    value = 150,
                },
            },
        },
    },
    [3369] = {
        name = {
            enUS = "In Nightmares (3369)",
            zhCN = "在噩梦中",
        },
        level = 25,
        min = 15,
        faction = "H",
        instances = { "wailing-caverns" },
        start = {
            kind = "npc",
            id = 8418,
            name = {
                enUS = "Falla Sagewind",
                zhCN = "菲拉·古风",
            },
            map = 1413,
            x = 48.18,
            y = 32.78,
        },
        finish = {
            kind = "npc",
            id = 5769,
            name = {
                enUS = "Arch Druid Hamuul Runetotem",
                zhCN = "大德鲁伊哈缪尔·符文图腾",
            },
            map = 1456,
            x = 78.62,
            y = 28.56,
        },
        before = { 6981 },
        summary = {
            enUS = "Bring the Nightmare Shard to Hamuul Runetotem on Elder Rise.",
            zhCN = "把噩梦碎片交给长者高地的哈缪尔·符文图腾。",
        },
        rewards = {
            xp = 2000,
            choices = {
                {
                    id = 10657,
                    count = 1,
                },
                {
                    id = 10658,
                    count = 1,
                },
            },
        },
    },
    [3370] = {
        name = {
            enUS = "In Nightmares (3370)",
            zhCN = "在噩梦中",
        },
        level = 25,
        min = 15,
        faction = "A",
        instances = { "wailing-caverns" },
        start = {
            kind = "npc",
            id = 8418,
            name = {
                enUS = "Falla Sagewind",
                zhCN = "菲拉·古风",
            },
            map = 1413,
            x = 48.18,
            y = 32.78,
        },
        finish = {
            kind = "npc",
            id = 4217,
            name = {
                enUS = "Mathrengyl Bearwalker",
                zhCN = "玛斯雷·驭熊者",
            },
            map = 1457,
            x = 35.37,
            y = 8.4,
        },
        before = { 6981 },
        summary = {
            enUS = "Bring the Nightmare Shard to Mathrengyl Bearwalker in Darnassus.",
            zhCN = "把噩梦碎片交给达纳苏斯的玛斯雷·驭熊者。",
        },
        rewards = {
            xp = 2000,
            choices = {
                {
                    id = 10657,
                    count = 1,
                },
                {
                    id = 10658,
                    count = 1,
                },
            },
        },
    },
    [3366] = {
        name = {
            enUS = "The Glowing Shard",
            zhCN = "发光的碎片",
        },
        level = 25,
        min = 15,
        instances = { "wailing-caverns" },
        start = {
            kind = "item",
            id = 10441,
            name = {
                enUS = "Glowing Shard",
                zhCN = "发光的碎片",
            },
        },
        inside = true,
        summary = {
            enUS = "Travel to Ratchet to find the meaning behind the Nightmare Shard.",
            zhCN = "寻找更多有关这块噩梦碎片的信息。",
        },
        objectives = {
            enUS = { "Glowing Shard" },
            zhCN = { "发光的碎片" },
        },
        rewards = {
            xp = 2550,
        },
    },
    [6981] = {
        name = {
            enUS = "The Glowing Shard",
            zhCN = "发光的碎片",
        },
        level = 26,
        min = 15,
        instances = { "wailing-caverns" },
        start = {
            kind = "item",
            id = 10441,
            name = {
                enUS = "Glowing Shard",
                zhCN = "发光的碎片",
            },
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 8418,
            name = {
                enUS = "Falla Sagewind",
                zhCN = "菲拉·古风",
            },
            map = 1413,
            x = 48.18,
            y = 32.78,
        },
        after = { 3369, 3370 },
        summary = {
            enUS = "Travel to Ratchet to find someone that can tell you more about the glowing shard. Then, deliver the shard as you are directed.",
            zhCN = "寻找更多有关这块噩梦碎片的信息。",
        },
        objectives = {
            enUS = { "Glowing Shard" },
            zhCN = { "发光的碎片" },
        },
        rewards = {
            xp = 5150,
            extraItems = {
                {
                    id = 10657,
                    followUp = true,
                },
                {
                    id = 10658,
                    followUp = true,
                },
            },
        },
    },
    [2865] = {
        name = {
            enUS = "Scarab Shells",
            zhCN = "圣甲虫的壳",
        },
        level = 45,
        min = 40,
        instances = { "zulfarrak" },
        start = {
            kind = "npc",
            id = 7876,
            name = {
                enUS = "Tran'rek",
                zhCN = "特兰雷克",
            },
            map = 1446,
            x = 51.57,
            y = 26.76,
        },
        finish = {
            kind = "npc",
            id = 7876,
            name = {
                enUS = "Tran'rek",
                zhCN = "特兰雷克",
            },
            map = 1446,
            x = 51.57,
            y = 26.76,
        },
        before = { 2864 },
        summary = {
            enUS = "Bring 5 Uncracked Scarab Shells to Tran'rek in Gadgetzan.",
            zhCN = "给加基森的特兰雷克带去5个完整的圣甲虫壳。",
        },
        rewards = {
            xp = 3900,
            money = 6500,
        },
    },
    [2936] = {
        name = {
            enUS = "The Spider God",
            zhCN = "蜘蛛之神",
        },
        level = 45,
        min = 40,
        faction = "H",
        instances = { "zulfarrak" },
        start = {
            kind = "npc",
            id = 3188,
            name = {
                enUS = "Master Gadrin",
                zhCN = "加德林大师",
            },
            map = 1411,
            x = 55.95,
            y = 74.72,
        },
        finish = {
            kind = "npc",
            id = 3188,
            name = {
                enUS = "Master Gadrin",
                zhCN = "加德林大师",
            },
            map = 1411,
            x = 55.95,
            y = 74.72,
        },
        before = { 2933, 2934, 2935 },
        after = { 2937, 2938 },
        summary = {
            enUS = "Read from the Tablet of Theka to learn the name of the Witherbark spider god, then return to Master Gadrin.",
            zhCN = "阅读塞卡石板，了解枯木巨魔的蜘蛛之神的名字，然后回到加德林大师那里。",
        },
        rewards = {
            xp = 9700,
        },
    },
    [3042] = {
        name = {
            enUS = "Troll Temper",
            zhCN = "巨魔调和剂",
        },
        level = 45,
        min = 40,
        instances = { "zulfarrak" },
        start = {
            kind = "npc",
            id = 7804,
            name = {
                enUS = "Trenton Lighthammer",
                zhCN = "特伦顿·轻锤",
            },
            map = 1446,
            x = 51.41,
            y = 28.75,
        },
        finish = {
            kind = "npc",
            id = 7804,
            name = {
                enUS = "Trenton Lighthammer",
                zhCN = "特伦顿·轻锤",
            },
            map = 1446,
            x = 51.41,
            y = 28.75,
        },
        summary = {
            enUS = "Bring 20 Vials of Troll Temper to Trenton Lighthammer in Gadgetzan.",
            zhCN = "收集20瓶巨魔调和剂，把它们交给加基森的特伦顿·轻锤。",
        },
        rewards = {
            xp = 3900,
            money = 19500,
        },
    },
    [2846] = {
        name = {
            enUS = "Tiara of the Deep",
            zhCN = "深渊皇冠",
        },
        level = 46,
        min = 40,
        instances = { "zulfarrak" },
        start = {
            kind = "npc",
            id = 6546,
            name = {
                enUS = "Tabetha",
                zhCN = "塔贝萨",
            },
            map = 1445,
            x = 46.06,
            y = 57.09,
        },
        finish = {
            kind = "npc",
            id = 6546,
            name = {
                enUS = "Tabetha",
                zhCN = "塔贝萨",
            },
            map = 1445,
            x = 46.06,
            y = 57.09,
        },
        before = { 2861 },
        summary = {
            enUS = "Bring the Tiara of the Deep to Tabetha in Dustwallow Marsh.",
            zhCN = "将深渊皇冠交给尘泥沼泽的塔贝萨。",
        },
        rewards = {
            xp = 12100,
            money = 6500,
            items = {
                {
                    id = 9527,
                    count = 1,
                },
            },
            choices = {
                {
                    id = 9531,
                    count = 1,
                },
                {
                    id = 270098,
                    count = 1,
                },
            },
        },
    },
    [2768] = {
        name = {
            enUS = "Divino-matic Rod",
            zhCN = "探水棒",
        },
        level = 47,
        min = 40,
        instances = { "zulfarrak" },
        start = {
            kind = "npc",
            id = 7407,
            name = {
                enUS = "Chief Engineer Bilgewhizzle",
                zhCN = "首席工程师沙克斯·比格维兹",
            },
            map = 1446,
            x = 52.46,
            y = 28.51,
        },
        finish = {
            kind = "npc",
            id = 7407,
            name = {
                enUS = "Chief Engineer Bilgewhizzle",
                zhCN = "首席工程师沙克斯·比格维兹",
            },
            map = 1446,
            x = 52.46,
            y = 28.51,
        },
        summary = {
            enUS = "Bring the Divino-matic Rod to Chief Engineer Bilgewhizzle in Gadgetzan.",
            zhCN = "把探水棒交给加基森的首席工程师沙克斯·比格维兹。",
        },
        rewards = {
            xp = 12600,
            choices = {
                {
                    id = 9533,
                    count = 1,
                },
                {
                    id = 9534,
                    count = 1,
                },
                {
                    id = 270099,
                    count = 1,
                },
            },
        },
    },
    [2991] = {
        name = {
            enUS = "Nekrum's Medallion",
            zhCN = "耐克鲁姆的徽章",
        },
        level = 47,
        min = 40,
        faction = "A",
        instances = { "zulfarrak" },
        start = {
            kind = "npc",
            id = 8022,
            name = {
                enUS = "Thadius Grimshade",
                zhCN = "萨迪斯·格希德",
            },
            map = 1419,
            x = 66.9,
            y = 19.47,
        },
        finish = {
            kind = "npc",
            id = 8022,
            name = {
                enUS = "Thadius Grimshade",
                zhCN = "萨迪斯·格希德",
            },
            map = 1419,
            x = 66.9,
            y = 19.47,
        },
        before = { 2988, 2989, 2990 },
        after = { 2992, 2993, 2994 },
        summary = {
            enUS = "Bring Nekrum's Medallion to Thadius Grimshade in the Blasted Lands.",
            zhCN = "将耐克鲁姆的徽章交给诅咒之地的萨迪斯·格希德。",
        },
        rewards = {
            xp = 5250,
            money = 7000,
        },
    },
    [3527] = {
        name = {
            enUS = "The Prophecy of Mosh'aru",
            zhCN = "摩沙鲁的预言",
        },
        level = 47,
        min = 40,
        instances = { "zulfarrak" },
        start = {
            kind = "npc",
            id = 8579,
            name = {
                enUS = "Yeh'kinya",
                zhCN = "叶基亚",
            },
            map = 1446,
            x = 66.99,
            y = 22.36,
        },
        finish = {
            kind = "npc",
            id = 8579,
            name = {
                enUS = "Yeh'kinya",
                zhCN = "叶基亚",
            },
            map = 1446,
            x = 66.99,
            y = 22.36,
        },
        before = { 3520 },
        after = { 4787, 3528, 5065, 4788 },
        summary = {
            enUS = "Bring the First and Second Mosh'aru Tablets to Yeh'kinya in Tanaris.",
            zhCN = "将第一块和第二块摩沙鲁石板交给塔纳利斯的叶基亚。",
        },
        rewards = {
            xp = 5250,
        },
    },
    [2770] = {
        name = {
            enUS = "Gahz'rilla",
            zhCN = "加兹瑞拉",
        },
        level = 50,
        min = 40,
        instances = { "zulfarrak" },
        start = {
            kind = "npc",
            id = 4453,
            name = {
                enUS = "Wizzle Brassbolts",
                zhCN = "维兹尔·铜栓",
            },
            map = 1441,
            x = 78.14,
            y = 77.12,
        },
        finish = {
            kind = "npc",
            id = 4453,
            name = {
                enUS = "Wizzle Brassbolts",
                zhCN = "维兹尔·铜栓",
            },
            map = 1441,
            x = 78.14,
            y = 77.12,
        },
        summary = {
            enUS = "Bring Gahz'rilla's Electrified Scale to Wizzle Brassbolts in the Shimmering Flats.",
            zhCN = "把加兹瑞拉的鳞片交给闪光平原的维兹尔·铜栓。",
        },
        rewards = {
            xp = 14200,
            money = 7500,
            items = {
                {
                    id = 11122,
                    count = 1,
                },
            },
        },
    },
    [95646] = {
        name = {
            enUS = "Horrors in the Highland",
            zhCN = "高地的恐魔",
        },
        level = 31,
        min = 24,
        faction = "A",
        instances = { "excavation-site-wetlands" },
        start = {
            kind = "npc",
            id = 1244,
            name = {
                enUS = "Rethiel the Greenwarden",
                zhCN = "绿色守卫者雷希耶尔",
            },
            map = 1437,
            x = 56.37,
            y = 40.4,
        },
        finish = {
            kind = "npc",
            id = 1244,
            name = {
                enUS = "Rethiel the Greenwarden",
                zhCN = "绿色守卫者雷希耶尔",
            },
            map = 1437,
            x = 56.37,
            y = 40.4,
        },
        before = { 276, 277, 275 },
        summary = {
            enUS = "Kill a Highland Horror in the Excavation Site and bring its root core to Rethiel the Greenwarden.",
            zhCN = "在挖掘场击杀一只高地惊魂，把它的根核带给绿色守卫者雷希耶尔。",
        },
        objectives = {
            enUS = { "Horrible Rootcore" },
            zhCN = { "可怕的根核" },
        },
        rewards = {
            xp = 3150,
            choices = {
                {
                    id = 271667,
                    count = 1,
                },
                {
                    id = 271670,
                    count = 1,
                },
                {
                    id = 271664,
                    count = 1,
                },
            },
        },
    },
    [95737] = {
        name = {
            enUS = "Seeking Caitlin",
            zhCN = "寻访凯特林",
        },
        level = 31,
        min = 24,
        faction = "A",
        instances = { "excavation-site-wetlands" },
        start = {
            kind = "npc",
            id = 3970,
            name = {
                enUS = "Llana",
                zhCN = "蓝纳",
            },
            map = 1440,
            x = 34.98,
            y = 48.46,
        },
        finish = {
            kind = "npc",
            id = 1480,
            name = {
                enUS = "Caitlin Grassman",
                zhCN = "凯特林·格拉斯曼",
            },
            map = 1437,
            x = 11.88,
            y = 58.82,
        },
        summary = {
            enUS = "Speak with Caitlin Grassman in Menethil Harbor.",
            zhCN = "到米奈希尔港找凯特林·格拉斯曼谈谈。",
        },
        rewards = {
            xp = 1250,
        },
        extra = true,
    },
    [95647] = {
        name = {
            enUS = "Lost in the Thicket Things",
            zhCN = "迷失在灌木丛中",
        },
        level = 31,
        min = 24,
        faction = "A",
        instances = { "excavation-site-wetlands" },
        start = {
            kind = "npc",
            id = 1480,
            name = {
                enUS = "Caitlin Grassman",
                zhCN = "凯特林·格拉斯曼",
            },
            map = 1437,
            x = 11.88,
            y = 58.82,
        },
        finish = {
            kind = "npc",
            id = 1480,
            name = {
                enUS = "Caitlin Grassman",
                zhCN = "凯特林·格拉斯曼",
            },
            map = 1437,
            x = 11.9,
            y = 58.8,
        },
        after = { 95809 },
        summary = {
            enUS = "Find Ardin Grassman in the Excavation Site.",
            zhCN = "在挖掘场里找到阿丁·格拉斯曼。",
        },
        objectives = {
            enUS = { "Learn what happened to Ardin Grassman" },
            zhCN = { "查明阿丁·格拉斯曼的遭遇" },
        },
        rewards = {
            xp = 4900,
        },
    },
    [95809] = {
        name = {
            enUS = "Heartwoven",
            zhCN = "心之编织",
        },
        level = 31,
        min = 24,
        faction = "A",
        instances = { "excavation-site-wetlands" },
        start = {
            kind = "npc",
            id = 262681,
            name = {
                enUS = "Ardin Grassman",
                zhCN = "阿丁·格拉斯曼",
            },
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 1480,
            name = {
                enUS = "Caitlin Grassman",
                zhCN = "凯特林·格拉斯曼",
            },
            map = 1437,
            x = 11.88,
            y = 58.82,
        },
        before = { 95647 },
        summary = {
            enUS = "Return to Caitlin Grassman in Menethil Harbor.",
            zhCN = "回到米奈希尔港，找凯特林·格拉斯曼复命。",
        },
        objectives = {
            enUS = { "Reed-woven Heart (provided)" },
            zhCN = { "芦苇编织的心（任务提供）" },
        },
        rewards = {
            xp = 3150,
            items = {
                {
                    id = 2459,
                    count = 1,
                },
                {
                    id = 280766,
                    count = 1,
                },
            },
            choices = {
                {
                    id = 1710,
                    count = 1,
                },
                {
                    id = 3827,
                    count = 1,
                },
            },
        },
    },
    [95772] = {
        name = {
            enUS = "Songblade Search",
            zhCN = "寻找桑布雷德",
        },
        level = 31,
        min = 24,
        faction = "A",
        instances = { "excavation-site-wetlands" },
        start = {
            kind = "npc",
            id = 956,
            name = {
                enUS = "Dorin Songblade",
                zhCN = "多林·桑布雷德",
            },
            map = 1433,
            x = 25.7,
            y = 46.4,
        },
        finish = {
            kind = "npc",
            id = 956,
            name = {
                enUS = "Dorin Songblade",
                zhCN = "多林·桑布雷德",
            },
            map = 1433,
            x = 25.8,
            y = 46.4,
        },
        after = { 95795 },
        summary = {
            enUS = "Look for Dorin Songblade's brother, Daewyn, in Whelgar's Excavation Site.",
            zhCN = "到维尔加挖掘场里寻找多林·桑布雷德的兄弟戴温 (Daewyn)。",
        },
        rewards = {
            xp = 6150,
        },
    },
    [95795] = {
        name = {
            enUS = "Fallen in the Fen",
            zhCN = "命丧沼泽",
        },
        level = 31,
        min = 24,
        faction = "A",
        instances = { "excavation-site-wetlands" },
        start = {
            kind = "npc",
            id = 262465,
            name = {
                enUS = "Daewyn Songblade",
                zhCN = "戴温·歌刃",
            },
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 956,
            name = {
                enUS = "Dorin Songblade",
                zhCN = "多林·桑布雷德",
            },
            map = 1433,
            x = 25.7,
            y = 46.4,
        },
        before = { 95772 },
        summary = {
            enUS = "Return to Dorin Songblade.",
            zhCN = "回去找多林·桑布雷德。",
        },
        rewards = {
            xp = 3150,
            choices = {
                {
                    id = 271769,
                    count = 1,
                },
                {
                    id = 271768,
                    count = 1,
                },
            },
        },
    },
    [98815] = {
        name = {
            enUS = "Highland Hides",
            zhCN = "高地兽皮",
        },
        level = 28,
        min = 24,
        faction = "A",
        instances = { "excavation-site-wetlands" },
        start = {
            kind = "npc",
            id = 2094,
            name = {
                enUS = "James Halloran",
                zhCN = "詹姆斯·哈洛兰",
            },
            map = 1437,
            x = 8.55,
            y = 55.74,
        },
        finish = {
            kind = "npc",
            id = 2094,
            name = {
                enUS = "James Halloran",
                zhCN = "詹姆斯·哈洛兰",
            },
            map = 1437,
            x = 8.55,
            y = 55.74,
        },
        before = { 469 },
        summary = {
            enUS = "Return 4 Thicket Raptor Hides to James Halloran, the tanner, in Menethil Harbor.",
            zhCN = "把 4 张灌木迅猛龙皮带给米奈希尔港的制皮匠詹姆斯·哈洛兰。",
        },
        objectives = {
            enUS = { "Thicket Raptor Hide ×4" },
            zhCN = { "灌木丛迅猛龙皮 ×4" },
        },
        rewards = {
            xp = 1150,
            money = 1200,
        },
    },
    [95663] = {
        name = {
            enUS = "Dragonmaw Rumors",
            zhCN = "龙喉氏族的流言",
        },
        level = 31,
        min = 24,
        faction = "H",
        instances = { "excavation-site-wetlands" },
        start = {
            kind = "npc",
            id = 2787,
            name = {
                enUS = "Zaruk",
                zhCN = "萨鲁克",
            },
            map = 1417,
            x = 74.54,
            y = 35.64,
        },
        finish = {
            kind = "npc",
            id = 13155,
            name = {
                enUS = "Deathstalker Agent",
                zhCN = "亡灵卫兵密探",
            },
            map = 1437,
            x = 51.4,
            y = 59.2,
        },
        after = { 95682 },
        summary = {
            enUS = "Travel to the Wetlands and meet the Deathstalker Agent in the hills above the Dragonmaw camp.",
            zhCN = "前往湿地，在龙喉营地上方的山丘里与亡灵卫兵密探会合。",
        },
        rewards = {
            xp = 250,
        },
    },
    [95682] = {
        name = {
            enUS = "Open the Maw",
            zhCN = "撬开龙喉",
        },
        level = 31,
        min = 24,
        faction = "H",
        instances = { "excavation-site-wetlands" },
        start = {
            kind = "npc",
            id = 13155,
            name = {
                enUS = "Deathstalker Agent",
                zhCN = "亡灵卫兵密探",
            },
            map = 1437,
            x = 51.4,
            y = 59.2,
        },
        finish = {
            kind = "npc",
            id = 13155,
            name = {
                enUS = "Deathstalker Agent",
                zhCN = "亡灵卫兵密探",
            },
            map = 1437,
            x = 51.4,
            y = 59.2,
        },
        before = { 95663 },
        summary = {
            enUS = "Slay the Dragonmaw forces within the Excavation Site and return to the Deathstalker Agent outside with anything you recover.",
            zhCN = "击杀挖掘场里的龙喉势力，把缴获的东西带回外面的亡灵卫兵密探。",
        },
        objectives = {
            enUS = { "Dragonmaw Saboteur slain ×2", "Dragonmaw Warder slain ×4", "Dragonmaw Dispatch" },
            zhCN = { "击杀龙喉破坏者 ×2", "击杀龙喉守卫者 ×4", "龙喉急件" },
        },
        rewards = {
            xp = 3150,
            items = {
                {
                    id = 271745,
                    count = 1,
                },
            },
            choices = {
                {
                    id = 271740,
                    count = 1,
                },
                {
                    id = 271732,
                    count = 1,
                },
            },
        },
    },
    [95697] = {
        name = {
            enUS = "Changing Tastes",
            zhCN = "口味的变迁",
        },
        level = 31,
        min = 24,
        faction = "H",
        instances = { "excavation-site-wetlands" },
        start = {
            kind = "npc",
            id = 3368,
            name = {
                enUS = "Borstan",
                zhCN = "博斯坦",
            },
            map = 1454,
            x = 57.2,
            y = 53.32,
        },
        finish = {
            kind = "npc",
            id = 3368,
            name = {
                enUS = "Borstan",
                zhCN = "博斯坦",
            },
            map = 1454,
            x = 57.2,
            y = 53.32,
        },
        summary = {
            enUS = "Enter the Excavation Site in the Wetlands and bring back Thicket Raptor Meat.",
            zhCN = "进入湿地的挖掘场，带回灌木迅猛龙肉。",
        },
        objectives = {
            enUS = { "Thicket Raptor Meat ×4" },
            zhCN = { "灌木丛迅猛龙肉 ×4" },
        },
        rewards = {
            xp = 6950,
            items = {
                {
                    id = 250185,
                    count = 1,
                },
                {
                    id = 250077,
                    count = 1,
                },
            },
            choices = {
                {
                    id = 280766,
                    count = 1,
                },
                {
                    id = 280805,
                    count = 1,
                },
            },
        },
    },
    [95810] = {
        name = {
            enUS = "Lost Relic Carry",
            zhCN = "送交失落圣物",
        },
        level = 31,
        min = 24,
        faction = "A",
        instances = { "excavation-site-wetlands" },
        start = {
            kind = "item",
            id = 270865,
            name = {
                enUS = "Titan Relic",
                zhCN = "泰坦圣物",
            },
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 1077,
            name = {
                enUS = "Prospector Whelgar",
                zhCN = "勘察员维尔加",
            },
            map = 1437,
            x = 38.81,
            y = 52.39,
        },
        after = { 98824 },
        summary = {
            enUS = "Bring the Titan Relic to Prospector Whelgar in the Wetlands excavation site.",
            zhCN = "把泰坦圣物带给湿地挖掘场的勘察员维尔加。",
        },
        objectives = {
            enUS = { "Titan Relic" },
            zhCN = { "泰坦圣物" },
        },
        rewards = {
            xp = 1250,
        },
    },
    [98824] = {
        name = {
            enUS = "Prehistoric Prism",
            zhCN = "史前棱镜",
        },
        level = 31,
        min = 24,
        faction = "A",
        instances = { "excavation-site-wetlands" },
        start = {
            kind = "npc",
            id = 1077,
            name = {
                enUS = "Prospector Whelgar",
                zhCN = "勘察员维尔加",
            },
            map = 1437,
            x = 38.81,
            y = 52.39,
        },
        finish = {
            kind = "npc",
            id = 5387,
            name = {
                enUS = "High Explorer Magellas",
                zhCN = "资深探险家麦格拉斯",
            },
            map = 1455,
            x = 69.93,
            y = 18.55,
        },
        before = { 95810 },
        summary = {
            enUS = "Bring the Titan Relic to High Explorer Magellas in Ironforge's Hall of Explorers.",
            zhCN = "把泰坦圣物带给铁炉堡探险者大厅的资深探险家麦格拉斯。",
        },
        objectives = {
            enUS = { "Titan Relic" },
            zhCN = { "泰坦圣物" },
        },
        rewards = {
            xp = 3150,
            money = 6000,
            choices = {
                {
                    id = 271716,
                    count = 1,
                },
                {
                    id = 271767,
                    count = 1,
                },
                {
                    id = 271766,
                    count = 1,
                },
            },
        },
    },
    [95664] = {
        name = {
            enUS = "Elder Knowledge",
            zhCN = "长者的智慧",
        },
        level = 31,
        min = 24,
        faction = "H",
        instances = { "excavation-site-wetlands" },
        start = {
            kind = "item",
            id = 270866,
            name = {
                enUS = "Titan Relic",
                zhCN = "泰坦圣物",
            },
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 9087,
            name = {
                enUS = "Bashana Runetotem",
                zhCN = "巴珊娜·符文图腾",
            },
            map = 1456,
            x = 71.06,
            y = 34.19,
        },
        after = { 98823 },
        summary = {
            enUS = "Take the Titan Relic to the Elder Rise in Thunder Bluff and look for someone who can tell you more about it.",
            zhCN = "把泰坦圣物带到雷霆崖的长者高地，找一位能告诉你更多线索的人。",
        },
        objectives = {
            enUS = { "Titan Relic" },
            zhCN = { "泰坦圣物" },
        },
        rewards = {
            xp = 630,
        },
    },
    [98823] = {
        name = {
            enUS = "Earthen Echo",
            zhCN = "大地的回音",
        },
        level = 31,
        min = 24,
        faction = "H",
        instances = { "excavation-site-wetlands" },
        start = {
            kind = "npc",
            id = 9087,
            name = {
                enUS = "Bashana Runetotem",
                zhCN = "巴珊娜·符文图腾",
            },
            map = 1456,
            x = 71.06,
            y = 34.19,
        },
        finish = {
            kind = "npc",
            id = 259118,
            name = {
                enUS = "Muln Earthfury",
                zhCN = "穆恩·大地之怒",
            },
            map = 1412,
            x = 33.4,
            y = 22.4,
        },
        before = { 95664 },
        summary = {
            enUS = "Bring the Titan Relic to Muln Earthfury at the Skywatcher Plateau in northwest Mulgore.",
            zhCN = "把泰坦圣物带给莫高雷西北部观天者台地的穆恩·大地之怒。",
        },
        objectives = {
            enUS = { "Titan Relic" },
            zhCN = { "泰坦圣物" },
        },
        rewards = {
            xp = 3150,
            money = 6000,
            choices = {
                {
                    id = 271766,
                    count = 1,
                },
                {
                    id = 271767,
                    count = 1,
                },
                {
                    id = 271719,
                    count = 1,
                },
            },
        },
    },
    [92456] = {
        name = {
            enUS = "A Green Sample",
            zhCN = "绿色样本",
        },
        level = 33,
        min = 24,
        faction = "A",
        instances = { "city-of-dalaran" },
        start = {
            kind = "npc",
            id = 5502,
            name = {
                enUS = "Shylamiir",
                zhCN = "莎拉米尔",
            },
            map = 1453,
            x = 31.4,
            y = 62.9,
        },
        finish = {
            kind = "npc",
            id = 5502,
            name = {
                enUS = "Shylamiir",
                zhCN = "莎拉米尔",
            },
            map = 1453,
            x = 32.6,
            y = 62.6,
        },
        summary = {
            enUS = "Collect a Fel Infused Blossom from the City of Dalaran for Shylamiir in Stormwind City.",
            zhCN = "在达拉然城里采集一朵邪能灌注之花，带给暴风城的莎拉米尔。",
        },
        objectives = {
            enUS = { "Fel Infused Blossom" },
            zhCN = { "邪能灌注之花" },
        },
        rewards = {
            xp = 9400,
            choices = {
                {
                    id = 279835,
                    count = 1,
                },
                {
                    id = 279836,
                    count = 1,
                },
            },
        },
    },
    [92489] = {
        name = {
            enUS = "Power Overwhelming",
            zhCN = "势不可挡",
        },
        level = 33,
        min = 24,
        faction = "A",
        instances = { "city-of-dalaran" },
        start = {
            kind = "npc",
            id = 5694,
            name = {
                enUS = "High Sorcerer Andromath",
                zhCN = "高阶巫师安多玛斯",
            },
            map = 1453,
            x = 49.6,
            y = 87.4,
        },
        finish = {
            kind = "npc",
            id = 5694,
            name = {
                enUS = "High Sorcerer Andromath",
                zhCN = "高阶巫师安多玛斯",
            },
            map = 1453,
            x = 49.6,
            y = 87.4,
        },
        summary = {
            enUS = "Slay the Arcanic Enigma in the City of Dalaran for High Sorcerer Andromath in Stormwind City.",
            zhCN = "为暴风城的高阶巫师安多玛斯击杀达拉然城里的奥术之谜。",
        },
        objectives = {
            enUS = { "Arcanic Enigma slain" },
            zhCN = { "击杀奥术之谜" },
        },
        rewards = {
            xp = 9400,
            money = 10000,
            choices = {
                {
                    id = 251962,
                    count = 1,
                },
                {
                    id = 279849,
                    count = 1,
                },
            },
        },
    },
    [92457] = {
        name = {
            enUS = "Starving Arcane",
            zhCN = "饥渴的奥术",
        },
        level = 33,
        min = 24,
        faction = "A",
        instances = { "city-of-dalaran" },
        newInForeverChain = true,
        start = {
            kind = "npc",
            id = 269127,
            name = {
                enUS = "Image of Archmage Modera",
                zhCN = "大法师茉德拉的影像",
            },
            map = 1421,
            x = 68.6,
            y = 45.2,
        },
        finish = {
            kind = "npc",
            id = 269127,
            name = {
                enUS = "Image of Archmage Modera",
                zhCN = "大法师茉德拉的影像",
            },
            map = 1416,
        },
        before = { 92432 },
        summary = {
            enUS = "Defeat 8 Seeking Remnants, 8 Saturated Remnants and 8 Mana Echoes inside the City of Dalaran for the Image of Archmage Modera outside the dungeon.",
            zhCN = "为副本外的大法师茉德拉的影像击败达拉然城里的 8 个追寻残迹、8 个饱和残迹和 8 个法力回响。",
        },
        objectives = {
            enUS = { "Seeking Remnant slain ×8", "Saturated Remnant slain ×8", "Mana Echo slain ×8" },
            zhCN = { "击杀追寻残迹 (Seeking Remnant) ×8", "击杀饱和残迹 (Saturated Remnant) ×8", "击杀法力回响 (Mana Echo) ×8" },
        },
        rewards = {
            xp = 3950,
            choices = {
                {
                    id = 279837,
                    count = 1,
                },
                {
                    id = 279838,
                    count = 1,
                },
            },
        },
    },
    [92432] = {
        name = {
            enUS = "An Alarming Request",
            zhCN = "紧急求援",
        },
        level = 33,
        min = 30,
        faction = "A",
        instances = { "city-of-dalaran" },
        start = {
            kind = "npc",
            id = 247264,
            name = {
                enUS = "Emissary Jacques",
                zhCN = "大使雅克",
            },
            map = 1424,
            x = 48.3,
            y = 60.1,
        },
        finish = {
            kind = "npc",
            id = 269127,
            name = {
                enUS = "Image of Archmage Modera",
                zhCN = "大法师茉德拉的影像",
            },
            map = 1416,
        },
        after = { 92457, 92458 },
        summary = {
            enUS = "Report to the Image of Archmage Modera near the City of Dalaran.",
            zhCN = "前往达拉然城附近，向大法师茉德拉的影像报到。",
        },
        rewards = {
            xp = 660,
        },
    },
    [92458] = {
        name = {
            enUS = "Heart of Disruption",
            zhCN = "动乱之源",
        },
        level = 33,
        min = 24,
        faction = "A",
        instances = { "city-of-dalaran" },
        newInForeverChain = true,
        start = {
            kind = "npc",
            id = 269127,
            name = {
                enUS = "Image of Archmage Modera",
                zhCN = "大法师茉德拉的影像",
            },
            map = 1421,
            x = 68.6,
            y = 45.2,
        },
        finish = {
            kind = "npc",
            id = 269127,
            name = {
                enUS = "Image of Archmage Modera",
                zhCN = "大法师茉德拉的影像",
            },
            map = 1416,
        },
        before = { 92432 },
        after = { 92459 },
        summary = {
            enUS = "Collect the Arcane Mote for the Image of Archmage Modera near the City of Dalaran. She hands you the Dalaran Sewer Key with the quest.",
            zhCN = "为达拉然城附近的大法师茉德拉的影像取得奥术微粒。接任务时她会交给你达拉然下水道钥匙。",
        },
        objectives = {
            enUS = { "Arcane Mote" },
            zhCN = { "奥术微粒" },
        },
        rewards = {
            xp = 3950,
            choices = {
                {
                    id = 279839,
                    count = 1,
                },
                {
                    id = 279840,
                    count = 1,
                },
                {
                    id = 279841,
                    count = 1,
                },
            },
            reputation = {
                {
                    name = {
                        enUS = "Kirin Tor",
                        zhCN = "肯瑞托",
                    },
                    value = 100,
                },
            },
        },
    },
    [96986] = {
        name = {
            enUS = "The Grave Knight",
            zhCN = "墓穴骑士",
        },
        level = 33,
        min = 24,
        faction = "H",
        instances = { "city-of-dalaran" },
        start = {
            kind = "npc",
            id = 2278,
            name = {
                enUS = "Melisara",
                zhCN = "梅里萨拉",
            },
            map = 1424,
            x = 62.63,
            y = 20.65,
        },
        finish = {
            kind = "npc",
            id = 2278,
            name = {
                enUS = "Melisara",
                zhCN = "梅里萨拉",
            },
            map = 1424,
            x = 62.63,
            y = 20.65,
        },
        summary = {
            enUS = "Defeat Atrexis the Grave Knight in the City of Dalaran for Melisara in Tarren Mill.",
            zhCN = "为塔伦米尔的梅里萨拉击败达拉然城里的墓穴骑士阿特雷克斯。",
        },
        objectives = {
            enUS = { "Atrexis the Grave Knight slain" },
            zhCN = { "击杀墓穴骑士阿特雷克斯" },
        },
        rewards = {
            xp = 9400,
            money = 10000,
            choices = {
                {
                    id = 251963,
                    count = 1,
                },
                {
                    id = 251965,
                    count = 1,
                },
            },
        },
    },
    [96988] = {
        name = {
            enUS = "Source of Power",
            zhCN = "力量之源",
        },
        level = 33,
        min = 24,
        faction = "H",
        instances = { "city-of-dalaran" },
        start = {
            kind = "npc",
            id = 11044,
            name = {
                enUS = "Doctor Martin Felben",
                zhCN = "马丁·费尔本",
            },
            map = 1458,
            x = 46.61,
            y = 74.09,
        },
        finish = {
            kind = "npc",
            id = 11044,
            name = {
                enUS = "Doctor Martin Felben",
                zhCN = "马丁·费尔本",
            },
            map = 1458,
            x = 46.61,
            y = 74.09,
        },
        summary = {
            enUS = "Collect 6 Cracked Sentry Cores in the City of Dalaran for Doctor Martin Felben in the Undercity.",
            zhCN = "在达拉然城里收集 6 个开裂的哨兵核心，带给幽暗城的马丁·费尔本。",
        },
        objectives = {
            enUS = { "Cracked Sentry Core ×6" },
            zhCN = { "开裂的哨兵核心 ×6" },
        },
        rewards = {
            xp = 3950,
            choices = {
                {
                    id = 279847,
                    count = 1,
                },
                {
                    id = 279848,
                    count = 1,
                },
            },
        },
    },
    [96987] = {
        name = {
            enUS = "Opportunistic Education",
            zhCN = "投机教育",
        },
        level = 33,
        min = 24,
        faction = "H",
        instances = { "city-of-dalaran" },
        start = {
            kind = "npc",
            id = 268743,
            name = {
                enUS = "Rexxie Copperclutch",
                zhCN = "雷克希·铜抓",
            },
            map = 1416,
            x = 15.6,
            y = 68.7,
        },
        finish = {
            kind = "npc",
            id = 268743,
            name = {
                enUS = "Rexxie Copperclutch",
                zhCN = "雷克希·铜抓",
            },
            map = 1416,
            x = 15.6,
            y = 68.7,
        },
        summary = {
            enUS = "Collect The Founding of Dalaran from the City of Dalaran for Rexxie Copperclutch near the sewer entrance.",
            zhCN = "在达拉然城里找到《达拉然的建立》，带给下水道入口附近的雷克希·铜抓。",
        },
        objectives = {
            enUS = { "The Founding of Dalaran" },
            zhCN = { "达拉然的建立" },
        },
        rewards = {
            xp = 3950,
            choices = {
                {
                    id = 279845,
                    count = 1,
                },
                {
                    id = 279846,
                    count = 1,
                },
            },
        },
    },
    [544] = {
        name = {
            enUS = "Prison Break In",
            zhCN = "入室偷窃",
        },
        level = 34,
        min = 30,
        faction = "H",
        instances = { "city-of-dalaran" },
        start = {
            kind = "npc",
            id = 2410,
            name = {
                enUS = "Magus Wordeen Voidglare",
                zhCN = "大法师沃迪恩·伍德格莱尔",
            },
            map = 1424,
            x = 61.6,
            y = 20.85,
        },
        finish = {
            kind = "npc",
            id = 2410,
            name = {
                enUS = "Magus Wordeen Voidglare",
                zhCN = "大法师沃迪恩·伍德格莱尔",
            },
            map = 1424,
            x = 61.6,
            y = 20.85,
        },
        after = { 545 },
        summary = {
            enUS = "Find the traitors and recover their artifacts, then return to Magus Wordeen Voidglare in Tarren Mill.",
            zhCN = "找到被遗忘者的叛徒，取回他们偷走的神器，然后回到塔伦米尔去见大法师沃迪恩·伍德格莱尔。",
        },
        objectives = {
            enUS = { "Bloodstone Wedge", "Bloodstone Marble", "Bloodstone Shard", "Bloodstone Oval" },
            zhCN = { "血石之楔", "血石弹球", "血石碎片", "血色卵石" },
        },
        rewards = {
            xp = 3300,
        },
    },
    [93680] = {
        name = {
            enUS = "Key to the City",
            zhCN = "城市大门钥匙",
        },
        level = 33,
        min = 30,
        faction = "H",
        instances = { "city-of-dalaran" },
        start = {
            kind = "npc",
            id = 2410,
            name = {
                enUS = "Magus Wordeen Voidglare",
                zhCN = "大法师沃迪恩·伍德格莱尔",
            },
            map = 1424,
            x = 61.6,
            y = 20.85,
        },
        finish = {
            kind = "npc",
            id = 2410,
            name = {
                enUS = "Magus Wordeen Voidglare",
                zhCN = "大法师沃迪恩·伍德格莱尔",
            },
            map = 1424,
            x = 61.6,
            y = 20.85,
        },
        after = { 92434, 96984 },
        summary = {
            enUS = "Acquire the Grimy Key for Magus Wordeen Voidglare in Tarren Mill.",
            zhCN = "为塔伦米尔的大法师沃迪恩·伍德格莱尔取得污秽的钥匙。",
        },
        objectives = {
            enUS = { "Grimy Key" },
            zhCN = { "污秽的钥匙 (Grimy Key)" },
        },
    },
    [545] = {
        name = {
            enUS = "Dalaran Patrols",
            zhCN = "达拉然巡逻队",
        },
        level = 35,
        min = 30,
        faction = "H",
        instances = { "city-of-dalaran" },
        start = {
            kind = "npc",
            id = 2410,
            name = {
                enUS = "Magus Wordeen Voidglare",
                zhCN = "大法师沃迪恩·伍德格莱尔",
            },
            map = 1424,
            x = 61.6,
            y = 20.85,
        },
        finish = {
            kind = "npc",
            id = 2410,
            name = {
                enUS = "Magus Wordeen Voidglare",
                zhCN = "大法师沃迪恩·伍德格莱尔",
            },
            map = 1424,
            x = 61.6,
            y = 20.85,
        },
        before = { 544 },
        after = { 92434, 96984 },
        summary = {
            enUS = "Kill 6 Dalaran Summoners and 12 Elemental Slaves, then return to Magus Wordeen Voidglare in Tarren Mill.",
            zhCN = "杀掉 6 个达拉然召唤师和 12 个元素奴仆，然后回到塔伦米尔去见大法师沃迪恩·伍德格莱尔。",
        },
        objectives = {
            enUS = { "Dalaran Summoner slain ×6", "Elemental Slave slain ×12" },
            zhCN = { "击杀达拉然召唤师 ×6", "击杀元素奴仆 ×12" },
        },
        rewards = {
            xp = 2050,
        },
    },
    [92434] = {
        name = {
            enUS = "Blood in the Streets",
            zhCN = "喋血街头",
        },
        level = 34,
        min = 30,
        faction = "H",
        instances = { "city-of-dalaran" },
        newInForeverChain = true,
        start = {
            kind = "npc",
            id = 2410,
            name = {
                enUS = "Magus Wordeen Voidglare",
                zhCN = "大法师沃迪恩·伍德格莱尔",
            },
            map = 1424,
            x = 61.6,
            y = 20.85,
        },
        finish = {
            kind = "npc",
            id = 269127,
            name = {
                enUS = "Image of Archmage Modera",
                zhCN = "大法师茉德拉的影像",
            },
            map = 1416,
        },
        before = { 545, 93680 },
        after = { 96984 },
        summary = {
            enUS = "Find a way into Dalaran along Lordamere Lake and report to the Image of Archmage Modera outside the city.",
            zhCN = "沿洛丹米尔湖找到进入达拉然的路，向城外的大法师茉德拉的影像报到。",
        },
        objectives = {
            enUS = { "Grimy Key (provided)", "Find a way into Dalaran along the Lordamere Lake" },
            zhCN = { "污秽的钥匙 (Grimy Key)（任务提供）", "沿洛丹米尔湖找到进入达拉然的路" },
        },
        rewards = {
            xp = 270,
        },
    },
    [96984] = {
        name = {
            enUS = "Heart of Disruption",
            zhCN = "动乱之源",
        },
        level = 33,
        min = 24,
        faction = "H",
        instances = { "city-of-dalaran" },
        newInForeverChain = true,
        start = {
            kind = "npc",
            id = 269127,
            name = {
                enUS = "Image of Archmage Modera",
                zhCN = "大法师茉德拉的影像",
            },
            map = 1421,
            x = 68.6,
            y = 45.2,
        },
        finish = {
            kind = "npc",
            id = 2410,
            name = {
                enUS = "Magus Wordeen Voidglare",
                zhCN = "大法师沃迪恩·伍德格莱尔",
            },
            map = 1424,
            x = 61.6,
            y = 20.85,
        },
        before = { 545, 93680, 92434 },
        after = { 97287 },
        summary = {
            enUS = "Collect the Arcane Mote in the City of Dalaran for Magus Wordeen Voidglare in Tarren Mill. The Image of Archmage Modera hands you the Dalaran Sewer Key with the quest.",
            zhCN = "在达拉然城里取得奥术微粒，带给塔伦米尔的大法师沃迪恩·伍德格莱尔。接任务时大法师茉德拉的影像会交给你达拉然下水道钥匙。",
        },
        objectives = {
            enUS = { "Arcane Mote" },
            zhCN = { "奥术微粒" },
        },
        rewards = {
            xp = 3950,
            choices = {
                {
                    id = 279842,
                    count = 1,
                },
                {
                    id = 279843,
                    count = 1,
                },
                {
                    id = 279844,
                    count = 1,
                },
            },
        },
    },
    [95775] = {
        name = {
            enUS = "The Drowned City",
            zhCN = "沉没之城",
        },
        level = 40,
        min = 30,
        faction = "H",
        instances = { "drowned-city" },
        newInForeverChain = true,
        start = {
            kind = "npc",
            id = 2519,
            name = {
                enUS = "Kin'weelay",
                zhCN = "肯维雷",
            },
            map = 1434,
            x = 32.3,
            y = 27.7,
        },
        finish = {
            kind = "npc",
            id = 2519,
            name = {
                enUS = "Kin'weelay",
                zhCN = "肯维雷",
            },
            map = 1434,
            x = 32.3,
            y = 27.7,
        },
        before = { 629, 95748, 95770 },
        summary = {
            enUS = "Make rubbings of the four tablets of I'lalai in the Drowned City.",
            zhCN = "用兽皮和木炭拓印沉没之城里的四块伊拉莱石板。",
        },
        objectives = {
            enUS = { "First Tablet of I'lalai", "Second Tablet of I'lalai", "Third Tablet of I'lalai", "Fourth Tablet of I'lalai" },
            zhCN = { "伊拉莱第一石板", "伊拉莱第二石板", "伊拉莱第三石板", "伊拉莱第四石板" },
        },
        rewards = {
            xp = 8426,
            reputation = {
                {
                    name = {
                        enUS = "Darkspear Trolls",
                        zhCN = "暗矛巨魔",
                    },
                    value = 100,
                },
                {
                    name = {
                        enUS = "Orgrimmar",
                        zhCN = "奥格瑞玛",
                    },
                    value = 100,
                },
            },
        },
    },
    [95776] = {
        name = {
            enUS = "The Only Good Brinescale...",
            zhCN = "唯一的好盐鳞……",
        },
        level = 38,
        min = 30,
        faction = "H",
        instances = { "drowned-city" },
        newInForeverChain = true,
        start = {
            kind = "npc",
            id = 2464,
            name = {
                enUS = "Commander Aggro'gosh",
                zhCN = "指挥官阿格罗戈什",
            },
            map = 1434,
            x = 32.2,
            y = 28.9,
        },
        finish = {
            kind = "npc",
            id = 2464,
            name = {
                enUS = "Commander Aggro'gosh",
                zhCN = "指挥官阿格罗戈什",
            },
            map = 1434,
            x = 32.2,
            y = 28.9,
        },
        before = { 629, 95748, 95773 },
        summary = {
            enUS = "Defeat Var'Taka in the Drowned City.",
            zhCN = "在沉没之城击杀瓦尔塔卡。",
        },
        objectives = {
            enUS = { "Var'Taka slain" },
            zhCN = { "击杀瓦尔塔卡" },
        },
        rewards = {
            xp = 9496,
            money = 13000,
            choices = {
                {
                    id = 279888,
                    count = 1,
                },
                {
                    id = 279889,
                    count = 1,
                },
            },
            reputation = {
                {
                    name = {
                        enUS = "Darkspear Trolls",
                        zhCN = "暗矛巨魔",
                    },
                    value = 100,
                },
                {
                    name = {
                        enUS = "Orgrimmar",
                        zhCN = "奥格瑞玛",
                    },
                    value = 100,
                },
            },
        },
    },
    [96774] = {
        name = {
            enUS = "Ancient Gurubashi Idol",
            zhCN = "上古古拉巴什神像",
        },
        level = 40,
        min = 30,
        faction = "H",
        instances = { "drowned-city" },
        start = {
            kind = "npc",
            id = 264074,
            name = {
                enUS = "Mazu'kon",
                zhCN = "马祖康",
            },
            map = 1412,
            x = 32.4,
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
            x = 32.4,
            y = 20.6,
        },
        summary = {
            enUS = "Recover the ancient Gurubashi idol.",
            zhCN = "取回上古古拉巴什神像。",
        },
        objectives = {
            enUS = { "Ancient Gurubashi Idol" },
            zhCN = { "上古古拉巴什神像" },
        },
        rewards = {
            xp = 8775,
            money = 10000,
            reputation = {
                {
                    name = {
                        enUS = "Earthen Ring",
                        zhCN = "大地之环",
                    },
                    value = 300,
                },
                {
                    name = {
                        enUS = "Darkspear Trolls",
                        zhCN = "暗矛巨魔",
                    },
                    value = 150,
                },
            },
        },
    },
    [92066] = {
        name = {
            enUS = "The Twin Bears",
            zhCN = "双生熊神",
        },
        level = 55,
        min = 47,
        instances = { "blackmaw-hold" },
        finish = {
            kind = "npc",
            id = 249853,
            name = {
                enUS = "Lorekeeper Nok",
                zhCN = "博学者诺克",
            },
        },
        summary = {
            enUS = "Recover the Totems of Ursoc and Ursol in Blackmaw Hold for Lorekeeper Nok at Ursolan.",
            zhCN = "在黑喉要塞找回乌索克和乌索尔的图腾，交给乌索兰的博学者诺克。",
        },
        objectives = {
            enUS = { "Totem of Ursoc", "Totem of Ursol" },
            zhCN = { "乌索克的图腾", "乌索尔的图腾" },
        },
        rewards = {
            xp = 11300,
            choices = {
                {
                    id = 279891,
                    count = 1,
                },
                {
                    id = 279892,
                    count = 1,
                },
            },
            reputation = {
                {
                    name = {
                        enUS = "Timbermaw Hold",
                        zhCN = "木喉要塞",
                    },
                    value = 150,
                },
            },
        },
    },
    [92069] = {
        name = {
            enUS = "Claws That Rend, Tusks that Gore",
            zhCN = "撕裂之爪，刺骨之牙",
        },
        level = 58,
        min = 45,
        instances = { "blackmaw-hold" },
        start = {
            kind = "npc",
            id = 8405,
            name = {
                enUS = "Ogtinc",
                zhCN = "奥汀克",
            },
            map = 1447,
            x = 42.4,
            y = 42.6,
        },
        finish = {
            kind = "npc",
            id = 8405,
            name = {
                enUS = "Ogtinc",
                zhCN = "奥汀克",
            },
            map = 1447,
            x = 42.4,
            y = 42.6,
        },
        summary = {
            enUS = "Bring the Claws of the Great Bear and the Tusks of the Unbroken to Ogtinc in Azshara.",
            zhCN = "把巨熊之爪和不屈者之牙交给艾萨拉的奥汀克。",
        },
        objectives = {
            enUS = { "Claws of the Great Bear", "Tusks of the Unbroken" },
            zhCN = { "巨熊之爪", "不屈者之牙" },
        },
        rewards = {
            xp = 12400,
            choices = {
                {
                    id = 260213,
                    count = 1,
                },
                {
                    id = 260214,
                    count = 1,
                },
                {
                    id = 260215,
                    count = 1,
                },
            },
            reputation = {
                {
                    name = {
                        enUS = "Timbermaw Hold",
                        zhCN = "木喉要塞",
                    },
                    value = 150,
                },
            },
        },
    },
    [92344] = {
        name = {
            enUS = "Get to the Roots of It",
            zhCN = "追根溯源",
        },
        level = 55,
        min = 45,
        faction = "A",
        instances = { "blackmaw-hold" },
        newInForeverChain = true,
        start = {
            kind = "npc",
            id = 4217,
            name = {
                enUS = "Mathrengyl Bearwalker",
                zhCN = "玛斯雷·驭熊者",
            },
            map = 1457,
            x = 35.4,
            y = 8.4,
        },
        finish = {
            kind = "npc",
            id = 4217,
            name = {
                enUS = "Mathrengyl Bearwalker",
                zhCN = "玛斯雷·驭熊者",
            },
            map = 1457,
            x = 35.4,
            y = 8.4,
        },
        before = { 92345 },
        summary = {
            enUS = "Gather ten Nordrassil Root Caps in Blackmaw Hold for Mathrengyl Bearwalker in Darnassus.",
            zhCN = "在黑喉要塞采集十个诺达希尔根帽，交给达纳苏斯的玛斯雷·驭熊者。",
        },
        objectives = {
            enUS = { "Nordrassil Root Cap ×10" },
            zhCN = { "诺达希尔根帽 ×10" },
        },
        rewards = {
            xp = 11300,
            money = 13419,
            reputation = {
                {
                    name = {
                        enUS = "Darnassus",
                        zhCN = "达纳苏斯",
                    },
                    value = 150,
                },
            },
        },
    },
    [97173] = {
        name = {
            enUS = "Blackmaw Magic",
            zhCN = "黑喉魔法",
        },
        level = 59,
        min = 52,
        faction = "A",
        instances = { "blackmaw-hold" },
        start = {
            kind = "npc",
            id = 31439,
            name = {
                enUS = "Archmage Timear",
                zhCN = "大法师提迈尔",
            },
            map = 1416,
            x = 15.4,
            y = 74.1,
        },
        finish = {
            kind = "npc",
            id = 31439,
            name = {
                enUS = "Archmage Timear",
                zhCN = "大法师提迈尔",
            },
            map = 1416,
            x = 15.4,
            y = 74.1,
        },
        summary = {
            enUS = "Retrieve a Blackmaw Ritual Totem from Blackmaw Hold.",
            zhCN = "在黑喉要塞取得黑喉仪祭图腾。",
        },
        objectives = {
            enUS = { "Blackmaw Ritual Totem" },
            zhCN = { "黑喉仪祭图腾" },
        },
        rewards = {
            xp = 12800,
            money = 22713,
            reputation = {
                {
                    name = {
                        enUS = "Kirin Tor",
                        zhCN = "肯瑞托",
                    },
                    value = 300,
                },
                {
                    name = {
                        enUS = "Darnassus",
                        zhCN = "达纳苏斯",
                    },
                    value = 150,
                },
            },
        },
    },
    [97327] = {
        name = {
            enUS = "Blackmaw Pouches",
            zhCN = "黑喉袋子",
        },
        level = 60,
        min = 55,
        instances = { "blackmaw-hold" },
        start = {
            kind = "npc",
            id = 235903,
            name = {
                enUS = "Ekkal",
                zhCN = "埃卡尔",
            },
            map = 1447,
            x = 42.0,
            y = 38.9,
        },
        finish = {
            kind = "npc",
            id = 235903,
            name = {
                enUS = "Ekkal",
                zhCN = "埃卡尔",
            },
            map = 1447,
            x = 42.0,
            y = 38.9,
        },
        summary = {
            enUS = "Recover five Blackmaw Pouches for Ekkal at the Ruins of Eldarath in Azshara.",
            zhCN = "为艾萨拉埃达拉斯废墟的埃卡尔找回五个黑喉袋子。",
        },
        objectives = {
            enUS = { "Blackmaw Pouch ×5" },
            zhCN = { "黑喉袋子 ×5" },
        },
        rewards = {
            xp = 13200,
            money = 24300,
            reputation = {
                {
                    name = {
                        enUS = "Timbermaw Hold",
                        zhCN = "木喉要塞",
                    },
                    value = 150,
                },
            },
        },
    },
    [94980] = {
        name = {
            enUS = "Krol'dok Moulding",
            zhCN = "克罗多克铸件",
        },
        level = 41,
        min = 38,
        faction = "A",
        instances = { "kroldok-stronghold" },
        finish = {
            kind = "npc",
            id = 259250,
            name = {
                enUS = "Alphonse Dumas",
                zhCN = "阿尔方斯·杜马斯",
            },
            map = 2548,
            x = 64.4,
            y = 82.0,
        },
        after = { 94981 },
        summary = {
            enUS = "Find someone at Farholde Keep who recognizes the mould.",
            zhCN = "在法霍德要塞找认得这块铸件的人。",
        },
        rewards = {
            xp = 3300,
            money = 5500,
            items = {
                {
                    id = 267138,
                    count = 1,
                },
            },
        },
    },
    [94981] = {
        name = {
            enUS = "Key Ingredients",
            zhCN = "关键耗材",
        },
        level = 41,
        min = 38,
        faction = "A",
        instances = { "kroldok-stronghold" },
        start = {
            kind = "npc",
            id = 259250,
            name = {
                enUS = "Alphonse Dumas",
                zhCN = "阿尔方斯·杜马斯",
            },
            map = 2548,
            x = 64.4,
            y = 82.0,
        },
        finish = {
            kind = "npc",
            id = 259250,
            name = {
                enUS = "Alphonse Dumas",
                zhCN = "阿尔方斯·杜马斯",
            },
            map = 2548,
            x = 64.4,
            y = 82.0,
        },
        before = { 94980 },
        summary = {
            enUS = "Bring four Thick Leather and twelve Iron Bars to Alphonse Dumas.",
            zhCN = "把四张厚皮和十二块铁锭交给阿尔方斯·杜马斯。",
        },
        objectives = {
            enUS = { "Thick Leather ×4", "Iron Bar ×12" },
            zhCN = { "厚皮 ×4", "铁锭 ×12" },
        },
        rewards = {
            xp = 3300,
            money = 5500,
            items = {
                {
                    id = 267089,
                    count = 1,
                },
            },
        },
    },
    [94983] = {
        name = {
            enUS = "Twilight Mementos",
            zhCN = "暮光遗物",
        },
        level = 42,
        min = 38,
        faction = "A",
        instances = { "kroldok-stronghold" },
        newInForeverChain = true,
        start = {
            kind = "npc",
            id = 258023,
            name = {
                enUS = "Sergeant Riftan",
                zhCN = "里夫坦中士",
            },
            map = 2548,
            x = 30.4,
            y = 49.0,
        },
        finish = {
            kind = "npc",
            id = 258023,
            name = {
                enUS = "Sergeant Riftan",
                zhCN = "里夫坦中士",
            },
            map = 2548,
            x = 30.4,
            y = 49.0,
        },
        before = { 94879, 94886, 94888, 94889, 94890 },
        after = { 94997, 94998 },
        summary = {
            enUS = "Collect eight Cultist Bangles in Krol’dok Stronghold.",
            zhCN = "在克罗多克要塞收集八只暮光手镯。",
        },
        objectives = {
            enUS = { "Twilight Bangle ×8" },
            zhCN = { "暮光手镯 ×8" },
        },
        rewards = {
            xp = 10212,
            reputation = {
                {
                    name = {
                        enUS = "Brotherhood of the Horse",
                        zhCN = "铁马兄弟会",
                    },
                    value = 150,
                },
            },
        },
    },
    [94998] = {
        name = {
            enUS = "Curios of Curiosity",
            zhCN = "奇珍异宝",
        },
        level = 42,
        min = 38,
        faction = "A",
        instances = { "kroldok-stronghold" },
        newInForeverChain = true,
        start = {
            kind = "npc",
            id = 257591,
            name = {
                enUS = "Ashe Amberhall",
                zhCN = "艾什·安伯霍尔",
            },
            map = 2548,
            x = 66.7,
            y = 81.1,
        },
        finish = {
            kind = "npc",
            id = 259287,
            name = {
                enUS = "Melanie Sable",
                zhCN = "梅兰妮·萨布尔",
            },
            map = 2548,
            x = 66.2,
            y = 83.3,
        },
        before = { 94879, 94886, 94888, 94889, 94890, 94983, 94997 },
        summary = {
            enUS = "Bring the Satchel of Mementos to Melanie Sable.",
            zhCN = "把遗物背包交给梅兰妮·萨布尔。",
        },
        rewards = {
            xp = 3450,
            money = 5500,
            items = {
                {
                    id = 268036,
                    count = 1,
                },
            },
            choices = {
                {
                    id = 279850,
                    count = 1,
                },
            },
            reputation = {
                {
                    name = {
                        enUS = "Brotherhood of the Horse",
                        zhCN = "铁马兄弟会",
                    },
                    value = 100,
                },
            },
        },
    },
    [95924] = {
        name = {
            enUS = "Panic at the Digsite",
            zhCN = "挖掘场的恐慌",
        },
        level = 60,
        min = 55,
        faction = "A",
        instances = { "shapers-terrace" },
        start = {
            kind = "npc",
            id = 8256,
            name = {
                enUS = "Curator Thorius",
                zhCN = "索里奥斯馆长",
            },
            map = 1455,
            x = 71.5,
            y = 16.6,
        },
        finish = {
            kind = "npc",
            id = 8256,
            name = {
                enUS = "Curator Thorius",
                zhCN = "索里奥斯馆长",
            },
            map = 1455,
            x = 71.5,
            y = 16.6,
        },
        summary = {
            enUS = "Defeat six Ravasaur Matriarchs, nine Ironhide Ravasaurs, and Venomridge.",
            zhCN = "击杀六只暴掠龙女王、九只铁皮暴掠龙和毒脊。",
        },
        objectives = {
            enUS = { "Venomridge slain", "Ravasaur Matriarch slain ×6", "Ironhide Ravasaur slain ×9" },
            zhCN = { "击杀毒脊", "击杀暴掠龙女王 ×6", "击杀铁皮暴掠龙 ×9" },
        },
        rewards = {
            xp = 17655,
            money = 9000,
            choices = {
                {
                    id = 279903,
                    count = 1,
                },
                {
                    id = 279905,
                    count = 1,
                },
            },
            reputation = {
                {
                    name = {
                        enUS = "Ironforge",
                        zhCN = "铁炉堡",
                    },
                    value = 100,
                },
                {
                    name = {
                        enUS = "Stormwind",
                        zhCN = "暴风城",
                    },
                    value = 50,
                },
            },
        },
    },
    [95925] = {
        name = {
            enUS = "Mapping the Way Forward",
            zhCN = "绘制前路",
        },
        level = 60,
        min = 55,
        faction = "A",
        instances = { "shapers-terrace" },
        start = {
            kind = "npc",
            id = 8256,
            name = {
                enUS = "Curator Thorius",
                zhCN = "索里奥斯馆长",
            },
            map = 1455,
            x = 71.5,
            y = 16.6,
        },
        finish = {
            kind = "npc",
            id = 8256,
            name = {
                enUS = "Curator Thorius",
                zhCN = "索里奥斯馆长",
            },
            map = 1455,
            x = 71.5,
            y = 16.6,
        },
        summary = {
            enUS = "Record five landmarks on the explorer’s map inside Shaper’s Terrace.",
            zhCN = "在塑造者之台的探索者地图上记下五处地标。",
        },
        objectives = {
            enUS = { "Pillar of Assimilation", "The Achromatic Crystal", "The Western Gates", "The Regrowth Vestibule", "The Unearthed Stone Watcher" },
            zhCN = { "同化之柱", "无色水晶", "西部大门", "愈合前厅", "出土的石头卫士" },
        },
        rewards = {
            xp = 17655,
            items = {
                {
                    id = 271770,
                    count = 1,
                },
            },
            choices = {
                {
                    id = 279908,
                    count = 1,
                },
                {
                    id = 279910,
                    count = 1,
                },
                {
                    id = 279912,
                    count = 1,
                },
            },
            reputation = {
                {
                    name = {
                        enUS = "Ironforge",
                        zhCN = "铁炉堡",
                    },
                    value = 100,
                },
                {
                    name = {
                        enUS = "Stormwind",
                        zhCN = "暴风城",
                    },
                    value = 50,
                },
            },
        },
    },
    [96335] = {
        name = {
            enUS = "The Man in the Iron Chains",
            zhCN = "铁链囚徒",
        },
        level = 53,
        min = 48,
        instances = { "alcaz-prison" },
        start = {
            kind = "npc",
            name = {
                enUS = "Mason Connery",
                zhCN = "梅森·康纳利",
            },
        },
        inside = true,
        finish = {
            kind = "npc",
            name = {
                enUS = "Mason Connery",
                zhCN = "梅森·康纳利",
            },
        },
        after = { 95263, 96337 },
        summary = {
            enUS = "Take the Ornate Shackle Key from The Questioner inside Alcaz Prison.",
            zhCN = "在奥卡兹监狱从“质问者”身上夺取华丽的镣铐钥匙。",
        },
        objectives = {
            enUS = { "Ornate Shackle Key" },
            zhCN = { "华丽的镣铐钥匙" },
        },
        rewards = {
            xp = 2860,
        },
    },
    [96337] = {
        name = {
            enUS = "More Valuable Than Gold",
            zhCN = "可贵胜金",
        },
        level = 53,
        min = 48,
        instances = { "alcaz-prison" },
        newInForeverChain = true,
        start = {
            kind = "npc",
            name = {
                enUS = "Mason Connery",
                zhCN = "梅森·康纳利",
            },
        },
        inside = true,
        finish = {
            kind = "object",
            id = 611086,
            name = {
                enUS = "Connery's Strongbox",
                zhCN = "康纳利的提箱",
            },
            map = 1436,
            x = 43.4,
            y = 67.9,
        },
        before = { 96335 },
        after = { 96376, 96377, 96379 },
        summary = {
            enUS = "Use Mason Connery’s note to find his hidden treasure.",
            zhCN = "根据梅森·康纳利的便条找到他藏起来的宝物。",
        },
        objectives = {
            enUS = { "Find Mason Connery's treasure" },
            zhCN = { "找到梅森·康纳利的宝物" },
        },
        rewards = {
            xp = 11550,
        },
    },
    [96377] = {
        name = {
            enUS = "State Secrets",
            zhCN = "国家机密",
        },
        level = 53,
        min = 48,
        faction = "A",
        instances = { "alcaz-prison" },
        newInForeverChain = true,
        start = {
            kind = "npc",
            id = 6946,
            name = {
                zhCN = "“剃刀”雷吉克",
            },
            map = 1453,
            x = 78.3,
            y = 70.7,
        },
        before = { 96337 },
        summary = {
            enUS = "Locate Mason Connery’s treasure.",
            zhCN = "找到梅森·康纳利的宝物。",
        },
        objectives = {
            enUS = { "Find Mason Connery's treasure" },
            zhCN = { "找到梅森·康纳利的宝物" },
        },
        rewards = {
            xp = 6550,
        },
    },
    [96381] = {
        name = {
            enUS = "A Bit of Wet Work",
            zhCN = "一趟湿活",
        },
        level = 53,
        min = 48,
        faction = "A",
        instances = { "alcaz-prison" },
        newInForeverChain = true,
        start = {
            kind = "npc",
            name = {
                enUS = "Sully McCleary",
                zhCN = "萨利·麦克利里",
            },
            map = 1445,
            x = 63.5,
            y = 42.3,
        },
        finish = {
            kind = "npc",
            name = {
                enUS = "Sully McCleary",
                zhCN = "萨利·麦克利里",
            },
            map = 1445,
            x = 63.5,
            y = 42.3,
        },
        before = { 95198 },
        summary = {
            enUS = "Kill fifteen Strashaz Soldiers and eight Strashaz Enchantresses, then bring Ca'zass's head to Sully McCleary.",
            zhCN = "击杀十五名斯塔莎兹士兵和八名斯塔莎兹女巫，把海潮主母卡扎斯的徽记交给萨利·麦克利里。",
        },
        objectives = {
            enUS = { "Strashaz Soldier slain ×15", "Strashaz Enchantress slain ×8", "Ca'zass's Head" },
            zhCN = { "击杀斯塔莎兹士兵 ×15", "击杀斯塔莎兹女巫 ×8", "卡扎斯的徽记" },
        },
        rewards = {
            xp = 11550,
            money = 8000,
            choices = {
                {
                    id = 279825,
                    count = 1,
                },
                {
                    id = 279826,
                    count = 1,
                },
                {
                    id = 279829,
                    count = 1,
                },
            },
            reputation = {
                {
                    name = {
                        enUS = "Stormwind",
                        zhCN = "暴风城",
                    },
                    value = 100,
                },
                {
                    name = {
                        enUS = "Ironforge",
                        zhCN = "铁炉堡",
                    },
                    value = 100,
                },
            },
        },
    },
    [96772] = {
        name = {
            enUS = "The Dragon's Journal",
            zhCN = "巨龙日记",
        },
        level = 53,
        min = 46,
        faction = "A",
        instances = { "alcaz-prison" },
        start = {
            kind = "npc",
            id = 20735,
            name = {
                enUS = "Archmage Lan'dalock",
                zhCN = "大法师兰达洛克",
            },
            map = 1416,
            x = 15.3,
            y = 73.9,
        },
        finish = {
            kind = "npc",
            id = 20735,
            name = {
                enUS = "Archmage Lan'dalock",
                zhCN = "大法师兰达洛克",
            },
            map = 1416,
            x = 15.3,
            y = 73.9,
        },
        summary = {
            enUS = "Recover Zarla’s journal from inside Alcaz Prison.",
            zhCN = "到奥卡兹监狱深处取回日志。",
        },
        objectives = {
            enUS = { "Journal recovered" },
            zhCN = { "取回日志" },
        },
        rewards = {
            xp = 14410,
            money = 16752,
            reputation = {
                {
                    name = {
                        enUS = "Kirin Tor",
                        zhCN = "肯瑞托",
                    },
                    value = 300,
                },
                {
                    name = {
                        enUS = "Stormwind",
                        zhCN = "暴风城",
                    },
                    value = 150,
                },
            },
        },
    },
    [356] = {
        name = {
            enUS = "Rear Guard Patrol",
            zhCN = "巡查后方",
        },
        level = 11,
        min = 6,
        faction = "H",
        instances = { "ruins-of-lordaeron" },
        newInForeverChain = true,
        start = {
            kind = "npc",
            id = 1495,
            name = {
                enUS = "Deathguard Linnea",
                zhCN = "亡灵卫兵林奈",
            },
            map = 1420,
            x = 65.5,
            y = 60.2,
        },
        finish = {
            kind = "npc",
            id = 1495,
            name = {
                enUS = "Deathguard Linnea",
                zhCN = "亡灵卫兵林奈",
            },
            map = 1420,
            x = 65.5,
            y = 60.2,
        },
        after = { 99156, 92422 },
        summary = {
            enUS = "Kill eight of each of the two assigned undead in Tirisfal Glades.",
            zhCN = "在提瑞斯法林地击杀八只可怕的血僵尸和八只游荡的幽灵。",
        },
        objectives = {
            enUS = { "Dire Blood Zombie slain ×8", "Wandering Spirit slain ×8" },
            zhCN = { "击杀可怕的血僵尸 ×8", "击杀游荡的幽灵 ×8" },
        },
        rewards = {
            xp = 660,
            money = 300,
            reputation = {
                {
                    name = {
                        enUS = "Undercity",
                        zhCN = "幽暗城",
                    },
                    value = 75,
                },
            },
        },
    },
    [99156] = {
        name = {
            enUS = "Rear Guard Patrol",
            zhCN = "巡查后方",
        },
        level = 13,
        min = 10,
        faction = "H",
        instances = { "ruins-of-lordaeron" },
        newInForeverChain = true,
        start = {
            kind = "npc",
            id = 1495,
            name = {
                enUS = "Deathguard Linnea",
                zhCN = "亡灵卫兵林奈",
            },
            map = 1420,
            x = 65.5,
            y = 60.2,
        },
        finish = {
            kind = "npc",
            id = 1495,
            name = {
                enUS = "Deathguard Linnea",
                zhCN = "亡灵卫兵林奈",
            },
            map = 1420,
            x = 65.5,
            y = 60.2,
        },
        before = { 356 },
        after = { 92422 },
        summary = {
            enUS = "Recover the Ripper’s heart for Deathguard Linnea.",
            zhCN = "取回撕裂者的心脏交给亡灵卫兵林奈。",
        },
        objectives = {
            enUS = { "The Ripper's heart" },
            zhCN = { "撕裂者的心脏" },
        },
        rewards = {
            xp = 910,
            choices = {
                {
                    id = 286742,
                    count = 1,
                },
                {
                    id = 286743,
                    count = 1,
                },
                {
                    id = 286744,
                    count = 1,
                },
            },
            reputation = {
                {
                    name = {
                        enUS = "Undercity",
                        zhCN = "幽暗城",
                    },
                    value = 100,
                },
            },
        },
    },
    [447] = {
        name = {
            enUS = "A Recipe For Death",
            zhCN = "致命的配方",
        },
        level = 12,
        min = 9,
        faction = "H",
        instances = { "ruins-of-lordaeron" },
        newInForeverChain = true,
        start = {
            kind = "npc",
            id = 1937,
            name = {
                enUS = "Apothecary Renferrel",
                zhCN = "药剂师伦弗利尔",
            },
            map = 1421,
            x = 42.8,
            y = 40.9,
        },
        finish = {
            kind = "npc",
            id = 2055,
            name = {
                enUS = "Master Apothecary Faranell",
                zhCN = "大药剂师法拉尼尔",
            },
            map = 1458,
            x = 48.4,
            y = 69.4,
        },
        after = { 450, 451, 95216 },
        summary = {
            enUS = "Gather six Grizzled Bear Hearts and six samples of Grizzled Bear Blood.",
            zhCN = "收集六颗灰熊的心脏和六份粘稠的血液。",
        },
        objectives = {
            enUS = { "Grizzled Bear Heart ×6", "Skittering Blood ×6" },
            zhCN = { "灰熊的心脏 ×6", "粘稠的血液 ×6" },
        },
        rewards = {
            xp = 910,
            money = 500,
            items = {
                {
                    id = 3448,
                    count = 20,
                },
            },
            reputation = {
                {
                    name = {
                        enUS = "Undercity",
                        zhCN = "幽暗城",
                    },
                    value = 100,
                },
            },
        },
    },
    [450] = {
        name = {
            enUS = "A Recipe For Death",
            zhCN = "致命的配方",
        },
        level = 15,
        min = 9,
        faction = "H",
        instances = { "ruins-of-lordaeron" },
        newInForeverChain = true,
        start = {
            kind = "npc",
            id = 2055,
            name = {
                enUS = "Master Apothecary Faranell",
                zhCN = "大药剂师法拉尼尔",
            },
            map = 1458,
            x = 48.4,
            y = 69.4,
        },
        finish = {
            kind = "npc",
            id = 1937,
            name = {
                enUS = "Apothecary Renferrel",
                zhCN = "药剂师伦弗利尔",
            },
            map = 1421,
            x = 42.8,
            y = 40.9,
        },
        before = { 447 },
        after = { 451, 95216 },
        summary = {
            enUS = "Recover Berard’s Journal.",
            zhCN = "取回伯纳德的日记。",
        },
        objectives = {
            enUS = { "Berard's Journal" },
            zhCN = { "伯纳德的日记" },
        },
        rewards = {
            xp = 1350,
            money = 1400,
            reputation = {
                {
                    name = {
                        enUS = "Undercity",
                        zhCN = "幽暗城",
                    },
                    value = 150,
                },
            },
        },
    },
    [451] = {
        name = {
            enUS = "A Recipe For Death",
            zhCN = "致命的配方",
        },
        level = 18,
        min = 9,
        faction = "H",
        instances = { "ruins-of-lordaeron" },
        newInForeverChain = true,
        start = {
            kind = "npc",
            id = 1937,
            name = {
                enUS = "Apothecary Renferrel",
                zhCN = "药剂师伦弗利尔",
            },
            map = 1421,
            x = 42.8,
            y = 40.9,
        },
        finish = {
            kind = "npc",
            id = 2055,
            name = {
                enUS = "Master Apothecary Faranell",
                zhCN = "大药剂师法拉尼尔",
            },
            map = 1458,
            x = 48.4,
            y = 69.4,
        },
        before = { 447, 450 },
        after = { 95216 },
        summary = {
            enUS = "Collect six samples of each lake creeper and lurker moss and one hardened tumor.",
            zhCN = "各收集六份湖岸爬行者和湖岸潜藏者苔藓，再带上一块硬瘤。",
        },
        objectives = {
            enUS = { "Lake Skulker Moss ×6", "Lake Creeper Moss ×6", "Hardened Tumor" },
            zhCN = { "湖岸潜藏者苔藓 ×6", "湖岸爬行者苔藓 ×6", "硬瘤" },
        },
        rewards = {
            xp = 2050,
            items = {
                {
                    id = 2458,
                    count = 1,
                },
                {
                    id = 2459,
                    count = 1,
                },
            },
            choices = {
                {
                    id = 3451,
                    count = 1,
                },
                {
                    id = 3582,
                    count = 1,
                },
                {
                    id = 276723,
                    count = 1,
                },
            },
            reputation = {
                {
                    name = {
                        enUS = "Undercity",
                        zhCN = "幽暗城",
                    },
                    value = 200,
                },
            },
        },
    },
    [97289] = {
        name = {
            enUS = "Unending Torment",
            zhCN = "无尽的折磨",
        },
        level = 21,
        min = 16,
        faction = "H",
        instances = { "ruins-of-lordaeron" },
        newInForeverChain = true,
        start = {
            kind = "npc",
            id = 2055,
            name = {
                enUS = "Master Apothecary Faranell",
                zhCN = "大药剂师法拉尼尔",
            },
            map = 1458,
            x = 48.4,
            y = 69.4,
        },
        finish = {
            kind = "npc",
            id = 271613,
            name = {
                enUS = "Unfinished Abomination",
                zhCN = "未完成的憎恶",
            },
            map = 1458,
            x = 46.0,
            y = 62.2,
        },
        before = { 97288 },
        after = { 97290, 97291, 97292 },
        summary = {
            enUS = "Bring the Baron’s head to the body in the Undercity.",
            zhCN = "将男爵的头颅带到幽暗城指定的尸体旁。",
        },
        objectives = {
            enUS = { "The Baron's insignia" },
            zhCN = { "男爵的徽记" },
        },
        rewards = {
            xp = 1650,
            money = 1300,
        },
    },
    [97290] = {
        name = {
            enUS = "Unending Torment",
            zhCN = "无尽的折磨",
        },
        level = 21,
        min = 16,
        faction = "H",
        instances = { "ruins-of-lordaeron" },
        newInForeverChain = true,
        start = {
            kind = "npc",
            id = 271613,
            name = {
                enUS = "Unfinished Abomination",
                zhCN = "未完成的憎恶",
            },
            map = 1458,
            x = 46.0,
            y = 62.2,
        },
        finish = {
            kind = "npc",
            id = 2055,
            name = {
                enUS = "Master Apothecary Faranell",
                zhCN = "大药剂师法拉尼尔",
            },
            map = 1458,
            x = 48.4,
            y = 69.4,
        },
        before = { 97288, 97289 },
        after = { 97291, 97292 },
        summary = {
            enUS = "Go back to Master Apothecary Faranell.",
            zhCN = "回去见大药剂师法拉尼尔。",
        },
        rewards = {
            xp = 1650,
            money = 1300,
            choices = {
                {
                    id = 279867,
                    count = 1,
                },
                {
                    id = 279865,
                    count = 1,
                },
                {
                    id = 279864,
                    count = 1,
                },
            },
        },
    },
    [97291] = {
        name = {
            enUS = "Unending Torment",
            zhCN = "无尽的折磨",
        },
        level = 21,
        min = 15,
        faction = "H",
        instances = { "ruins-of-lordaeron" },
        newInForeverChain = true,
        start = {
            kind = "npc",
            id = 2055,
            name = {
                enUS = "Master Apothecary Faranell",
                zhCN = "大药剂师法拉尼尔",
            },
            map = 1458,
            x = 48.4,
            y = 69.4,
        },
        finish = {
            kind = "npc",
            id = 2055,
            name = {
                enUS = "Master Apothecary Faranell",
                zhCN = "大药剂师法拉尼尔",
            },
            map = 1458,
            x = 48.4,
            y = 69.4,
        },
        before = { 97288, 97289, 97290 },
        after = { 97292 },
        summary = {
            enUS = "Collect a Toxic Skullcap, Blisterweed and an Essence of Agony.",
            zhCN = "收集剧毒骨帽、水疱草和苦楚精华。",
        },
        objectives = {
            enUS = { "Toxic Skullcap", "Blisterweed", "Essence of Agony" },
            zhCN = { "剧毒骨帽", "水疱草", "苦楚精华" },
        },
        rewards = {
            xp = 1650,
            money = 1300,
        },
    },
    [97292] = {
        name = {
            enUS = "Unending Torment",
            zhCN = "无尽的折磨",
        },
        level = 21,
        min = 16,
        faction = "H",
        instances = { "ruins-of-lordaeron" },
        newInForeverChain = true,
        start = {
            kind = "npc",
            id = 2055,
            name = {
                enUS = "Master Apothecary Faranell",
                zhCN = "大药剂师法拉尼尔",
            },
            map = 1458,
            x = 48.4,
            y = 69.4,
        },
        finish = {
            kind = "npc",
            id = 2055,
            name = {
                enUS = "Master Apothecary Faranell",
                zhCN = "大药剂师法拉尼尔",
            },
            map = 1458,
            x = 48.4,
            y = 69.4,
        },
        before = { 97288, 97289, 97290, 97291 },
        summary = {
            enUS = "Use the Hissing Serum on the apparatus above the body.",
            zhCN = "把嘶嘶血清注入尸体上方的装置。",
        },
        objectives = {
            enUS = { "Hissing Serum applied", "Hissing Serum" },
            zhCN = { "施用嘶嘶血清", "嘶嘶血清" },
        },
        rewards = {
            xp = 1650,
            money = 1300,
        },
    },
    [95787] = {
        name = {
            enUS = "Take Two With Water",
            zhCN = "就水服下两片",
        },
        level = 40,
        min = 30,
        faction = "A",
        instances = { "drowned-city" },
        newInForeverChain = true,
        start = {
            kind = "npc",
            id = 2277,
            name = {
                enUS = "Loremaster Dibbs",
                zhCN = "博学者迪布斯",
            },
            map = 1424,
            x = 50.6,
            y = 57.1,
        },
        finish = {
            kind = "npc",
            id = 2277,
            name = {
                enUS = "Loremaster Dibbs",
                zhCN = "博学者迪布斯",
            },
            map = 1424,
            x = 50.6,
            y = 57.1,
        },
        before = { 203, 204, 207, 205, 95786 },
        after = { 95799 },
        summary = {
            enUS = "Make rubbings of the four tablets of I'lalai in the Drowned City.",
            zhCN = "用兽皮和木炭拓印沉没之城里的四块伊拉莱石板。",
        },
        objectives = {
            enUS = { "First Tablet of I'lalai", "Second Tablet of I'lalai", "Third Tablet of I'lalai", "Fourth Tablet of I'lalai" },
            zhCN = { "伊拉莱第一石板", "伊拉莱第二石板", "伊拉莱第三石板", "伊拉莱第四石板" },
        },
        rewards = {
            xp = 8426,
            money = 15000,
            reputation = {
                {
                    name = {
                        enUS = "Stormwind",
                        zhCN = "暴风城",
                    },
                    value = 100,
                },
            },
        },
    },
    [95788] = {
        name = {
            enUS = "Magics of the Drowned City",
            zhCN = "沉没之城的魔法",
        },
        level = 40,
        min = 30,
        faction = "A",
        instances = { "drowned-city" },
        newInForeverChain = true,
        start = {
            kind = "npc",
            id = 2277,
            name = {
                enUS = "Loremaster Dibbs",
                zhCN = "博学者迪布斯",
            },
            map = 1424,
            x = 50.6,
            y = 57.1,
        },
        finish = {
            kind = "npc",
            id = 2277,
            name = {
                enUS = "Loremaster Dibbs",
                zhCN = "博学者迪布斯",
            },
            map = 1424,
            x = 50.6,
            y = 57.1,
        },
        before = { 203, 204, 207, 205, 95786 },
        after = { 95798 },
        summary = {
            enUS = "Collect five I'lalai Fetishes from the trolls of the Drowned City.",
            zhCN = "从沉没之城的巨魔身上收集五个伊拉莱神像。",
        },
        objectives = {
            enUS = { "I'lalai Fetish ×5" },
            zhCN = { "伊拉莱神像 ×5" },
        },
        rewards = {
            xp = 8426,
            reputation = {
                {
                    name = {
                        enUS = "Stormwind",
                        zhCN = "暴风城",
                    },
                    value = 100,
                },
            },
        },
    },
    [95789] = {
        name = {
            enUS = "Shady Saltseers",
            zhCN = "可疑的盐水先知",
        },
        level = 40,
        min = 34,
        instances = { "drowned-city" },
        start = {
            kind = "npc",
            id = 773,
            name = {
                enUS = "Krazek",
                zhCN = "克拉兹克",
            },
            map = 1434,
            x = 27,
            y = 77.2,
        },
        finish = {
            kind = "npc",
            id = 773,
            name = {
                enUS = "Krazek",
                zhCN = "克拉兹克",
            },
            map = 1434,
            x = 27.0,
            y = 77.2,
        },
        summary = {
            enUS = "Collect ten voodoo-infused artifacts.",
            zhCN = "收集十件注入巫毒的神器。",
        },
        objectives = {
            enUS = { "Voodoo Infused Artifact ×10" },
            zhCN = { "注入巫毒的神器 ×10" },
        },
        rewards = {
            xp = 10432,
            money = 10000,
            choices = {
                {
                    id = 279882,
                    count = 1,
                },
                {
                    id = 279930,
                    count = 1,
                },
            },
            reputation = {
                {
                    name = {
                        enUS = "Booty Bay",
                        zhCN = "藏宝海湾",
                    },
                    value = 100,
                },
                {
                    name = {
                        enUS = "Ratchet",
                        zhCN = "棘齿城",
                    },
                    value = 50,
                },
                {
                    name = {
                        enUS = "Gadgetzan",
                        zhCN = "加基森",
                    },
                    value = 50,
                },
                {
                    name = {
                        enUS = "Everlook",
                        zhCN = "永望镇",
                    },
                    value = 50,
                },
            },
        },
    },
    [95791] = {
        name = {
            enUS = "The Saltseer Captain",
            zhCN = "盐水先知船长",
        },
        level = 40,
        min = 34,
        instances = { "drowned-city" },
        start = {
            kind = "npc",
            id = 773,
            name = {
                enUS = "Krazek",
                zhCN = "克拉兹克",
            },
            map = 1434,
            x = 27,
            y = 77.2,
        },
        finish = {
            kind = "npc",
            id = 773,
            name = {
                enUS = "Krazek",
                zhCN = "克拉兹克",
            },
            map = 1434,
            x = 27.0,
            y = 77.2,
        },
        summary = {
            enUS = "Defeat Captain Dreadrise and three Saltseer Coroners in the Drowned City.",
            zhCN = "击杀德雷德莱斯船长和三名盐水先知验尸官。",
        },
        objectives = {
            enUS = { "Captain Dreadrise slain", "Saltseer Coroner slain ×3" },
            zhCN = { "击杀德雷德莱斯船长", "击杀盐水先知验尸官 ×3" },
        },
        rewards = {
            xp = 10432,
            choices = {
                {
                    id = 279883,
                    count = 1,
                },
                {
                    id = 279884,
                    count = 1,
                },
            },
            reputation = {
                {
                    name = {
                        enUS = "Booty Bay",
                        zhCN = "藏宝海湾",
                    },
                    value = 100,
                },
                {
                    name = {
                        enUS = "Gadgetzan",
                        zhCN = "加基森",
                    },
                    value = 50,
                },
                {
                    name = {
                        enUS = "Everlook",
                        zhCN = "永望镇",
                    },
                    value = 50,
                },
                {
                    name = {
                        enUS = "Ratchet",
                        zhCN = "棘齿城",
                    },
                    value = 50,
                },
            },
        },
    },
    [97130] = {
        name = {
            enUS = "Ancient Gurubashi Secrets",
            zhCN = "上古古拉巴什秘密",
        },
        level = 40,
        min = 34,
        faction = "A",
        instances = { "drowned-city" },
        start = {
            kind = "npc",
            id = 31439,
            name = {
                enUS = "Archmage Timear",
                zhCN = "大法师提迈尔",
            },
            map = 1416,
            x = 15.6,
            y = 73.6,
        },
        finish = {
            kind = "npc",
            id = 31439,
            name = {
                enUS = "Archmage Timear",
                zhCN = "大法师提迈尔",
            },
            map = 1416,
            x = 15.6,
            y = 73.6,
        },
        summary = {
            enUS = "Recover the ancient Gurubashi idol.",
            zhCN = "取回上古古拉巴什神像。",
        },
        objectives = {
            enUS = { "Ancient Gurubashi Idol" },
            zhCN = { "上古古拉巴什神像" },
        },
        rewards = {
            xp = 10432,
            money = 5000,
            reputation = {
                {
                    name = {
                        enUS = "Kirin Tor",
                        zhCN = "肯瑞托",
                    },
                    value = 300,
                },
                {
                    name = {
                        enUS = "Stormwind",
                        zhCN = "暴风城",
                    },
                    value = 150,
                },
            },
        },
    },
    [92065] = {
        name = {
            enUS = "Blackmaw Reclamation",
            zhCN = "光复黑喉",
        },
        level = 60,
        min = 47,
        instances = { "blackmaw-hold" },
        newInForeverChain = true,
        start = {
            kind = "npc",
            id = 6651,
            name = {
                enUS = "Gatekeeper Rageroar",
                zhCN = "护门者拉格罗尔",
            },
            map = 1447,
            x = 42.4,
            y = 20.2,
        },
        finish = {
            kind = "npc",
            id = 6651,
            name = {
                enUS = "Gatekeeper Rageroar",
                zhCN = "护门者拉格罗尔",
            },
            map = 1447,
            x = 42.4,
            y = 20.2,
        },
        before = { 86746, 86792, 86796, 86752, 86777, 86797, 86798, 87346, 86814 },
        summary = {
            enUS = "Bring the head of Valrox Darkhoof to the gatekeeper at Ursolan.",
            zhCN = "将瓦罗克斯·暗蹄的头颅交给乌索兰的护门者拉格罗尔。",
        },
        objectives = {
            enUS = { "Head of Valrox Darkhoof" },
            zhCN = { "瓦罗克斯·暗蹄的头颅" },
        },
        rewards = {
            xp = 13200,
            choices = {
                {
                    id = 260216,
                    count = 1,
                },
                {
                    id = 260217,
                    count = 1,
                },
                {
                    id = 260218,
                    count = 1,
                },
                {
                    id = 260219,
                    count = 1,
                },
            },
            reputation = {
                {
                    name = {
                        enUS = "Timbermaw Hold",
                        zhCN = "木喉要塞",
                    },
                    value = 150,
                },
            },
        },
    },
    [92070] = {
        name = {
            enUS = "A Lost Memento",
            zhCN = "遗失的信物",
        },
        level = 55,
        min = 47,
        instances = { "blackmaw-hold" },
        finish = {
            kind = "npc",
            id = 249855,
            name = {
                enUS = "Unele",
                zhCN = "乌内尔",
            },
            map = 1447,
            x = 43.0,
            y = 18.2,
        },
        summary = {
            enUS = "Find the owner of the feathered charm necklace, a child’s keepsake from the Blackmaw furbolgs.",
            zhCN = "为这条羽饰护符项链寻找失主，它像是黑喉熊怪孩子的心爱之物。",
        },
        objectives = {
            enUS = { "Feathered charm necklace" },
            zhCN = { "羽饰护符项链" },
        },
        rewards = {
            xp = 11300,
            choices = {
                {
                    id = 279893,
                    count = 1,
                },
            },
            reputation = {
                {
                    name = {
                        enUS = "Timbermaw Hold",
                        zhCN = "木喉要塞",
                    },
                    value = 100,
                },
            },
        },
    },
    [92343] = {
        name = {
            enUS = "Get to the Roots of It",
            zhCN = "追根溯源",
        },
        level = 55,
        min = 45,
        faction = "H",
        instances = { "blackmaw-hold" },
        newInForeverChain = true,
        start = {
            kind = "npc",
            id = 5770,
            name = {
                enUS = "Nara Wildmane",
                zhCN = "纳拉·蛮鬃",
            },
            map = 1456,
            x = 75.7,
            y = 31.6,
        },
        finish = {
            kind = "npc",
            id = 5770,
            name = {
                enUS = "Nara Wildmane",
                zhCN = "纳拉·蛮鬃",
            },
            map = 1456,
            x = 75.7,
            y = 31.6,
        },
        before = { 92346 },
        summary = {
            enUS = "Gather ten Nordrassil Root Caps in Blackmaw Hold for Nara Wildmane in Thunder Bluff.",
            zhCN = "在黑喉要塞采集十个诺达希尔根帽，交给雷霆崖的纳拉·蛮鬃。",
        },
        objectives = {
            enUS = { "Nordrassil Root Cap ×10" },
            zhCN = { "诺达希尔根帽 ×10" },
        },
        rewards = {
            xp = 11300,
            money = 13419,
            reputation = {
                {
                    name = {
                        enUS = "Thunder Bluff",
                        zhCN = "雷霆崖",
                    },
                    value = 150,
                },
            },
        },
    },
    [97198] = {
        name = {
            enUS = "Blackmaw Magic",
            zhCN = "黑喉魔法",
        },
        level = 59,
        min = 52,
        faction = "H",
        instances = { "blackmaw-hold" },
        start = {
            kind = "npc",
            id = 259118,
            name = {
                enUS = "Muln Earthfury",
                zhCN = "穆恩·大地之怒",
            },
            map = 1412,
            x = 33.4,
            y = 22.6,
        },
        finish = {
            kind = "npc",
            id = 259118,
            name = {
                enUS = "Muln Earthfury",
                zhCN = "穆恩·大地之怒",
            },
            map = 1412,
            x = 33.4,
            y = 22.6,
        },
        summary = {
            enUS = "Recover a Blackmaw Ritual Totem.",
            zhCN = "取回黑喉仪祭图腾。",
        },
        objectives = {
            enUS = { "Blackmaw Ritual Totem" },
            zhCN = { "黑喉仪祭图腾" },
        },
        rewards = {
            xp = 16100,
            money = 27456,
            reputation = {
                {
                    name = {
                        enUS = "Earthen Ring",
                        zhCN = "大地之环",
                    },
                    value = 300,
                },
                {
                    name = {
                        enUS = "Thunder Bluff",
                        zhCN = "雷霆崖",
                    },
                    value = 150,
                },
            },
        },
    },
    [94969] = {
        name = {
            enUS = "Krol’dok No More!",
            zhCN = "踏平克罗多克！",
        },
        level = 42,
        min = 40,
        faction = "A",
        instances = { "kroldok-stronghold" },
        summary = {
            enUS = "Escort Marcus Tilwell out of Krol’dok Stronghold.",
            zhCN = "护送马库斯·提尔威尔到安全地带。",
        },
        rewards = {
            xp = 3450,
        },
    },
    [94997] = {
        name = {
            enUS = "Lingering Essence",
            zhCN = "残留精华",
        },
        level = 42,
        min = 38,
        faction = "A",
        instances = { "kroldok-stronghold" },
        newInForeverChain = true,
        start = {
            kind = "npc",
            id = 258023,
            name = {
                enUS = "Sergeant Riftan",
                zhCN = "里夫坦中士",
            },
            map = 2548,
            x = 30.4,
            y = 49.0,
        },
        finish = {
            kind = "npc",
            id = 257591,
            name = {
                enUS = "Ashe Amberhall",
                zhCN = "艾什·安伯霍尔",
            },
            map = 2548,
            x = 66.7,
            y = 81.1,
        },
        before = { 94879, 94886, 94888, 94889, 94890, 94983 },
        after = { 94998 },
        summary = {
            enUS = "Bring the Satchel of Cursed Mementos to Ashe Amberhall at Farholde Keep.",
            zhCN = "把被诅咒的遗物背包交给法霍德要塞的艾什·安伯霍尔。",
        },
        rewards = {
            xp = 3450,
            money = 5500,
            items = {
                {
                    id = 268035,
                    count = 1,
                },
            },
            reputation = {
                {
                    name = {
                        enUS = "Brotherhood of the Horse",
                        zhCN = "铁马兄弟会",
                    },
                    value = 100,
                },
            },
        },
    },
    [94984] = {
        name = {
            enUS = "Tome of Twilight",
            zhCN = "暮光宝典",
        },
        level = 44,
        min = 39,
        faction = "A",
        instances = { "kroldok-stronghold" },
        newInForeverChain = true,
        start = {
            kind = "npc",
            id = 257591,
            name = {
                enUS = "Ashe Amberhall",
                zhCN = "艾什·安伯霍尔",
            },
            map = 2548,
            x = 66.7,
            y = 81.1,
        },
        finish = {
            kind = "npc",
            id = 257591,
            name = {
                enUS = "Ashe Amberhall",
                zhCN = "艾什·安伯霍尔",
            },
            map = 2548,
            x = 66.7,
            y = 81.1,
        },
        before = { 94881, 94907 },
        summary = {
            enUS = "Recover the Tome of Twilight.",
            zhCN = "取回暮光宝典。",
        },
        objectives = {
            enUS = { "Tome of Twilight" },
            zhCN = { "暮光宝典" },
        },
        rewards = {
            xp = 11044,
            choices = {
                {
                    id = 279854,
                    count = 1,
                },
                {
                    id = 279855,
                    count = 1,
                },
            },
            reputation = {
                {
                    name = {
                        enUS = "Brotherhood of the Horse",
                        zhCN = "铁马兄弟会",
                    },
                    value = 150,
                },
            },
        },
    },
    [94982] = {
        name = {
            enUS = "Eye of Mugg",
            zhCN = "莫格之眼",
        },
        level = 45,
        min = 40,
        faction = "A",
        instances = { "kroldok-stronghold" },
        start = {
            kind = "npc",
            id = 257558,
            name = {
                enUS = "Demar Brant",
                zhCN = "德玛尔·布兰特",
            },
            map = 2548,
            x = 66.6,
            y = 81.0,
        },
        finish = {
            kind = "npc",
            id = 257558,
            name = {
                enUS = "Demar Brant",
                zhCN = "德玛尔·布兰特",
            },
            map = 2548,
            x = 66.6,
            y = 81.0,
        },
        summary = {
            enUS = "Bring the Eye of Mugg to Demar Brant as proof of the Krol'dok leader's death.",
            zhCN = "把莫格之眼交给德玛尔·布兰特，证明克罗多克的头目已死。",
        },
        objectives = {
            enUS = { "Eye of Mugg" },
            zhCN = { "莫格之眼" },
        },
        rewards = {
            xp = 11519,
            money = 13000,
            choices = {
                {
                    id = 279852,
                    count = 1,
                },
                {
                    id = 279853,
                    count = 1,
                },
                {
                    id = 279480,
                    count = 1,
                },
            },
            reputation = {
                {
                    name = {
                        enUS = "Brotherhood of the Horse",
                        zhCN = "铁马兄弟会",
                    },
                    value = 150,
                },
            },
        },
    },
    [94975] = {
        name = {
            enUS = "A Token of Vengeance",
            zhCN = "复仇印记",
        },
        level = 42,
        min = 38,
        faction = "H",
        instances = { "kroldok-stronghold" },
        newInForeverChain = true,
        start = {
            kind = "npc",
            id = 258570,
            name = {
                enUS = "Da'grosh",
                zhCN = "达格罗什",
            },
            map = 2548,
            x = 33.5,
            y = 37.9,
        },
        finish = {
            kind = "npc",
            id = 258570,
            name = {
                enUS = "Da'grosh",
                zhCN = "达格罗什",
            },
            map = 2548,
            x = 33.5,
            y = 37.9,
        },
        before = {
            93786,
            93787,
            94483,
            94672,
            94680,
            94727,
            95417,
            95602,
            95601,
            95427,
            95418,
            95420,
            95424,
            95425,
            95428,
            94744,
            94745,
            94748,
            94768,
        },
        summary = {
            enUS = "Collect fifteen cultist ears.",
            zhCN = "收集十五只教徒的耳朵。",
        },
        objectives = {
            enUS = { "Cultist Ear ×15" },
            zhCN = { "教徒的耳朵 ×15" },
        },
        rewards = {
            xp = 8194,
            items = {
                {
                    id = 267090,
                    count = 1,
                },
            },
        },
    },
    [94974] = {
        name = {
            enUS = "Key Ingredients",
            zhCN = "关键耗材",
        },
        level = 41,
        min = 38,
        faction = "H",
        instances = { "kroldok-stronghold" },
        start = {
            kind = "npc",
            id = 256657,
            name = {
                enUS = "Kreza Darkthorn",
                zhCN = "克雷扎·暗棘",
            },
            map = 2548,
            x = 59.8,
            y = 46.0,
        },
        finish = {
            kind = "npc",
            id = 256657,
            name = {
                enUS = "Kreza Darkthorn",
                zhCN = "克雷扎·暗棘",
            },
            map = 2548,
            x = 59.8,
            y = 46.0,
        },
        before = { 94973 },
        summary = {
            enUS = "Bring four Thick Leather and twelve Iron Bars to Kreza Darkthorn.",
            zhCN = "把四张厚皮和十二块铁锭交给克雷扎·暗棘。",
        },
        objectives = {
            enUS = { "Thick Leather ×4", "Iron Bar ×12" },
            zhCN = { "厚皮 ×4", "铁锭 ×12" },
        },
        rewards = {
            xp = 3300,
            money = 5500,
            items = {
                {
                    id = 267089,
                    count = 1,
                },
            },
        },
    },
    [94973] = {
        name = {
            enUS = "Krol'dok Moulding",
            zhCN = "克罗多克铸件",
        },
        level = 41,
        min = 38,
        faction = "H",
        instances = { "kroldok-stronghold" },
        finish = {
            kind = "npc",
            id = 256657,
            name = {
                enUS = "Kreza Darkthorn",
                zhCN = "克雷扎·暗棘",
            },
            map = 2548,
            x = 59.8,
            y = 46.0,
        },
        after = { 94974 },
        summary = {
            enUS = "Find someone at Rog'mar who recognizes the mould.",
            zhCN = "在洛格玛营地找认得这块铸件的人。",
        },
        rewards = {
            xp = 3300,
            money = 5500,
            items = {
                {
                    id = 267137,
                    count = 1,
                },
            },
        },
    },
    [94972] = {
        name = {
            enUS = "Tome of Twilight",
            zhCN = "暮光宝典",
        },
        level = 44,
        min = 39,
        faction = "H",
        instances = { "kroldok-stronghold" },
        newInForeverChain = true,
        start = {
            kind = "npc",
            id = 256710,
            name = {
                enUS = "Tran'gul",
                zhCN = "特兰古尔",
            },
            map = 2548,
            x = 59.4,
            y = 44.2,
        },
        finish = {
            kind = "npc",
            id = 256710,
            name = {
                enUS = "Tran'gul",
                zhCN = "特兰古尔",
            },
            map = 2548,
            x = 59.4,
            y = 44.2,
        },
        before = {
            93786,
            93787,
            94483,
            94672,
            94680,
            94727,
            95417,
            95602,
            95601,
            95427,
            95418,
            95420,
            95424,
            95425,
            95428,
            94744,
            94745,
            94748,
            94768,
            95278,
        },
        summary = {
            enUS = "Recover the Tome of Twilight.",
            zhCN = "取回暮光宝典。",
        },
        objectives = {
            enUS = { "Tome of Twilight" },
            zhCN = { "暮光宝典" },
        },
        rewards = {
            xp = 11044,
            choices = {
                {
                    id = 279859,
                    count = 1,
                },
                {
                    id = 279860,
                    count = 1,
                },
            },
        },
    },
    [94968] = {
        name = {
            enUS = "Eye of Mugg",
            zhCN = "莫格之眼",
        },
        level = 45,
        min = 40,
        faction = "H",
        instances = { "kroldok-stronghold" },
        newInForeverChain = true,
        start = {
            kind = "npc",
            id = 256418,
            name = {
                enUS = "Krom'rosh",
                zhCN = "克罗姆罗什",
            },
            map = 2548,
            x = 59.4,
            y = 45.6,
        },
        finish = {
            kind = "npc",
            id = 256418,
            name = {
                enUS = "Krom'rosh",
                zhCN = "克罗姆罗什",
            },
            map = 2548,
            x = 59.4,
            y = 45.6,
        },
        before = {
            93786,
            93787,
            94483,
            94672,
            94680,
            94727,
            95417,
            95602,
            95601,
            95427,
            95418,
            95420,
            95424,
            95425,
            95428,
            94744,
            94745,
            94748,
            94768,
            95278,
        },
        summary = {
            enUS = "Bring the Eye of Mugg to Krom'rosh as proof of the Krol'dok leader's death.",
            zhCN = "把莫格之眼交给克罗姆罗什，证明克罗多克的头目已死。",
        },
        objectives = {
            enUS = { "Eye of Mugg" },
            zhCN = { "莫格之眼" },
        },
        rewards = {
            xp = 11519,
            money = 13000,
            choices = {
                {
                    id = 279852,
                    count = 1,
                },
                {
                    id = 279480,
                    count = 1,
                },
                {
                    id = 279853,
                    count = 1,
                },
            },
        },
    },
    [96771] = {
        name = {
            enUS = "Vengeance of the Highborne",
            zhCN = "上层精灵的复仇",
        },
        level = 45,
        min = 37,
        faction = "A",
        instances = { "kroldok-stronghold" },
        start = {
            kind = "npc",
            id = 268425,
            name = {
                enUS = "Ranath Nightstride",
                zhCN = "拉纳斯·夜路",
            },
            map = 1416,
            x = 17.8,
            y = 66.0,
        },
        finish = {
            kind = "npc",
            id = 268425,
            name = {
                enUS = "Ranath Nightstride",
                zhCN = "拉纳斯·夜路",
            },
            map = 1416,
            x = 17.8,
            y = 66.0,
        },
        summary = {
            enUS = "Defeat Zalfan Moonshadow in Krol’dok Stronghold.",
            zhCN = "在克罗多克要塞击杀扎尔凡·月影。",
        },
        objectives = {
            enUS = { "Zalfan Moonshadow slain" },
            zhCN = { "击杀扎尔凡·月影" },
        },
        rewards = {
            xp = 11519,
            money = 6500,
            reputation = {
                {
                    name = {
                        enUS = "Kirin Tor",
                        zhCN = "肯瑞托",
                    },
                    value = 250,
                },
                {
                    name = {
                        enUS = "Brotherhood of the Horse",
                        zhCN = "铁马兄弟会",
                    },
                    value = 150,
                },
            },
        },
    },
    [95926] = {
        name = {
            enUS = "The Dark Crystal",
            zhCN = "暗影水晶",
        },
        level = 60,
        min = 55,
        faction = "H",
        instances = { "shapers-terrace" },
        start = {
            kind = "npc",
            id = 2055,
            name = {
                enUS = "Master Apothecary Faranell",
                zhCN = "大药剂师法拉尼尔",
            },
            map = 1458,
            x = 48.8,
            y = 69.3,
        },
        finish = {
            kind = "npc",
            id = 2055,
            name = {
                enUS = "Master Apothecary Faranell",
                zhCN = "大药剂师法拉尼尔",
            },
            map = 1458,
            x = 48.4,
            y = 68.0,
        },
        summary = {
            enUS = "Recover the drained crystal shard.",
            zhCN = "取回耗尽的水晶碎片。",
        },
        objectives = {
            enUS = { "Drained Crystal Fragment" },
            zhCN = { "耗尽的水晶碎片" },
        },
        rewards = {
            xp = 17655,
            choices = {
                {
                    id = 279908,
                    count = 1,
                },
                {
                    id = 279910,
                    count = 1,
                },
                {
                    id = 279912,
                    count = 1,
                },
            },
            reputation = {
                {
                    name = {
                        enUS = "Undercity",
                        zhCN = "幽暗城",
                    },
                    value = 100,
                },
                {
                    name = {
                        enUS = "Orgrimmar",
                        zhCN = "奥格瑞玛",
                    },
                    value = 50,
                },
            },
        },
    },
    [95928] = {
        name = {
            enUS = "Crystalline Elements",
            zhCN = "晶化元素",
        },
        level = 60,
        min = 55,
        faction = "H",
        instances = { "shapers-terrace" },
        start = {
            kind = "npc",
            id = 263445,
            name = {
                enUS = "Mayena Earthseeker",
                zhCN = "玛耶娜·寻地者",
            },
            map = 1412,
            x = 34.9,
            y = 22.1,
        },
        finish = {
            kind = "npc",
            id = 263445,
            name = {
                enUS = "Mayena Earthseeker",
                zhCN = "玛耶娜·寻地者",
            },
            map = 1412,
            x = 34.9,
            y = 22.1,
        },
        summary = {
            enUS = "Bring Mayena Earthseeker a Fiery, Charged, Noxious and Moist Crystal from Shaper’s Terrace.",
            zhCN = "前往塑造者之台，为玛耶娜·寻地者带回炽热、充能、有毒和潮湿的水晶各一块。",
        },
        objectives = {
            enUS = { "Fiery Crystal", "Charged Crystal", "Noxious Crystal", "Moist Crystal" },
            zhCN = { "炽热的水晶", "充能的水晶", "有毒的水晶", "潮湿的水晶" },
        },
        rewards = {
            xp = 17655,
            choices = {
                {
                    id = 279904,
                    count = 1,
                },
                {
                    id = 279906,
                    count = 1,
                },
            },
            reputation = {
                {
                    name = {
                        enUS = "Orgrimmar",
                        zhCN = "奥格瑞玛",
                    },
                    value = 50,
                },
                {
                    name = {
                        enUS = "Earthen Ring",
                        zhCN = "大地之环",
                    },
                    value = 100,
                },
            },
        },
    },
    [97049] = {
        name = {
            enUS = "Essence of Seeping Slimes",
            zhCN = "渗漏的软泥怪精华",
        },
        level = 60,
        min = 55,
        faction = "H",
        instances = { "shapers-terrace" },
        start = {
            kind = "npc",
            id = 10136,
            name = {
                enUS = "Chemist Fuely",
                zhCN = "化学家弗雷",
            },
            map = 1458,
            x = 47.5,
            y = 73.3,
        },
        finish = {
            kind = "npc",
            id = 10136,
            name = {
                enUS = "Chemist Fuely",
                zhCN = "化学家弗雷",
            },
            map = 1458,
            x = 47.5,
            y = 73.3,
        },
        summary = {
            enUS = "Collect eight samples of seeping slime essence.",
            zhCN = "收集八份渗漏的软泥怪精华。",
        },
        objectives = {
            enUS = { "Seeping Slime Essence ×8" },
            zhCN = { "渗漏的软泥怪精华 ×8" },
        },
        rewards = {
            xp = 17655,
            money = 9000,
            choices = {
                {
                    id = 279932,
                    count = 1,
                },
                {
                    id = 279902,
                    count = 1,
                },
            },
            reputation = {
                {
                    name = {
                        enUS = "Undercity",
                        zhCN = "幽暗城",
                    },
                    value = 100,
                },
                {
                    name = {
                        enUS = "Orgrimmar",
                        zhCN = "奥格瑞玛",
                    },
                    value = 50,
                },
            },
        },
    },
    [96379] = {
        name = {
            enUS = "State Secrets",
            zhCN = "国家机密",
        },
        level = 53,
        min = 48,
        instances = { "alcaz-prison" },
        newInForeverChain = true,
        start = {
            kind = "npc",
            name = {
                zhCN = "力克希·希基克斯",
            },
            map = 1434,
        },
        before = { 96337 },
        summary = {
            enUS = "Find Mason Connery’s treasure.",
            zhCN = "找到梅森·康纳利的宝物。",
        },
        objectives = {
            enUS = { "Find Mason Connery's treasure" },
            zhCN = { "找到梅森·康纳利的宝物" },
        },
        rewards = {
            xp = 6550,
        },
    },
    [96376] = {
        name = {
            enUS = "State Secrets",
            zhCN = "国家机密",
        },
        level = 53,
        min = 48,
        faction = "H",
        instances = { "alcaz-prison" },
        newInForeverChain = true,
        before = { 96337 },
        summary = {
            enUS = "Find Mason Connery’s treasure.",
            zhCN = "找到梅森·康纳利的宝物。",
        },
        objectives = {
            enUS = { "Find Mason Connery's treasure" },
            zhCN = { "找到梅森·康纳利的宝物" },
        },
        rewards = {
            xp = 6550,
        },
    },
    [96369] = {
        name = {
            enUS = "Bad News for Folkar",
            zhCN = "给福尔卡的坏消息",
        },
        level = 53,
        min = 48,
        faction = "H",
        instances = { "alcaz-prison" },
        finish = {
            kind = "npc",
            id = 260386,
            name = {
                enUS = "Commander Folkar",
                zhCN = "指挥官福尔卡",
            },
        },
        before = { 95309, 95454 },
        after = { 95483 },
        summary = {
            enUS = "Report back to Commander Folkar with what you learned in the prison.",
            zhCN = "回到指挥官福尔卡身边，报告你在监狱里查明的消息。",
        },
        rewards = {
            xp = 2405,
            reputation = {
                {
                    name = {
                        enUS = "Orgrimmar",
                        zhCN = "奥格瑞玛",
                    },
                    value = 50,
                },
            },
        },
    },
    [96334] = {
        name = {
            enUS = "Blood Red Bandanas",
            zhCN = "血红头巾",
        },
        level = 53,
        min = 48,
        faction = "H",
        instances = { "alcaz-prison" },
        newInForeverChain = true,
        start = {
            kind = "npc",
            id = 260383,
            name = {
                enUS = "Sergeant Ulka",
                zhCN = "乌尔卡中士",
            },
            map = 1445,
            x = 70.3,
            y = 18.9,
        },
        finish = {
            kind = "npc",
            id = 3144,
            name = {
                enUS = "Eitrigg",
                zhCN = "伊崔格",
            },
            map = 1454,
            x = 34.3,
            y = 39.4,
        },
        before = { 95285 },
        summary = {
            enUS = "Collect eight Blood Red Bandanas.",
            zhCN = "收集八条血红头巾。",
        },
        objectives = {
            enUS = { "Blood Red Bandana ×8" },
            zhCN = { "血红头巾 ×8" },
        },
        rewards = {
            xp = 9713,
            choices = {
                {
                    id = 279448,
                    count = 1,
                },
                {
                    id = 279473,
                    count = 1,
                },
            },
            reputation = {
                {
                    name = {
                        enUS = "Orgrimmar",
                        zhCN = "奥格瑞玛",
                    },
                    value = 75,
                },
            },
        },
    },
    [96332] = {
        name = {
            enUS = "A Little Payback",
            zhCN = "有仇必报",
        },
        level = 53,
        min = 48,
        faction = "H",
        instances = { "alcaz-prison" },
        newInForeverChain = true,
        start = {
            kind = "npc",
            id = 260383,
            name = {
                enUS = "Sergeant Ulka",
                zhCN = "乌尔卡中士",
            },
            map = 1445,
            x = 70.3,
            y = 19.0,
        },
        finish = {
            kind = "npc",
            id = 260383,
            name = {
                enUS = "Sergeant Ulka",
                zhCN = "乌尔卡中士",
            },
            map = 1445,
            x = 70.3,
            y = 19.0,
        },
        before = { 95285 },
        summary = {
            enUS = "Kill fifteen Strashaz Soldiers and eight Strashaz Enchantresses, then bring Ca'zass's head to Sergeant Ulka.",
            zhCN = "击杀十五名斯塔莎兹士兵和八名斯塔莎兹女巫，把海潮主母卡扎斯的徽记交给乌尔卡中士。",
        },
        objectives = {
            enUS = { "Strashaz Soldier slain ×15", "Strashaz Enchantress slain ×8", "Ca'zass's Head" },
            zhCN = { "击杀斯塔莎兹士兵 ×15", "击杀斯塔莎兹女巫 ×8", "卡扎斯的徽记" },
        },
        rewards = {
            xp = 9713,
            money = 8000,
            choices = {
                {
                    id = 279824,
                    count = 1,
                },
                {
                    id = 279826,
                    count = 1,
                },
                {
                    id = 279829,
                    count = 1,
                },
            },
            reputation = {
                {
                    name = {
                        enUS = "Orgrimmar",
                        zhCN = "奥格瑞玛",
                    },
                    value = 75,
                },
            },
        },
    },
    [95483] = {
        name = {
            enUS = "Thrall Needs to Know",
            zhCN = "大酋长必须知情",
        },
        level = 53,
        min = 48,
        faction = "H",
        instances = { "alcaz-prison" },
        finish = {
            kind = "npc",
            id = 4949,
            name = {
                enUS = "Thrall",
                zhCN = "萨尔",
            },
            map = 1454,
            x = 32.0,
            y = 37.8,
        },
        before = { 95309, 95454, 96369 },
        summary = {
            enUS = "Bring word of Varian Wrynn's fate to Thrall in Orgrimmar.",
            zhCN = "前往奥格瑞玛，把瓦里安·乌瑞恩的死讯呈报给萨尔。",
        },
        rewards = {
            xp = 2405,
            choices = {
                {
                    id = 279831,
                    count = 1,
                },
                {
                    id = 279833,
                    count = 1,
                },
                {
                    id = 279474,
                    count = 1,
                },
            },
            reputation = {
                {
                    name = {
                        enUS = "Orgrimmar",
                        zhCN = "奥格瑞玛",
                    },
                    value = 100,
                },
            },
        },
    },
    [95454] = {
        name = {
            enUS = "The Honor of the Kor'kron",
            zhCN = "库卡隆的荣耀",
        },
        level = 53,
        min = 48,
        faction = "H",
        instances = { "alcaz-prison" },
        newInForeverChain = true,
        before = { 95309 },
        after = { 96369, 95483 },
        summary = {
            enUS = "Look for Varian Wrynn and read the note on the floor.",
            zhCN = "寻找瓦里安·乌瑞恩，并阅读地上的便条。",
        },
        objectives = {
            enUS = { "Find Varian Wrynn", "Read the note on the ground" },
            zhCN = { "找到瓦里安·乌瑞恩", "阅读地上的便条" },
        },
        rewards = {
            xp = 12118,
            money = 13919,
            reputation = {
                {
                    name = {
                        enUS = "Orgrimmar",
                        zhCN = "奥格瑞玛",
                    },
                    value = 100,
                },
            },
        },
    },
    [95309] = {
        name = {
            enUS = "No Orc Left Behind",
            zhCN = "一个兽人都不能少",
        },
        level = 53,
        min = 48,
        faction = "H",
        instances = { "alcaz-prison" },
        newInForeverChain = true,
        start = {
            kind = "npc",
            id = 260383,
            name = {
                enUS = "Sergeant Ulka",
                zhCN = "乌尔卡中士",
            },
            map = 1445,
            x = 70.3,
            y = 19.0,
        },
        before = { 95285 },
        after = { 95454, 96369, 95483 },
        summary = {
            enUS = "Find Commander Folkar.",
            zhCN = "找到指挥官福尔卡。",
        },
        objectives = {
            enUS = { "Find Commander Folkar" },
            zhCN = { "找到指挥官福尔卡" },
        },
        rewards = {
            xp = 12118,
            money = 13919,
            reputation = {
                {
                    name = {
                        enUS = "Orgrimmar",
                        zhCN = "奥格瑞玛",
                    },
                    value = 150,
                },
            },
        },
    },
    [95263] = {
        name = {
            enUS = "Somber News",
            zhCN = "沉重的噩耗",
        },
        level = 53,
        min = 48,
        faction = "A",
        instances = { "alcaz-prison" },
        newInForeverChain = true,
        start = {
            kind = "npc",
            id = 260271,
            name = {
                enUS = "Sully McCleary",
                zhCN = "萨利·麦克利里",
            },
            map = 1445,
            x = 63.4,
            y = 42.4,
        },
        finish = {
            kind = "npc",
            name = {
                enUS = "Sully McCleary",
                zhCN = "萨利·麦克利里",
            },
            map = 1445,
            x = 63.4,
            y = 42.4,
        },
        after = { 95264 },
        summary = {
            enUS = "Return to Sully McCleary in Dustwallow Marsh with news of the king.",
            zhCN = "回到尘泥沼泽，向萨利·麦克利里报告国王的消息。",
        },
        rewards = {
            xp = 2860,
            reputation = {
                {
                    name = {
                        enUS = "Stormwind",
                        zhCN = "暴风城",
                    },
                    value = 75,
                },
            },
        },
        beforeAny = {
            { 95262, 96335 },
        },
    },
    [95262] = {
        name = {
            enUS = "The Secret Prison",
            zhCN = "秘密监狱",
        },
        level = 53,
        min = 48,
        faction = "A",
        instances = { "alcaz-prison" },
        newInForeverChain = true,
        start = {
            kind = "npc",
            name = {
                enUS = "Sully McCleary",
                zhCN = "萨利·麦克利里",
            },
            map = 1445,
            x = 63.4,
            y = 42.4,
        },
        before = { 95198 },
        after = { 95263 },
        summary = {
            enUS = "Explore Alcaz Prison and learn what happened to Varian Wrynn.",
            zhCN = "探索奥卡兹监狱，了解瓦里安·乌瑞恩的下落。",
        },
        objectives = {
            enUS = { "Explore Alcaz Prison", "Learn what became of Varian Wrynn" },
            zhCN = { "探索奥卡兹监狱", "了解瓦里安·乌瑞恩的下落" },
        },
        rewards = {
            xp = 14410,
            money = 13919,
            reputation = {
                {
                    name = {
                        enUS = "Stormwind",
                        zhCN = "暴风城",
                    },
                    value = 150,
                },
            },
        },
    },
    [4083] = {
        name = {
            enUS = "The Spectral Chalice",
            zhCN = "鬼魂之杯",
        },
        level = 55,
        min = 40,
        instances = { "blackrock-depths" },
        start = {
            kind = "object",
            id = 164869,
            name = {
                enUS = "Spectral Chalice",
                zhCN = "鬼魂之杯",
            },
        },
        inside = true,
        finish = {
            kind = "object",
            id = 164869,
            name = {
                enUS = "Spectral Chalice",
                zhCN = "鬼魂之杯",
            },
        },
        summary = {
            enUS = "Bring two Star Rubies, twenty Gold Bars and ten Truesilver Bars.",
            zhCN = "带两颗星光红宝石、二十块金锭和十块真银锭。",
        },
        rewards = {
            xp = 5650,
            money = 13419,
        },
    },
    [7604] = {
        name = {
            enUS = "A Binding Contract",
            zhCN = "瑟银兄弟会契约",
        },
        level = 60,
        min = 60,
        instances = { "blackrock-depths" },
        start = {
            kind = "item",
            id = 18628,
            name = {
                enUS = "Thorium Brotherhood Contract",
                zhCN = "瑟银兄弟会契约",
            },
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 12944,
            name = {
                enUS = "Lokhtos Darkbargainer",
                zhCN = "罗克图斯·暗契",
            },
            map = 1427,
            x = 45.6,
            y = 89.4,
        },
        summary = {
            enUS = "Deliver the Thorium Brotherhood contract with a Sulfuron Ingot.",
            zhCN = "带上瑟银兄弟会契约，交付一块萨弗隆铁锭。",
        },
        objectives = {
            enUS = { "Thorium Brotherhood Contract", "Sulfuron Ingot" },
            zhCN = { "瑟银兄弟会契约", "萨弗隆铁锭" },
        },
        rewards = {
            xp = 6600,
            items = {
                {
                    id = 18592,
                    count = 1,
                },
            },
        },
    },
    [4866] = {
        name = {
            enUS = "Mother's Milk",
            zhCN = "蛛后的乳汁",
        },
        level = 60,
        min = 55,
        instances = { "blackrock-spire" },
        sectionSlugs = { "upper" },
        start = {
            kind = "npc",
            id = 9563,
            name = {
                enUS = "Ragged John",
                zhCN = "狼狈不堪的约翰",
            },
            map = 1428,
            x = 65.01,
            y = 23.76,
        },
        finish = {
            kind = "npc",
            id = 9563,
            name = {
                enUS = "Ragged John",
                zhCN = "狼狈不堪的约翰",
            },
            map = 1428,
            x = 65.01,
            y = 23.76,
        },
        summary = {
            enUS = "Return to Ragged John with the effect from the spider queen still active.",
            zhCN = "带着蛛后的效果回到狼狈不堪的约翰身边。",
        },
        rewards = {
            xp = 18905,
            money = 18000,
            items = {
                {
                    id = 15873,
                    count = 1,
                },
            },
        },
    },
    [4867] = {
        name = {
            enUS = "Urok Doomhowl",
            zhCN = "乌洛克",
        },
        level = 60,
        min = 55,
        instances = { "blackrock-spire" },
        sectionSlugs = { "lower" },
        start = {
            kind = "npc",
            id = 10799,
            name = {
                enUS = "Warosh",
                zhCN = "瓦罗什",
            },
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 10799,
            name = {
                enUS = "Warosh",
                zhCN = "瓦罗什",
            },
        },
        summary = {
            enUS = "Defeat Urok and recover Warosh’s mojo.",
            zhCN = "击败乌洛克，取回瓦罗什的魔精。",
        },
        rewards = {
            xp = 18905,
            items = {
                {
                    id = 15867,
                    count = 1,
                },
            },
        },
    },
    [5047] = {
        name = {
            enUS = "Pip Quickwit, At Your Service!",
            zhCN = "皮普·急智，为您效劳！",
        },
        level = 60,
        min = 57,
        instances = { "blackrock-spire" },
        sectionSlugs = { "upper" },
        start = {
            kind = "npc",
            id = 10776,
            name = {
                enUS = "Pip Quickwit",
                zhCN = "皮普·急智",
            },
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 10637,
            name = {
                enUS = "Malyfous Darkhammer",
                zhCN = "玛雷弗斯·暗锤",
            },
            map = 1452,
            x = 60.99,
            y = 38.78,
        },
        after = { 5063, 5067, 5068 },
        summary = {
            enUS = "Recover a Glowing Hunk of the Beast’s Flesh.",
            zhCN = "取回比斯巨兽的发光肉块。",
        },
        objectives = {
            enUS = { "Glowing Hunk of the Beast's Flesh" },
            zhCN = { "比斯巨兽的发光肉块" },
        },
        rewards = {
            xp = 17655,
            money = 19800,
        },
    },
    [1193] = {
        name = {
            enUS = "A Broken Trap",
            zhCN = "破碎的陷阱",
        },
        level = 60,
        min = 56,
        instances = { "dire-maul" },
        sectionSlugs = { "north" },
        start = {
            kind = "object",
            id = 179485,
            name = {
                enUS = "Broken Trap",
                zhCN = "破碎的陷阱",
            },
        },
        inside = true,
        finish = {
            kind = "object",
            id = 179485,
            name = {
                enUS = "Broken Trap",
                zhCN = "破碎的陷阱",
            },
        },
        summary = {
            enUS = "Repair the trap with a Thorium Widget and Frost Oil.",
            zhCN = "用瑟银零件和冰霜之油修复陷阱。",
        },
        objectives = {
            enUS = { "Thorium Widget", "Frost Oil" },
            zhCN = { "瑟银零件", "冰霜之油" },
        },
    },
    [1318] = {
        name = {
            enUS = "Unfinished Gordok Business",
            zhCN = "戈多克食人魔的事务",
        },
        level = 60,
        min = 56,
        instances = { "dire-maul" },
        sectionSlugs = { "west" },
        summary = {
            enUS = "Recover the Gauntlets of Gordok Might.",
            zhCN = "取回戈多克力量护手。",
        },
        objectives = {
            enUS = { "Gauntlet of Gordok Might" },
            zhCN = { "戈多克力量护手" },
        },
        rewards = {
            xp = 22202,
            choices = {
                {
                    id = 18366,
                    count = 1,
                },
                {
                    id = 18367,
                    count = 1,
                },
                {
                    id = 18368,
                    count = 1,
                },
                {
                    id = 18369,
                    count = 1,
                },
            },
        },
    },
    [5528] = {
        name = {
            enUS = "The Gordok Taste Test",
            zhCN = "戈多克好酒",
        },
        level = 60,
        min = 56,
        instances = { "dire-maul" },
        sectionSlugs = { "west" },
        start = {
            kind = "npc",
            id = 14322,
            name = {
                enUS = "Stomper Kreeg",
                zhCN = "践踏者克雷格",
            },
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 14322,
            name = {
                enUS = "Stomper Kreeg",
                zhCN = "践踏者克雷格",
            },
        },
        summary = {
            enUS = "Speak with Stomper Kreeg for the taste test.",
            zhCN = "和践踏者克雷格交谈，参加试饮。",
        },
        rewards = {
            items = {
                {
                    id = 18269,
                    count = 5,
                },
                {
                    id = 18284,
                    count = 5,
                },
            },
        },
    },
    [7483] = {
        name = {
            enUS = "Libram of Rapidity",
            zhCN = "急速圣典",
        },
        level = 60,
        min = 54,
        instances = { "dire-maul" },
        sectionSlugs = { "west" },
        start = {
            kind = "npc",
            id = 14368,
            name = {
                enUS = "Lorekeeper Lydros",
                zhCN = "博学者莱德罗斯",
            },
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 14368,
            name = {
                enUS = "Lorekeeper Lydros",
                zhCN = "博学者莱德罗斯",
            },
        },
        summary = {
            enUS = "Bring the libram, a Pristine Black Diamond, two Large Brilliant Shards and two portions of Blood of Heroes.",
            zhCN = "带上急速圣典、原始黑钻石、两块大块魔光碎片和两份英雄之血。",
        },
        objectives = {
            enUS = { "Libram of Rapidity", "Pristine Black Diamond", "Large Brilliant Shard ×2", "Blood of Heroes ×2" },
            zhCN = { "急速圣典", "原始黑钻石", "大块魔光碎片 ×2", "英雄之血 ×2" },
        },
        rewards = {
            xp = 3300,
            items = {
                {
                    id = 18329,
                    count = 1,
                },
            },
            reputation = {
                {
                    name = {
                        enUS = "Shen'dralar",
                        zhCN = "辛德拉",
                    },
                    value = 200,
                },
            },
        },
        beforeAny = {
            { 7481, 7482 },
        },
    },
    [7484] = {
        name = {
            enUS = "Libram of Focus",
            zhCN = "专注圣典",
        },
        level = 60,
        min = 54,
        instances = { "dire-maul" },
        sectionSlugs = { "west" },
        start = {
            kind = "npc",
            id = 14368,
            name = {
                enUS = "Lorekeeper Lydros",
                zhCN = "博学者莱德罗斯",
            },
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 14368,
            name = {
                enUS = "Lorekeeper Lydros",
                zhCN = "博学者莱德罗斯",
            },
        },
        summary = {
            enUS = "Bring the libram, a Pristine Black Diamond, four Large Brilliant Shards and two Skins of Shadow.",
            zhCN = "带上专注圣典、原始黑钻石、四块大块魔光碎片和两张暗影之皮。",
        },
        objectives = {
            enUS = { "Libram of Focus", "Pristine Black Diamond", "Large Brilliant Shard ×4", "Skin of Shadow ×2" },
            zhCN = { "专注圣典", "原始黑钻石", "大块魔光碎片 ×4", "暗影之皮 ×2" },
        },
        rewards = {
            xp = 3300,
            items = {
                {
                    id = 18330,
                    count = 1,
                },
            },
            reputation = {
                {
                    name = {
                        enUS = "Shen'dralar",
                        zhCN = "辛德拉",
                    },
                    value = 200,
                },
            },
        },
        beforeAny = {
            { 7481, 7482 },
        },
    },
    [7485] = {
        name = {
            enUS = "Libram of Protection",
            zhCN = "防护圣典",
        },
        level = 60,
        min = 54,
        instances = { "dire-maul" },
        sectionSlugs = { "west" },
        start = {
            kind = "npc",
            id = 14368,
            name = {
                enUS = "Lorekeeper Lydros",
                zhCN = "博学者莱德罗斯",
            },
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 14368,
            name = {
                enUS = "Lorekeeper Lydros",
                zhCN = "博学者莱德罗斯",
            },
        },
        summary = {
            enUS = "Bring the libram, a Pristine Black Diamond, two Large Brilliant Shards and one Frayed Abomination Stitching.",
            zhCN = "带上防护圣典、原始黑钻石、两块大块魔光碎片和一份磨损的憎恶缝合线。",
        },
        objectives = {
            enUS = { "Libram of Protection", "Pristine Black Diamond", "Large Brilliant Shard ×2", "Frayed Abomination Stitching" },
            zhCN = { "防护圣典", "原始黑钻石", "大块魔光碎片 ×2", "磨损的憎恶缝合线" },
        },
        rewards = {
            xp = 3300,
            items = {
                {
                    id = 18331,
                    count = 1,
                },
            },
            reputation = {
                {
                    name = {
                        enUS = "Shen'dralar",
                        zhCN = "辛德拉",
                    },
                    value = 200,
                },
            },
        },
        beforeAny = {
            { 7481, 7482 },
        },
    },
    [7498] = {
        name = {
            enUS = "Garona: A Study on Stealth and Treachery",
            zhCN = "迦罗娜：潜行与诡计研究",
        },
        level = 60,
        min = 54,
        instances = { "dire-maul" },
        sectionSlugs = { "west" },
        classes = { "ROGUE" },
        start = {
            kind = "item",
            id = 18356,
            name = {
                enUS = "Garona: A Study on Stealth and Treachery",
                zhCN = "迦罗娜：潜行与诡计研究",
            },
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 14383,
            name = {
                enUS = "Lorekeeper Kildrath",
                zhCN = "博学者基尔达斯",
            },
            map = 1444,
            x = 64.8,
            y = 30.2,
        },
        summary = {
            enUS = "Bring the book that starts the quest to the library in Dire Maul.",
            zhCN = "把开启任务的书交到厄运之槌的图书馆。",
        },
        objectives = {
            enUS = { "Garona: A Study on Stealth and Treachery" },
            zhCN = { "迦罗娜：潜行与诡计研究" },
        },
        rewards = {
            xp = 15675,
            items = {
                {
                    id = 18465,
                    count = 1,
                },
            },
            reputation = {
                {
                    name = {
                        enUS = "Shen'dralar",
                        zhCN = "辛德拉",
                    },
                    value = 200,
                },
            },
        },
    },
    [7499] = {
        name = {
            enUS = "Codex of Defense",
            zhCN = "防御宝典",
        },
        level = 60,
        min = 54,
        instances = { "dire-maul" },
        sectionSlugs = { "west" },
        classes = { "WARRIOR" },
        start = {
            kind = "item",
            id = 18357,
            name = {
                enUS = "Codex of Defense",
                zhCN = "防御宝典",
            },
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 14383,
            name = {
                enUS = "Lorekeeper Kildrath",
                zhCN = "博学者基尔达斯",
            },
            map = 1444,
            x = 64.8,
            y = 30.2,
        },
        summary = {
            enUS = "Bring the book that starts the quest to the library in Dire Maul.",
            zhCN = "把开启任务的书交到厄运之槌的图书馆。",
        },
        objectives = {
            enUS = { "Codex of Defense" },
            zhCN = { "防御宝典" },
        },
        rewards = {
            xp = 15675,
            items = {
                {
                    id = 18466,
                    count = 1,
                },
            },
            reputation = {
                {
                    name = {
                        enUS = "Shen'dralar",
                        zhCN = "辛德拉",
                    },
                    value = 200,
                },
            },
        },
    },
    [7500] = {
        name = {
            enUS = "The Arcanist's Cookbook",
            zhCN = "奥法师的食谱",
        },
        level = 60,
        min = 54,
        instances = { "dire-maul" },
        sectionSlugs = { "west" },
        classes = { "MAGE" },
        start = {
            kind = "item",
            id = 18358,
            name = {
                enUS = "The Arcanist's Cookbook",
                zhCN = "奥法师的食谱",
            },
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 14383,
            name = {
                enUS = "Lorekeeper Kildrath",
                zhCN = "博学者基尔达斯",
            },
            map = 1444,
            x = 64.8,
            y = 30.2,
        },
        summary = {
            enUS = "Bring the book that starts the quest to the library in Dire Maul.",
            zhCN = "把开启任务的书交到厄运之槌的图书馆。",
        },
        objectives = {
            enUS = { "The Arcanist's Cookbook" },
            zhCN = { "奥法师的食谱" },
        },
        rewards = {
            xp = 15675,
            items = {
                {
                    id = 18468,
                    count = 1,
                },
            },
            reputation = {
                {
                    name = {
                        enUS = "Shen'dralar",
                        zhCN = "辛德拉",
                    },
                    value = 200,
                },
            },
        },
    },
    [7501] = {
        name = {
            enUS = "The Light and How To Swing It",
            zhCN = "圣光之力",
        },
        level = 60,
        min = 54,
        instances = { "dire-maul" },
        sectionSlugs = { "west" },
        classes = { "PALADIN" },
        start = {
            kind = "item",
            id = 18359,
            name = {
                enUS = "The Light and How to Swing It",
                zhCN = "圣光之力",
            },
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 14382,
            name = {
                enUS = "Lorekeeper Mykos",
                zhCN = "博学者麦库斯",
            },
            map = 1444,
            x = 64.8,
            y = 30.2,
        },
        summary = {
            enUS = "Bring the book that starts the quest to the library in Dire Maul.",
            zhCN = "把开启任务的书交到厄运之槌的图书馆。",
        },
        objectives = {
            enUS = { "The Light and How to Swing It" },
            zhCN = { "圣光之力" },
        },
        rewards = {
            xp = 15675,
            items = {
                {
                    id = 18472,
                    count = 1,
                },
            },
            reputation = {
                {
                    name = {
                        enUS = "Shen'dralar",
                        zhCN = "辛德拉",
                    },
                    value = 200,
                },
            },
        },
    },
    [7502] = {
        name = {
            enUS = "Harnessing Shadows",
            zhCN = "束缚之影",
        },
        level = 60,
        min = 54,
        instances = { "dire-maul" },
        sectionSlugs = { "west" },
        classes = { "WARLOCK" },
        start = {
            kind = "item",
            id = 18360,
            name = {
                enUS = "Harnessing Shadows",
                zhCN = "束缚之影",
            },
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 14382,
            name = {
                enUS = "Lorekeeper Mykos",
                zhCN = "博学者麦库斯",
            },
            map = 1444,
            x = 64.8,
            y = 30.2,
        },
        summary = {
            enUS = "Bring the book that starts the quest to the library in Dire Maul.",
            zhCN = "把开启任务的书交到厄运之槌的图书馆。",
        },
        objectives = {
            enUS = { "Harnessing Shadows" },
            zhCN = { "束缚之影" },
        },
        rewards = {
            xp = 15675,
            items = {
                {
                    id = 18467,
                    count = 1,
                },
            },
            reputation = {
                {
                    name = {
                        enUS = "Shen'dralar",
                        zhCN = "辛德拉",
                    },
                    value = 200,
                },
            },
        },
    },
    [7504] = {
        name = {
            enUS = "Holy Bologna: What the Light Won't Tell You",
            zhCN = "光明不会告诉你的事情",
        },
        level = 60,
        min = 54,
        instances = { "dire-maul" },
        sectionSlugs = { "west" },
        classes = { "PRIEST" },
        start = {
            kind = "item",
            id = 18362,
            name = {
                enUS = "Holy Bologna: What the Light Won't Tell You",
                zhCN = "光明不会告诉你的事情",
            },
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 14381,
            name = {
                enUS = "Lorekeeper Javon",
                zhCN = "博学者亚沃",
            },
            map = 1444,
            x = 64.8,
            y = 30.2,
        },
        summary = {
            enUS = "Bring the book that starts the quest to the library in Dire Maul.",
            zhCN = "把开启任务的书交到厄运之槌的图书馆。",
        },
        objectives = {
            enUS = { "Holy Bologna: What the Light Won't Tell You" },
            zhCN = { "光明不会告诉你的事情" },
        },
        rewards = {
            xp = 15675,
            items = {
                {
                    id = 18469,
                    count = 1,
                },
            },
            reputation = {
                {
                    name = {
                        enUS = "Shen'dralar",
                        zhCN = "辛德拉",
                    },
                    value = 200,
                },
            },
        },
    },
    [7505] = {
        name = {
            enUS = "Frost Shock and You",
            zhCN = "你与冰霜震击",
        },
        level = 60,
        min = 54,
        instances = { "dire-maul" },
        sectionSlugs = { "west" },
        classes = { "SHAMAN" },
        start = {
            kind = "item",
            id = 18363,
            name = {
                enUS = "Frost Shock and You",
                zhCN = "你与冰霜震击",
            },
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 14381,
            name = {
                enUS = "Lorekeeper Javon",
                zhCN = "博学者亚沃",
            },
            map = 1444,
            x = 64.8,
            y = 30.2,
        },
        summary = {
            enUS = "Bring the book that starts the quest to the library in Dire Maul.",
            zhCN = "把开启任务的书交到厄运之槌的图书馆。",
        },
        objectives = {
            enUS = { "Frost Shock and You" },
            zhCN = { "你与冰霜震击" },
        },
        rewards = {
            xp = 15675,
            items = {
                {
                    id = 18471,
                    count = 1,
                },
            },
            reputation = {
                {
                    name = {
                        enUS = "Shen'dralar",
                        zhCN = "辛德拉",
                    },
                    value = 200,
                },
            },
        },
    },
    [7506] = {
        name = {
            enUS = "The Emerald Dream...",
            zhCN = "翡翠梦境……",
        },
        level = 60,
        min = 54,
        instances = { "dire-maul" },
        sectionSlugs = { "west" },
        classes = { "DRUID" },
        start = {
            kind = "item",
            id = 18364,
            name = {
                enUS = "The Emerald Dream",
                zhCN = "翡翠梦境",
            },
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 14381,
            name = {
                enUS = "Lorekeeper Javon",
                zhCN = "博学者亚沃",
            },
            map = 1444,
            x = 64.8,
            y = 30.2,
        },
        summary = {
            enUS = "Bring the book that starts the quest to the library in Dire Maul.",
            zhCN = "把开启任务的书交到厄运之槌的图书馆。",
        },
        objectives = {
            enUS = { "The Emerald Dream" },
            zhCN = { "翡翠梦境" },
        },
        rewards = {
            xp = 15675,
            items = {
                {
                    id = 18470,
                    count = 1,
                },
            },
            reputation = {
                {
                    name = {
                        enUS = "Shen'dralar",
                        zhCN = "辛德拉",
                    },
                    value = 200,
                },
            },
        },
    },
    [7507] = {
        name = {
            enUS = "Nostro's Compendium",
            zhCN = "诺斯特罗的屠龙技术纲要",
        },
        level = 60,
        min = 60,
        instances = { "dire-maul" },
        sectionSlugs = { "west" },
        classes = { "PALADIN", "WARRIOR" },
        start = {
            kind = "item",
            id = 18401,
            name = {
                enUS = "Nostro's Compendium of Dragon Slaying",
                zhCN = "诺斯特罗的屠龙技术纲要",
            },
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 14368,
            name = {
                enUS = "Lorekeeper Lydros",
                zhCN = "博学者莱德罗斯",
            },
        },
        after = { 7508, 7509 },
        summary = {
            enUS = "Bring the book that starts the quest to the library in Dire Maul.",
            zhCN = "把开启任务的书交到厄运之槌的图书馆。",
        },
        objectives = {
            enUS = { "Nostro's Compendium of Dragon Slaying" },
            zhCN = { "诺斯特罗的屠龙技术纲要" },
        },
        rewards = {
            xp = 19900,
            money = 29850,
            reputation = {
                {
                    name = {
                        enUS = "Shen'dralar",
                        zhCN = "辛德拉",
                    },
                    value = 200,
                },
            },
        },
    },
    [7508] = {
        name = {
            enUS = "The Forging of Quel'Serrar",
            zhCN = "铸造奎尔塞拉",
        },
        level = 60,
        min = 60,
        instances = { "dire-maul" },
        sectionSlugs = { "west" },
        classes = { "PALADIN", "WARRIOR" },
        start = {
            kind = "item",
            id = 18513,
            name = {
                enUS = "A Dull and Flat Elven Blade",
                zhCN = "黯淡的精灵剑",
            },
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 14368,
            name = {
                enUS = "Lorekeeper Lydros",
                zhCN = "博学者莱德罗斯",
            },
        },
        before = { 7507 },
        after = { 7509 },
        summary = {
            enUS = "Bring the dull elven blade to the Shen’dralar.",
            zhCN = "把黯淡的精灵剑带给辛德拉。",
        },
        objectives = {
            enUS = { "A Dull and Flat Elven Blade" },
            zhCN = { "黯淡的精灵剑" },
        },
    },
    [8948] = {
        name = {
            enUS = "Anthion's Old Friend",
            zhCN = "安泰恩的老朋友",
        },
        level = 60,
        min = 58,
        instances = { "dire-maul" },
        sectionSlugs = { "west" },
        start = {
            kind = "npc",
            id = 16016,
            name = {
                enUS = "Anthion Harmon",
                zhCN = "安泰恩·哈尔蒙",
            },
            map = 1423,
            x = 26.11,
            y = 11.3,
        },
        finish = {
            kind = "npc",
            id = 16032,
            name = {
                enUS = "Falrin Treeshaper",
                zhCN = "法尔林·树影",
            },
        },
        before = { 8947 },
        after = { 8949, 8950 },
        summary = {
            enUS = "Deliver the unfinished banner of provocation.",
            zhCN = "交付未完成的挑衅之旗。",
        },
        objectives = {
            enUS = { "Incomplete Banner of Provocation" },
            zhCN = { "未完成的挑衅之旗" },
        },
        rewards = {
            xp = 13200,
            money = 19800,
        },
    },
    [8949] = {
        name = {
            enUS = "Falrin's Vendetta",
            zhCN = "法尔林的复仇",
        },
        level = 60,
        min = 58,
        instances = { "dire-maul" },
        sectionSlugs = { "west" },
        start = {
            kind = "npc",
            id = 16032,
            name = {
                enUS = "Falrin Treeshaper",
                zhCN = "法尔林·树影",
            },
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 16032,
            name = {
                enUS = "Falrin Treeshaper",
                zhCN = "法尔林·树影",
            },
        },
        before = { 8948 },
        after = { 8950 },
        summary = {
            enUS = "Collect twenty-five Ogre Warbeads.",
            zhCN = "收集二十五串食人魔珠串。",
        },
        objectives = {
            enUS = { "Ogre Warbeads ×25" },
            zhCN = { "食人魔珠串 ×25" },
        },
        rewards = {
            xp = 13200,
            choices = {
                {
                    id = 22150,
                    count = 1,
                },
                {
                    id = 22149,
                    count = 1,
                },
            },
        },
    },
    [8950] = {
        name = {
            enUS = "The Instigator's Enchantment",
            zhCN = "旗帜上的附魔",
        },
        level = 60,
        min = 58,
        instances = { "dire-maul" },
        sectionSlugs = { "west" },
        start = {
            kind = "npc",
            id = 16032,
            name = {
                enUS = "Falrin Treeshaper",
                zhCN = "法尔林·树影",
            },
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 16032,
            name = {
                enUS = "Falrin Treeshaper",
                zhCN = "法尔林·树影",
            },
        },
        before = { 8949 },
        after = { 9015 },
        summary = {
            enUS = "Bring the ghostly essence, four Dark Runes and eight Large Brilliant Shards.",
            zhCN = "交付游荡鬼灵的精华、四枚黑暗符文和八块大块魔光碎片。",
        },
        objectives = {
            enUS = { "Jeering Spectre's Essence", "Dark Rune ×4", "Large Brilliant Shard ×8" },
            zhCN = { "游荡鬼灵的精华", "黑暗符文 ×4", "大块魔光碎片 ×8" },
        },
        rewards = {
            xp = 13200,
            money = 19800,
        },
    },
    [2951] = {
        name = {
            enUS = "The Sparklematic 5200!",
            zhCN = "超级清洁器5200型！",
        },
        level = 30,
        min = 25,
        instances = { "gnomeregan" },
        start = {
            kind = "object",
            id = 142487,
            name = {
                enUS = "The Sparklematic 5200",
                zhCN = "超级清洁器5200型",
            },
        },
        inside = true,
        finish = {
            kind = "object",
            id = 142487,
            name = {
                enUS = "The Sparklematic 5200",
                zhCN = "超级清洁器5200型",
            },
        },
        after = { 2953, 2952 },
        summary = {
            enUS = "Bring a Grime-Encrusted Object to the Sparklematic.",
            zhCN = "把脏兮兮的东西放入超级清洁器。",
        },
        objectives = {
            enUS = { "Grime-Encrusted Object" },
            zhCN = { "脏兮兮的东西" },
        },
    },
    [2952] = {
        name = {
            enUS = "The Sparklematic 5200!",
            zhCN = "超级清洁器5200型！",
        },
        level = 30,
        min = 25,
        instances = { "gnomeregan" },
        start = {
            kind = "object",
            id = 142487,
            name = {
                enUS = "The Sparklematic 5200",
                zhCN = "超级清洁器5200型",
            },
        },
        inside = true,
        finish = {
            kind = "object",
            id = 142487,
            name = {
                enUS = "The Sparklematic 5200",
                zhCN = "超级清洁器5200型",
            },
        },
        before = { 4601, 4602, 2951 },
        after = { 2953 },
        summary = {
            enUS = "Use the Sparklematic in Gnomeregan.",
            zhCN = "在诺莫瑞根使用超级清洁器。",
        },
        rewards = {
            xp = 2450,
            items = {
                {
                    id = 9363,
                    count = 1,
                },
            },
        },
    },
    [5529] = {
        name = {
            enUS = "Plagued Hatchlings",
            zhCN = "瘟疫之龙",
        },
        level = 58,
        min = 55,
        instances = { "scholomance" },
        start = {
            kind = "npc",
            id = 11035,
            name = {
                enUS = "Betina Bigglezink",
                zhCN = "贝蒂娜·比格辛克",
            },
            map = 1423,
            x = 71.66,
            y = 49.94,
        },
        finish = {
            kind = "npc",
            id = 11035,
            name = {
                enUS = "Betina Bigglezink",
                zhCN = "贝蒂娜·比格辛克",
            },
            map = 1423,
            x = 71.66,
            y = 49.94,
        },
        after = { 5582 },
        summary = {
            enUS = "Defeat twenty Plagued Hatchlings.",
            zhCN = "击杀二十只瘟疫龙崽。",
        },
        rewards = {
            xp = 14725,
            money = 21175,
            reputation = {
                {
                    name = {
                        enUS = "Argent Dawn",
                        zhCN = "银色黎明",
                    },
                    value = 100,
                },
            },
        },
    },
    [5582] = {
        name = {
            enUS = "Healthy Dragon Scale",
            zhCN = "健康的龙鳞",
        },
        level = 58,
        min = 55,
        instances = { "scholomance" },
        start = {
            kind = "item",
            id = 13920,
            name = {
                enUS = "Healthy Dragon Scale",
                zhCN = "健康的龙鳞",
            },
        },
        inside = true,
        finish = {
            kind = "npc",
            id = 11035,
            name = {
                enUS = "Betina Bigglezink",
                zhCN = "贝蒂娜·比格辛克",
            },
            map = 1423,
            x = 71.66,
            y = 49.94,
        },
        before = { 5529 },
        summary = {
            enUS = "Turn in a Healthy Dragon Scale.",
            zhCN = "交付一片健康的龙鳞。",
        },
        objectives = {
            enUS = { "Healthy Dragon Scale" },
            zhCN = { "健康的龙鳞" },
        },
        rewards = {
            reputation = {
                {
                    name = {
                        enUS = "Argent Dawn",
                        zhCN = "银色黎明",
                    },
                    value = 50,
                },
            },
        },
    },
    [5848] = {
        name = {
            enUS = "Of Love and Family",
            zhCN = "爱与家庭",
        },
        level = 60,
        min = 52,
        instances = { "stratholme" },
        sectionSlugs = { "service-gate" },
        start = {
            kind = "npc",
            id = 11936,
            name = {
                enUS = "Artist Renfray",
                zhCN = "画家瑞弗蕾",
            },
            map = 1422,
            x = 65.77,
            y = 75.37,
        },
        finish = {
            kind = "npc",
            id = 1855,
            name = {
                enUS = "Tirion Fordring",
                zhCN = "提里奥·弗丁",
            },
            map = 1423,
            x = 5.16,
            y = 35.57,
        },
        before = { 5542, 5742, 5781, 5845, 5846 },
        summary = {
            enUS = "Recover the painting Of Love and Family.",
            zhCN = "取回画作《爱与家庭》。",
        },
        objectives = {
            enUS = { "Of Love and Family" },
            zhCN = { "爱与家庭" },
        },
        rewards = {
            xp = 13860,
            money = 19800,
        },
    },
    [6163] = {
        name = {
            enUS = "Ramstein",
            zhCN = "吞咽者拉姆斯登",
        },
        level = 60,
        min = 56,
        faction = "H",
        instances = { "stratholme" },
        sectionSlugs = { "service-gate" },
        start = {
            kind = "npc",
            id = 11878,
            name = {
                enUS = "Nathanos Blightcaller",
                zhCN = "纳萨诺斯·凋零者",
            },
            map = 1423,
            x = 22.23,
            y = 63.51,
        },
        finish = {
            kind = "npc",
            id = 11878,
            name = {
                enUS = "Nathanos Blightcaller",
                zhCN = "纳萨诺斯·凋零者",
            },
            map = 1423,
            x = 22.23,
            y = 63.51,
        },
        before = { 6133, 6135 },
        summary = {
            enUS = "Recover Ramstein’s head.",
            zhCN = "取回吞咽者拉姆斯登的头颅。",
        },
        objectives = {
            enUS = { "Head of Ramstein the Gorger" },
            zhCN = { "吞咽者拉姆斯登的头颅" },
        },
        rewards = {
            xp = 9900,
            money = 18000,
            items = {
                {
                    id = 18022,
                    count = 1,
                },
                {
                    id = 17001,
                    count = 1,
                },
            },
            reputation = {
                {
                    name = {
                        enUS = "Undercity",
                        zhCN = "幽暗城",
                    },
                    value = 100,
                },
            },
        },
    },
    [2278] = {
        name = {
            enUS = "The Platinum Discs",
            zhCN = "白金圆盘",
        },
        level = 47,
        min = 40,
        instances = { "uldaman" },
        start = {
            kind = "object",
            id = 131474,
            name = {
                enUS = "The Discs of Norgannon",
                zhCN = "诺甘农圆盘",
            },
        },
        inside = true,
        finish = {
            kind = "object",
            id = 131474,
            name = {
                enUS = "The Discs of Norgannon",
                zhCN = "诺甘农圆盘",
            },
        },
        after = { 2279, 2280 },
        summary = {
            enUS = "Consult the Discs of Norgannon inside Uldaman.",
            zhCN = "在奥达曼读取诺甘农圆盘。",
        },
        rewards = {
            xp = 8190,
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
        newInForeverChain = true,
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
        before = { 93404, 93601 },
        summary = {
            enUS = "Recover the virulent Blood of Agamaggan from Razorfen Downs and bring it to Kog'thug the Brave at the Quilboar refuge. Blood from Razorfen Kraul will not do.",
            zhCN = "深入剃刀高地，取回剧毒的阿迦玛甘之血，交给刺背避难所的勇敢的科格苏格。剃刀沼泽里的血糊弄不了科格苏格。",
        },
        objectives = {
            enUS = { "Virulent Blood of Agamaggan" },
            zhCN = { "剧毒的阿迦玛甘之血" },
        },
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
        summary = {
            enUS = "A level 42 Horde quest for Krol'dok Stronghold.",
            zhCN = "克罗多克要塞的部落任务，任务等级 42。",
        },
        rewards = {
            xp = 3450,
            choices = {
                {
                    id = 279861,
                    count = 1,
                },
                {
                    id = 279862,
                    count = 1,
                },
            },
        },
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
            x = 71.5,
            y = 16.6,
        },
        summary = {
            enUS = "Collect 15 Partially Digested Journal Pages in Shaper's Terrace.",
            zhCN = "前往塑造者之台，收集15张消化了一半的日记书页。",
        },
        objectives = {
            enUS = { "Partially Digested Journal Page ×15" },
            zhCN = { "消化了一半的日记书页 ×15" },
        },
        rewards = {
            xp = 17655,
            choices = {
                {
                    id = 279931,
                    count = 1,
                },
                {
                    id = 279901,
                    count = 1,
                },
            },
            reputation = {
                {
                    name = {
                        enUS = "Ironforge",
                        zhCN = "铁炉堡",
                    },
                    value = 100,
                },
                {
                    name = {
                        enUS = "Stormwind",
                        zhCN = "暴风城",
                    },
                    value = 100,
                },
            },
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
        summary = {
            enUS = "Kill Witch Doctor Zum'rah and bring Zum'rah's Head to Mazu'kon in Mulgore.",
            zhCN = "击杀巫医祖穆拉恩，并将祖穆拉恩的徽记交给莫高雷的马祖康。",
        },
        objectives = {
            enUS = { "Zum'rah's Head" },
            zhCN = { "祖穆拉恩的徽记" },
        },
        rewards = {
            xp = 10100,
            money = 6500,
            reputation = {
                {
                    name = {
                        enUS = "Earthen Ring",
                        zhCN = "大地之环",
                    },
                    value = 300,
                },
                {
                    name = {
                        enUS = "Darkspear Trolls",
                        zhCN = "暗矛巨魔",
                    },
                    value = 150,
                },
            },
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
        summary = {
            enUS = "Recover the crystal known as An'she's Radiance from Maraudon.",
            zhCN = "从玛拉顿找回那块被称为“安瑟的光辉”的水晶。",
        },
        objectives = {
            enUS = { "An'she's Radiance" },
            zhCN = { "安瑟的光辉" },
        },
        rewards = {
            xp = 11895,
            money = 13781,
            reputation = {
                {
                    name = {
                        enUS = "Earthen Ring",
                        zhCN = "大地之环",
                    },
                    value = 300,
                },
                {
                    name = {
                        enUS = "Thunder Bluff",
                        zhCN = "雷霆崖",
                    },
                    value = 200,
                },
            },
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
        summary = {
            enUS = "Brave Blackrock Depths and bring a Fragment of the Firelands to Alaana Stormwalker in Mulgore.",
            zhCN = "勇闯黑石深渊，为莫高雷的阿拉娜·风暴行者带回一份火焰之地碎片。",
        },
        objectives = {
            enUS = { "Fragment of the Firelands" },
            zhCN = { "火焰之地碎片" },
        },
        rewards = {
            xp = 14805,
            money = 20108,
            reputation = {
                {
                    name = {
                        enUS = "Earthen Ring",
                        zhCN = "大地之环",
                    },
                    value = 300,
                },
            },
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
            x = 5.81,
            y = 47.52,
        },
        finish = {
            kind = "npc",
            id = 9077,
            name = {
                enUS = "Warlord Goretooth",
                zhCN = "军官高图斯",
            },
            map = 1418,
            x = 5.81,
            y = 47.52,
        },
        summary = {
            enUS = "Speak with Warlord Goretooth and serve the Kargath Expeditionary Force.",
            zhCN = "与军官高图斯交谈，为卡加斯远征军效力。",
        },
        rewards = {
            xp = 660,
            money = 900,
            reputation = {
                {
                    name = {
                        enUS = "Orgrimmar",
                        zhCN = "奥格瑞玛",
                    },
                    value = 10,
                },
            },
        },
    },
    [1654] = {
        name = {
            enUS = "The Test of Righteousness",
            zhCN = "正义试炼",
        },
        level = 22,
        min = 20,
        faction = "A",
        instances = { "deadmines" },
        relatedExternal = true,
        classes = { "PALADIN" },
        start = {
            kind = "npc",
            id = 6181,
            name = {
                enUS = "Jordan Stilwell",
                zhCN = "乔丹·斯迪威尔",
            },
            map = 1426,
            x = 52.4,
            y = 36.8,
        },
        before = { 1653 },
        summary = {
            enUS = "Paladin quest: collect the materials on Jordan's Weapon Notes, then return to Jordan Stilwell.",
            zhCN = "圣骑士任务：按乔丹的武器材料单收集材料，完成后返回乔丹·斯迪威尔处。",
        },
    },
    [275] = {
        name = {
            enUS = "Blisters on The Land",
            zhCN = "大地上的脓疱",
        },
        level = 26,
        faction = "A",
        start = {
            kind = "npc",
            id = 1244,
            name = {
                enUS = "Rethiel the Greenwarden",
                zhCN = "绿色守卫者雷希耶尔",
            },
            map = 1437,
            x = 56.37,
            y = 40.4,
        },
        after = { 95646 },
        chainOnly = true,
    },
    [276] = {
        name = {
            enUS = "Tramping Paws",
            zhCN = "践踏之爪",
        },
        level = 21,
        faction = "A",
        start = {
            kind = "npc",
            id = 1244,
            name = {
                enUS = "Rethiel the Greenwarden",
                zhCN = "绿色守卫者雷希耶尔",
            },
            map = 1437,
            x = 56.37,
            y = 40.4,
        },
        after = { 95646 },
        chainOnly = true,
    },
    [277] = {
        name = {
            enUS = "Fire Taboo",
            zhCN = "火焰管制",
        },
        level = 23,
        faction = "A",
        start = {
            kind = "npc",
            id = 1244,
            name = {
                enUS = "Rethiel the Greenwarden",
                zhCN = "绿色守卫者雷希耶尔",
            },
            map = 1437,
            x = 56.37,
            y = 40.4,
        },
        after = { 95646 },
        chainOnly = true,
    },
    [303] = {
        name = {
            enUS = "The Dark Iron War",
            zhCN = "黑铁战争",
        },
        level = 30,
        faction = "A",
        start = {
            kind = "npc",
            id = 1074,
            name = {
                enUS = "Motley Garmason",
                zhCN = "莫特雷·加玛森",
            },
            map = 1437,
            x = 49.67,
            y = 18.23,
        },
        after = { 378 },
        chainOnly = true,
    },
    [350] = {
        name = {
            enUS = "Look to an Old Friend",
            zhCN = "老朋友",
        },
        level = 31,
        faction = "A",
        start = {
            kind = "npc",
            id = 332,
            name = {
                enUS = "Master Mathias Shaw",
                zhCN = "马迪亚斯·肖尔",
            },
            map = 1453,
            x = 78.4,
            y = 70.6,
        },
        chainOnly = true,
    },
    [389] = {
        name = {
            enUS = "Bazil Thredd",
            zhCN = "巴吉尔·特雷德",
        },
        level = 22,
        faction = "A",
        start = {
            kind = "npc",
            id = 1646,
            name = {
                enUS = "Baros Alexston",
                zhCN = "巴隆斯·阿历克斯顿",
            },
            map = 1453,
            x = 57.6,
            y = 47.8,
        },
        after = { 391 },
        chainOnly = true,
    },
    [392] = {
        name = {
            enUS = "The Curious Visitor",
            zhCN = "好奇的访客",
        },
        level = 29,
        faction = "A",
        start = {
            kind = "npc",
            id = 1719,
            name = {
                enUS = "Warden Thelwater",
                zhCN = "典狱官塞尔沃特",
            },
            map = 1453,
            x = 51.6,
            y = 69.3,
        },
        chainOnly = true,
    },
    [393] = {
        name = {
            enUS = "Shadow of the Past",
            zhCN = "往日的阴影",
        },
        level = 29,
        faction = "A",
        start = {
            kind = "npc",
            id = 1646,
            name = {
                enUS = "Baros Alexston",
                zhCN = "巴隆斯·阿历克斯顿",
            },
            map = 1453,
            x = 57.6,
            y = 47.8,
        },
        chainOnly = true,
    },
    [725] = {
        name = {
            enUS = "Passing Word of a Threat",
            zhCN = "亡者的警告",
        },
        level = 40,
        faction = "A",
        start = {
            kind = "npc",
            id = 2916,
            name = {
                enUS = "Historian Karnik",
                zhCN = "史学家卡尼克",
            },
            map = 1455,
            x = 77.54,
            y = 11.82,
        },
        after = { 1139 },
        chainOnly = true,
    },
    [726] = {
        name = {
            enUS = "Passing Word of a Threat",
            zhCN = "亡者的警告",
        },
        level = 40,
        faction = "A",
        start = {
            kind = "npc",
            id = 2918,
            name = {
                enUS = "Advisor Belgrum",
                zhCN = "顾问贝尔格拉姆",
            },
            map = 1455,
            x = 77.34,
            y = 9.71,
        },
        after = { 1139 },
        chainOnly = true,
    },
    [727] = {
        name = {
            enUS = "To Ironforge for Yagyin's Digest",
            zhCN = "远赴铁炉堡",
        },
        level = 40,
        faction = "A",
        start = {
            kind = "npc",
            id = 2785,
            name = {
                enUS = "Theldurin the Lost",
                zhCN = "迷失者塞尔杜林",
            },
            map = 1418,
            x = 51.39,
            y = 76.87,
        },
        chainOnly = true,
    },
    [728] = {
        name = {
            enUS = "To the Undercity for Yagyin's Digest",
            zhCN = "远赴幽暗城",
        },
        level = 40,
        faction = "H",
        start = {
            kind = "npc",
            id = 2785,
            name = {
                enUS = "Theldurin the Lost",
                zhCN = "迷失者塞尔杜林",
            },
            map = 1418,
            x = 51.39,
            y = 76.87,
        },
        chainOnly = true,
    },
    [762] = {
        name = {
            enUS = "An Ambassador of Evil",
            zhCN = "邪恶的使者",
        },
        level = 44,
        faction = "A",
        start = {
            kind = "npc",
            id = 2916,
            name = {
                enUS = "Historian Karnik",
                zhCN = "史学家卡尼克",
            },
            map = 1455,
            x = 77.54,
            y = 11.82,
        },
        after = { 1139 },
        chainOnly = true,
    },
    [1149] = {
        name = {
            enUS = "Test of Faith",
            zhCN = "信仰的试炼",
        },
        level = 26,
        faction = "H",
        start = {
            kind = "npc",
            id = 2986,
            name = {
                enUS = "Dorn Plainstalker",
                zhCN = "多恩·平原行者",
            },
            map = 1441,
            x = 53.95,
            y = 41.49,
        },
        after = { 1160 },
        chainOnly = true,
    },
    [1150] = {
        name = {
            enUS = "Test of Endurance",
            zhCN = "耐力的试炼",
        },
        level = 30,
        faction = "H",
        start = {
            kind = "npc",
            id = 2986,
            name = {
                enUS = "Dorn Plainstalker",
                zhCN = "多恩·平原行者",
            },
            map = 1441,
            x = 53.95,
            y = 41.49,
        },
        after = { 1160 },
        chainOnly = true,
    },
    [1151] = {
        name = {
            enUS = "Test of Strength",
            zhCN = "力量的试炼",
        },
        level = 30,
        faction = "H",
        start = {
            kind = "npc",
            id = 2986,
            name = {
                enUS = "Dorn Plainstalker",
                zhCN = "多恩·平原行者",
            },
            map = 1441,
            x = 53.95,
            y = 41.49,
        },
        after = { 1160 },
        chainOnly = true,
    },
    [1152] = {
        name = {
            enUS = "Test of Lore",
            zhCN = "知识试炼",
        },
        level = 30,
        faction = "H",
        start = {
            kind = "npc",
            id = 2986,
            name = {
                enUS = "Dorn Plainstalker",
                zhCN = "多恩·平原行者",
            },
            map = 1441,
            x = 53.95,
            y = 41.49,
        },
        after = { 1160 },
        chainOnly = true,
    },
    [1154] = {
        name = {
            enUS = "Test of Lore",
            zhCN = "知识试炼",
        },
        level = 30,
        faction = "H",
        start = {
            kind = "npc",
            id = 4489,
            name = {
                enUS = "Braug Dimspirit",
                zhCN = "布劳格·幽魂",
            },
            map = 1442,
            x = 78.8,
            y = 45.69,
        },
        after = { 1160, 6627 },
        chainOnly = true,
    },
    [1394] = {
        name = {
            enUS = "Final Passage",
            zhCN = "通过试炼",
        },
        level = 36,
        faction = "H",
        start = {
            kind = "npc",
            id = 4488,
            name = {
                enUS = "Parqual Fintallas",
                zhCN = "帕科瓦·芬塔拉斯",
            },
            map = 1458,
            x = 57.8,
            y = 65.42,
        },
        chainOnly = true,
    },
    [1424] = {
        name = {
            enUS = "Pool of Tears",
            zhCN = "泪水之池",
        },
        level = 43,
        faction = "H",
        start = {
            kind = "npc",
            id = 1443,
            name = {
                enUS = "Fel'zerul",
                zhCN = "费泽鲁尔",
            },
            map = 1435,
            x = 47.93,
            y = 54.78,
        },
        after = { 1445 },
        chainOnly = true,
    },
    [1429] = {
        name = {
            enUS = "The Atal'ai Exile",
            zhCN = "阿塔莱流放者",
        },
        level = 44,
        faction = "H",
        start = {
            kind = "npc",
            id = 1443,
            name = {
                enUS = "Fel'zerul",
                zhCN = "费泽鲁尔",
            },
            map = 1435,
            x = 47.93,
            y = 54.78,
        },
        after = { 1445 },
        chainOnly = true,
    },
    [1444] = {
        name = {
            enUS = "Return to Fel'Zerul",
            zhCN = "向费泽鲁尔复命",
        },
        level = 44,
        faction = "H",
        start = {
            kind = "npc",
            id = 5598,
            name = {
                enUS = "Atal'ai Exile",
                zhCN = "阿塔莱流放者",
            },
            map = 1425,
            x = 33.75,
            y = 75.21,
        },
        after = { 1445 },
        chainOnly = true,
    },
    [1448] = {
        name = {
            enUS = "In Search of The Temple",
            zhCN = "调查神庙",
        },
        level = 43,
        faction = "A",
        start = {
            kind = "npc",
            id = 5384,
            name = {
                enUS = "Brohann Caskbelly",
                zhCN = "布罗哈恩·铁桶",
            },
            map = 1453,
            x = 69.3,
            y = 40.7,
        },
        after = { 1475 },
        chainOnly = true,
    },
    [1449] = {
        name = {
            enUS = "To The Hinterlands",
            zhCN = "去辛特兰的旅程",
        },
        level = 43,
        faction = "A",
        start = {
            kind = "npc",
            id = 5384,
            name = {
                enUS = "Brohann Caskbelly",
                zhCN = "布罗哈恩·铁桶",
            },
            map = 1453,
            x = 69.3,
            y = 40.7,
        },
        after = { 1475 },
        chainOnly = true,
    },
    [1450] = {
        name = {
            enUS = "Gryphon Master Talonaxe",
            zhCN = "狮鹫管理员",
        },
        level = 43,
        faction = "A",
        start = {
            kind = "npc",
            id = 5635,
            name = {
                enUS = "Falstad Wildhammer",
                zhCN = "弗斯塔德·蛮锤",
            },
            map = 1425,
            x = 11.81,
            y = 46.76,
        },
        after = { 1475 },
        chainOnly = true,
    },
    [1451] = {
        name = {
            enUS = "Rhapsody Shindigger",
            zhCN = "拉普索迪·铁铲",
        },
        level = 43,
        faction = "A",
        start = {
            kind = "npc",
            id = 5636,
            name = {
                enUS = "Gryphon Master Talonaxe",
                zhCN = "狮鹫管理员沙拉克·鹰斧",
            },
            map = 1425,
            x = 9.75,
            y = 44.47,
        },
        after = { 1475 },
        chainOnly = true,
    },
    [1452] = {
        name = {
            enUS = "Rhapsody's Kalimdor Kocktail",
            zhCN = "拉普索迪的卡利姆多鸡尾酒",
        },
        level = 43,
        faction = "A",
        start = {
            kind = "npc",
            id = 5634,
            name = {
                enUS = "Rhapsody Shindigger",
                zhCN = "拉普索迪·铁铲",
            },
            map = 1425,
            x = 26.94,
            y = 48.59,
        },
        after = { 1475 },
        chainOnly = true,
    },
    [1469] = {
        name = {
            enUS = "Rhapsody's Tale",
            zhCN = "拉普索迪的故事",
        },
        level = 43,
        faction = "A",
        start = {
            kind = "npc",
            id = 5634,
            name = {
                enUS = "Rhapsody Shindigger",
                zhCN = "拉普索迪·铁铲",
            },
            map = 1425,
            x = 26.94,
            y = 48.59,
        },
        after = { 1475 },
        chainOnly = true,
    },
    [1947] = {
        name = {
            enUS = "Journey to the Marsh",
            zhCN = "沼泽之旅",
        },
        level = 38,
        start = {
            kind = "npc",
            id = 5497,
            name = {
                enUS = "Jennea Cannon",
                zhCN = "詹妮亚·坎农",
            },
            map = 1453,
            x = 49.5,
            y = 86.0,
        },
        after = { 1951 },
        chainOnly = true,
        classes = { "MAGE" },
        starts = {
            A = {
                kind = "npc",
                id = 5497,
                name = {
                    enUS = "Jennea Cannon",
                    zhCN = "詹妮亚·坎农",
                },
                map = 1453,
                x = 49.6,
                y = 85.8,
            },
            H = {
                kind = "npc",
                id = 5885,
                name = {
                    enUS = "Deino",
                    zhCN = "迪诺",
                },
                map = 1454,
                x = 38.5,
                y = 86.1,
            },
        },
    },
    [1949] = {
        name = {
            enUS = "Hidden Secrets",
            zhCN = "隐藏的秘密",
        },
        level = 38,
        start = {
            kind = "npc",
            id = 6546,
            name = {
                enUS = "Tabetha",
                zhCN = "塔贝萨",
            },
            map = 1445,
            x = 46.06,
            y = 57.09,
        },
        after = { 1951 },
        chainOnly = true,
        classes = { "MAGE" },
    },
    [1950] = {
        name = {
            enUS = "Get the Scoop",
            zhCN = "解封咒语",
        },
        level = 30,
        start = {
            kind = "npc",
            id = 6548,
            name = {
                enUS = "Magus Tirth",
                zhCN = "大法师提尔斯",
            },
            map = 1441,
            x = 78.29,
            y = 75.7,
        },
        after = { 1951 },
        chainOnly = true,
        classes = { "MAGE" },
    },
    [1952] = {
        name = {
            enUS = "Mage's Wand",
            zhCN = "法师的魔杖",
        },
        level = 40,
        start = {
            kind = "npc",
            id = 6546,
            name = {
                enUS = "Tabetha",
                zhCN = "塔贝萨",
            },
            map = 1445,
            x = 46.06,
            y = 57.09,
        },
        chainOnly = true,
        classes = { "MAGE" },
    },
    [1953] = {
        name = {
            enUS = "Return to the Marsh",
            zhCN = "返回沼泽",
        },
        level = 40,
        start = {
            kind = "npc",
            id = 4568,
            name = {
                enUS = "Anastasia Hartwell",
                zhCN = "安娜斯塔西娅·哈特威尔",
            },
            map = 1458,
            x = 85.14,
            y = 10.03,
        },
        after = { 1956 },
        chainOnly = true,
        classes = { "MAGE" },
        starts = {
            A = {
                kind = "npc",
                id = 5497,
                name = {
                    enUS = "Jennea Cannon",
                    zhCN = "詹妮亚·坎农",
                },
                map = 1453,
                x = 49.6,
                y = 85.8,
            },
            H = {
                kind = "npc",
                id = 7311,
                name = {
                    enUS = "Uthel'nay",
                    zhCN = "尤塞尔奈",
                },
                map = 1454,
                x = 39.2,
                y = 86.3,
            },
        },
    },
    [1954] = {
        name = {
            enUS = "The Infernal Orb",
            zhCN = "地狱火宝珠",
        },
        level = 40,
        start = {
            kind = "npc",
            id = 6546,
            name = {
                enUS = "Tabetha",
                zhCN = "塔贝萨",
            },
            map = 1445,
            x = 46.06,
            y = 57.09,
        },
        after = { 1956 },
        chainOnly = true,
        classes = { "MAGE" },
    },
    [1955] = {
        name = {
            enUS = "The Exorcism",
            zhCN = "驱除魔鬼",
        },
        level = 40,
        start = {
            kind = "npc",
            id = 6546,
            name = {
                enUS = "Tabetha",
                zhCN = "塔贝萨",
            },
            map = 1445,
            x = 46.06,
            y = 57.09,
        },
        after = { 1956 },
        chainOnly = true,
        classes = { "MAGE" },
    },
    [1957] = {
        name = {
            enUS = "Mana Surges",
            zhCN = "法力怒灵",
        },
        level = 40,
        start = {
            kind = "npc",
            id = 6546,
            name = {
                enUS = "Tabetha",
                zhCN = "塔贝萨",
            },
            map = 1445,
            x = 46.06,
            y = 57.09,
        },
        chainOnly = true,
        classes = { "MAGE" },
    },
    [1958] = {
        name = {
            enUS = "Celestial Power",
            zhCN = "苍穹之力",
        },
        level = 40,
        start = {
            kind = "npc",
            id = 6546,
            name = {
                enUS = "Tabetha",
                zhCN = "塔贝萨",
            },
            map = 1445,
            x = 46.06,
            y = 57.09,
        },
        chainOnly = true,
        classes = { "MAGE" },
    },
    [2203] = {
        name = {
            enUS = "Badlands Reagent Run II",
            zhCN = "荒芜之地的试剂 II",
        },
        level = 44,
        faction = "H",
        start = {
            kind = "npc",
            id = 6868,
            name = {
                enUS = "Jarkal Mossmeld",
                zhCN = "加卡尔",
            },
            map = 1418,
            x = 2.42,
            y = 46.06,
        },
        chainOnly = true,
    },
    [2204] = {
        name = {
            enUS = "Restoring the Necklace",
            zhCN = "修复项链",
        },
        level = 44,
        min = 37,
        faction = "A",
        start = {
            kind = "object",
            id = 112877,
            name = {
                enUS = "Talvash's Scrying Bowl",
                zhCN = "塔瓦斯德的占卜之碗",
            },
        },
        before = { 2201 },
        after = { 2361 },
        chainOnly = true,
    },
    [2258] = {
        name = {
            enUS = "Badlands Reagent Run",
            zhCN = "荒芜之地的试剂",
        },
        level = 39,
        faction = "H",
        start = {
            kind = "npc",
            id = 6868,
            name = {
                enUS = "Jarkal Mossmeld",
                zhCN = "加卡尔",
            },
            map = 1418,
            x = 2.42,
            y = 46.06,
        },
        after = { 2202 },
        chainOnly = true,
    },
    [2340] = {
        name = {
            enUS = "Deliver the Gems",
            zhCN = "交付宝石",
        },
        level = 44,
        min = 37,
        faction = "H",
        start = {
            kind = "npc",
            id = 6868,
            name = {
                enUS = "Jarkal Mossmeld",
                zhCN = "加卡尔",
            },
            map = 1418,
            x = 2.42,
            y = 46.06,
        },
        after = { 2341 },
        chainOnly = true,
    },
    [2341] = {
        name = {
            enUS = "Necklace Recovery, Take 3",
            zhCN = "项链任务的终结",
        },
        level = 44,
        min = 40,
        faction = "H",
        start = {
            kind = "npc",
            id = 6986,
            name = {
                enUS = "Dran Droffers",
                zhCN = "德兰·杜佛斯",
            },
            map = 1454,
            x = 59.49,
            y = 36.57,
        },
        before = { 2340 },
        chainOnly = true,
    },
    [2500] = {
        name = {
            enUS = "Badlands Reagent Run",
            zhCN = "荒芜之地的材料",
        },
        level = 39,
        faction = "A",
        start = {
            kind = "npc",
            id = 1470,
            name = {
                enUS = "Ghak Healtouch",
                zhCN = "加克",
            },
            map = 1432,
            x = 37.07,
            y = 49.38,
        },
        after = { 17 },
        chainOnly = true,
    },
    [2745] = {
        name = {
            enUS = "Infiltrating the Castle",
            zhCN = "潜入城堡",
        },
        level = 31,
        faction = "A",
        start = {
            kind = "npc",
            id = 482,
            name = {
                enUS = "Elling Trias",
                zhCN = "埃林·提亚斯",
            },
            map = 1453,
            x = 66.1,
            y = 74.2,
        },
        chainOnly = true,
    },
    [2864] = {
        name = {
            enUS = "Tran'rek",
            zhCN = "特兰雷克",
        },
        level = 45,
        start = {
            kind = "npc",
            id = 773,
            name = {
                enUS = "Krazek",
                zhCN = "克拉兹克",
            },
            map = 1434,
            x = 26.94,
            y = 77.21,
        },
        after = { 2865 },
        chainOnly = true,
    },
    [2933] = {
        name = {
            enUS = "Venom Bottles",
            zhCN = "毒液瓶",
        },
        level = 43,
        faction = "H",
        start = {
            kind = "object",
            id = 142702,
            name = {
                enUS = "Venom Bottle",
                zhCN = "毒液瓶",
            },
            map = 1425,
            x = 23.54,
            y = 58.8,
        },
        after = { 2936 },
        chainOnly = true,
    },
    [2934] = {
        name = {
            enUS = "Undamaged Venom Sac",
            zhCN = "完好无损的毒囊",
        },
        level = 45,
        faction = "H",
        start = {
            kind = "npc",
            id = 2216,
            name = {
                enUS = "Apothecary Lydon",
                zhCN = "药剂师林度恩",
            },
            map = 1424,
            x = 61.44,
            y = 19.06,
        },
        after = { 2936 },
        chainOnly = true,
    },
    [2935] = {
        name = {
            enUS = "Consult Master Gadrin",
            zhCN = "请教加德林大师",
        },
        level = 45,
        faction = "H",
        start = {
            kind = "npc",
            id = 2216,
            name = {
                enUS = "Apothecary Lydon",
                zhCN = "药剂师林度恩",
            },
            map = 1424,
            x = 61.44,
            y = 19.06,
        },
        after = { 2936 },
        chainOnly = true,
    },
    [2937] = {
        name = {
            enUS = "Summoning Shadra",
            zhCN = "召唤沙德拉",
        },
        level = 55,
        faction = "H",
        start = {
            kind = "npc",
            id = 3188,
            name = {
                enUS = "Master Gadrin",
                zhCN = "加德林大师",
            },
            map = 1411,
            x = 55.95,
            y = 74.72,
        },
        chainOnly = true,
    },
    [2938] = {
        name = {
            enUS = "Venom to the Undercity",
            zhCN = "送往幽暗城的毒药",
        },
        level = 55,
        faction = "H",
        start = {
            kind = "npc",
            id = 2216,
            name = {
                enUS = "Apothecary Lydon",
                zhCN = "药剂师林度恩",
            },
            map = 1424,
            x = 61.44,
            y = 19.06,
        },
        chainOnly = true,
    },
    [2953] = {
        name = {
            enUS = "More Sparklematic Action",
            zhCN = "再次使用超级清洁器",
        },
        level = 30,
        start = {
            kind = "object",
            id = 142487,
            name = {
                enUS = "The Sparklematic 5200",
                zhCN = "超级清洁器5200型",
            },
        },
        chainOnly = true,
    },
    [2954] = {
        name = {
            enUS = "The Stone Watcher",
            zhCN = "石头卫士",
        },
        level = 50,
        start = {
            kind = "npc",
            id = 7918,
            name = {
                enUS = "Stone Watcher of Norgannon",
                zhCN = "诺甘农的石卫兵",
            },
        },
        chainOnly = true,
    },
    [2965] = {
        name = {
            enUS = "Portents of Uldum",
            zhCN = "奥丹姆的线索",
        },
        level = 50,
        faction = "H",
        start = {
            kind = "npc",
            id = 3978,
            name = {
                enUS = "Sage Truthseeker",
                zhCN = "圣者图希克",
            },
            map = 1456,
            x = 34.4,
            y = 46.87,
        },
        chainOnly = true,
    },
    [2966] = {
        name = {
            enUS = "Seeing What Happens",
            zhCN = "拭目以待",
        },
        level = 50,
        faction = "H",
        start = {
            kind = "npc",
            id = 5770,
            name = {
                enUS = "Nara Wildmane",
                zhCN = "纳拉·蛮鬃",
            },
            map = 1456,
            x = 75.65,
            y = 31.61,
        },
        chainOnly = true,
    },
    [2988] = {
        name = {
            enUS = "Witherbark Cages",
            zhCN = "枯木巨魔的牢笼",
        },
        level = 45,
        faction = "A",
        start = {
            kind = "npc",
            id = 5636,
            name = {
                enUS = "Gryphon Master Talonaxe",
                zhCN = "狮鹫管理员沙拉克·鹰斧",
            },
            map = 1425,
            x = 9.75,
            y = 44.47,
        },
        after = { 2991 },
        chainOnly = true,
    },
    [2989] = {
        name = {
            enUS = "The Altar of Zul",
            zhCN = "祖尔祭坛",
        },
        level = 48,
        faction = "A",
        start = {
            kind = "npc",
            id = 5636,
            name = {
                enUS = "Gryphon Master Talonaxe",
                zhCN = "狮鹫管理员沙拉克·鹰斧",
            },
            map = 1425,
            x = 9.75,
            y = 44.47,
        },
        after = { 2991 },
        chainOnly = true,
    },
    [2990] = {
        name = {
            enUS = "Thadius Grimshade",
            zhCN = "萨迪斯·格希德",
        },
        level = 47,
        faction = "A",
        start = {
            kind = "npc",
            id = 5636,
            name = {
                enUS = "Gryphon Master Talonaxe",
                zhCN = "狮鹫管理员沙拉克·鹰斧",
            },
            map = 1425,
            x = 9.75,
            y = 44.47,
        },
        after = { 2991 },
        chainOnly = true,
    },
    [2992] = {
        name = {
            enUS = "The Divination",
            zhCN = "占卜",
        },
        level = 47,
        faction = "A",
        start = {
            kind = "npc",
            id = 8022,
            name = {
                enUS = "Thadius Grimshade",
                zhCN = "萨迪斯·格希德",
            },
            map = 1419,
            x = 66.9,
            y = 19.47,
        },
        chainOnly = true,
    },
    [2993] = {
        name = {
            enUS = "Return to the Hinterlands",
            zhCN = "返回辛特兰",
        },
        level = 47,
        faction = "A",
        start = {
            kind = "npc",
            id = 8022,
            name = {
                enUS = "Thadius Grimshade",
                zhCN = "萨迪斯·格希德",
            },
            map = 1419,
            x = 66.9,
            y = 19.47,
        },
        chainOnly = true,
    },
    [2994] = {
        name = {
            enUS = "Saving Sharpbeak",
            zhCN = "拯救沙普比克",
        },
        level = 53,
        faction = "A",
        start = {
            kind = "npc",
            id = 5636,
            name = {
                enUS = "Gryphon Master Talonaxe",
                zhCN = "狮鹫管理员沙拉克·鹰斧",
            },
            map = 1425,
            x = 9.75,
            y = 44.47,
        },
        chainOnly = true,
    },
    [3380] = {
        name = {
            enUS = "The Sunken Temple",
            zhCN = "沉没的神庙",
        },
        level = 51,
        min = 46,
        faction = "H",
        start = {
            kind = "npc",
            id = 8115,
            name = {
                enUS = "Witch Doctor Uzer'i",
                zhCN = "巫医尤克里",
            },
            map = 1444,
            x = 74.42,
            y = 43.36,
        },
        chainOnly = true,
    },
    [3441] = {
        name = {
            enUS = "Divine Retribution",
            zhCN = "神圣的惩戒",
        },
        level = 48,
        start = {
            kind = "npc",
            id = 8479,
            name = {
                enUS = "Kalaran Windblade",
                zhCN = "卡拉然·温布雷",
            },
            map = 1427,
            x = 39.06,
            y = 38.99,
        },
        after = { 4024 },
        chainOnly = true,
    },
    [3442] = {
        name = {
            enUS = "The Flawless Flame",
            zhCN = "无瑕之焰",
        },
        level = 48,
        start = {
            kind = "npc",
            id = 8479,
            name = {
                enUS = "Kalaran Windblade",
                zhCN = "卡拉然·温布雷",
            },
            map = 1427,
            x = 39.06,
            y = 38.99,
        },
        after = { 4024 },
        chainOnly = true,
    },
    [3443] = {
        name = {
            enUS = "Forging the Shaft",
            zhCN = "铸造火炬杆",
        },
        level = 48,
        start = {
            kind = "npc",
            id = 8479,
            name = {
                enUS = "Kalaran Windblade",
                zhCN = "卡拉然·温布雷",
            },
            map = 1427,
            x = 39.06,
            y = 38.99,
        },
        after = { 4024 },
        chainOnly = true,
    },
    [3444] = {
        name = {
            enUS = "The Stone Circle",
            zhCN = "石环",
        },
        level = 51,
        start = {
            kind = "npc",
            id = 7771,
            name = {
                enUS = "Marvon Rivetseeker",
                zhCN = "玛尔冯·瑞文斯克",
            },
            map = 1446,
            x = 52.71,
            y = 45.92,
        },
        after = { 3446, 3447 },
        chainOnly = true,
    },
    [3452] = {
        name = {
            enUS = "The Flame's Casing",
            zhCN = "烈焰之盒",
        },
        level = 50,
        start = {
            kind = "npc",
            id = 8479,
            name = {
                enUS = "Kalaran Windblade",
                zhCN = "卡拉然·温布雷",
            },
            map = 1427,
            x = 39.06,
            y = 38.99,
        },
        after = { 4024 },
        chainOnly = true,
    },
    [3453] = {
        name = {
            enUS = "The Torch of Retribution",
            zhCN = "惩戒火炬",
        },
        level = 50,
        start = {
            kind = "npc",
            id = 8479,
            name = {
                enUS = "Kalaran Windblade",
                zhCN = "卡拉然·温布雷",
            },
            map = 1427,
            x = 39.06,
            y = 38.99,
        },
        after = { 4024, 3454 },
        chainOnly = true,
    },
    [3462] = {
        name = {
            enUS = "Squire Maltrake",
            zhCN = "侍卫玛特拉克",
        },
        level = 50,
        start = {
            kind = "npc",
            id = 8479,
            name = {
                enUS = "Kalaran Windblade",
                zhCN = "卡拉然·温布雷",
            },
            map = 1427,
            x = 39.06,
            y = 38.99,
        },
        after = { 4024 },
        chainOnly = true,
    },
    [3463] = {
        name = {
            enUS = "Set Them Ablaze!",
            zhCN = "烧掉它们！",
        },
        level = 52,
        start = {
            kind = "npc",
            id = 8509,
            name = {
                enUS = "Squire Maltrake",
                zhCN = "侍卫玛特拉克",
            },
            map = 1427,
            x = 39.17,
            y = 39.0,
        },
        after = { 4024 },
        chainOnly = true,
    },
    [3481] = {
        name = {
            enUS = "Trinkets...",
            zhCN = "打开箱子…",
        },
        level = 50,
        start = {
            kind = "object",
            id = 149502,
            name = {
                enUS = "Hoard of the Black Dragonflight",
                zhCN = "黑龙的财宝",
            },
            map = 1427,
            x = 38.85,
            y = 38.99,
        },
        after = { 4022, 4024 },
        chainOnly = true,
    },
    [3512] = {
        name = {
            enUS = "In Eranikus' Own Words",
            zhCN = "帮助伊兰尼库斯",
        },
        level = 55,
        start = {
            kind = "npc",
            id = 5353,
            name = {
                enUS = "Itharius",
                zhCN = "伊萨里奥斯",
            },
            map = 1435,
            x = 13.67,
            y = 71.72,
        },
        chainOnly = true,
    },
    [3520] = {
        name = {
            enUS = "Screecher Spirits",
            zhCN = "尖啸者的灵魂",
        },
        level = 44,
        start = {
            kind = "npc",
            id = 8579,
            name = {
                enUS = "Yeh'kinya",
                zhCN = "叶基亚",
            },
            map = 1446,
            x = 66.99,
            y = 22.36,
        },
        after = { 4788, 3528, 3527 },
        chainOnly = true,
    },
    [4002] = {
        name = {
            enUS = "The Eastern Kingdom",
            zhCN = "东部王国",
        },
        level = 54,
        faction = "H",
        start = {
            kind = "npc",
            id = 4949,
            name = {
                enUS = "Thrall",
                zhCN = "萨尔",
            },
            map = 1454,
            x = 31.73,
            y = 37.82,
        },
        after = { 4003 },
        chainOnly = true,
    },
    [4004] = {
        name = {
            enUS = "The Princess Saved?",
            zhCN = "拯救公主？",
        },
        level = 60,
        min = 48,
        faction = "H",
        start = {
            kind = "npc",
            id = 8929,
            name = {
                enUS = "Princess Moira Bronzebeard",
                zhCN = "铁炉堡公主茉艾拉·铜须",
            },
        },
        before = { 4003 },
        chainOnly = true,
    },
    [4141] = {
        name = {
            enUS = "Muigin and Larion",
            zhCN = "穆尔金和拉瑞安",
        },
        level = 52,
        faction = "A",
        start = {
            kind = "npc",
            id = 9119,
            name = {
                enUS = "Muigin",
                zhCN = "穆尔金",
            },
            map = 1449,
            x = 42.94,
            y = 9.64,
        },
        after = { 4143 },
        chainOnly = true,
    },
    [4142] = {
        name = {
            enUS = "A Visit to Gregan",
            zhCN = "造访格雷甘",
        },
        level = 52,
        faction = "A",
        start = {
            kind = "npc",
            id = 9119,
            name = {
                enUS = "Muigin",
                zhCN = "穆尔金",
            },
            map = 1449,
            x = 42.94,
            y = 9.64,
        },
        after = { 4143 },
        chainOnly = true,
    },
    [4144] = {
        name = {
            enUS = "Bloodpetal Sprouts",
            zhCN = "血瓣花苗",
        },
        level = 53,
        faction = "A",
        start = {
            kind = "npc",
            id = 9119,
            name = {
                enUS = "Muigin",
                zhCN = "穆尔金",
            },
            map = 1449,
            x = 42.94,
            y = 9.64,
        },
        chainOnly = true,
    },
    [4242] = {
        name = {
            enUS = "Abandoned Hope",
            zhCN = "被遗弃的希望",
        },
        level = 54,
        min = 48,
        faction = "A",
        start = {
            kind = "npc",
            id = 9023,
            name = {
                enUS = "Marshal Windsor",
                zhCN = "温德索尔元帅",
            },
        },
        before = { 4241 },
        chainOnly = true,
    },
    [4264] = {
        name = {
            enUS = "A Crumpled Up Note",
            zhCN = "弄皱的便笺",
        },
        level = 58,
        min = 50,
        faction = "A",
        start = {
            kind = "item",
            id = 11446,
            name = {
                enUS = "A Crumpled Up Note",
                zhCN = "弄皱的便笺",
            },
        },
        after = { 4282 },
        chainOnly = true,
    },
    [4282] = {
        name = {
            enUS = "A Shred of Hope",
            zhCN = "一丝希望",
        },
        level = 58,
        min = 50,
        faction = "A",
        start = {
            kind = "npc",
            id = 9023,
            name = {
                enUS = "Marshal Windsor",
                zhCN = "温德索尔元帅",
            },
        },
        before = { 4264 },
        chainOnly = true,
    },
    [4322] = {
        name = {
            enUS = "Jail Break!",
            zhCN = "冲破牢笼！",
        },
        level = 58,
        min = 50,
        faction = "A",
        start = {
            kind = "npc",
            id = 9023,
            name = {
                enUS = "Marshal Windsor",
                zhCN = "温德索尔元帅",
            },
        },
        after = { 6402 },
        chainOnly = true,
    },
    [4363] = {
        name = {
            enUS = "The Princess's Surprise",
            zhCN = "语出惊人的公主",
        },
        level = 59,
        min = 50,
        faction = "A",
        start = {
            kind = "npc",
            id = 8929,
            name = {
                enUS = "Princess Moira Bronzebeard",
                zhCN = "铁炉堡公主茉艾拉·铜须",
            },
        },
        before = { 4362 },
        chainOnly = true,
    },
    [4601] = {
        name = {
            enUS = "The Sparklematic 5200!",
            zhCN = "超级清洁器5200型！",
        },
        level = 30,
        start = {
            kind = "object",
            id = 175084,
            name = {
                enUS = "The Sparklematic 5200",
                zhCN = "超级清洁器5200型",
            },
        },
        after = { 2952 },
        chainOnly = true,
    },
    [4602] = {
        name = {
            enUS = "The Sparklematic 5200!",
            zhCN = "超级清洁器5200型！",
        },
        level = 30,
        start = {
            kind = "object",
            id = 175085,
            name = {
                enUS = "The Sparklematic 5200",
                zhCN = "超级清洁器5200型",
            },
        },
        after = { 2952 },
        chainOnly = true,
    },
    [4726] = {
        name = {
            enUS = "Broodling Essence",
            zhCN = "雏龙精华",
        },
        level = 52,
        start = {
            kind = "npc",
            id = 10267,
            name = {
                enUS = "Tinkee Steamboil",
                zhCN = "丁奇·斯迪波尔",
            },
            map = 1428,
            x = 65.24,
            y = 24.0,
        },
        after = { 4771 },
        chainOnly = true,
    },
    [4734] = {
        name = {
            enUS = "Egg Freezing",
            zhCN = "冷冻龙蛋",
        },
        level = 60,
        min = 57,
        start = {
            kind = "npc",
            id = 10267,
            name = {
                enUS = "Tinkee Steamboil",
                zhCN = "丁奇·斯迪波尔",
            },
            map = 1428,
            x = 65.24,
            y = 24.0,
        },
        before = { 4907 },
        after = { 4771, 4735 },
        chainOnly = true,
    },
    [4735] = {
        name = {
            enUS = "Egg Collection",
            zhCN = "收集龙蛋",
        },
        level = 60,
        min = 57,
        start = {
            kind = "npc",
            id = 10267,
            name = {
                enUS = "Tinkee Steamboil",
                zhCN = "丁奇·斯迪波尔",
            },
            map = 1428,
            x = 65.24,
            y = 24.0,
        },
        before = { 4734 },
        after = { 4771 },
        chainOnly = true,
    },
    [4808] = {
        name = {
            enUS = "Felnok Steelspring",
            zhCN = "菲诺克",
        },
        level = 54,
        start = {
            kind = "npc",
            id = 10267,
            name = {
                enUS = "Tinkee Steamboil",
                zhCN = "丁奇·斯迪波尔",
            },
            map = 1428,
            x = 65.24,
            y = 24.0,
        },
        after = { 4771 },
        chainOnly = true,
    },
    [4809] = {
        name = {
            enUS = "Chillwind Horns",
            zhCN = "冰风奇美拉角",
        },
        level = 54,
        start = {
            kind = "npc",
            id = 10468,
            name = {
                enUS = "Felnok Steelspring",
                zhCN = "菲诺克",
            },
            map = 1452,
            x = 61.63,
            y = 38.61,
        },
        after = { 4771 },
        chainOnly = true,
    },
    [4810] = {
        name = {
            enUS = "Return to Tinkee",
            zhCN = "返回丁奇身边",
        },
        level = 54,
        start = {
            kind = "npc",
            id = 10468,
            name = {
                enUS = "Felnok Steelspring",
                zhCN = "菲诺克",
            },
            map = 1452,
            x = 61.63,
            y = 38.61,
        },
        after = { 4771, 4907 },
        chainOnly = true,
    },
    [4983] = {
        name = {
            enUS = "Bijou's Reconnaissance Report",
            zhCN = "比修的侦察报告",
        },
        level = 59,
        min = 55,
        faction = "H",
        start = {
            kind = "npc",
            id = 10257,
            name = {
                enUS = "Bijou",
                zhCN = "比修",
            },
        },
        before = { 4982 },
        chainOnly = true,
    },
    [5063] = {
        name = {
            enUS = "Cap of the Scarlet Savant",
            zhCN = "血色学者之帽",
        },
        level = 60,
        start = {
            kind = "object",
            id = 175927,
            name = {
                enUS = "Malyfous's Catalogue",
                zhCN = "玛雷弗斯的目录",
            },
            map = 1452,
            x = 61.0,
            y = 38.8,
        },
        chainOnly = true,
    },
    [5067] = {
        name = {
            enUS = "Leggings of Arcana",
            zhCN = "阿卡纳护腿",
        },
        level = 50,
        start = {
            kind = "object",
            id = 175927,
            name = {
                enUS = "Malyfous's Catalogue",
                zhCN = "玛雷弗斯的目录",
            },
            map = 1452,
            x = 61.0,
            y = 38.8,
        },
        chainOnly = true,
    },
    [5068] = {
        name = {
            enUS = "Breastplate of Bloodthirst",
            zhCN = "嗜血胸甲",
        },
        level = 60,
        start = {
            kind = "object",
            id = 175927,
            name = {
                enUS = "Malyfous's Catalogue",
                zhCN = "玛雷弗斯的目录",
            },
            map = 1452,
            x = 61.0,
            y = 38.8,
        },
        chainOnly = true,
    },
    [5122] = {
        name = {
            enUS = "The Medallion of Faith",
            zhCN = "信仰奖章",
        },
        level = 60,
        start = {
            kind = "npc",
            id = 10917,
            name = {
                enUS = "Aurius",
                zhCN = "奥里克斯",
            },
        },
        after = { 5125 },
        chainOnly = true,
    },
    [5161] = {
        name = {
            enUS = "Wrath of the Blue Flight",
            zhCN = "蓝龙之怒",
        },
        level = 60,
        start = {
            kind = "npc",
            id = 10929,
            name = {
                enUS = "Haleh",
                zhCN = "哈尔琳",
            },
            map = 1452,
            x = 54.55,
            y = 51.2,
        },
        chainOnly = true,
    },
    [5164] = {
        name = {
            enUS = "Catalogue of the Wayward",
            zhCN = "游荡者目录",
        },
        level = 60,
        start = {
            kind = "npc",
            id = 10976,
            name = {
                enUS = "Jeziba",
                zhCN = "耶兹巴",
            },
            map = 1422,
            x = 39.37,
            y = 66.78,
        },
        chainOnly = true,
    },
    [5166] = {
        name = {
            enUS = "Breastplate of the Chromatic Flight",
            zhCN = "多彩巨龙胸甲",
        },
        level = 60,
        start = {
            kind = "object",
            id = 176192,
            name = {
                enUS = "Catalogue of the Wayward",
                zhCN = "游荡者目录",
            },
            map = 1422,
            x = 39.35,
            y = 66.6,
        },
        chainOnly = true,
    },
    [5167] = {
        name = {
            enUS = "Legplates of the Chromatic Defier",
            zhCN = "多彩挑战者腿甲",
        },
        level = 60,
        start = {
            kind = "object",
            id = 176192,
            name = {
                enUS = "Catalogue of the Wayward",
                zhCN = "游荡者目录",
            },
            map = 1422,
            x = 39.35,
            y = 66.6,
        },
        chainOnly = true,
    },
    [5264] = {
        name = {
            enUS = "Lord Maxwell Tyrosus",
            zhCN = "玛克斯韦尔·泰罗索斯男爵",
        },
        level = 60,
        start = {
            kind = "npc",
            id = 11039,
            name = {
                enUS = "Duke Nicholas Zverenhoff",
                zhCN = "尼古拉斯·瑟伦霍夫公爵",
            },
            map = 1423,
            x = 71.6,
            y = 50.1,
        },
        chainOnly = true,
    },
    [5265] = {
        name = {
            enUS = "The Argent Hold",
            zhCN = "银色黎明宝箱",
        },
        level = 60,
        start = {
            kind = "npc",
            id = 11034,
            name = {
                enUS = "Lord Maxwell Tyrosus",
                zhCN = "玛克斯韦尔·泰罗索斯男爵",
            },
            map = 1423,
            x = 71.9,
            y = 48.41,
        },
        chainOnly = true,
    },
    [5342] = {
        name = {
            enUS = "The Last Barov",
            zhCN = "巴罗夫的继承人",
        },
        level = 60,
        faction = "H",
        start = {
            kind = "npc",
            id = 11022,
            name = {
                enUS = "Alexi Barov",
                zhCN = "阿莱克斯·巴罗夫",
            },
            map = 1420,
            x = 83.06,
            y = 71.6,
        },
        chainOnly = true,
    },
    [5344] = {
        name = {
            enUS = "The Last Barov",
            zhCN = "巴罗夫的继承人",
        },
        level = 60,
        faction = "A",
        start = {
            kind = "npc",
            id = 11023,
            name = {
                enUS = "Weldon Barov",
                zhCN = "维尔顿·巴罗夫",
            },
            map = 1422,
            x = 43.45,
            y = 83.73,
        },
        chainOnly = true,
    },
    [5461] = {
        name = {
            enUS = "The Human, Ras Frostwhisper",
            zhCN = "莱斯·霜语",
        },
        level = 60,
        start = {
            kind = "npc",
            id = 11286,
            name = {
                enUS = "Magistrate Marduke",
                zhCN = "马杜克镇长",
            },
            map = 1422,
            x = 70.57,
            y = 74.11,
        },
        after = { 5466 },
        chainOnly = true,
    },
    [5462] = {
        name = {
            enUS = "The Dying, Ras Frostwhisper",
            zhCN = "亡灵莱斯·霜语",
        },
        level = 60,
        start = {
            kind = "npc",
            id = 11286,
            name = {
                enUS = "Magistrate Marduke",
                zhCN = "马杜克镇长",
            },
            map = 1422,
            x = 70.57,
            y = 74.11,
        },
        after = { 5466, 5463 },
        chainOnly = true,
    },
    [5463] = {
        name = {
            enUS = "Menethil's Gift",
            zhCN = "米奈希尔的礼物",
        },
        level = 60,
        min = 57,
        start = {
            kind = "npc",
            id = 11036,
            name = {
                enUS = "Leonid Barthalomew the Revered",
                zhCN = "莱尼德·巴萨罗梅",
            },
            map = 1423,
            x = 71.8,
            y = 48.3,
        },
        before = { 5462 },
        after = { 5466 },
        chainOnly = true,
    },
    [5464] = {
        name = {
            enUS = "Menethil's Gift",
            zhCN = "米奈希尔的礼物",
        },
        level = 60,
        start = {
            kind = "object",
            id = 176631,
            name = {
                enUS = "Menethil's Gift",
                zhCN = "米奈希尔的礼物",
            },
        },
        after = { 5466 },
        chainOnly = true,
    },
    [5465] = {
        name = {
            enUS = "Soulbound Keepsake",
            zhCN = "禁锢灵魂的遗物",
        },
        level = 60,
        start = {
            kind = "npc",
            id = 11036,
            name = {
                enUS = "Leonid Barthalomew the Revered",
                zhCN = "莱尼德·巴萨罗梅",
            },
            map = 1423,
            x = 71.8,
            y = 48.3,
        },
        after = { 5466 },
        chainOnly = true,
    },
    [5515] = {
        name = {
            enUS = "Krastinov's Bag of Horrors",
            zhCN = "卡斯迪诺夫的恐惧之袋",
        },
        level = 60,
        min = 55,
        start = {
            kind = "npc",
            id = 11216,
            name = {
                enUS = "Eva Sarkhoff",
                zhCN = "艾瓦·萨克霍夫",
            },
            map = 1422,
            x = 70.22,
            y = 73.71,
        },
        before = { 5382 },
        after = { 5384, 5466 },
        chainOnly = true,
    },
    [5522] = {
        name = {
            enUS = "Leonid Barthalomew",
            zhCN = "莱尼德·巴萨罗梅",
        },
        level = 60,
        start = {
            kind = "npc",
            id = 10267,
            name = {
                enUS = "Tinkee Steamboil",
                zhCN = "丁奇·斯迪波尔",
            },
            map = 1428,
            x = 65.24,
            y = 24.0,
        },
        after = { 4771, 5531 },
        chainOnly = true,
    },
    [5531] = {
        name = {
            enUS = "Betina Bigglezink",
            zhCN = "贝蒂娜·比格辛克",
        },
        level = 60,
        min = 57,
        start = {
            kind = "npc",
            id = 11036,
            name = {
                enUS = "Leonid Barthalomew the Revered",
                zhCN = "莱尼德·巴萨罗梅",
            },
            map = 1423,
            x = 71.8,
            y = 48.3,
        },
        before = { 5522 },
        after = { 4771 },
        chainOnly = true,
    },
    [5543] = {
        name = {
            enUS = "Blood Tinged Skies",
            zhCN = "血染的天空",
        },
        level = 56,
        start = {
            kind = "npc",
            id = 1855,
            name = {
                enUS = "Tirion Fordring",
                zhCN = "提里奥·弗丁",
            },
            map = 1423,
            x = 5.1,
            y = 35.4,
        },
        chainOnly = true,
    },
    [5544] = {
        name = {
            enUS = "Carrion Grubbage",
            zhCN = "腐肉虫",
        },
        level = 56,
        start = {
            kind = "npc",
            id = 1855,
            name = {
                enUS = "Tirion Fordring",
                zhCN = "提里奥·弗丁",
            },
            map = 1423,
            x = 5.1,
            y = 35.4,
        },
        chainOnly = true,
    },
    [5742] = {
        name = {
            enUS = "Redemption",
            zhCN = "救赎",
        },
        level = 56,
        min = 52,
        start = {
            kind = "npc",
            id = 1855,
            name = {
                enUS = "Tirion Fordring",
                zhCN = "提里奥·弗丁",
            },
            map = 1423,
            x = 5.1,
            y = 35.4,
        },
        before = { 5542 },
        after = { 5848, 5781 },
        chainOnly = true,
    },
    [5781] = {
        name = {
            enUS = "Of Forgotten Memories",
            zhCN = "遗忘的记忆",
        },
        level = 57,
        min = 52,
        start = {
            kind = "npc",
            id = 1855,
            name = {
                enUS = "Tirion Fordring",
                zhCN = "提里奥·弗丁",
            },
            map = 1423,
            x = 5.1,
            y = 35.4,
        },
        before = { 5742 },
        after = { 5845, 5848 },
        chainOnly = true,
    },
    [5846] = {
        name = {
            enUS = "Of Love and Family",
            zhCN = "爱与家庭",
        },
        level = 58,
        min = 52,
        start = {
            kind = "npc",
            id = 1855,
            name = {
                enUS = "Tirion Fordring",
                zhCN = "提里奥·弗丁",
            },
            map = 1423,
            x = 5.1,
            y = 35.4,
        },
        before = { 5845 },
        after = { 5848 },
        chainOnly = true,
    },
    [5861] = {
        name = {
            enUS = "Find Myranda",
            zhCN = "寻找麦兰达",
        },
        level = 60,
        start = {
            kind = "npc",
            id = 1855,
            name = {
                enUS = "Tirion Fordring",
                zhCN = "提里奥·弗丁",
            },
            map = 1423,
            x = 5.1,
            y = 35.4,
        },
        chainOnly = true,
    },
    [5862] = {
        name = {
            enUS = "Scarlet Subterfuge",
            zhCN = "血色幻象",
        },
        level = 60,
        start = {
            kind = "npc",
            id = 11872,
            name = {
                enUS = "Myranda the Hag",
                zhCN = "巫女麦兰达",
            },
            map = 1422,
            x = 50.79,
            y = 77.85,
        },
        chainOnly = true,
    },
    [5944] = {
        name = {
            enUS = "In Dreams",
            zhCN = "在梦中",
        },
        level = 60,
        start = {
            kind = "npc",
            id = 1842,
            name = {
                enUS = "Highlord Taelan Fordring",
                zhCN = "大领主泰兰·弗丁",
            },
            map = 1422,
            x = 42.02,
            y = 14.79,
        },
        chainOnly = true,
    },
    [6133] = {
        name = {
            enUS = "The Ranger Lord's Behest",
            zhCN = "游侠之王的命令",
        },
        level = 60,
        min = 54,
        faction = "H",
        start = {
            kind = "npc",
            id = 11878,
            name = {
                enUS = "Nathanos Blightcaller",
                zhCN = "纳萨诺斯·凋零者",
            },
            map = 1423,
            x = 22.23,
            y = 63.51,
        },
        after = { 6163, 6135 },
        chainOnly = true,
    },
    [6135] = {
        name = {
            enUS = "Duskwing, Oh How I Hate Thee...",
            zhCN = "暗翼蝠",
        },
        level = 60,
        min = 56,
        faction = "H",
        start = {
            kind = "npc",
            id = 11878,
            name = {
                enUS = "Nathanos Blightcaller",
                zhCN = "纳萨诺斯·凋零者",
            },
            map = 1423,
            x = 22.23,
            y = 63.51,
        },
        before = { 6133 },
        after = { 6163 },
        chainOnly = true,
    },
    [6566] = {
        name = {
            enUS = "What the Wind Carries",
            zhCN = "风吹来的消息",
        },
        level = 60,
        faction = "H",
        start = {
            kind = "npc",
            id = 4949,
            name = {
                enUS = "Thrall",
                zhCN = "萨尔",
            },
            map = 1454,
            x = 31.73,
            y = 37.82,
        },
        before = { 4974 },
        after = { 6567 },
        chainOnly = true,
    },
    [6567] = {
        name = {
            enUS = "The Champion of the Horde",
            zhCN = "部落的勇士",
        },
        level = 60,
        faction = "H",
        start = {
            kind = "npc",
            id = 4949,
            name = {
                enUS = "Thrall",
                zhCN = "萨尔",
            },
            map = 1454,
            x = 31.73,
            y = 37.82,
        },
        before = { 6566 },
        after = { 6568 },
        chainOnly = true,
    },
    [7046] = {
        name = {
            enUS = "The Scepter of Celebras",
            zhCN = "塞雷布拉斯节杖",
        },
        level = 49,
        min = 41,
        start = {
            kind = "npc",
            id = 13716,
            name = {
                enUS = "Celebras the Redeemed",
                zhCN = "赎罪的塞雷布拉斯",
            },
        },
        before = { 7044 },
        chainOnly = true,
    },
    [7492] = {
        name = {
            enUS = "Camp Mojache",
            zhCN = "莫沙彻营地",
        },
        level = 57,
        faction = "H",
        start = {
            kind = "npc",
            id = 10880,
            name = {
                enUS = "Warcaller Gorlach",
                zhCN = "公告员高拉克",
            },
            map = 1454,
            x = 37.56,
            y = 75.36,
        },
        after = { 7489 },
        chainOnly = true,
    },
    [7494] = {
        name = {
            enUS = "Feathermoon Stronghold",
            zhCN = "羽月要塞",
        },
        level = 57,
        faction = "A",
        start = {
            kind = "npc",
            id = 2198,
            name = {
                enUS = "Crier Goodman",
                zhCN = "公告员古德曼",
            },
            map = 1453,
            x = 47.45,
            y = 64.17,
        },
        after = { 7488 },
        chainOnly = true,
    },
    [7509] = {
        name = {
            enUS = "The Forging of Quel'Serrar",
            zhCN = "铸造奎尔塞拉",
        },
        level = 60,
        start = {
            kind = "npc",
            id = 14368,
            name = {
                enUS = "Lorekeeper Lydros",
                zhCN = "博学者莱德罗斯",
            },
        },
        chainOnly = true,
        classes = { "PALADIN", "WARRIOR" },
    },
    [7562] = {
        name = {
            enUS = "Mor'zul Bloodbringer",
            zhCN = "莫苏尔·召血者",
        },
        level = 58,
        start = {
            kind = "npc",
            id = 5520,
            name = {
                enUS = "Spackle Thornberry",
                zhCN = "斯巴克尔",
            },
            map = 1453,
            x = 39.5,
            y = 84.8,
        },
        after = { 7631 },
        chainOnly = true,
        classes = { "WARLOCK" },
        starts = {
            A = {
                kind = "npc",
                id = 5520,
                name = {
                    enUS = "Spackle Thornberry",
                    zhCN = "斯巴克尔",
                },
                map = 1453,
                x = 39.5,
                y = 84.8,
            },
            H = {
                kind = "npc",
                id = 5815,
                name = {
                    enUS = "Kurgul",
                    zhCN = "库古尔",
                },
                map = 1454,
                x = 47.52,
                y = 46.72,
            },
        },
    },
    [7563] = {
        name = {
            enUS = "Rage of Blood",
            zhCN = "血之狂暴",
        },
        level = 58,
        start = {
            kind = "npc",
            id = 14436,
            name = {
                enUS = "Mor'zul Bloodbringer",
                zhCN = "莫苏尔·召血者",
            },
            map = 1428,
            x = 12.69,
            y = 31.64,
        },
        after = { 7631 },
        chainOnly = true,
        classes = { "WARLOCK" },
    },
    [7564] = {
        name = {
            enUS = "Wildeyes",
            zhCN = "戈瑟奇·邪眼",
        },
        level = 58,
        start = {
            kind = "npc",
            id = 14436,
            name = {
                enUS = "Mor'zul Bloodbringer",
                zhCN = "莫苏尔·召血者",
            },
            map = 1428,
            x = 12.69,
            y = 31.64,
        },
        after = { 7631 },
        chainOnly = true,
        classes = { "WARLOCK" },
    },
    [7623] = {
        name = {
            enUS = "Lord Banehollow",
            zhCN = "魔王贝恩霍勒",
        },
        level = 58,
        start = {
            kind = "npc",
            id = 14437,
            name = {
                enUS = "Gorzeeki Wildeyes",
                zhCN = "戈瑟奇·邪眼",
            },
            map = 1428,
            x = 12.44,
            y = 31.63,
        },
        after = { 7631 },
        chainOnly = true,
        classes = { "WARLOCK" },
    },
    [7624] = {
        name = {
            enUS = "Ulathek the Traitor",
            zhCN = "背叛者乌拉泰克",
        },
        level = 58,
        start = {
            kind = "npc",
            id = 9516,
            name = {
                enUS = "Lord Banehollow",
                zhCN = "魔王贝恩霍勒",
            },
            map = 1448,
            x = 35.93,
            y = 44.42,
        },
        after = { 7631 },
        chainOnly = true,
        classes = { "WARLOCK" },
    },
    [7625] = {
        name = {
            enUS = "Xorothian Stardust",
            zhCN = "克索诺斯星尘",
        },
        level = 60,
        start = {
            kind = "npc",
            id = 9516,
            name = {
                enUS = "Lord Banehollow",
                zhCN = "魔王贝恩霍勒",
            },
            map = 1448,
            x = 35.93,
            y = 44.42,
        },
        after = { 7631, 7629 },
        chainOnly = true,
        classes = { "WARLOCK" },
    },
    [7626] = {
        name = {
            enUS = "Bell of Dethmoora",
            zhCN = "达斯莫拉之铃",
        },
        level = 60,
        start = {
            kind = "npc",
            id = 14436,
            name = {
                enUS = "Mor'zul Bloodbringer",
                zhCN = "莫苏尔·召血者",
            },
            map = 1428,
            x = 12.69,
            y = 31.64,
        },
        after = { 7631 },
        chainOnly = true,
        classes = { "WARLOCK" },
    },
    [7627] = {
        name = {
            enUS = "Wheel of the Black March",
            zhCN = "黑暗战车之轮",
        },
        level = 60,
        start = {
            kind = "npc",
            id = 14436,
            name = {
                enUS = "Mor'zul Bloodbringer",
                zhCN = "莫苏尔·召血者",
            },
            map = 1428,
            x = 12.69,
            y = 31.64,
        },
        after = { 7631 },
        chainOnly = true,
        classes = { "WARLOCK" },
    },
    [7628] = {
        name = {
            enUS = "Doomsday Candle",
            zhCN = "末日蜡烛",
        },
        level = 60,
        start = {
            kind = "npc",
            id = 14436,
            name = {
                enUS = "Mor'zul Bloodbringer",
                zhCN = "莫苏尔·召血者",
            },
            map = 1428,
            x = 12.69,
            y = 31.64,
        },
        after = { 7631 },
        chainOnly = true,
        classes = { "WARLOCK" },
    },
    [7629] = {
        name = {
            enUS = "Imp Delivery",
            zhCN = "瓶中的小鬼",
        },
        level = 60,
        min = 60,
        start = {
            kind = "npc",
            id = 14437,
            name = {
                enUS = "Gorzeeki Wildeyes",
                zhCN = "戈瑟奇·邪眼",
            },
            map = 1428,
            x = 12.44,
            y = 31.63,
        },
        before = { 7625 },
        after = { 7631 },
        chainOnly = true,
        classes = { "WARLOCK" },
    },
    [7630] = {
        name = {
            enUS = "Arcanite",
            zhCN = "奥金锭",
        },
        level = 60,
        start = {
            kind = "npc",
            id = 14437,
            name = {
                enUS = "Gorzeeki Wildeyes",
                zhCN = "戈瑟奇·邪眼",
            },
            map = 1428,
            x = 12.44,
            y = 31.63,
        },
        after = { 7631 },
        chainOnly = true,
        classes = { "WARLOCK" },
    },
    [7667] = {
        name = {
            enUS = "Material Assistance",
            zhCN = "收集材料",
        },
        level = 60,
        faction = "H",
        start = {
            kind = "npc",
            id = 13417,
            name = {
                enUS = "Sagorne Creststrider",
                zhCN = "萨格尼",
            },
            map = 1454,
            x = 38.66,
            y = 35.92,
        },
        after = { 8258 },
        chainOnly = true,
        classes = { "SHAMAN" },
    },
    [8181] = {
        name = {
            enUS = "Confront Yeh'kinya",
            zhCN = "面对叶基亚",
        },
        level = 58,
        min = 40,
        start = {
            kind = "npc",
            id = 10460,
            name = {
                enUS = "Prospector Ironboot",
                zhCN = "勘查员詹斯·铁靴",
            },
            map = 1446,
            x = 66.89,
            y = 24.03,
        },
        before = { 4788 },
        chainOnly = true,
    },
    [8182] = {
        name = {
            enUS = "The Hand of Rastakhan",
            zhCN = "拉斯塔哈之手",
        },
        level = 58,
        start = {
            kind = "npc",
            id = 10460,
            name = {
                enUS = "Prospector Ironboot",
                zhCN = "勘查员詹斯·铁靴",
            },
            map = 1446,
            x = 66.89,
            y = 24.03,
        },
        chainOnly = true,
    },
    [8905] = {
        name = {
            enUS = "An Earnest Proposition",
            zhCN = "热心的建议",
        },
        level = 60,
        faction = "A",
        start = {
            kind = "npc",
            id = 16013,
            name = {
                enUS = "Deliana",
                zhCN = "德莉亚娜",
            },
            map = 1455,
            x = 43.53,
            y = 52.64,
        },
        after = { 8922 },
        chainOnly = true,
        classes = { "DRUID" },
    },
    [8921] = {
        name = {
            enUS = "The Ectoplasmic Distiller",
            zhCN = "灵质提纯器",
        },
        level = 60,
        min = 58,
        start = {
            kind = "npc",
            id = 16014,
            name = {
                enUS = "Mux Manascrambler",
                zhCN = "穆克斯·玛纳斯卡波",
            },
            map = 1446,
            x = 52.47,
            y = 27.23,
        },
        after = { 8924 },
        chainOnly = true,
        beforeAny = {
            { 8922, 8923 },
        },
    },
    [8922] = {
        name = {
            enUS = "A Supernatural Device",
            zhCN = "超自然的设备",
        },
        level = 60,
        min = 58,
        faction = "A",
        start = {
            kind = "npc",
            id = 16013,
            name = {
                enUS = "Deliana",
                zhCN = "德莉亚娜",
            },
            map = 1455,
            x = 43.53,
            y = 52.64,
        },
        after = { 8921 },
        chainOnly = true,
        beforeAny = {
            { 8905, 8906, 8907, 8908, 8909, 8910, 8911, 8912 },
        },
    },
    [8924] = {
        name = {
            enUS = "Hunting for Ectoplasm",
            zhCN = "猎取灵质",
        },
        level = 60,
        min = 58,
        start = {
            kind = "npc",
            id = 16014,
            name = {
                enUS = "Mux Manascrambler",
                zhCN = "穆克斯·玛纳斯卡波",
            },
            map = 1446,
            x = 52.47,
            y = 27.23,
        },
        before = { 8921 },
        after = { 8925 },
        chainOnly = true,
    },
    [8925] = {
        name = {
            enUS = "A Portable Power Source",
            zhCN = "便携的能量源",
        },
        level = 60,
        min = 58,
        start = {
            kind = "npc",
            id = 16014,
            name = {
                enUS = "Mux Manascrambler",
                zhCN = "穆克斯·玛纳斯卡波",
            },
            map = 1446,
            x = 52.47,
            y = 27.23,
        },
        before = { 8924 },
        after = { 8928 },
        chainOnly = true,
    },
    [8926] = {
        name = {
            enUS = "Just Compensation",
            zhCN = "小小的补偿",
        },
        level = 60,
        min = 58,
        faction = "A",
        start = {
            kind = "npc",
            id = 16013,
            name = {
                enUS = "Deliana",
                zhCN = "德莉亚娜",
            },
            map = 1455,
            x = 43.53,
            y = 52.64,
        },
        before = { 8977 },
        after = { 8929 },
        chainOnly = true,
        classes = { "DRUID" },
    },
    [8928] = {
        name = {
            enUS = "A Shifty Merchant",
            zhCN = "小巧的商人",
        },
        level = 60,
        min = 58,
        start = {
            kind = "npc",
            id = 16014,
            name = {
                enUS = "Mux Manascrambler",
                zhCN = "穆克斯·玛纳斯卡波",
            },
            map = 1446,
            x = 52.47,
            y = 27.23,
        },
        before = { 8925 },
        after = { 8977, 8978 },
        chainOnly = true,
    },
    [8929] = {
        name = {
            enUS = "In Search of Anthion",
            zhCN = "寻找安泰恩",
        },
        level = 60,
        min = 58,
        faction = "A",
        start = {
            kind = "npc",
            id = 16013,
            name = {
                enUS = "Deliana",
                zhCN = "德莉亚娜",
            },
            map = 1455,
            x = 43.53,
            y = 52.64,
        },
        after = { 8945 },
        chainOnly = true,
        beforeAny = {
            { 8926, 8931, 8932, 8933, 8934, 8935, 8936, 8937 },
        },
    },
    [8945] = {
        name = {
            enUS = "Dead Man's Plea",
            zhCN = "死人的请求",
        },
        level = 60,
        min = 58,
        start = {
            kind = "npc",
            id = 16016,
            name = {
                enUS = "Anthion Harmon",
                zhCN = "安泰恩·哈尔蒙",
            },
            map = 1423,
            x = 26.11,
            y = 11.3,
        },
        after = { 8946 },
        chainOnly = true,
        beforeAny = {
            { 8929, 8930 },
        },
    },
    [8946] = {
        name = {
            enUS = "Proof of Life",
            zhCN = "生命的证据",
        },
        level = 60,
        min = 58,
        start = {
            kind = "npc",
            id = 16031,
            name = {
                enUS = "Ysida Harmon",
                zhCN = "伊思达·哈尔蒙",
            },
        },
        before = { 8945 },
        after = { 8947 },
        chainOnly = true,
    },
    [8947] = {
        name = {
            enUS = "Anthion's Strange Request",
            zhCN = "安泰恩的奇怪请求",
        },
        level = 60,
        min = 58,
        start = {
            kind = "npc",
            id = 16016,
            name = {
                enUS = "Anthion Harmon",
                zhCN = "安泰恩·哈尔蒙",
            },
            map = 1423,
            x = 26.11,
            y = 11.3,
        },
        before = { 8946 },
        after = { 8948 },
        chainOnly = true,
    },
    [8951] = {
        name = {
            enUS = "Anthion's Parting Words",
            zhCN = "告别安泰恩",
        },
        level = 60,
        min = 58,
        faction = "A",
        start = {
            kind = "npc",
            id = 16016,
            name = {
                enUS = "Anthion Harmon",
                zhCN = "安泰恩·哈尔蒙",
            },
            map = 1423,
            x = 26.11,
            y = 11.3,
        },
        before = { 9015 },
        after = { 8960 },
        chainOnly = true,
        classes = { "DRUID" },
    },
    [8977] = {
        name = {
            enUS = "Return to Deliana",
            zhCN = "向德莉亚娜回复",
        },
        level = 60,
        min = 58,
        faction = "A",
        start = {
            kind = "npc",
            id = 16014,
            name = {
                enUS = "Mux Manascrambler",
                zhCN = "穆克斯·玛纳斯卡波",
            },
            map = 1446,
            x = 52.47,
            y = 27.23,
        },
        before = { 8928 },
        after = { 8926, 8931, 8932, 8933, 8934, 8935, 8936, 8937 },
        chainOnly = true,
    },
    [9015] = {
        name = {
            enUS = "The Challenge",
            zhCN = "挑战",
        },
        level = 60,
        min = 58,
        start = {
            kind = "npc",
            id = 16032,
            name = {
                enUS = "Falrin Treeshaper",
                zhCN = "法尔林·树影",
            },
        },
        before = { 8950 },
        after = {
            8951,
            8952,
            8953,
            8954,
            8955,
            8956,
            8957,
            8958,
            8959,
            9016,
            9017,
            9018,
            9019,
            9020,
            9021,
            9022,
        },
        chainOnly = true,
    },
    [96391] = {
        name = {
            enUS = "Underground Map",
            zhCN = "地下地图",
        },
        level = 15,
        summary = {
            enUS = "Kill Dark Iron Spies east of him for the Dark Iron Map, then bring it back to him to get the dungeon quest.",
            zhCN = "到他东边不远处击杀黑铁间谍取得黑铁地图，交回给他后才会出现地下城任务。",
        },
        faction = "A",
        start = {
            kind = "npc",
            id = 264936,
            name = {
                enUS = "Earthseer Farsen",
                zhCN = "大地先知法森",
            },
            map = 1426,
            x = 64.8,
            y = 58.5,
        },
        after = { 96393 },
        chainOnly = true,
    },
    [92742] = {
        name = {
            enUS = "Testing the Wells",
            zhCN = "测试水井",
        },
        level = 12,
        min = 12,
        summary = {
            enUS = "Collect well-water samples at the Jansen Stead and the Molsen Farm.",
            zhCN = "到贾森农场和摩尔森农场的水井采集水样。",
        },
        faction = "A",
        start = {
            kind = "npc",
            id = 253092,
            name = {
                enUS = "Alba Fairmoon",
                zhCN = "阿尔巴·晴月",
            },
            map = 1436,
            x = 52.5,
            y = 53.1,
        },
        after = { 92753 },
        chainOnly = true,
    },
    [92744] = {
        name = {
            enUS = "Murloc Gills",
            zhCN = "鱼人的鳃",
        },
        level = 12,
        min = 12,
        summary = {
            enUS = "Collect 7 Longshore Murloc Gills along the Westfall shoreline.",
            zhCN = "沿西部荒野海岸收集 7 个长滩鱼人鳃。",
        },
        faction = "A",
        start = {
            kind = "npc",
            id = 253092,
            name = {
                enUS = "Alba Fairmoon",
                zhCN = "阿尔巴·晴月",
            },
            map = 1436,
            x = 52.5,
            y = 53.1,
        },
        after = { 92753 },
        chainOnly = true,
    },
    [92745] = {
        name = {
            enUS = "The State of the Mines",
            zhCN = "矿洞近况",
        },
        level = 14,
        min = 12,
        summary = {
            enUS = "Slay 4 Kobold Diggers in the Jangolode Mine and 6 Riverpaw Miners in the Gold Coast Quarry.",
            zhCN = "在詹戈洛德矿洞击杀 4 个狗头人掘地工，在金海岸矿洞击杀 6 个河爪矿工。",
        },
        faction = "A",
        start = {
            kind = "npc",
            id = 253092,
            name = {
                enUS = "Alba Fairmoon",
                zhCN = "阿尔巴·晴月",
            },
            map = 1436,
            x = 52.5,
            y = 53.1,
        },
        after = { 92753, 92747 },
        chainOnly = true,
    },
    [92747] = {
        name = {
            enUS = "Moonbrook Espionage",
            zhCN = "月溪镇谍报",
        },
        level = 15,
        min = 12,
        summary = {
            enUS = "Collect 8 Suspicious Industrial Supplies from Moonbrook.",
            zhCN = "在月溪镇收集 8 份可疑的工业补给。",
        },
        faction = "A",
        start = {
            kind = "npc",
            id = 253092,
            name = {
                enUS = "Alba Fairmoon",
                zhCN = "阿尔巴·晴月",
            },
            map = 1436,
            x = 52.5,
            y = 53.1,
        },
        before = { 92745 },
        after = { 92753 },
        chainOnly = true,
    },
    [92748] = {
        name = {
            enUS = "Explosive Consultation",
            zhCN = "爆破咨询",
        },
        level = 16,
        min = 12,
        summary = {
            enUS = "Travel to the Dwarven District in Stormwind and find an engineer who can help.",
            zhCN = "前往暴风城矮人区，找一位帮得上忙的工程师。",
        },
        faction = "A",
        start = {
            kind = "npc",
            id = 253092,
            name = {
                enUS = "Alba Fairmoon",
                zhCN = "阿尔巴·晴月",
            },
            map = 1436,
            x = 52.5,
            y = 53.1,
        },
        after = { 92753 },
        chainOnly = true,
    },
    [92749] = {
        name = {
            enUS = "A Dynamite Plan",
            zhCN = "炸药计划",
        },
        level = 16,
        min = 12,
        summary = {
            enUS = "Obtain 10 Coarse Dynamite from crafting, trading, or the auction house, then return to Sprite Jumpsprocket in the Dwarven District of Stormwind.",
            zhCN = "通过制作、交易或拍卖行备齐 10 个劣质炸药，然后回到暴风城矮人区找斯普莱特。",
        },
        faction = "A",
        start = {
            kind = "npc",
            id = 11026,
            name = {
                enUS = "Sprite Jumpsprocket",
                zhCN = "斯普莱特",
            },
            map = 1453,
            x = 61.9,
            y = 30.8,
        },
        after = { 92753 },
        chainOnly = true,
    },
    [92750] = {
        name = {
            enUS = "Detonation at a Distance",
            zhCN = "远程引爆",
        },
        level = 16,
        min = 12,
        summary = {
            enUS = "Talk to someone in Stormwind Intelligence about acquiring a remote detonator.",
            zhCN = "找军情七处的人打听怎么弄到远程引爆器。",
        },
        faction = "A",
        start = {
            kind = "npc",
            id = 11026,
            name = {
                enUS = "Sprite Jumpsprocket",
                zhCN = "斯普莱特",
            },
            map = 1453,
            x = 61.9,
            y = 30.8,
        },
        after = { 92753 },
        chainOnly = true,
    },
    [92751] = {
        name = {
            enUS = "Detonation at a Distance",
            zhCN = "远程引爆",
        },
        level = 16,
        min = 12,
        summary = {
            enUS = "Bring the Remote Detonator Kit to Sprite Jumpsprocket in the Dwarven District of Stormwind.",
            zhCN = "把远程引爆器套件带给暴风城矮人区的斯普莱特。",
        },
        faction = "A",
        start = {
            kind = "npc",
            id = 1325,
            name = {
                enUS = "Jasper Fel",
                zhCN = "贾斯伯·菲尔",
            },
            map = 1453,
            x = 80.2,
            y = 70.1,
        },
        after = { 92753 },
        chainOnly = true,
    },
    [92752] = {
        name = {
            enUS = "Explosive Consultation",
            zhCN = "爆破咨询",
        },
        level = 16,
        min = 12,
        summary = {
            enUS = "Return to Alba Fairmoon.",
            zhCN = "返回阿尔巴·晴月处。",
        },
        faction = "A",
        start = {
            kind = "npc",
            id = 11026,
            name = {
                enUS = "Sprite Jumpsprocket",
                zhCN = "斯普莱特",
            },
            map = 1453,
            x = 61.9,
            y = 30.8,
        },
        after = { 92753 },
        chainOnly = true,
    },
    [92819] = {
        name = {
            enUS = "Destruction in Deadmines",
            zhCN = "爆破死亡矿井",
        },
        level = 18,
        min = 12,
        summary = {
            enUS = "Use the detonator after planting the explosives in the Deadmines.",
            zhCN = "在死亡矿井安放炸药后，使用引爆器。",
        },
        faction = "A",
        start = {
            kind = "npc",
            id = 253279,
            name = {
                enUS = "Alba Fairmoon",
                zhCN = "阿尔巴·晴月",
            },
        },
        before = { 92753 },
        chainOnly = true,
        newInForeverChain = true,
    },
    [203] = {
        name = {
            enUS = "The Second Rebellion",
            zhCN = "以彼之道还施彼身",
        },
        level = 33,
        faction = "A",
        start = {
            kind = "npc",
            id = 733,
            name = {
                enUS = "Sergeant Yohwa",
                zhCN = "尤瓦中士",
            },
            map = 1434,
            x = 38.02,
            y = 3.33,
        },
        after = { 95787, 95788 },
        chainOnly = true,
    },
    [204] = {
        name = {
            enUS = "Bad Medicine",
            zhCN = "库尔森的药物",
        },
        level = 34,
        faction = "A",
        start = {
            kind = "npc",
            id = 733,
            name = {
                enUS = "Sergeant Yohwa",
                zhCN = "尤瓦中士",
            },
            map = 1434,
            x = 38.02,
            y = 3.33,
        },
        after = { 95787, 95788 },
        chainOnly = true,
    },
    [205] = {
        name = {
            enUS = "Troll Witchery",
            zhCN = "巨魔巫术",
        },
        level = 40,
        min = 30,
        faction = "A",
        start = {
            kind = "npc",
            id = 739,
            name = {
                enUS = "Brother Nimetz",
                zhCN = "尼麦兹修士",
            },
            map = 1434,
            x = 37.83,
            y = 3.56,
        },
        before = { 207 },
        after = { 95787, 95788, 95786 },
        chainOnly = true,
    },
    [207] = {
        name = {
            enUS = "Kurzen's Mystery",
            zhCN = "库尔森的秘密",
        },
        level = 38,
        min = 30,
        faction = "A",
        start = {
            kind = "npc",
            id = 739,
            name = {
                enUS = "Brother Nimetz",
                zhCN = "尼麦兹修士",
            },
            map = 1434,
            x = 37.83,
            y = 3.56,
        },
        after = { 95787, 95788, 205 },
        chainOnly = true,
    },
    [629] = {
        name = {
            enUS = "The Vile Reef",
            zhCN = "暗礁海",
        },
        level = 37,
        min = 30,
        faction = "H",
        start = {
            kind = "npc",
            id = 2519,
            name = {
                enUS = "Kin'weelay",
                zhCN = "肯维雷",
            },
            map = 1434,
            x = 32.27,
            y = 27.71,
        },
        after = { 95775, 95776, 95748 },
        chainOnly = true,
    },
    [1159] = {
        name = {
            enUS = "Test of Lore",
            zhCN = "知识试炼",
        },
        level = 30,
        min = 25,
        faction = "H",
        start = {
            kind = "npc",
            id = 4489,
            name = {
                enUS = "Braug Dimspirit",
                zhCN = "布劳格·幽魂",
            },
            map = 1442,
            x = 78.8,
            y = 45.69,
        },
        before = { 6627 },
        after = { 1160 },
        chainOnly = true,
    },
    [1698] = {
        name = {
            enUS = "Yorus Barleybrew",
            zhCN = "犹鲁斯·麦酒",
        },
        level = 20,
        min = 20,
        faction = "A",
        start = {
            kind = "npc",
            id = 5479,
            name = {
                enUS = "Wu Shen",
                zhCN = "武神",
            },
            map = 1453,
            x = 80.55,
            y = 59.87,
        },
        after = { 1701, 1699 },
        chainOnly = true,
        classes = { "WARRIOR" },
    },
    [1699] = {
        name = {
            enUS = "The Rethban Gauntlet",
            zhCN = "往返瑞斯班洞穴",
        },
        level = 22,
        min = 20,
        faction = "A",
        start = {
            kind = "npc",
            id = 6166,
            name = {
                enUS = "Yorus Barleybrew",
                zhCN = "犹鲁斯·麦酒",
            },
            map = 1433,
            x = 21.49,
            y = 44.72,
        },
        before = { 1698 },
        after = { 1701, 1702 },
        chainOnly = true,
        classes = { "WARRIOR" },
    },
    [1702] = {
        name = {
            enUS = "The Shieldsmith",
            zhCN = "铸盾师",
        },
        level = 22,
        min = 20,
        faction = "A",
        start = {
            kind = "npc",
            id = 6166,
            name = {
                enUS = "Yorus Barleybrew",
                zhCN = "犹鲁斯·麦酒",
            },
            map = 1433,
            x = 21.49,
            y = 44.72,
        },
        before = { 1699 },
        after = { 1701 },
        chainOnly = true,
        classes = { "WARRIOR" },
    },
    [1823] = {
        name = {
            enUS = "Speak with Ruga",
            zhCN = "和鲁迦交谈",
        },
        level = 20,
        min = 20,
        faction = "H",
        start = {
            kind = "npc",
            id = 3354,
            name = {
                enUS = "Sorek",
                zhCN = "索瑞克",
            },
            map = 1454,
            x = 80.39,
            y = 32.38,
        },
        after = { 1838, 1824 },
        chainOnly = true,
        classes = { "WARRIOR" },
    },
    [1824] = {
        name = {
            enUS = "Trial at the Field of Giants",
            zhCN = "巨人旷野的试炼",
        },
        level = 20,
        min = 20,
        faction = "H",
        start = {
            kind = "npc",
            id = 6394,
            name = {
                enUS = "Ruga Ragetotem",
                zhCN = "鲁迦·狂暴图腾",
            },
            map = 1413,
            x = 44.67,
            y = 59.42,
        },
        before = { 1823 },
        after = { 1838, 1825 },
        chainOnly = true,
        classes = { "WARRIOR" },
    },
    [3454] = {
        name = {
            enUS = "The Torch of Retribution",
            zhCN = "惩戒火炬",
        },
        level = 50,
        min = 40,
        start = {
            kind = "npc",
            id = 8479,
            name = {
                enUS = "Kalaran Windblade",
                zhCN = "卡拉然·温布雷",
            },
            map = 1427,
            x = 39.06,
            y = 38.99,
        },
        before = { 3453 },
        after = { 4024 },
        chainOnly = true,
    },
    [4145] = {
        name = {
            enUS = "Larion and Muigin",
            zhCN = "拉瑞安和穆尔金",
        },
        level = 52,
        min = 47,
        faction = "H",
        start = {
            kind = "npc",
            id = 9118,
            name = {
                enUS = "Larion",
                zhCN = "拉瑞安",
            },
            map = 1449,
            x = 45.54,
            y = 8.72,
        },
        after = { 4146, 4147 },
        chainOnly = true,
    },
    [4147] = {
        name = {
            enUS = "Marvon's Workshop",
            zhCN = "玛尔冯的车间",
        },
        level = 52,
        min = 47,
        faction = "H",
        start = {
            kind = "npc",
            id = 9118,
            name = {
                enUS = "Larion",
                zhCN = "拉瑞安",
            },
            map = 1449,
            x = 45.54,
            y = 8.72,
        },
        before = { 4145 },
        after = { 4146 },
        chainOnly = true,
    },
    [6141] = {
        name = {
            enUS = "Brother Anton",
            zhCN = "安东修士",
        },
        level = 39,
        min = 34,
        faction = "A",
        start = {
            kind = "npc",
            id = 12336,
            name = {
                enUS = "Brother Crowley",
                zhCN = "克罗雷修士",
            },
            map = 1453,
            x = 52.5,
            y = 43.3,
        },
        after = { 1053 },
        chainOnly = true,
    },
    [6627] = {
        name = {
            enUS = "Test of Lore",
            zhCN = "知识试炼",
        },
        level = 30,
        min = 25,
        faction = "H",
        start = {
            kind = "npc",
            id = 4489,
            name = {
                enUS = "Braug Dimspirit",
                zhCN = "布劳格·幽魂",
            },
            map = 1442,
            x = 78.8,
            y = 45.69,
        },
        before = { 1154 },
        after = { 1160, 1159 },
        chainOnly = true,
    },
    [86746] = {
        name = {
            enUS = "The Legashi Threat",
            zhCN = "雷加斯的威胁",
        },
        level = 56,
        start = {
            kind = "npc",
            id = 235903,
            name = {
                enUS = "Ekkal",
                zhCN = "埃卡",
            },
            map = 1447,
            x = 42.0,
            y = 38.9,
        },
        after = { 92065 },
        chainOnly = true,
    },
    [86752] = {
        name = {
            enUS = "Report to Rageroar",
            zhCN = "向拉格罗尔复命",
        },
        level = 56,
        start = {
            kind = "npc",
            id = 235903,
            name = {
                enUS = "Ekkal",
                zhCN = "埃卡",
            },
            map = 1447,
            x = 42.0,
            y = 38.9,
        },
        after = { 92065 },
        chainOnly = true,
    },
    [86777] = {
        name = {
            enUS = "Master Feardred",
            zhCN = "菲达雷德",
        },
        level = 56,
        start = {
            kind = "npc",
            id = 236770,
            name = {
                enUS = "Korsa",
                zhCN = "科尔萨",
            },
            map = 1447,
            x = 63.0,
            y = 21.4,
        },
        after = { 92065, 86797 },
        chainOnly = true,
    },
    [86792] = {
        name = {
            enUS = "Thinning Their Forces",
            zhCN = "削减兵力",
        },
        level = 54,
        start = {
            kind = "npc",
            id = 236770,
            name = {
                enUS = "Korsa",
                zhCN = "科尔萨",
            },
            map = 1447,
            x = 63.0,
            y = 21.4,
        },
        after = { 92065, 86797 },
        chainOnly = true,
    },
    [86796] = {
        name = {
            enUS = "Later, Satyr",
            zhCN = "萨特，回头见",
        },
        level = 54,
        start = {
            kind = "npc",
            id = 237007,
            name = {
                enUS = "Graal",
                zhCN = "格拉尔",
            },
            map = 1447,
            x = 66.6,
            y = 14.6,
        },
        after = { 92065, 86797 },
        chainOnly = true,
    },
    [86797] = {
        name = {
            enUS = "Report to Rageroar",
            zhCN = "向拉格罗尔复命",
        },
        level = 53,
        start = {
            kind = "npc",
            id = 236770,
            name = {
                enUS = "Korsa",
                zhCN = "科尔萨",
            },
            map = 1447,
            x = 63.0,
            y = 21.4,
        },
        before = { 86777, 86792, 86796 },
        after = { 92065, 86798 },
        chainOnly = true,
    },
    [86798] = {
        name = {
            enUS = "Timbermaw Reinforcements",
            zhCN = "木喉的增援",
        },
        level = 55,
        start = {
            kind = "npc",
            id = 236573,
            name = {
                enUS = "Gatekeeper Rageroar",
                zhCN = "护门者拉格罗尔",
            },
            map = 1447,
            x = 42.4,
            y = 20.2,
        },
        before = { 86797 },
        after = { 92065, 87346 },
        chainOnly = true,
    },
    [86814] = {
        name = {
            enUS = "Blackmaw Counter-Offensive",
            zhCN = "黑喉的反攻",
        },
        level = 55,
        start = {
            kind = "npc",
            id = 11555,
            name = {
                enUS = "Gorn One Eye",
                zhCN = "独眼高恩",
            },
            map = 1448,
            x = 65.2,
            y = 2.6,
        },
        before = { 87346 },
        after = { 92065 },
        chainOnly = true,
    },
    [87346] = {
        name = {
            enUS = "Chieftain Bloodmaw",
            zhCN = "血喉酋长",
        },
        level = 55,
        start = {
            kind = "npc",
            id = 11555,
            name = {
                enUS = "Gorn One Eye",
                zhCN = "独眼高恩",
            },
            map = 1448,
            x = 65.2,
            y = 2.6,
        },
        before = { 86798 },
        after = { 92065, 86814 },
        chainOnly = true,
    },
    [92345] = {
        name = {
            enUS = "Beneath Nordrassil",
            zhCN = "诺达希尔之底",
        },
        level = 55,
        faction = "A",
        start = {
            kind = "npc",
            id = 239822,
            name = {
                enUS = "Commander Truesong",
                zhCN = "指挥官真歌",
            },
            map = 1447,
            x = 11.8,
            y = 78.4,
        },
        after = { 92344 },
        chainOnly = true,
    },
    [92346] = {
        name = {
            enUS = "Beneath Nordrassil",
            zhCN = "诺达希尔之底",
        },
        level = 55,
        faction = "H",
        start = {
            kind = "npc",
            id = 8587,
            name = {
                enUS = "Jediga",
                zhCN = "杰迪加",
            },
            map = 1447,
            x = 22.6,
            y = 51.4,
        },
        after = { 92343 },
        chainOnly = true,
    },
    [93786] = {
        name = {
            enUS = "A Message in Blood",
            zhCN = "血染的警告",
        },
        level = 36,
        faction = "H",
        start = {
            kind = "npc",
            id = 256418,
            name = {
                enUS = "Krom'rosh",
                zhCN = "克罗姆罗什",
            },
        },
        after = { 94975, 94972, 94968, 94483 },
        chainOnly = true,
    },
    [93787] = {
        name = {
            enUS = "Food for the Taking",
            zhCN = "探囊取物",
        },
        level = 36,
        faction = "H",
        start = {
            kind = "npc",
            id = 256418,
            name = {
                enUS = "Krom'rosh",
                zhCN = "克罗姆罗什",
            },
        },
        after = { 94975, 94972, 94968, 94483 },
        chainOnly = true,
    },
    [94483] = {
        name = {
            enUS = "Show Them How It's Done",
            zhCN = "教教他们规矩",
        },
        level = 39,
        faction = "H",
        start = {
            kind = "npc",
            id = 256418,
            name = {
                enUS = "Krom'rosh",
                zhCN = "克罗姆罗什",
            },
        },
        before = { 93786, 93787 },
        after = { 94975, 94972, 94968, 94672, 94680 },
        chainOnly = true,
    },
    [94672] = {
        name = {
            enUS = "Encroaching Twilight",
            zhCN = "暮光逼近",
        },
        level = 41,
        faction = "H",
        start = {
            kind = "npc",
            id = 256710,
            name = {
                enUS = "Tran'gul",
                zhCN = "特兰古尔",
            },
        },
        before = { 94483 },
        after = { 94975, 94972, 94968, 94727 },
        chainOnly = true,
    },
    [94680] = {
        name = {
            enUS = "Twilight Missives",
            zhCN = "暮光信件",
        },
        level = 41,
        faction = "H",
        start = {
            kind = "npc",
            id = 256710,
            name = {
                enUS = "Tran'gul",
                zhCN = "特兰古尔",
            },
        },
        before = { 94483 },
        after = { 94975, 94972, 94968, 94727 },
        chainOnly = true,
    },
    [94727] = {
        name = {
            enUS = "Digging for Answers",
            zhCN = "挖掘答案",
        },
        level = 40,
        faction = "H",
        start = {
            kind = "npc",
            id = 256710,
            name = {
                enUS = "Tran'gul",
                zhCN = "特兰古尔",
            },
        },
        before = { 94672, 94680 },
        after = { 94975, 94972, 94968, 95417, 95602 },
        chainOnly = true,
    },
    [94744] = {
        name = {
            enUS = "The Wayward Warrior",
            zhCN = "任性的战士",
        },
        level = 43,
        min = 43,
        faction = "H",
        start = {
            kind = "npc",
            id = 256418,
            name = {
                enUS = "Krom'rosh",
                zhCN = "克罗姆罗什",
            },
        },
        before = { 95428 },
        after = { 94975, 94972, 94968, 94745, 94748 },
        chainOnly = true,
    },
    [94745] = {
        name = {
            enUS = "Carving a Path",
            zhCN = "杀出一条血路",
        },
        level = 44,
        faction = "H",
        start = {
            kind = "npc",
            id = 258570,
            name = {
                enUS = "Da'grosh",
                zhCN = "达格罗什",
            },
        },
        before = { 94744 },
        after = { 94975, 94972, 94968, 94768 },
        chainOnly = true,
    },
    [94748] = {
        name = {
            enUS = "Break Their Chains",
            zhCN = "斩断锁链",
        },
        level = 44,
        faction = "H",
        start = {
            kind = "npc",
            id = 258570,
            name = {
                enUS = "Da'grosh",
                zhCN = "达格罗什",
            },
        },
        before = { 94744 },
        after = { 94975, 94972, 94968, 94768 },
        chainOnly = true,
    },
    [94768] = {
        name = {
            enUS = "Bring Me His Head",
            zhCN = "提头来见",
        },
        level = 46,
        faction = "H",
        start = {
            kind = "npc",
            id = 258570,
            name = {
                enUS = "Da'grosh",
                zhCN = "达格罗什",
            },
        },
        before = { 94745, 94748 },
        after = { 94975, 94972, 94968, 95278 },
        chainOnly = true,
    },
    [94879] = {
        name = {
            enUS = "Scraps of Knowledge",
            zhCN = "知识碎片",
        },
        level = 40,
        faction = "A",
        start = {
            kind = "npc",
            id = 257591,
            name = {
                enUS = "Ashe Amberhall",
                zhCN = "艾什·安伯霍尔",
            },
        },
        after = { 94983, 94998, 94997, 94886 },
        chainOnly = true,
    },
    [94881] = {
        name = {
            enUS = "Curious Trinkets",
            zhCN = "奇特的饰物",
        },
        level = 38,
        faction = "A",
        start = {
            kind = "npc",
            id = 257591,
            name = {
                enUS = "Ashe Amberhall",
                zhCN = "艾什·安伯霍尔",
            },
        },
        after = { 94984 },
        chainOnly = true,
    },
    [94886] = {
        name = {
            enUS = "The Western Front",
            zhCN = "西部前线",
        },
        level = 44,
        faction = "A",
        start = {
            kind = "npc",
            id = 257558,
            name = {
                enUS = "Demar Brant",
                zhCN = "德玛尔·布兰特",
            },
        },
        before = { 94879 },
        after = { 94983, 94998, 94997, 94888, 94889 },
        chainOnly = true,
    },
    [94888] = {
        name = {
            enUS = "No Soldier Left Behind",
            zhCN = "不抛弃任何士兵",
        },
        level = 44,
        faction = "A",
        start = {
            kind = "npc",
            id = 258023,
            name = {
                enUS = "Sergeant Riftan",
                zhCN = "里夫坦中士",
            },
        },
        before = { 94886 },
        after = { 94983, 94998, 94997, 94890 },
        chainOnly = true,
    },
    [94889] = {
        name = {
            enUS = "Carving a Path",
            zhCN = "杀出一条血路",
        },
        level = 44,
        faction = "A",
        start = {
            kind = "npc",
            id = 258023,
            name = {
                enUS = "Sergeant Riftan",
                zhCN = "里夫坦中士",
            },
        },
        before = { 94886 },
        after = { 94983, 94998, 94997, 94890 },
        chainOnly = true,
    },
    [94890] = {
        name = {
            enUS = "Bring Me His Head",
            zhCN = "提头来见",
        },
        level = 46,
        faction = "A",
        start = {
            kind = "npc",
            id = 258023,
            name = {
                enUS = "Sergeant Riftan",
                zhCN = "里夫坦中士",
            },
        },
        before = { 94888, 94889 },
        after = { 94983, 94998, 94997 },
        chainOnly = true,
    },
    [94907] = {
        name = {
            enUS = "A Small Favor",
            zhCN = "一个小忙",
        },
        level = 44,
        faction = "A",
        start = {
            kind = "npc",
            id = 257591,
            name = {
                enUS = "Ashe Amberhall",
                zhCN = "艾什·安伯霍尔",
            },
        },
        after = { 94984 },
        chainOnly = true,
    },
    [95194] = {
        name = {
            enUS = "Our Man in Theramore",
            zhCN = "塞拉摩的内线",
        },
        level = 53,
        min = 48,
        faction = "A",
        start = {
            kind = "npc",
            id = 332,
            name = {
                enUS = "Master Mathias Shaw",
                zhCN = "马迪亚斯·肖尔",
            },
            map = 1453,
            x = 78.3,
            y = 70.7,
        },
        after = { 95196 },
        chainOnly = true,
    },
    [95196] = {
        name = {
            enUS = "Watch Yer Back",
            zhCN = "当心背后！",
        },
        level = 53,
        faction = "A",
        start = {
            kind = "npc",
            id = 332,
            name = {
                enUS = "Master Mathias Shaw",
                zhCN = "马迪亚斯·肖尔",
            },
            map = 1445,
            x = 66.2,
            y = 45.2,
        },
        before = { 95194 },
        after = { 95198 },
        chainOnly = true,
    },
    [95198] = {
        name = {
            enUS = "The Return of the King?",
            zhCN = "国王归来？",
        },
        level = 53,
        faction = "A",
        start = {
            kind = "npc",
            id = 260146,
            name = {
                enUS = "Sully McCleary",
                zhCN = "萨利·麦克利里",
            },
            map = 1445,
            x = 66.2,
            y = 45.1,
        },
        before = { 95196 },
        after = { 96381, 95262 },
        chainOnly = true,
    },
    [95278] = {
        name = {
            enUS = "It Is Time, Brother...",
            zhCN = "是时候了，兄弟……",
        },
        level = 45,
        faction = "H",
        start = {
            kind = "npc",
            id = 258570,
            name = {
                enUS = "Da'grosh",
                zhCN = "达格罗什",
            },
        },
        before = { 94768 },
        after = { 94972, 94968 },
        chainOnly = true,
    },
    [95284] = {
        name = {
            enUS = "The Elite of the Elite",
            zhCN = "精锐中的精锐",
        },
        level = 53,
        faction = "H",
        start = {
            kind = "npc",
            id = 2,
            name = {
                enUS = "Spawn Point (Only GM can see it)",
                zhCN = "Spawn Point (Only GM can see it)",
            },
            map = 1445,
            x = 35.2,
            y = 30.6,
        },
        after = { 95285 },
        chainOnly = true,
    },
    [95285] = {
        name = {
            enUS = "Right Place, Wrong Time",
            zhCN = "阴差阳错",
        },
        level = 53,
        faction = "H",
        start = {
            kind = "npc",
            id = 260383,
            name = {
                enUS = "Sergeant Ulka",
                zhCN = "乌尔卡中士",
            },
            map = 1445,
            x = 70.3,
            y = 19.1,
        },
        before = { 95284 },
        after = { 96334, 96332, 95309 },
        chainOnly = true,
    },
    [95417] = {
        name = {
            enUS = "The Purple Ones",
            zhCN = "紫色的家伙",
        },
        level = 40,
        faction = "H",
        start = {
            kind = "npc",
            id = 260931,
            name = {
                enUS = "Clubtoe",
                zhCN = "棍趾",
            },
        },
        before = { 94727 },
        after = { 94975, 94972, 94968, 95601 },
        chainOnly = true,
    },
    [95418] = {
        name = {
            enUS = "Spread the Word",
            zhCN = "传播消息",
        },
        level = 40,
        faction = "H",
        start = {
            kind = "npc",
            id = 260931,
            name = {
                enUS = "Clubtoe",
                zhCN = "棍趾",
            },
        },
        before = { 95427 },
        after = { 94975, 94972, 94968, 95420 },
        chainOnly = true,
    },
    [95420] = {
        name = {
            enUS = "Land of Giants",
            zhCN = "巨人之国",
        },
        level = 40,
        faction = "H",
        start = {
            kind = "npc",
            id = 256710,
            name = {
                enUS = "Tran'gul",
                zhCN = "特兰古尔",
            },
        },
        before = { 95418 },
        after = { 94975, 94972, 94968, 95424, 95425 },
        chainOnly = true,
    },
    [95424] = {
        name = {
            enUS = "Might Makes Right",
            zhCN = "强权即公理",
        },
        level = 41,
        faction = "H",
        start = {
            kind = "npc",
            id = 255829,
            name = {
                enUS = "Clugfist",
                zhCN = "克鲁格菲斯特",
            },
        },
        before = { 95420 },
        after = { 94975, 94972, 94968, 95428 },
        chainOnly = true,
    },
    [95425] = {
        name = {
            enUS = "Unworthy Champion",
            zhCN = "不配的冠军",
        },
        level = 42,
        faction = "H",
        start = {
            kind = "npc",
            id = 255829,
            name = {
                enUS = "Clugfist",
                zhCN = "克鲁格菲斯特",
            },
        },
        before = { 95420 },
        after = { 94975, 94972, 94968, 95428 },
        chainOnly = true,
    },
    [95427] = {
        name = {
            enUS = "Twilight No More!",
            zhCN = "再也没有暮光！",
        },
        level = 41,
        faction = "H",
        start = {
            kind = "npc",
            id = 260931,
            name = {
                enUS = "Clubtoe",
                zhCN = "棍趾",
            },
        },
        before = { 95601, 95602 },
        after = { 94975, 94972, 94968, 95418 },
        chainOnly = true,
    },
    [95428] = {
        name = {
            enUS = "Clugfist's Decree",
            zhCN = "克鲁格菲斯特的法令",
        },
        level = 41,
        faction = "H",
        start = {
            kind = "npc",
            id = 255829,
            name = {
                enUS = "Clugfist",
                zhCN = "克鲁格菲斯特",
            },
        },
        before = { 95424, 95425 },
        after = { 94975, 94972, 94968, 94744 },
        chainOnly = true,
    },
    [95601] = {
        name = {
            enUS = "The Purple Ones",
            zhCN = "紫色的家伙",
        },
        level = 40,
        faction = "H",
        start = {
            kind = "npc",
            id = 261208,
            name = {
                enUS = "Twilight Brute",
                zhCN = "暮光蛮兵",
            },
        },
        before = { 95417 },
        after = { 94975, 94972, 94968, 95427 },
        chainOnly = true,
    },
    [95602] = {
        name = {
            enUS = "Sickening Lights",
            zhCN = "令人作呕的光",
        },
        level = 40,
        faction = "H",
        start = {
            kind = "npc",
            id = 260931,
            name = {
                enUS = "Clubtoe",
                zhCN = "棍趾",
            },
        },
        before = { 94727 },
        after = { 94975, 94972, 94968, 95427 },
        chainOnly = true,
    },
    [95748] = {
        name = {
            enUS = "The Gurubashi Legends of Old",
            zhCN = "古老的古拉巴什传说",
        },
        level = 40,
        min = 30,
        faction = "H",
        start = {
            kind = "npc",
            id = 2519,
            name = {
                enUS = "Kin'weelay",
                zhCN = "肯维雷",
            },
            map = 1434,
            x = 32.3,
            y = 27.7,
        },
        before = { 629 },
        after = { 95775, 95776, 95770, 95773 },
        chainOnly = true,
    },
    [95770] = {
        name = {
            enUS = "Locating the Lost City",
            zhCN = "定位失落之城",
        },
        level = 40,
        min = 30,
        faction = "H",
        start = {
            kind = "npc",
            id = 2519,
            name = {
                enUS = "Kin'weelay",
                zhCN = "肯维雷",
            },
            map = 1434,
            x = 32.3,
            y = 27.7,
        },
        before = { 95748 },
        after = { 95775 },
        chainOnly = true,
    },
    [95773] = {
        name = {
            enUS = "Enemies in the Water",
            zhCN = "水中的敌人",
        },
        level = 37,
        min = 30,
        faction = "H",
        start = {
            kind = "npc",
            id = 2464,
            name = {
                enUS = "Commander Aggro'gosh",
                zhCN = "指挥官阿格罗戈什",
            },
            map = 1434,
            x = 32.2,
            y = 28.9,
        },
        before = { 95748 },
        after = { 95776 },
        chainOnly = true,
    },
    [95786] = {
        name = {
            enUS = "An Acquaintance in Southshore",
            zhCN = "南海镇的熟人",
        },
        level = 40,
        faction = "A",
        start = {
            kind = "npc",
            id = 739,
            name = {
                enUS = "Brother Nimetz",
                zhCN = "尼麦兹修士",
            },
            map = 1434,
            x = 37.8,
            y = 3.6,
        },
        before = { 205 },
        after = { 95787, 95788 },
        chainOnly = true,
    },
    [93404] = {
        name = {
            enUS = "Rot and Regret",
            zhCN = "腐朽与懊悔",
        },
        level = 49,
        min = 35,
        summary = {
            enUS = "A Maraudon dungeon quest; Woodwyrd's opening quest comes before it.",
            zhCN = "这是一个玛拉顿地下城任务，需先完成林地怪的开场任务。",
        },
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
        before = { 93594 },
        after = { 93604, 93601 },
        extra = true,
        instances = { "maraudon" },
        rewards = {
            xp = 11100,
            extraItems = {
                {
                    id = 272186,
                },
                {
                    id = 272187,
                },
            },
        },
    },
    [93601] = {
        name = {
            enUS = "Passing the Blame",
            zhCN = "推卸责任",
        },
        level = 45,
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
        before = { 93404 },
        after = { 93604 },
        chainOnly = true,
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
        rewards = {
            xp = 390,
            money = 600,
        },
    },
    [153] = {
        name = {
            enUS = "Red Leather Bandanas",
        },
        level = 15,
        min = 9,
        faction = "A",
        start = {
            kind = "npc",
            id = 878,
            name = {
                enUS = "Scout Galiaan",
            },
            map = 1436,
            x = 56.6,
            y = 47.3,
        },
        extra = true,
        chainOnly = true,
    },
    [469] = {
        name = {
            enUS = "Daily Delivery",
        },
        level = 18,
        min = 18,
        faction = "A",
        start = {
            kind = "npc",
            id = 2093,
            name = {
                enUS = "埃纳尔·石钳",
            },
            map = 1437,
            x = 49.8,
            y = 39.4,
        },
        after = { 98815 },
        extra = true,
        chainOnly = true,
    },
    [1106] = {
        name = {
            enUS = "Martek the Exiled",
        },
        level = 26,
        min = 26,
        start = {
            kind = "npc",
            id = 4454,
            name = {
                enUS = "Fizzle Brassbolts",
            },
            map = 1441,
            x = 78.0,
            y = 77.0,
        },
        after = { 1108 },
        extra = true,
        chainOnly = true,
    },
    [1108] = {
        name = {
            enUS = "Indurium",
        },
        level = 28,
        min = 28,
        start = {
            kind = "npc",
            id = 4618,
            name = {
                enUS = "Martek the Exiled",
            },
            map = 1418,
            x = 42.2,
            y = 52.4,
        },
        before = { 1106 },
        after = { 1137 },
        extra = true,
        chainOnly = true,
    },
    [1137] = {
        name = {
            enUS = "News for Fizzle",
        },
        level = 28,
        min = 28,
        start = {
            kind = "npc",
            id = 4618,
            name = {
                enUS = "Martek the Exiled",
            },
            map = 1418,
            x = 42.2,
            y = 52.4,
        },
        before = { 1108 },
        after = { 1190 },
        extra = true,
        chainOnly = true,
    },
    [1190] = {
        name = {
            enUS = "Keeping Pace",
        },
        level = 29,
        min = 29,
        start = {
            kind = "npc",
            id = 4630,
            name = {
                enUS = "Pozzik",
            },
            map = 1441,
            x = 80.0,
            y = 75.8,
        },
        before = { 1137 },
        after = { 1194 },
        extra = true,
        chainOnly = true,
    },
    [1192] = {
        name = {
            enUS = "Indurium Ore",
        },
        level = 42,
        min = 29,
        start = {
            kind = "npc",
            id = 4630,
            name = {
                enUS = "Pozzik",
            },
            map = 1441,
            x = 80,
            y = 75.8,
        },
        before = { 1194 },
        extra = true,
        instances = { "uldaman" },
    },
    [1194] = {
        name = {
            enUS = "Rizzle's Schematics",
        },
        level = 29,
        min = 29,
        start = {
            kind = "npc",
            id = 20805,
            name = {
                enUS = "Rizzle's Schematics",
            },
            map = 1441,
            x = 77.3,
            y = 77.4,
        },
        before = { 1190 },
        after = { 1192 },
        extra = true,
        chainOnly = true,
    },
    [1650] = {
        name = {
            enUS = "The Tome of Valor",
        },
        level = 20,
        min = 20,
        faction = "A",
        start = {
            kind = "npc",
            id = 6171,
            name = {
                enUS = "Duthorian Rall",
            },
            map = 1453,
            x = 50.5,
            y = 47.5,
        },
        before = { 1649 },
        after = { 1651 },
        extra = true,
        chainOnly = true,
        classes = { "PALADIN" },
    },
    [1651] = {
        name = {
            enUS = "The Tome of Valor",
        },
        level = 20,
        min = 20,
        faction = "A",
        start = {
            kind = "npc",
            id = 6182,
            name = {
                enUS = "Daphne Stilwell",
            },
            map = 1436,
            x = 41.4,
            y = 88.4,
        },
        before = { 1650 },
        after = { 1652 },
        extra = true,
        chainOnly = true,
        classes = { "PALADIN" },
    },
    [1652] = {
        name = {
            enUS = "The Tome of Valor",
        },
        level = 20,
        min = 20,
        faction = "A",
        start = {
            kind = "npc",
            id = 6182,
            name = {
                enUS = "Daphne Stilwell",
            },
            map = 1436,
            x = 41.4,
            y = 88.4,
        },
        before = { 1651 },
        after = { 1653 },
        extra = true,
        chainOnly = true,
        classes = { "PALADIN" },
    },
    [1653] = {
        name = {
            enUS = "The Test of Righteousness",
        },
        level = 20,
        min = 20,
        faction = "A",
        start = {
            kind = "npc",
            id = 6171,
            name = {
                enUS = "Duthorian Rall",
            },
            map = 1453,
            x = 50.5,
            y = 47.5,
        },
        before = { 1652 },
        after = { 1654 },
        extra = true,
        chainOnly = true,
        classes = { "PALADIN" },
    },
    [1825] = {
        name = {
            enUS = "Speak with Thun'grim",
        },
        level = 20,
        min = 20,
        faction = "H",
        start = {
            kind = "npc",
            id = 6394,
            name = {
                enUS = "Ruga Ragetotem",
            },
            map = 1413,
            x = 44.6,
            y = 59.4,
        },
        before = { 1824 },
        extra = true,
        chainOnly = true,
        classes = { "WARRIOR" },
    },
    [2769] = {
        name = {
            enUS = "The Brassbolts Brothers",
        },
        level = 40,
        min = 40,
        faction = "A",
        start = {
            kind = "npc",
            id = 6169,
            name = {
                enUS = "Klockmort Spannerspan",
            },
            map = 1455,
            x = 68.0,
            y = 46.8,
        },
        extra = true,
        chainOnly = true,
    },
    [2861] = {
        name = {
            enUS = "Tabetha's Task",
        },
        level = 40,
        min = 40,
        start = {
            kind = "npc",
            id = 4568,
            name = {
                enUS = "Ursyn Ghull / Anastasia Hartwell / Bink / Jennea Cannon / Deino",
            },
            map = 1458,
            x = 85.0,
            y = 10.2,
        },
        after = { 2846 },
        extra = true,
        chainOnly = true,
        starts = {
            A = {
                kind = "npc",
                id = 5497,
                name = {
                    enUS = "Jennea Cannon",
                    zhCN = "詹妮亚·坎农",
                },
                map = 1453,
                x = 49.6,
                y = 85.8,
            },
            H = {
                kind = "npc",
                id = 5885,
                name = {
                    enUS = "Deino",
                    zhCN = "迪诺",
                },
                map = 1454,
                x = 38.5,
                y = 86.1,
            },
        },
    },
    [2925] = {
        name = {
            enUS = "Klockmort's Essentials",
        },
        level = 24,
        min = 24,
        faction = "A",
        start = {
            kind = "npc",
            id = 6142,
            name = {
                enUS = "Mathiel",
            },
            map = 1457,
            x = 59.2,
            y = 45.4,
        },
        after = { 2924 },
        extra = true,
        chainOnly = true,
    },
    [2931] = {
        name = {
            enUS = "Castpipe's Task",
        },
        level = 25,
        min = 25,
        faction = "A",
        start = {
            kind = "npc",
            id = 4077,
            name = {
                enUS = "Gaxim Rustfizzle",
            },
            map = 1442,
            x = 59.4,
            y = 67.2,
        },
        after = { 2930 },
        extra = true,
        chainOnly = true,
    },
    [3445] = {
        name = {
            enUS = "The Sunken Temple",
        },
        level = 51,
        min = 46,
        faction = "A",
        start = {
            kind = "npc",
            id = 7900,
            name = {
                enUS = "Angelas Moonbreeze",
            },
            map = 1444,
            x = 31.8,
            y = 45.4,
        },
        rewards = {
            xp = 3650,
        },
        extra = true,
        instances = { "temple-of-atalhakkar" },
    },
    [4765] = {
        name = {
            enUS = "Delivery to Ridgewell",
        },
        level = 60,
        min = 57,
        faction = "A",
        start = {
            kind = "npc",
            id = 9565,
            name = {
                enUS = "Mayara Brightwing",
            },
            map = 1428,
            x = 84.8,
            y = 69,
        },
        before = { 4764 },
        rewards = {
            xp = 6600,
            money = 27000,
            extraItems = {
                {
                    id = 15861,
                },
                {
                    id = 15860,
                },
            },
        },
        extra = true,
        instances = { "blackrock-spire" },
        sectionSlugs = { "upper" },
    },
    [4769] = {
        name = {
            enUS = "Vivian Lagrave and the Darkstone Tablet",
        },
        level = 57,
        min = 57,
        faction = "H",
        start = {
            kind = "npc",
            id = 5204,
            name = {
                enUS = "Apothecary Zinge",
            },
            map = 1458,
            x = 49.2,
            y = 68.4,
        },
        after = { 4768 },
        extra = true,
        chainOnly = true,
    },
    [4907] = {
        name = {
            enUS = "Tinkee Steamboil",
        },
        level = 57,
        min = 57,
        start = {
            kind = "npc",
            id = 10468,
            name = {
                enUS = "Felnok Steelspring",
            },
            map = 1452,
            x = 61.4,
            y = 38.4,
        },
        before = { 4810 },
        after = { 4734 },
        extra = true,
        chainOnly = true,
    },
    [5103] = {
        name = {
            enUS = "Hot Fiery Death",
        },
        level = 60,
        min = 56,
        start = {
            kind = "npc",
            name = {
                enUS = "Human Remains",
            },
        },
        rewards = {
            xp = 6600,
        },
        extra = true,
        instances = { "blackrock-spire" },
        sectionSlugs = { "lower" },
    },
    [5305] = {
        name = {
            enUS = "Sweet Serenity",
        },
        level = 60,
        min = 50,
        start = {
            kind = "npc",
            id = 11191,
            name = {
                enUS = "Lilith the Lithe",
            },
            map = 1452,
            x = 61.2,
            y = 37.2,
        },
        rewards = {
            xp = 8300,
            extraItems = {
                {
                    id = 12824,
                },
            },
        },
        extra = true,
        instances = { "stratholme" },
        sectionSlugs = { "service-gate" },
    },
    [5306] = {
        name = {
            enUS = "Snakestone of the Shadow Huntress",
        },
        level = 60,
        min = 50,
        start = {
            kind = "npc",
            id = 11192,
            name = {
                enUS = "Kilram",
            },
            map = 1452,
            x = 61.2,
            y = 37,
        },
        rewards = {
            xp = 8300,
            extraItems = {
                {
                    id = 12821,
                },
            },
        },
        extra = true,
        instances = { "blackrock-spire" },
        sectionSlugs = { "lower" },
    },
    [5307] = {
        name = {
            enUS = "Corruption",
        },
        level = 60,
        min = 50,
        start = {
            kind = "npc",
            id = 11193,
            name = {
                enUS = "Seril Scourgebane",
            },
            map = 1452,
            x = 61.2,
            y = 37.2,
        },
        rewards = {
            xp = 8300,
            extraItems = {
                {
                    id = 12825,
                },
            },
        },
        extra = true,
        instances = { "stratholme" },
        sectionSlugs = { "service-gate" },
    },
    [6402] = {
        name = {
            enUS = "Stormwind Rendezvous",
        },
        level = 50,
        min = 50,
        faction = "A",
        start = {
            kind = "npc",
            id = 9560,
            name = {
                enUS = "Marshal Maxwell",
            },
            map = 1428,
            x = 84.6,
            y = 68.8,
        },
        before = { 4322 },
        after = { 6403 },
        extra = true,
        chainOnly = true,
    },
    [6403] = {
        name = {
            enUS = "The Great Masquerade",
        },
        level = 50,
        min = 50,
        faction = "A",
        start = {
            kind = "npc",
            id = 12580,
            name = {
                enUS = "Reginald Windsor",
            },
            map = 1429,
            x = 32.0,
            y = 49.2,
        },
        before = { 6402 },
        after = { 6501 },
        extra = true,
        chainOnly = true,
    },
    [6501] = {
        name = {
            enUS = "The Dragon's Eye",
        },
        level = 50,
        min = 50,
        faction = "A",
        start = {
            kind = "npc",
            id = 1748,
            name = {
                enUS = "Highlord Bolvar Fordragon",
            },
            map = 1453,
            x = 80.1,
            y = 38.6,
        },
        before = { 6403 },
        after = { 6502 },
        extra = true,
        chainOnly = true,
    },
    [6502] = {
        name = {
            enUS = "Drakefire Amulet",
        },
        level = 60,
        min = 50,
        faction = "A",
        start = {
            kind = "npc",
            id = 10929,
            name = {
                enUS = "Haleh",
            },
            map = 1452,
            x = 54.4,
            y = 51.2,
        },
        inside = true,
        before = { 6501 },
        rewards = {
            xp = 8300,
            extraItems = {
                {
                    id = 16309,
                },
            },
        },
        extra = true,
        instances = { "blackrock-spire" },
        sectionSlugs = { "upper" },
    },
    [6568] = {
        name = {
            enUS = "The Testament of Rexxar",
        },
        level = 55,
        min = 55,
        faction = "H",
        start = {
            kind = "npc",
            id = 10182,
            name = {
                enUS = "Rokaro",
            },
            map = 1444,
            x = 44.8,
            y = 7.4,
        },
        before = { 6567 },
        after = { 6569 },
        extra = true,
        chainOnly = true,
    },
    [6569] = {
        name = {
            enUS = "Oculus Illusions",
        },
        level = 60,
        min = 55,
        faction = "H",
        start = {
            kind = "npc",
            id = 11872,
            name = {
                enUS = "Myranda the Hag",
            },
            map = 1422,
            x = 50.8,
            y = 77.8,
        },
        before = { 6568 },
        after = { 6570 },
        rewards = {
            xp = 6600,
        },
        extra = true,
        instances = { "blackrock-spire" },
        sectionSlugs = { "upper" },
    },
    [6570] = {
        name = {
            enUS = "Emberstrife",
        },
        level = 55,
        min = 55,
        faction = "H",
        start = {
            kind = "npc",
            id = 11872,
            name = {
                enUS = "Myranda the Hag",
            },
            map = 1422,
            x = 50.8,
            y = 77.8,
        },
        before = { 6569 },
        after = { 6582, 6583, 6584 },
        extra = true,
        chainOnly = true,
    },
    [6582] = {
        name = {
            enUS = "The Test of Skulls, Scryer",
        },
        level = 55,
        min = 55,
        faction = "H",
        start = {
            kind = "npc",
            id = 10321,
            name = {
                enUS = "Emberstrife",
            },
            map = 1445,
            x = 56.2,
            y = 88.0,
        },
        before = { 6570 },
        after = { 6585 },
        extra = true,
        chainOnly = true,
    },
    [6583] = {
        name = {
            enUS = "The Test of Skulls, Somnus",
        },
        level = 55,
        min = 55,
        faction = "H",
        start = {
            kind = "npc",
            id = 10321,
            name = {
                enUS = "Emberstrife",
            },
            map = 1445,
            x = 56.2,
            y = 88.0,
        },
        before = { 6570 },
        after = { 6585 },
        extra = true,
        chainOnly = true,
    },
    [6584] = {
        name = {
            enUS = "The Test of Skulls, Chronalis",
        },
        level = 55,
        min = 55,
        faction = "H",
        start = {
            kind = "npc",
            id = 10321,
            name = {
                enUS = "Emberstrife",
            },
            map = 1445,
            x = 56.2,
            y = 88.0,
        },
        before = { 6570 },
        after = { 6585 },
        extra = true,
        chainOnly = true,
    },
    [6585] = {
        name = {
            enUS = "The Test of Skulls, Axtroz",
        },
        level = 55,
        min = 55,
        faction = "H",
        start = {
            kind = "npc",
            id = 10321,
            name = {
                enUS = "Emberstrife",
            },
            map = 1445,
            x = 56.2,
            y = 88.0,
        },
        before = { 6582, 6583, 6584 },
        after = { 6601 },
        extra = true,
        chainOnly = true,
    },
    [6601] = {
        name = {
            enUS = "Ascension...",
        },
        level = 55,
        min = 55,
        faction = "H",
        start = {
            kind = "npc",
            id = 10321,
            name = {
                enUS = "Emberstrife",
            },
            map = 1445,
            x = 56.2,
            y = 88.0,
        },
        before = { 6585 },
        after = { 6602 },
        extra = true,
        chainOnly = true,
    },
    [6602] = {
        name = {
            enUS = "Blood of the Black Dragon Champion",
        },
        level = 60,
        min = 55,
        faction = "H",
        start = {
            kind = "npc",
            id = 10182,
            name = {
                enUS = "Rokaro",
            },
            map = 1444,
            x = 54,
            y = 2,
        },
        before = { 6601 },
        rewards = {
            xp = 9950,
            extraItems = {
                {
                    id = 16309,
                },
            },
        },
        extra = true,
        instances = { "blackrock-spire" },
        sectionSlugs = { "upper" },
    },
    [7463] = {
        name = {
            enUS = "Arcane Refreshment",
        },
        level = 60,
        min = 60,
        start = {
            kind = "npc",
            id = 14368,
            name = {
                enUS = "Lorekeeper Lydros",
            },
            map = 2557,
            x = 24.7,
            y = 64.7,
        },
        inside = true,
        rewards = {
            xp = 6600,
            extraItems = {
                {
                    id = 10140,
                },
            },
        },
        extra = true,
        instances = { "dire-maul" },
        sectionSlugs = { "east" },
        classes = { "MAGE" },
    },
    [7581] = {
        name = {
            enUS = "The Prison's Bindings",
        },
        level = 60,
        min = 60,
        start = {
            kind = "npc",
            id = 14463,
            name = {
                enUS = "Daio the Decrepit",
            },
            map = 1419,
            x = 34,
            y = 50.2,
        },
        rewards = {
            xp = 6600,
        },
        extra = true,
        instances = { "dire-maul" },
        sectionSlugs = { "east" },
        classes = { "WARLOCK" },
    },
    [7621] = {
        name = {
            enUS = "A Warning",
        },
        level = 60,
        min = 60,
        start = {
            kind = "npc",
            id = 14494,
            name = {
                enUS = "Eris Havenfire",
            },
            map = 1423,
            x = 20.8,
            y = 18.4,
        },
        after = { 7622 },
        extra = true,
        chainOnly = true,
        classes = { "PRIEST" },
    },
    [7622] = {
        name = {
            enUS = "The Balance of Light and Shadow",
        },
        level = 60,
        min = 60,
        start = {
            kind = "npc",
            id = 14494,
            name = {
                enUS = "Eris Havenfire",
            },
            map = 1423,
            x = 20.8,
            y = 18.4,
        },
        before = { 7621 },
        rewards = {
            xp = 9950,
            extraItems = {
                {
                    id = 18659,
                },
            },
        },
        extra = true,
        instances = { "stratholme" },
        sectionSlugs = { "service-gate" },
        classes = { "PRIEST" },
    },
    [7637] = {
        name = {
            enUS = "Emphasis on Sacrifice",
        },
        level = 60,
        min = 60,
        faction = "A",
        start = {
            kind = "npc",
            id = 928,
            name = {
                enUS = "Lord Grayson Shadowbreaker",
            },
            map = 1453,
            x = 48.4,
            y = 50.2,
        },
        after = { 7639 },
        extra = true,
        chainOnly = true,
        classes = { "PALADIN" },
    },
    [7639] = {
        name = {
            enUS = "To Show Due Judgment",
        },
        level = 60,
        min = 60,
        faction = "A",
        start = {
            kind = "npc",
            id = 11406,
            name = {
                enUS = "High Priest Rohan",
            },
            map = 1455,
            x = 25.2,
            y = 8.1,
        },
        before = { 7637 },
        after = { 7640 },
        extra = true,
        chainOnly = true,
        classes = { "PALADIN" },
    },
    [7640] = {
        name = {
            enUS = "Exorcising Terrordale",
        },
        level = 60,
        min = 60,
        faction = "A",
        start = {
            kind = "npc",
            id = 928,
            name = {
                enUS = "Lord Grayson Shadowbreaker",
            },
            map = 1453,
            x = 48.4,
            y = 50.2,
        },
        before = { 7639 },
        after = { 7641 },
        extra = true,
        chainOnly = true,
        classes = { "PALADIN" },
    },
    [7641] = {
        name = {
            enUS = "The Work of Grimand Elmore",
        },
        level = 60,
        min = 60,
        faction = "A",
        start = {
            kind = "npc",
            id = 928,
            name = {
                enUS = "Lord Grayson Shadowbreaker",
            },
            map = 1453,
            x = 48.4,
            y = 50.2,
        },
        before = { 7640 },
        after = { 7642 },
        extra = true,
        chainOnly = true,
        classes = { "PALADIN" },
    },
    [7642] = {
        name = {
            enUS = "Collection of Goods",
        },
        level = 60,
        min = 60,
        faction = "A",
        start = {
            kind = "npc",
            id = 1416,
            name = {
                enUS = "Grimand Elmore",
            },
            map = 1453,
            x = 59.7,
            y = 33.8,
        },
        before = { 7641 },
        after = { 7643 },
        extra = true,
        chainOnly = true,
        classes = { "PALADIN" },
    },
    [7643] = {
        name = {
            enUS = "Ancient Equine Spirit",
        },
        level = 60,
        min = 60,
        faction = "A",
        start = {
            kind = "npc",
            id = 928,
            name = {
                enUS = "Lord Grayson Shadowbreaker",
            },
            map = 1453,
            x = 48.4,
            y = 50.2,
        },
        before = { 7642 },
        after = { 7644 },
        extra = true,
        chainOnly = true,
        classes = { "PALADIN" },
    },
    [7644] = {
        name = {
            enUS = "Blessed Arcanite Barding",
        },
        level = 60,
        min = 60,
        faction = "A",
        start = {
            kind = "npc",
            id = 14566,
            name = {
                enUS = "Ancient Equine Spirit",
            },
        },
        before = { 7643 },
        after = { 7646 },
        extra = true,
        chainOnly = true,
        classes = { "PALADIN" },
    },
    [7646] = {
        name = {
            enUS = "The Divination Scryer",
        },
        level = 60,
        min = 60,
        faction = "A",
        start = {
            kind = "npc",
            id = 928,
            name = {
                enUS = "Lord Grayson Shadowbreaker",
            },
            map = 1453,
            x = 48.4,
            y = 50.2,
        },
        before = { 7644 },
        after = { 7647 },
        extra = true,
        chainOnly = true,
        classes = { "PALADIN" },
    },
    [7647] = {
        name = {
            enUS = "Judgment and Redemption",
        },
        level = 60,
        min = 60,
        faction = "A",
        start = {
            kind = "npc",
            id = 928,
            map = 1453,
            x = 48.4,
            y = 50.2,
        },
        before = { 7646 },
        rewards = {
            xp = 9950,
        },
        extra = true,
        instances = { "scholomance" },
        classes = { "PALADIN" },
    },
    [8151] = {
        name = {
            enUS = "The Hunter's Charm",
        },
        level = 50,
        min = 50,
        start = {
            kind = "npc",
            id = 3039,
            name = {
                enUS = "Kary Thunderhorn / Xor'juul / Dorion / Olmin Burningbeard / Ulfir Ironbeard",
            },
            map = 1456,
            x = 57.4,
            y = 89.2,
        },
        after = { 8153 },
        extra = true,
        chainOnly = true,
        classes = { "HUNTER" },
        starts = {
            A = {
                kind = "npc",
                id = 5516,
                name = {
                    enUS = "Ulfir Ironbeard",
                    zhCN = "奥菲尔·铁须",
                },
                map = 1453,
                x = 67.6,
                y = 35.8,
            },
            H = {
                kind = "npc",
                id = 3352,
                name = {
                    enUS = "Ormak Grimshot",
                    zhCN = "奥玛克",
                },
                map = 1454,
                x = 66.0,
                y = 18.5,
            },
        },
    },
    [8153] = {
        name = {
            enUS = "Courser Antlers",
        },
        level = 50,
        min = 50,
        start = {
            kind = "npc",
            id = 8405,
            name = {
                enUS = "Ogtinc",
            },
            map = 1447,
            x = 42.4,
            y = 42.6,
        },
        before = { 8151 },
        after = { 8231 },
        extra = true,
        chainOnly = true,
        classes = { "HUNTER" },
    },
    [8231] = {
        name = {
            enUS = "Wavethrashing",
        },
        level = 50,
        min = 50,
        start = {
            kind = "npc",
            id = 8405,
            name = {
                enUS = "Ogtinc",
            },
            map = 1447,
            x = 42.4,
            y = 42.6,
        },
        before = { 8153 },
        after = { 8232 },
        extra = true,
        chainOnly = true,
        classes = { "HUNTER" },
    },
    [8232] = {
        name = {
            enUS = "The Green Drake",
        },
        level = 52,
        min = 50,
        start = {
            kind = "npc",
            id = 8405,
            name = {
                enUS = "Ogtinc",
            },
            map = 1447,
            x = 42.4,
            y = 42.6,
        },
        before = { 8231 },
        rewards = {
            xp = 12400,
            extraItems = {
                {
                    id = 19991,
                },
                {
                    id = 19992,
                },
                {
                    id = 20083,
                },
            },
        },
        extra = true,
        instances = { "temple-of-atalhakkar" },
        classes = { "HUNTER" },
    },
    [8233] = {
        name = {
            enUS = "A Simple Request",
        },
        level = 50,
        min = 50,
        start = {
            kind = "npc",
            id = 918,
            name = {
                enUS = "Ormok / Anishar / Miles Dexter / Ormyr Flinteye / Lord Tony Romano",
            },
            map = 1453,
            x = 77.6,
            y = 64.9,
        },
        after = { 8234 },
        extra = true,
        chainOnly = true,
        classes = { "ROGUE" },
        starts = {
            A = {
                kind = "npc",
                id = 918,
                name = {
                    enUS = "Osborne the Night Man",
                    zhCN = "夜行者奥斯伯",
                },
                map = 1453,
                x = 77.3,
                y = 65.4,
            },
            H = {
                kind = "npc",
                id = 3328,
                name = {
                    enUS = "Ormok",
                    zhCN = "奥莫克",
                },
                map = 1454,
                x = 43.9,
                y = 54.6,
            },
        },
    },
    [8234] = {
        name = {
            enUS = "Sealed Azure Bag",
        },
        level = 50,
        min = 50,
        start = {
            kind = "npc",
            id = 6768,
            name = {
                enUS = "Lord Jorach Ravenholdt",
            },
            map = 1416,
            x = 86.0,
            y = 79.0,
        },
        before = { 8233 },
        after = { 8235 },
        extra = true,
        chainOnly = true,
        classes = { "ROGUE" },
    },
    [8235] = {
        name = {
            enUS = "Encoded Fragments",
        },
        level = 50,
        min = 50,
        start = {
            kind = "npc",
            id = 8379,
            name = {
                enUS = "Archmage Xylem",
            },
            map = 1447,
            x = 29.2,
            y = 40.2,
        },
        before = { 8234 },
        after = { 8236 },
        extra = true,
        chainOnly = true,
        classes = { "ROGUE" },
    },
    [8236] = {
        name = {
            enUS = "The Azure Key",
        },
        level = 52,
        min = 50,
        start = {
            kind = "npc",
            id = 8379,
            name = {
                enUS = "Archmage Xylem",
            },
            map = 1447,
            x = 29.2,
            y = 40.2,
        },
        before = { 8235 },
        rewards = {
            xp = 12400,
            extraItems = {
                {
                    id = 19982,
                },
                {
                    id = 19984,
                },
                {
                    id = 20255,
                },
            },
        },
        extra = true,
        instances = { "temple-of-atalhakkar" },
        classes = { "ROGUE" },
    },
    [8250] = {
        name = {
            enUS = "Magecraft",
        },
        level = 50,
        min = 50,
        start = {
            kind = "npc",
            id = 331,
            name = {
                enUS = "Thurston Xane / Pierce Shackleton / Juli Stormkettle / Elsharin / Enyo",
            },
            map = 1453,
            x = 49.3,
            y = 87.5,
        },
        after = { 8251 },
        extra = true,
        chainOnly = true,
        classes = { "MAGE" },
        starts = {
            A = {
                kind = "npc",
                id = 331,
                name = {
                    enUS = "Maginor Dumas",
                    zhCN = "玛吉诺·仲马",
                },
                map = 1453,
                x = 49.2,
                y = 87.8,
            },
            H = {
                kind = "npc",
                id = 7311,
                name = {
                    enUS = "Uthel'nay",
                    zhCN = "尤塞尔奈",
                },
                map = 1454,
                x = 39.2,
                y = 86.3,
            },
        },
    },
    [8251] = {
        name = {
            enUS = "Magic Dust",
        },
        level = 50,
        min = 50,
        start = {
            kind = "npc",
            id = 8379,
            name = {
                enUS = "Archmage Xylem",
            },
            map = 1447,
            x = 29.2,
            y = 40.2,
        },
        before = { 8250 },
        after = { 8252 },
        extra = true,
        chainOnly = true,
        classes = { "MAGE" },
    },
    [8252] = {
        name = {
            enUS = "The Siren's Coral",
        },
        level = 50,
        min = 50,
        start = {
            kind = "npc",
            id = 8379,
            name = {
                enUS = "Archmage Xylem",
            },
            map = 1447,
            x = 29.2,
            y = 40.2,
        },
        before = { 8251 },
        after = { 8253 },
        extra = true,
        chainOnly = true,
        classes = { "MAGE" },
    },
    [8253] = {
        name = {
            enUS = "Destroy Morphaz",
        },
        level = 52,
        min = 50,
        start = {
            kind = "npc",
            id = 8379,
            name = {
                enUS = "Archmage Xylem, Morphras",
            },
            map = 1447,
            x = 29.2,
            y = 40.2,
        },
        before = { 8252 },
        rewards = {
            xp = 12400,
            extraItems = {
                {
                    id = 20035,
                },
                {
                    id = 20036,
                },
                {
                    id = 20037,
                },
            },
        },
        extra = true,
        instances = { "temple-of-atalhakkar" },
        classes = { "MAGE" },
    },
    [8254] = {
        name = {
            enUS = "Cenarion Aid",
        },
        level = 50,
        min = 50,
        start = {
            kind = "npc",
            id = 5489,
            name = {
                enUS = "High Priestess Laurena / Malakai Cross / Father Cobb / Astarii Starseeker / Jandria / Aelthalyste / Father Lazarus / Theodrus Frostbeard / Braenna Flintcrag / Brother Joshua / X'yera / Priestess Alathea / High Priest Rohan",
            },
            map = 1453,
            x = 50.5,
            y = 44.6,
        },
        after = { 8255 },
        extra = true,
        chainOnly = true,
        classes = { "PRIEST" },
        starts = {
            A = {
                kind = "npc",
                id = 5489,
                name = {
                    enUS = "Brother Joshua",
                    zhCN = "乔舒修士",
                },
                map = 1453,
                x = 49.5,
                y = 45.2,
            },
            H = {
                kind = "npc",
                id = 6018,
                name = {
                    enUS = "Ur'kyo",
                    zhCN = "乌尔库",
                },
                map = 1454,
                x = 35.6,
                y = 87.8,
            },
        },
    },
    [8255] = {
        name = {
            enUS = "Of Coursers We Know",
        },
        level = 50,
        min = 50,
        start = {
            kind = "npc",
            id = 8405,
            name = {
                enUS = "Ogtinc",
            },
            map = 1447,
            x = 42.4,
            y = 42.6,
        },
        before = { 8254 },
        after = { 8256 },
        extra = true,
        chainOnly = true,
        classes = { "PRIEST" },
    },
    [8256] = {
        name = {
            enUS = "The Ichor of Undeath",
        },
        level = 50,
        min = 50,
        start = {
            kind = "npc",
            id = 8405,
            name = {
                enUS = "Ogtinc",
            },
            map = 1447,
            x = 42.4,
            y = 42.6,
        },
        before = { 8255 },
        after = { 8257 },
        extra = true,
        chainOnly = true,
        classes = { "PRIEST" },
    },
    [8257] = {
        name = {
            enUS = "Blood of Morphaz",
        },
        level = 52,
        min = 50,
        start = {
            kind = "npc",
            id = 8405,
            name = {
                enUS = "Ogtinc",
            },
            map = 1447,
            x = 42.4,
            y = 42.6,
        },
        before = { 8256 },
        rewards = {
            xp = 12400,
            extraItems = {
                {
                    id = 19990,
                },
                {
                    id = 20006,
                },
                {
                    id = 20082,
                },
            },
        },
        extra = true,
        instances = { "temple-of-atalhakkar" },
        classes = { "PRIEST" },
    },
    [8410] = {
        name = {
            enUS = "Elemental Mastery",
        },
        level = 50,
        min = 50,
        faction = "H",
        start = {
            kind = "npc",
            id = 3032,
            name = {
                enUS = "Beram Skychaser",
            },
            map = 1456,
            x = 22.2,
            y = 19.0,
        },
        after = { 8412 },
        extra = true,
        chainOnly = true,
        classes = { "SHAMAN" },
    },
    [8412] = {
        name = {
            enUS = "Spirit Totem",
        },
        level = 50,
        min = 50,
        faction = "H",
        start = {
            kind = "npc",
            id = 6176,
            name = {
                enUS = "Bath'rah the Windwatcher",
            },
            map = 1416,
            x = 80.0,
            y = 62.4,
        },
        before = { 8410 },
        after = { 8413 },
        extra = true,
        chainOnly = true,
        classes = { "SHAMAN" },
    },
    [8413] = {
        name = {
            enUS = "Da Voodoo",
        },
        level = 52,
        min = 50,
        faction = "H",
        start = {
            kind = "npc",
            id = 6176,
            name = {
                enUS = "Bath'rah the Windwatcher",
            },
            map = 1416,
            x = 80,
            y = 62.4,
        },
        before = { 8412 },
        rewards = {
            xp = 12400,
            extraItems = {
                {
                    id = 20369,
                },
                {
                    id = 20503,
                },
                {
                    id = 20556,
                },
            },
        },
        extra = true,
        instances = { "temple-of-atalhakkar" },
        classes = { "SHAMAN" },
    },
    [8414] = {
        name = {
            enUS = "Dispelling Evil",
        },
        level = 50,
        min = 50,
        faction = "A",
        start = {
            kind = "npc",
            id = 10838,
            name = {
                enUS = "Commander Ashlam Valorfist",
            },
            map = 1422,
            x = 42.8,
            y = 84.0,
        },
        before = { 8415 },
        after = { 8416 },
        extra = true,
        chainOnly = true,
        classes = { "PALADIN" },
    },
    [8415] = {
        name = {
            enUS = "Chillwind Point",
        },
        level = 50,
        min = 50,
        faction = "A",
        start = {
            kind = "npc",
            id = 928,
            name = {
                enUS = "Lord Grayson Shadowbreaker",
            },
            map = 1453,
            x = 48.4,
            y = 50.2,
        },
        after = { 8414 },
        extra = true,
        chainOnly = true,
        classes = { "PALADIN" },
    },
    [8416] = {
        name = {
            enUS = "Inert Scourgestones",
        },
        level = 50,
        min = 50,
        faction = "A",
        start = {
            kind = "npc",
            id = 1854,
            name = {
                enUS = "High Priest Thel'danis",
            },
            map = 1422,
            x = 51.8,
            y = 82.4,
        },
        before = { 8414 },
        after = { 8418 },
        extra = true,
        chainOnly = true,
        classes = { "PALADIN" },
    },
    [8417] = {
        name = {
            enUS = "A Troubled Spirit",
        },
        level = 50,
        min = 50,
        start = {
            kind = "npc",
            id = 3354,
            name = {
                enUS = "Torm Ragetotem / Sorek / Christoph Walker / Kelv Sternhammer / Wu Shen / Darnath Bladesinger",
            },
            map = 1454,
            x = 80.2,
            y = 32.4,
        },
        after = { 8423 },
        extra = true,
        chainOnly = true,
        classes = { "WARRIOR" },
        starts = {
            A = {
                kind = "npc",
                id = 5479,
                name = {
                    enUS = "Wu Shen",
                    zhCN = "武神",
                },
                map = 1453,
                x = 80.5,
                y = 59.9,
            },
            H = {
                kind = "npc",
                id = 3354,
                name = {
                    enUS = "Sorek",
                    zhCN = "索瑞克",
                },
                map = 1454,
                x = 80.4,
                y = 32.4,
            },
        },
    },
    [8418] = {
        name = {
            enUS = "Forging the Mightstone",
        },
        level = 52,
        min = 50,
        faction = "A",
        start = {
            kind = "npc",
            id = 10838,
            name = {
                enUS = "Ashlam Valorfist",
            },
            map = 1422,
            x = 42.8,
            y = 84,
        },
        before = { 8416 },
        rewards = {
            xp = 12400,
            extraItems = {
                {
                    id = 20504,
                },
                {
                    id = 20505,
                },
                {
                    id = 20512,
                },
                {
                    id = 20620,
                },
            },
        },
        extra = true,
        instances = { "temple-of-atalhakkar" },
        classes = { "PALADIN" },
    },
    [8419] = {
        name = {
            enUS = "An Imp's Request",
        },
        level = 50,
        min = 50,
        start = {
            kind = "npc",
            id = 461,
            name = {
                enUS = "Demisette Cloyce / Kartosh / Grol'dar / Mirkat / Zevrist / Kaal Soulreaper / Luther Pickman / Richard Kerwin / Thistleheart / Alexander Calder / Ursula Deline / Sandahl",
            },
            map = 1453,
            x = 40.3,
            y = 84.8,
        },
        after = { 8421 },
        extra = true,
        chainOnly = true,
        classes = { "WARLOCK" },
        starts = {
            A = {
                kind = "npc",
                id = 461,
                name = {
                    enUS = "Demisette Cloyce",
                    zhCN = "德米赛特·克劳斯",
                },
                map = 1453,
                x = 39.3,
                y = 84.8,
            },
            H = {
                kind = "npc",
                id = 3326,
                name = {
                    enUS = "Zevrost",
                    zhCN = "泽弗洛斯特",
                },
                map = 1454,
                x = 48.5,
                y = 45.4,
            },
        },
    },
    [8421] = {
        name = {
            enUS = "The Wrong Stuff",
        },
        level = 50,
        min = 50,
        start = {
            kind = "npc",
            id = 14470,
            name = {
                enUS = "Impsy",
            },
            map = 1448,
            x = 41.4,
            y = 44.8,
        },
        before = { 8419 },
        after = { 8422 },
        extra = true,
        chainOnly = true,
        classes = { "WARLOCK" },
    },
    [8422] = {
        name = {
            enUS = "Trolls of a Feather",
        },
        level = 52,
        min = 50,
        start = {
            kind = "npc",
            id = 14470,
            name = {
                enUS = "Impsy",
            },
            map = 1448,
            x = 41.4,
            y = 44.8,
        },
        before = { 8421 },
        rewards = {
            xp = 12400,
            extraItems = {
                {
                    id = 20530,
                },
                {
                    id = 20534,
                },
                {
                    id = 20536,
                },
            },
        },
        extra = true,
        instances = { "temple-of-atalhakkar" },
        classes = { "WARLOCK" },
    },
    [8423] = {
        name = {
            enUS = "Warrior Kinship",
        },
        level = 50,
        min = 50,
        start = {
            kind = "npc",
            id = 7572,
            name = {
                enUS = "Fallen Hero of the Horde",
            },
            map = 1435,
            x = 34.2,
            y = 65.4,
        },
        before = { 8417 },
        after = { 8424 },
        extra = true,
        chainOnly = true,
        classes = { "WARRIOR" },
    },
    [8424] = {
        name = {
            enUS = "War on the Shadowsworn",
        },
        level = 50,
        min = 50,
        start = {
            kind = "npc",
            id = 7572,
            name = {
                enUS = "Fallen Hero of the Horde",
            },
            map = 1435,
            x = 34.2,
            y = 65.4,
        },
        before = { 8423 },
        after = { 8425 },
        extra = true,
        chainOnly = true,
        classes = { "WARRIOR" },
    },
    [8425] = {
        name = {
            enUS = "Voodoo Feathers",
        },
        level = 52,
        min = 50,
        start = {
            kind = "npc",
            id = 7572,
            name = {
                enUS = "Fallen Hero of the Horde",
            },
            map = 1435,
            x = 34.2,
            y = 65.4,
        },
        before = { 8424 },
        rewards = {
            xp = 12400,
            extraItems = {
                {
                    id = 20130,
                },
                {
                    id = 20517,
                },
                {
                    id = 20521,
                },
            },
        },
        extra = true,
        instances = { "temple-of-atalhakkar" },
        classes = { "WARRIOR" },
    },
    [8960] = {
        name = {
            enUS = "Bodley's Unfortunate Fate",
        },
        level = 58,
        min = 58,
        faction = "A",
        start = {
            kind = "npc",
            id = 16013,
            name = {
                enUS = "Deliana",
                zhCN = "德莉亚娜",
            },
            map = 1455,
            x = 43.53,
            y = 52.64,
        },
        after = { 8961 },
        extra = true,
        chainOnly = true,
        beforeAny = {
            { 8951, 8952, 8953, 8954, 8955, 8956, 8958, 8959 },
        },
    },
    [8961] = {
        name = {
            enUS = "Three Kings of Flame",
        },
        level = 58,
        min = 58,
        start = {
            kind = "npc",
            id = 16033,
            name = {
                enUS = "Bodley",
            },
        },
        after = { 8962, 8963, 8964, 8965 },
        extra = true,
        chainOnly = true,
        beforeAny = {
            { 8960, 9032 },
        },
    },
    [8962] = {
        name = {
            enUS = "Components of Importance",
        },
        level = 58,
        min = 58,
        start = {
            kind = "npc",
            id = 16033,
            name = {
                enUS = "Bodley",
            },
        },
        before = { 8961 },
        after = { 8966 },
        extra = true,
        chainOnly = true,
    },
    [8963] = {
        name = {
            enUS = "Components of Importance",
        },
        level = 58,
        min = 58,
        start = {
            kind = "npc",
            id = 16033,
            name = {
                enUS = "Bodley",
            },
        },
        before = { 8961 },
        after = { 8967 },
        extra = true,
        chainOnly = true,
    },
    [8964] = {
        name = {
            enUS = "Components of Importance",
        },
        level = 58,
        min = 58,
        start = {
            kind = "npc",
            id = 16033,
            name = {
                enUS = "Bodley",
            },
        },
        before = { 8961 },
        after = { 8968 },
        extra = true,
        chainOnly = true,
    },
    [8965] = {
        name = {
            enUS = "Components of Importance",
        },
        level = 58,
        min = 58,
        start = {
            kind = "npc",
            id = 16033,
            name = {
                enUS = "Bodley",
            },
        },
        before = { 8961 },
        after = { 8969 },
        extra = true,
        chainOnly = true,
    },
    [8966] = {
        name = {
            enUS = "The Left Piece of Lord Valthalak's Amulet",
        },
        level = 60,
        min = 58,
        start = {
            kind = "npc",
            id = 16033,
            name = {
                enUS = "Bodley",
            },
            map = 51,
            x = 39.9,
            y = 96.5,
        },
        before = { 8962 },
        after = { 8970 },
        rewards = {
            xp = 8300,
        },
        extra = true,
        instances = { "blackrock-spire" },
        sectionSlugs = { "upper" },
    },
    [8967] = {
        name = {
            enUS = "The Left Piece of Lord Valthalak's Amulet",
        },
        level = 60,
        min = 58,
        start = {
            kind = "npc",
            id = 16033,
            name = {
                enUS = "Bodley",
            },
            map = 51,
            x = 39.9,
            y = 96.5,
        },
        before = { 8963 },
        rewards = {
            xp = 8300,
        },
        extra = true,
        instances = { "dire-maul" },
        sectionSlugs = { "west" },
    },
    [8968] = {
        name = {
            enUS = "The Left Piece of Lord Valthalak's Amulet",
        },
        level = 60,
        min = 58,
        start = {
            kind = "npc",
            id = 16033,
            name = {
                enUS = "Bodley",
            },
            map = 51,
            x = 39.9,
            y = 96.5,
        },
        before = { 8964 },
        rewards = {
            xp = 8300,
        },
        extra = true,
        instances = { "stratholme" },
        sectionSlugs = { "service-gate" },
    },
    [8969] = {
        name = {
            enUS = "The Left Piece of Lord Valthalak's Amulet",
        },
        level = 60,
        min = 58,
        start = {
            kind = "npc",
            id = 16033,
            name = {
                enUS = "Bodley",
            },
            map = 51,
            x = 39.9,
            y = 96.5,
        },
        before = { 8965 },
        rewards = {
            xp = 8300,
        },
        extra = true,
        instances = { "scholomance" },
    },
    [8970] = {
        name = {
            enUS = "I See Alcaz Island In Your Future...",
        },
        level = 58,
        min = 58,
        start = {
            kind = "npc",
            id = 16033,
            name = {
                enUS = "Bodley",
            },
        },
        before = { 8966 },
        after = { 8985, 8986, 8987, 8988 },
        extra = true,
        chainOnly = true,
    },
    [8985] = {
        name = {
            enUS = "More Components of Importance",
        },
        level = 58,
        min = 58,
        start = {
            kind = "npc",
            id = 16033,
            name = {
                enUS = "Bodley",
            },
        },
        before = { 8970 },
        after = { 8990 },
        extra = true,
        chainOnly = true,
    },
    [8986] = {
        name = {
            enUS = "More Components of Importance",
        },
        level = 58,
        min = 58,
        start = {
            kind = "npc",
            id = 16033,
            name = {
                enUS = "Bodley",
            },
        },
        before = { 8970 },
        after = { 8989 },
        extra = true,
        chainOnly = true,
    },
    [8987] = {
        name = {
            enUS = "More Components of Importance",
        },
        level = 58,
        min = 58,
        start = {
            kind = "npc",
            id = 16033,
            name = {
                enUS = "Bodley",
            },
        },
        before = { 8970 },
        after = { 8991 },
        extra = true,
        chainOnly = true,
    },
    [8988] = {
        name = {
            enUS = "More Components of Importance",
        },
        level = 58,
        min = 58,
        start = {
            kind = "npc",
            id = 16033,
            name = {
                enUS = "Bodley",
            },
        },
        before = { 8970 },
        after = { 8992 },
        extra = true,
        chainOnly = true,
    },
    [8989] = {
        name = {
            enUS = "The Right Piece of Lord Valthalak's Amulet",
        },
        level = 60,
        min = 58,
        start = {
            kind = "npc",
            id = 16033,
            name = {
                enUS = "Bodley",
            },
            map = 51,
            x = 39.9,
            y = 96.5,
        },
        before = { 8986 },
        after = { 8994 },
        rewards = {
            xp = 8300,
        },
        extra = true,
        instances = { "blackrock-spire" },
        sectionSlugs = { "upper" },
    },
    [8990] = {
        name = {
            enUS = "The Right Piece of Lord Valthalak's Amulet",
        },
        level = 60,
        min = 58,
        start = {
            kind = "npc",
            id = 16033,
            name = {
                enUS = "Bodley",
            },
            map = 51,
            x = 39.9,
            y = 96.5,
        },
        before = { 8985 },
        after = { 8994 },
        rewards = {
            xp = 8300,
        },
        extra = true,
        instances = { "dire-maul" },
        sectionSlugs = { "west" },
    },
    [8991] = {
        name = {
            enUS = "The Right Piece of Lord Valthalak's Amulet",
        },
        level = 60,
        min = 58,
        start = {
            kind = "npc",
            id = 16033,
            name = {
                enUS = "Bodley",
            },
            map = 51,
            x = 39.9,
            y = 96.5,
        },
        before = { 8987 },
        after = { 8994 },
        rewards = {
            xp = 8300,
        },
        extra = true,
        instances = { "stratholme" },
        sectionSlugs = { "service-gate" },
    },
    [8992] = {
        name = {
            enUS = "The Right Piece of Lord Valthalak's Amulet",
        },
        level = 60,
        min = 58,
        start = {
            kind = "npc",
            id = 16033,
            name = {
                enUS = "Bodley",
            },
            map = 51,
            x = 39.9,
            y = 96.5,
        },
        before = { 8988 },
        after = { 8994 },
        rewards = {
            xp = 8300,
        },
        extra = true,
        instances = { "scholomance" },
    },
    [8994] = {
        name = {
            enUS = "Final Preparations",
        },
        level = 60,
        min = 58,
        start = {
            kind = "npc",
            id = 16033,
            name = {
                enUS = "Bodley",
            },
            map = 51,
            x = 39.9,
            y = 96.5,
        },
        after = { 8995 },
        rewards = {
            xp = 6600,
        },
        extra = true,
        instances = { "blackrock-spire" },
        sectionSlugs = { "upper" },
        beforeAny = {
            { 8989, 8990, 8991, 8992 },
        },
    },
    [8995] = {
        name = {
            enUS = "Mea Culpa, Lord Valthalak",
        },
        level = 60,
        min = 58,
        start = {
            kind = "npc",
            id = 16033,
            name = {
                enUS = "Bodley",
            },
            map = 51,
            x = 39.9,
            y = 96.5,
        },
        before = { 8994 },
        rewards = {
            xp = 9950,
        },
        extra = true,
        instances = { "blackrock-spire" },
        sectionSlugs = { "upper" },
    },
    [9051] = {
        name = {
            enUS = "Toxic Test",
        },
        level = 50,
        min = 50,
        start = {
            kind = "npc",
            id = 9619,
            name = {
                enUS = "Torwa Pathfinder",
            },
            map = 1449,
            x = 71.4,
            y = 76.0,
        },
        before = { 9052 },
        after = { 9053 },
        extra = true,
        chainOnly = true,
        classes = { "DRUID" },
    },
    [9052] = {
        name = {
            enUS = "Bloodpetal Poison",
        },
        level = 50,
        min = 50,
        start = {
            kind = "npc",
            id = 9619,
            name = {
                enUS = "Torwa Pathfinder",
            },
            map = 1449,
            x = 71.4,
            y = 76.0,
        },
        before = { 9063 },
        after = { 9051 },
        extra = true,
        chainOnly = true,
        classes = { "DRUID" },
    },
    [9053] = {
        name = {
            enUS = "A Better Ingredient",
        },
        level = 52,
        min = 50,
        start = {
            kind = "npc",
            id = 9619,
            name = {
                enUS = "Torwa Pathfinder",
            },
            map = 1449,
            x = 71.4,
            y = 76,
        },
        before = { 9051 },
        rewards = {
            xp = 12400,
            extraItems = {
                {
                    id = 22272,
                },
                {
                    id = 22274,
                },
                {
                    id = 22458,
                },
            },
        },
        extra = true,
        instances = { "temple-of-atalhakkar" },
        classes = { "DRUID" },
    },
    [9063] = {
        name = {
            enUS = "Torwa Pathfinder",
        },
        level = 50,
        min = 50,
        start = {
            kind = "npc",
            id = 3033,
            name = {
                enUS = "Turak Runetotem / Sheal Runetotem / Mathrengyl Bearwalker / Denatharion / Sheldras Moontree / Theridran / Jannos Lighthoof / Golhine the Hooded / Loganaar",
            },
            map = 1456,
            x = 76.4,
            y = 27.6,
        },
        after = { 9052 },
        extra = true,
        chainOnly = true,
        classes = { "DRUID" },
        starts = {
            A = {
                kind = "npc",
                id = 5505,
                name = {
                    enUS = "Theridran",
                    zhCN = "塞瑞德兰",
                },
                map = 1453,
                x = 36.1,
                y = 64.4,
            },
            H = {
                kind = "npc",
                id = 3033,
                name = {
                    enUS = "Turak Runetotem",
                    zhCN = "图拉克·符文图腾",
                },
                map = 1456,
                x = 76.5,
                y = 27.2,
            },
        },
    },
    [9251] = {
        name = {
            enUS = "Atiesh, the Befouled Greatstaff",
        },
        level = 60,
        min = 60,
        start = {
            kind = "npc",
            id = 15192,
            name = {
                enUS = "Anachronos",
            },
            map = 1446,
            x = 65.2,
            y = 50.0,
        },
        before = { 9250 },
        after = { 9257, 9269, 9270, 9271 },
        extra = true,
        chainOnly = true,
        classes = { "DRUID", "MAGE", "PRIEST", "WARLOCK" },
    },
    [9257] = {
        name = {
            enUS = "Atiesh, Greatstaff of the Guardian",
        },
        level = 60,
        min = 60,
        start = {
            kind = "npc",
            id = 15192,
            name = {
                enUS = "Anachronos",
            },
            map = 1446,
            x = 65.3,
            y = 50.0,
        },
        before = { 9251 },
        rewards = {
            xp = 9950,
            extraItems = {
                {
                    id = 22631,
                },
            },
        },
        extra = true,
        instances = { "stratholme" },
        sectionSlugs = { "service-gate" },
        classes = { "PRIEST" },
    },
    [79360] = {
        name = {
            enUS = "Elemental Aid",
        },
        level = 33,
        min = 30,
        faction = "H",
        start = {
            kind = "npc",
            id = 4722,
            name = {
                enUS = "Rau Cliffrunner",
            },
        },
        inside = true,
        rewards = {
            xp = 6950,
        },
        extra = true,
        instances = { "razorfen-kraul" },
        classes = { "SHAMAN" },
        beforeAny = {
            { 96136, 1531, 1532 },
        },
    },
    [79987] = {
        level = 40,
        after = { 80131 },
        extra = true,
        chainOnly = true,
    },
    [80131] = {
        level = 40,
        start = {
            kind = "npc",
            id = 6826,
            name = {
                enUS = "Talvash del Kissel",
            },
            map = 1455,
            x = 36.4,
            y = 3.6,
        },
        before = { 79987 },
        extra = true,
        chainOnly = true,
    },
    [92459] = {
        name = {
            enUS = "Friend of the Kirin Tor",
        },
        level = 33,
        min = 24,
        faction = "A",
        start = {
            kind = "npc",
            id = 269127,
            name = {
                enUS = "Image of Archmage Modera",
            },
            map = 1421,
            x = 68.6,
            y = 45.2,
        },
        before = { 92458 },
        rewards = {
            xp = 265,
        },
        extra = true,
        instances = { "city-of-dalaran" },
    },
    [93594] = {
        level = 43,
        min = 35,
        start = {
            kind = "npc",
            id = 254674,
            name = {
                enUS = "Woodwyrd",
            },
        },
        before = { 93341 },
        after = { 93404 },
        rewards = {
            xp = 360,
        },
        extra = true,
        instances = { "maraudon" },
    },
    [95161] = {
        name = {
            enUS = "Remember That I Love You",
        },
        level = 15,
        min = 15,
        faction = "A",
        start = {
            kind = "npc",
            id = 14450,
            name = {
                enUS = "Orphan Matron Nightingale",
            },
            map = 1453,
            x = 56.3,
            y = 54.0,
        },
        extra = true,
        chainOnly = true,
    },
    [95798] = {
        level = 40,
        min = 30,
        faction = "A",
        start = {
            kind = "npc",
            id = 2277,
            name = {
                enUS = "Loremaster Dibbs",
            },
            map = 1424,
            x = 50.6,
            y = 57.1,
        },
        before = { 95788 },
        rewards = {
            xp = 2350,
            extraItems = {
                {
                    id = 279879,
                },
                {
                    id = 279878,
                },
            },
        },
        extra = true,
        instances = { "drowned-city" },
    },
    [95799] = {
        level = 40,
        min = 30,
        faction = "A",
        start = {
            kind = "npc",
            id = 2277,
            name = {
                enUS = "Loremaster Dibbs",
            },
            map = 1424,
            x = 50.6,
            y = 57.1,
        },
        before = { 95787 },
        rewards = {
            xp = 2350,
            extraItems = {
                {
                    id = 279880,
                },
                {
                    id = 279881,
                },
            },
        },
        extra = true,
        instances = { "drowned-city" },
    },
    [96264] = {
        name = {
            enUS = "Elemental Aid",
        },
        level = 33,
        min = 30,
        faction = "A",
        start = {
            kind = "npc",
            id = 259023,
            name = {
                enUS = "Veyric Thunderhame",
            },
        },
        inside = true,
        before = { 94789 },
        rewards = {
            xp = 6950,
        },
        extra = true,
        instances = { "razorfen-kraul" },
        classes = { "SHAMAN" },
    },
    [96770] = {
        level = 46,
        min = 39,
        faction = "A",
        inside = true,
        rewards = {
            xp = 10100,
        },
        extra = true,
        instances = { "zulfarrak" },
    },
    [96773] = {
        level = 41,
        min = 34,
        faction = "A",
        start = {
            kind = "npc",
            id = 20735,
            name = {
                enUS = "Archmage Lan'dalock",
            },
        },
        inside = true,
        rewards = {
            xp = 8600,
        },
        extra = true,
        instances = { "razorfen-downs" },
    },
    [96800] = {
        name = {
            enUS = "Past Due",
        },
        level = 38,
        min = 30,
        faction = "A",
        start = {
            kind = "npc",
            id = 264265,
            name = {
                enUS = "Magus Olvek",
            },
            map = 1416,
            x = 10.7,
            y = 64.1,
        },
        rewards = {
            xp = 2850,
            money = 4500,
            extraItems = {
                {
                    id = 276898,
                },
                {
                    id = 276899,
                },
            },
        },
        extra = true,
        instances = { "scarlet-monastery" },
        sectionSlugs = { "library" },
    },
    [97196] = {
        level = 41,
        min = 34,
        faction = "H",
        start = {
            kind = "npc",
            id = 264078,
            name = {
                enUS = "Sutara Plainstrider",
            },
        },
        inside = true,
        rewards = {
            xp = 8600,
        },
        extra = true,
        instances = { "razorfen-downs" },
    },
    [97287] = {
        name = {
            enUS = "Shrewd Negotiations",
        },
        level = 33,
        min = 24,
        faction = "H",
        start = {
            kind = "npc",
            id = 2410,
            name = {
                enUS = "Magus Wordeen Voidglare",
            },
            map = 1424,
            x = 61.6,
            y = 20.8,
        },
        before = { 96984 },
        rewards = {
            xp = 270,
        },
        extra = true,
        instances = { "city-of-dalaran" },
    },
    [95264] = {
        name = {
            zhCN = "事关重大",
        },
        level = 53,
        min = 48,
        faction = "A",
        start = {
            kind = "npc",
            id = 260271,
            name = {
                enUS = "Sully McCleary",
                zhCN = "萨利·麦克利里",
            },
            map = 1445,
            x = 63.4,
            y = 42.4,
        },
        before = { 95263 },
        rewards = {
            xp = 1300,
            money = 8000,
        },
        extra = true,
        chainOnly = true,
    },
    [838] = {
        name = {
            enUS = "Scholomance",
            zhCN = "通灵学院",
        },
        level = 55,
        min = 55,
        faction = "H",
        start = {
            kind = "npc",
            id = 10837,
            name = {
                enUS = "High Executor Derrington",
                zhCN = "高级执行官德灵顿",
            },
            map = 1420,
            x = 83.13,
            y = 68.94,
        },
        after = { 964 },
        rewards = {
            xp = 560,
        },
        extra = true,
        chainOnly = true,
    },
    [964] = {
        name = {
            enUS = "Skeletal Fragments",
            zhCN = "骸骨碎片",
        },
        level = 57,
        min = 55,
        faction = "H",
        start = {
            kind = "npc",
            id = 11057,
            name = {
                enUS = "Apothecary Dithers",
                zhCN = "药剂师迪瑟斯",
            },
            map = 1420,
            x = 83.28,
            y = 69.23,
        },
        before = { 838 },
        after = { 5514 },
        rewards = {
            xp = 4500,
            money = 11813,
        },
        extra = true,
        chainOnly = true,
    },
    [1649] = {
        name = {
            enUS = "The Tome of Valor",
            zhCN = "勇气之书",
        },
        level = 20,
        min = 20,
        faction = "A",
        start = {
            kind = "item",
            id = 6776,
            name = {
                enUS = "The Tome of Valor",
                zhCN = "勇气之书",
            },
        },
        after = { 1650 },
        rewards = {
            xp = 390,
        },
        extra = true,
        chainOnly = true,
        classes = { "PALADIN" },
    },
    [5514] = {
        name = {
            enUS = "Mold Rhymes With...",
            zhCN = "昂贵的模具",
        },
        level = 57,
        min = 55,
        faction = "H",
        start = {
            kind = "npc",
            id = 11057,
            name = {
                enUS = "Apothecary Dithers",
                zhCN = "药剂师迪瑟斯",
            },
            map = 1420,
            x = 83.28,
            y = 69.23,
        },
        before = { 964 },
        after = { 5802 },
        rewards = {
            xp = 600,
        },
        extra = true,
        chainOnly = true,
    },
    [5533] = {
        name = {
            enUS = "Scholomance",
            zhCN = "通灵学院",
        },
        level = 55,
        min = 55,
        faction = "A",
        start = {
            kind = "npc",
            id = 10838,
            name = {
                enUS = "Commander Ashlam Valorfist",
                zhCN = "指挥官阿什拉姆·瓦罗菲斯特",
            },
            map = 1422,
            x = 42.7,
            y = 84.03,
        },
        after = { 5537 },
        rewards = {
            xp = 560,
        },
        extra = true,
        chainOnly = true,
    },
    [5537] = {
        name = {
            enUS = "Skeletal Fragments",
            zhCN = "骸骨碎片",
        },
        level = 57,
        min = 55,
        faction = "A",
        start = {
            kind = "npc",
            id = 11056,
            name = {
                enUS = "Alchemist Arbington",
                zhCN = "化学家阿尔比顿",
            },
            map = 1422,
            x = 42.66,
            y = 83.77,
        },
        before = { 5533 },
        after = { 5538 },
        rewards = {
            xp = 4500,
            money = 11813,
        },
        extra = true,
        chainOnly = true,
    },
    [5538] = {
        name = {
            enUS = "Mold Rhymes With...",
            zhCN = "昂贵的模具",
        },
        level = 57,
        min = 55,
        faction = "A",
        start = {
            kind = "npc",
            id = 11056,
            name = {
                enUS = "Alchemist Arbington",
                zhCN = "化学家阿尔比顿",
            },
            map = 1422,
            x = 42.66,
            y = 83.77,
        },
        before = { 5537 },
        after = { 5801 },
        rewards = {
            xp = 600,
        },
        extra = true,
        chainOnly = true,
    },
    [5801] = {
        name = {
            enUS = "Fire Plume Forged",
            zhCN = "火羽山",
        },
        level = 57,
        min = 55,
        faction = "A",
        start = {
            kind = "npc",
            id = 5411,
            name = {
                enUS = "Krinkle Goodsteel",
                zhCN = "克林科·古德斯迪尔",
            },
            map = 1446,
            x = 51.46,
            y = 28.81,
        },
        before = { 5538 },
        after = { 5803 },
        rewards = {
            xp = 4500,
            money = 11813,
        },
        extra = true,
        chainOnly = true,
    },
    [5802] = {
        name = {
            enUS = "Fire Plume Forged",
            zhCN = "火羽山",
        },
        level = 57,
        min = 55,
        faction = "H",
        start = {
            kind = "npc",
            id = 5411,
            name = {
                enUS = "Krinkle Goodsteel",
                zhCN = "克林科·古德斯迪尔",
            },
            map = 1446,
            x = 51.46,
            y = 28.81,
        },
        before = { 5514 },
        after = { 5804 },
        rewards = {
            xp = 4500,
            money = 11813,
        },
        extra = true,
        chainOnly = true,
    },
    [5803] = {
        name = {
            enUS = "Araj's Scarab",
            zhCN = "阿拉基的圣甲虫",
        },
        level = 60,
        min = 55,
        faction = "A",
        start = {
            kind = "npc",
            id = 11056,
            name = {
                enUS = "Alchemist Arbington",
                zhCN = "化学家阿尔比顿",
            },
            map = 1422,
            x = 42.66,
            y = 83.77,
        },
        before = { 5801 },
        after = { 5505 },
        rewards = {
            xp = 4950,
            money = 14850,
        },
        extra = true,
        chainOnly = true,
    },
    [5804] = {
        name = {
            enUS = "Araj's Scarab",
            zhCN = "阿拉基的圣甲虫",
        },
        level = 60,
        min = 55,
        faction = "H",
        start = {
            kind = "npc",
            id = 11057,
            name = {
                enUS = "Apothecary Dithers",
                zhCN = "药剂师迪瑟斯",
            },
            map = 1420,
            x = 83.28,
            y = 69.23,
        },
        before = { 5802 },
        after = { 5511 },
        rewards = {
            xp = 4950,
            money = 14850,
        },
        extra = true,
        chainOnly = true,
    },
    [8930] = {
        name = {
            enUS = "In Search of Anthion",
            zhCN = "寻找安泰恩",
        },
        level = 60,
        min = 58,
        faction = "H",
        start = {
            kind = "npc",
            id = 16012,
            name = {
                enUS = "Mokvar",
                zhCN = "莫克瓦尔",
            },
            map = 1454,
            x = 34.95,
            y = 38.29,
        },
        after = { 8945 },
        rewards = {
            xp = 6600,
            money = 19800,
        },
        extra = true,
        chainOnly = true,
        beforeAny = {
            { 8927, 8938, 8939, 8940, 8941, 8942, 8943, 8944 },
        },
    },
    [9250] = {
        name = {
            enUS = "Frame of Atiesh",
            zhCN = "埃提耶什之杖",
        },
        level = 60,
        min = 60,
        start = {
            kind = "item",
            id = 22727,
            name = {
                enUS = "Frame of Atiesh",
                zhCN = "埃提耶什的杖柄",
            },
        },
        after = { 9251 },
        rewards = {
            xp = 6600,
            money = 19800,
        },
        extra = true,
        chainOnly = true,
        classes = { "DRUID", "MAGE", "PRIEST", "WARLOCK" },
    },
    [92914] = {
        name = {
            zhCN = "奇怪的水晶塔",
        },
        level = 43,
        min = 35,
        start = {
            kind = "npc",
            name = {
                zhCN = "辛德拉水晶塔",
            },
            map = 2652,
            x = 53.2,
            y = 46.6,
        },
        after = { 96010 },
        rewards = {
            xp = 3600,
        },
        extra = true,
        chainOnly = true,
    },
    [93016] = {
        name = {
            zhCN = "简短的历史课",
        },
        level = 43,
        min = 35,
        start = {
            kind = "npc",
            id = 253471,
            name = {
                zhCN = "莫丹特·永影",
            },
            map = 2652,
            x = 35.2,
            y = 46.6,
        },
        before = { 96018 },
        after = { 93394 },
        rewards = {
            xp = 360,
        },
        extra = true,
        chainOnly = true,
    },
    [93341] = {
        name = {
            zhCN = "荒弃花园",
        },
        level = 43,
        min = 35,
        start = {
            kind = "npc",
            id = 254578,
            name = {
                zhCN = "米瑟拉",
            },
            map = 2652,
            x = 53.3,
            y = 76.0,
        },
        before = { 93394 },
        after = { 93594 },
        rewards = {
            xp = 1800,
        },
        extra = true,
        chainOnly = true,
    },
    [93394] = {
        name = {
            zhCN = "会见魔导师",
        },
        level = 43,
        min = 35,
        start = {
            kind = "npc",
            id = 253471,
            name = {
                zhCN = "莫丹特·永影",
            },
            map = 2652,
            x = 35.2,
            y = 46.6,
        },
        before = { 93016 },
        after = { 93341 },
        rewards = {
            xp = 360,
        },
        extra = true,
        chainOnly = true,
    },
    [94789] = {
        faction = "A",
        start = {
            kind = "npc",
            id = 258098,
            name = {
                zhCN = "埃尔德伦·风暴破坏者",
            },
            map = 1413,
            x = 41.8,
            y = 89.4,
        },
        after = { 96264 },
        extra = true,
        chainOnly = true,
        classes = { "SHAMAN" },
    },
    [96010] = {
        name = {
            zhCN = "水晶塔碎片",
        },
        level = 41,
        min = 35,
        start = {
            kind = "npc",
            id = 253471,
            name = {
                zhCN = "莫丹特·永影",
            },
            map = 2652,
            x = 35.2,
            y = 46.6,
        },
        before = { 92914 },
        after = { 96018 },
        rewards = {
            xp = 2450,
        },
        extra = true,
        chainOnly = true,
    },
    [96018] = {
        name = {
            zhCN = "为晶塔供能",
        },
        level = 43,
        min = 35,
        start = {
            kind = "npc",
            id = 253471,
            name = {
                zhCN = "莫丹特·永影",
            },
            map = 2652,
            x = 35.2,
            y = 46.6,
        },
        before = { 96010 },
        after = { 93016 },
        rewards = {
            xp = 3600,
        },
        extra = true,
        chainOnly = true,
    },
    [96136] = {
        faction = "H",
        start = {
            kind = "npc",
            id = 259119,
            name = {
                zhCN = "阿拉娜·风暴行者",
            },
            map = 1412,
            x = 33.4,
            y = 22.4,
        },
        after = { 79360 },
        extra = true,
        chainOnly = true,
        classes = { "SHAMAN" },
        races = { "Skyborne" },
    },
    [8906] = {
        name = {
            enUS = "An Earnest Proposition",
            zhCN = "热心的建议",
        },
        level = 60,
        min = 58,
        faction = "A",
        classes = { "HUNTER" },
        start = {
            kind = "npc",
            id = 16013,
            name = {
                enUS = "Deliana",
                zhCN = "德莉亚娜",
            },
            map = 1455,
            x = 43.53,
            y = 52.64,
        },
        after = { 8922 },
        chainOnly = true,
    },
    [8907] = {
        name = {
            enUS = "An Earnest Proposition",
            zhCN = "热心的建议",
        },
        level = 60,
        min = 58,
        faction = "A",
        classes = { "MAGE" },
        start = {
            kind = "npc",
            id = 16013,
            name = {
                enUS = "Deliana",
                zhCN = "德莉亚娜",
            },
            map = 1455,
            x = 43.53,
            y = 52.64,
        },
        after = { 8922 },
        chainOnly = true,
    },
    [8908] = {
        name = {
            enUS = "An Earnest Proposition",
            zhCN = "热心的建议",
        },
        level = 60,
        min = 58,
        faction = "A",
        classes = { "PALADIN" },
        start = {
            kind = "npc",
            id = 16013,
            name = {
                enUS = "Deliana",
                zhCN = "德莉亚娜",
            },
            map = 1455,
            x = 43.53,
            y = 52.64,
        },
        after = { 8922 },
        chainOnly = true,
    },
    [8909] = {
        name = {
            enUS = "An Earnest Proposition",
            zhCN = "热心的建议",
        },
        level = 60,
        min = 58,
        faction = "A",
        classes = { "PRIEST" },
        start = {
            kind = "npc",
            id = 16013,
            name = {
                enUS = "Deliana",
                zhCN = "德莉亚娜",
            },
            map = 1455,
            x = 43.53,
            y = 52.64,
        },
        after = { 8922 },
        chainOnly = true,
    },
    [8910] = {
        name = {
            enUS = "An Earnest Proposition",
            zhCN = "热心的建议",
        },
        level = 60,
        min = 58,
        faction = "A",
        classes = { "ROGUE" },
        start = {
            kind = "npc",
            id = 16013,
            name = {
                enUS = "Deliana",
                zhCN = "德莉亚娜",
            },
            map = 1455,
            x = 43.53,
            y = 52.64,
        },
        after = { 8922 },
        chainOnly = true,
    },
    [8911] = {
        name = {
            enUS = "An Earnest Proposition",
            zhCN = "热心的建议",
        },
        level = 60,
        min = 58,
        faction = "A",
        classes = { "WARLOCK" },
        start = {
            kind = "npc",
            id = 16013,
            name = {
                enUS = "Deliana",
                zhCN = "德莉亚娜",
            },
            map = 1455,
            x = 43.53,
            y = 52.64,
        },
        after = { 8922 },
        chainOnly = true,
    },
    [8912] = {
        name = {
            enUS = "An Earnest Proposition",
            zhCN = "热心的建议",
        },
        level = 60,
        min = 58,
        faction = "A",
        classes = { "WARRIOR" },
        start = {
            kind = "npc",
            id = 16013,
            name = {
                enUS = "Deliana",
                zhCN = "德莉亚娜",
            },
            map = 1455,
            x = 43.53,
            y = 52.64,
        },
        after = { 8922 },
        chainOnly = true,
    },
    [8913] = {
        name = {
            enUS = "An Earnest Proposition",
            zhCN = "热心的建议",
        },
        level = 60,
        min = 58,
        faction = "H",
        classes = { "DRUID" },
        start = {
            kind = "npc",
            id = 16012,
            name = {
                enUS = "Mokvar",
                zhCN = "莫克瓦尔",
            },
            map = 1454,
            x = 34.95,
            y = 38.29,
        },
        after = { 8923 },
        chainOnly = true,
    },
    [8914] = {
        name = {
            enUS = "An Earnest Proposition",
            zhCN = "热心的建议",
        },
        level = 60,
        min = 58,
        faction = "H",
        classes = { "HUNTER" },
        start = {
            kind = "npc",
            id = 16012,
            name = {
                enUS = "Mokvar",
                zhCN = "莫克瓦尔",
            },
            map = 1454,
            x = 34.95,
            y = 38.29,
        },
        after = { 8923 },
        chainOnly = true,
    },
    [8915] = {
        name = {
            enUS = "An Earnest Proposition",
            zhCN = "热心的建议",
        },
        level = 60,
        min = 58,
        faction = "H",
        classes = { "MAGE" },
        start = {
            kind = "npc",
            id = 16012,
            name = {
                enUS = "Mokvar",
                zhCN = "莫克瓦尔",
            },
            map = 1454,
            x = 34.95,
            y = 38.29,
        },
        after = { 8923 },
        chainOnly = true,
    },
    [8916] = {
        name = {
            enUS = "An Earnest Proposition",
            zhCN = "热心的建议",
        },
        level = 60,
        min = 58,
        faction = "H",
        classes = { "PRIEST" },
        start = {
            kind = "npc",
            id = 16012,
            name = {
                enUS = "Mokvar",
                zhCN = "莫克瓦尔",
            },
            map = 1454,
            x = 34.95,
            y = 38.29,
        },
        after = { 8923 },
        chainOnly = true,
    },
    [8917] = {
        name = {
            enUS = "An Earnest Proposition",
            zhCN = "热心的建议",
        },
        level = 60,
        min = 58,
        faction = "H",
        classes = { "ROGUE" },
        start = {
            kind = "npc",
            id = 16012,
            name = {
                enUS = "Mokvar",
                zhCN = "莫克瓦尔",
            },
            map = 1454,
            x = 34.95,
            y = 38.29,
        },
        after = { 8923 },
        chainOnly = true,
    },
    [8918] = {
        name = {
            enUS = "An Earnest Proposition",
            zhCN = "热心的建议",
        },
        level = 60,
        min = 58,
        faction = "H",
        classes = { "SHAMAN" },
        start = {
            kind = "npc",
            id = 16012,
            name = {
                enUS = "Mokvar",
                zhCN = "莫克瓦尔",
            },
            map = 1454,
            x = 34.95,
            y = 38.29,
        },
        after = { 8923 },
        chainOnly = true,
    },
    [8919] = {
        name = {
            enUS = "An Earnest Proposition",
            zhCN = "热心的建议",
        },
        level = 60,
        min = 58,
        faction = "H",
        classes = { "WARLOCK" },
        start = {
            kind = "npc",
            id = 16012,
            name = {
                enUS = "Mokvar",
                zhCN = "莫克瓦尔",
            },
            map = 1454,
            x = 34.95,
            y = 38.29,
        },
        after = { 8923 },
        chainOnly = true,
    },
    [8920] = {
        name = {
            enUS = "An Earnest Proposition",
            zhCN = "热心的建议",
        },
        level = 60,
        min = 58,
        faction = "H",
        classes = { "WARRIOR" },
        start = {
            kind = "npc",
            id = 16012,
            name = {
                enUS = "Mokvar",
                zhCN = "莫克瓦尔",
            },
            map = 1454,
            x = 34.95,
            y = 38.29,
        },
        after = { 8923 },
        chainOnly = true,
    },
    [8923] = {
        name = {
            enUS = "A Supernatural Device",
            zhCN = "超自然的设备",
        },
        level = 60,
        min = 58,
        faction = "H",
        start = {
            kind = "npc",
            id = 16012,
            name = {
                enUS = "Mokvar",
                zhCN = "莫克瓦尔",
            },
            map = 1454,
            x = 34.95,
            y = 38.29,
        },
        after = { 8921 },
        chainOnly = true,
        beforeAny = {
            { 8913, 8914, 8915, 8916, 8917, 8918, 8919, 8920 },
        },
    },
    [8978] = {
        name = {
            enUS = "Return to Mokvar",
        },
        level = 60,
        min = 58,
        faction = "H",
        start = {
            kind = "npc",
            id = 16014,
            name = {
                enUS = "Mux Manascrambler",
                zhCN = "穆克斯·玛纳斯卡波",
            },
            map = 1446,
            x = 52.47,
            y = 27.23,
        },
        before = { 8928 },
        after = { 8927, 8938, 8939, 8940, 8941, 8942, 8943, 8944 },
        chainOnly = true,
    },
    [8927] = {
        name = {
            enUS = "Just Compensation",
            zhCN = "小小的补偿",
        },
        level = 60,
        min = 58,
        faction = "H",
        classes = { "DRUID" },
        start = {
            kind = "npc",
            id = 16012,
            name = {
                enUS = "Mokvar",
                zhCN = "莫克瓦尔",
            },
            map = 1454,
            x = 34.95,
            y = 38.29,
        },
        before = { 8978 },
        after = { 8930 },
        chainOnly = true,
    },
    [8931] = {
        name = {
            enUS = "Just Compensation",
            zhCN = "小小的补偿",
        },
        level = 60,
        min = 58,
        faction = "A",
        classes = { "HUNTER" },
        start = {
            kind = "npc",
            id = 16013,
            name = {
                enUS = "Deliana",
                zhCN = "德莉亚娜",
            },
            map = 1455,
            x = 43.53,
            y = 52.64,
        },
        before = { 8977 },
        after = { 8929 },
        chainOnly = true,
    },
    [8932] = {
        name = {
            enUS = "Just Compensation",
            zhCN = "小小的补偿",
        },
        level = 60,
        min = 58,
        faction = "A",
        classes = { "MAGE" },
        start = {
            kind = "npc",
            id = 16013,
            name = {
                enUS = "Deliana",
                zhCN = "德莉亚娜",
            },
            map = 1455,
            x = 43.53,
            y = 52.64,
        },
        before = { 8977 },
        after = { 8929 },
        chainOnly = true,
    },
    [8933] = {
        name = {
            enUS = "Just Compensation",
            zhCN = "小小的补偿",
        },
        level = 60,
        min = 58,
        faction = "A",
        classes = { "PALADIN" },
        start = {
            kind = "npc",
            id = 16013,
            name = {
                enUS = "Deliana",
                zhCN = "德莉亚娜",
            },
            map = 1455,
            x = 43.53,
            y = 52.64,
        },
        before = { 8977 },
        after = { 8929 },
        chainOnly = true,
    },
    [8934] = {
        name = {
            enUS = "Just Compensation",
            zhCN = "小小的补偿",
        },
        level = 60,
        min = 58,
        faction = "A",
        classes = { "PRIEST" },
        start = {
            kind = "npc",
            id = 16013,
            name = {
                enUS = "Deliana",
                zhCN = "德莉亚娜",
            },
            map = 1455,
            x = 43.53,
            y = 52.64,
        },
        before = { 8977 },
        after = { 8929 },
        chainOnly = true,
    },
    [8935] = {
        name = {
            enUS = "Just Compensation",
            zhCN = "小小的补偿",
        },
        level = 60,
        min = 58,
        faction = "A",
        classes = { "ROGUE" },
        start = {
            kind = "npc",
            id = 16013,
            name = {
                enUS = "Deliana",
                zhCN = "德莉亚娜",
            },
            map = 1455,
            x = 43.53,
            y = 52.64,
        },
        before = { 8977 },
        after = { 8929 },
        chainOnly = true,
    },
    [8936] = {
        name = {
            enUS = "Just Compensation",
            zhCN = "小小的补偿",
        },
        level = 60,
        min = 58,
        faction = "A",
        classes = { "WARLOCK" },
        start = {
            kind = "npc",
            id = 16013,
            name = {
                enUS = "Deliana",
                zhCN = "德莉亚娜",
            },
            map = 1455,
            x = 43.53,
            y = 52.64,
        },
        before = { 8977 },
        after = { 8929 },
        chainOnly = true,
    },
    [8937] = {
        name = {
            enUS = "Just Compensation",
            zhCN = "小小的补偿",
        },
        level = 60,
        min = 58,
        faction = "A",
        classes = { "WARRIOR" },
        start = {
            kind = "npc",
            id = 16013,
            name = {
                enUS = "Deliana",
                zhCN = "德莉亚娜",
            },
            map = 1455,
            x = 43.53,
            y = 52.64,
        },
        before = { 8977 },
        after = { 8929 },
        chainOnly = true,
    },
    [8938] = {
        name = {
            enUS = "Just Compensation",
            zhCN = "小小的补偿",
        },
        level = 60,
        min = 58,
        faction = "H",
        classes = { "HUNTER" },
        start = {
            kind = "npc",
            id = 16012,
            name = {
                enUS = "Mokvar",
                zhCN = "莫克瓦尔",
            },
            map = 1454,
            x = 34.95,
            y = 38.29,
        },
        before = { 8978 },
        after = { 8930 },
        chainOnly = true,
    },
    [8939] = {
        name = {
            enUS = "Just Compensation",
            zhCN = "小小的补偿",
        },
        level = 60,
        min = 58,
        faction = "H",
        classes = { "MAGE" },
        start = {
            kind = "npc",
            id = 16012,
            name = {
                enUS = "Mokvar",
                zhCN = "莫克瓦尔",
            },
            map = 1454,
            x = 34.95,
            y = 38.29,
        },
        before = { 8978 },
        after = { 8930 },
        chainOnly = true,
    },
    [8940] = {
        name = {
            enUS = "Just Compensation",
            zhCN = "小小的补偿",
        },
        level = 60,
        min = 58,
        faction = "H",
        classes = { "PRIEST" },
        start = {
            kind = "npc",
            id = 16012,
            name = {
                enUS = "Mokvar",
                zhCN = "莫克瓦尔",
            },
            map = 1454,
            x = 34.95,
            y = 38.29,
        },
        before = { 8978 },
        after = { 8930 },
        chainOnly = true,
    },
    [8941] = {
        name = {
            enUS = "Just Compensation",
            zhCN = "小小的补偿",
        },
        level = 60,
        min = 58,
        faction = "H",
        classes = { "ROGUE" },
        start = {
            kind = "npc",
            id = 16012,
            name = {
                enUS = "Mokvar",
                zhCN = "莫克瓦尔",
            },
            map = 1454,
            x = 34.95,
            y = 38.29,
        },
        before = { 8978 },
        after = { 8930 },
        chainOnly = true,
    },
    [8942] = {
        name = {
            enUS = "Just Compensation",
            zhCN = "小小的补偿",
        },
        level = 60,
        min = 58,
        faction = "H",
        classes = { "SHAMAN" },
        start = {
            kind = "npc",
            id = 16012,
            name = {
                enUS = "Mokvar",
                zhCN = "莫克瓦尔",
            },
            map = 1454,
            x = 34.95,
            y = 38.29,
        },
        before = { 8978 },
        after = { 8930 },
        chainOnly = true,
    },
    [8943] = {
        name = {
            enUS = "Just Compensation",
            zhCN = "小小的补偿",
        },
        level = 60,
        min = 58,
        faction = "H",
        classes = { "WARLOCK" },
        start = {
            kind = "npc",
            id = 16012,
            name = {
                enUS = "Mokvar",
                zhCN = "莫克瓦尔",
            },
            map = 1454,
            x = 34.95,
            y = 38.29,
        },
        before = { 8978 },
        after = { 8930 },
        chainOnly = true,
    },
    [8944] = {
        name = {
            enUS = "Just Compensation",
            zhCN = "小小的补偿",
        },
        level = 60,
        min = 58,
        faction = "H",
        classes = { "WARRIOR" },
        start = {
            kind = "npc",
            id = 16012,
            name = {
                enUS = "Mokvar",
                zhCN = "莫克瓦尔",
            },
            map = 1454,
            x = 34.95,
            y = 38.29,
        },
        before = { 8978 },
        after = { 8930 },
        chainOnly = true,
    },
    [8952] = {
        name = {
            enUS = "Anthion's Parting Words",
            zhCN = "告别安泰恩",
        },
        level = 60,
        min = 58,
        faction = "A",
        classes = { "HUNTER" },
        start = {
            kind = "npc",
            id = 16016,
            name = {
                enUS = "Anthion Harmon",
                zhCN = "安泰恩·哈尔蒙",
            },
            map = 1423,
            x = 26.11,
            y = 11.3,
        },
        before = { 9015 },
        after = { 8960 },
        chainOnly = true,
    },
    [8953] = {
        name = {
            enUS = "Anthion's Parting Words",
            zhCN = "告别安泰恩",
        },
        level = 60,
        min = 58,
        faction = "A",
        classes = { "MAGE" },
        start = {
            kind = "npc",
            id = 16016,
            name = {
                enUS = "Anthion Harmon",
                zhCN = "安泰恩·哈尔蒙",
            },
            map = 1423,
            x = 26.11,
            y = 11.3,
        },
        before = { 9015 },
        after = { 8960 },
        chainOnly = true,
    },
    [8954] = {
        name = {
            enUS = "Anthion's Parting Words",
            zhCN = "告别安泰恩",
        },
        level = 60,
        min = 58,
        faction = "A",
        classes = { "PALADIN" },
        start = {
            kind = "npc",
            id = 16016,
            name = {
                enUS = "Anthion Harmon",
                zhCN = "安泰恩·哈尔蒙",
            },
            map = 1423,
            x = 26.11,
            y = 11.3,
        },
        before = { 9015 },
        after = { 8960 },
        chainOnly = true,
    },
    [8955] = {
        name = {
            enUS = "Anthion's Parting Words",
            zhCN = "告别安泰恩",
        },
        level = 60,
        min = 58,
        faction = "A",
        classes = { "PRIEST" },
        start = {
            kind = "npc",
            id = 16016,
            name = {
                enUS = "Anthion Harmon",
                zhCN = "安泰恩·哈尔蒙",
            },
            map = 1423,
            x = 26.11,
            y = 11.3,
        },
        before = { 9015 },
        after = { 8960 },
        chainOnly = true,
    },
    [8956] = {
        name = {
            enUS = "Anthion's Parting Words",
            zhCN = "告别安泰恩",
        },
        level = 60,
        min = 58,
        faction = "A",
        classes = { "ROGUE" },
        start = {
            kind = "npc",
            id = 16016,
            name = {
                enUS = "Anthion Harmon",
                zhCN = "安泰恩·哈尔蒙",
            },
            map = 1423,
            x = 26.11,
            y = 11.3,
        },
        before = { 9015 },
        after = { 8960 },
        chainOnly = true,
    },
    [8957] = {
        name = {
            enUS = "Anthion's Parting Words",
            zhCN = "告别安泰恩",
        },
        level = 60,
        min = 58,
        faction = "H",
        classes = { "SHAMAN" },
        start = {
            kind = "npc",
            id = 16016,
            name = {
                enUS = "Anthion Harmon",
                zhCN = "安泰恩·哈尔蒙",
            },
            map = 1423,
            x = 26.11,
            y = 11.3,
        },
        before = { 9015 },
        after = { 9032 },
        chainOnly = true,
    },
    [8958] = {
        name = {
            enUS = "Anthion's Parting Words",
            zhCN = "告别安泰恩",
        },
        level = 60,
        min = 58,
        faction = "A",
        classes = { "WARLOCK" },
        start = {
            kind = "npc",
            id = 16016,
            name = {
                enUS = "Anthion Harmon",
                zhCN = "安泰恩·哈尔蒙",
            },
            map = 1423,
            x = 26.11,
            y = 11.3,
        },
        before = { 9015 },
        after = { 8960 },
        chainOnly = true,
    },
    [8959] = {
        name = {
            enUS = "Anthion's Parting Words",
            zhCN = "告别安泰恩",
        },
        level = 60,
        min = 58,
        faction = "A",
        classes = { "WARRIOR" },
        start = {
            kind = "npc",
            id = 16016,
            name = {
                enUS = "Anthion Harmon",
                zhCN = "安泰恩·哈尔蒙",
            },
            map = 1423,
            x = 26.11,
            y = 11.3,
        },
        before = { 9015 },
        after = { 8960 },
        chainOnly = true,
    },
    [9016] = {
        name = {
            enUS = "Anthion's Parting Words",
            zhCN = "告别安泰恩",
        },
        level = 60,
        min = 58,
        faction = "H",
        classes = { "DRUID" },
        start = {
            kind = "npc",
            id = 16016,
            name = {
                enUS = "Anthion Harmon",
                zhCN = "安泰恩·哈尔蒙",
            },
            map = 1423,
            x = 26.11,
            y = 11.3,
        },
        before = { 9015 },
        after = { 9032 },
        chainOnly = true,
    },
    [9017] = {
        name = {
            enUS = "Anthion's Parting Words",
            zhCN = "告别安泰恩",
        },
        level = 60,
        min = 58,
        faction = "H",
        classes = { "HUNTER" },
        start = {
            kind = "npc",
            id = 16016,
            name = {
                enUS = "Anthion Harmon",
                zhCN = "安泰恩·哈尔蒙",
            },
            map = 1423,
            x = 26.11,
            y = 11.3,
        },
        before = { 9015 },
        after = { 9032 },
        chainOnly = true,
    },
    [9018] = {
        name = {
            enUS = "Anthion's Parting Words",
            zhCN = "告别安泰恩",
        },
        level = 60,
        min = 58,
        faction = "H",
        classes = { "MAGE" },
        start = {
            kind = "npc",
            id = 16016,
            name = {
                enUS = "Anthion Harmon",
                zhCN = "安泰恩·哈尔蒙",
            },
            map = 1423,
            x = 26.11,
            y = 11.3,
        },
        before = { 9015 },
        after = { 9032 },
        chainOnly = true,
    },
    [9019] = {
        name = {
            enUS = "Anthion's Parting Words",
            zhCN = "告别安泰恩",
        },
        level = 60,
        min = 58,
        faction = "H",
        classes = { "PRIEST" },
        start = {
            kind = "npc",
            id = 16016,
            name = {
                enUS = "Anthion Harmon",
                zhCN = "安泰恩·哈尔蒙",
            },
            map = 1423,
            x = 26.11,
            y = 11.3,
        },
        before = { 9015 },
        after = { 9032 },
        chainOnly = true,
    },
    [9020] = {
        name = {
            enUS = "Anthion's Parting Words",
            zhCN = "告别安泰恩",
        },
        level = 60,
        min = 58,
        faction = "H",
        classes = { "ROGUE" },
        start = {
            kind = "npc",
            id = 16016,
            name = {
                enUS = "Anthion Harmon",
                zhCN = "安泰恩·哈尔蒙",
            },
            map = 1423,
            x = 26.11,
            y = 11.3,
        },
        before = { 9015 },
        after = { 9032 },
        chainOnly = true,
    },
    [9021] = {
        name = {
            enUS = "Anthion's Parting Words",
            zhCN = "告别安泰恩",
        },
        level = 60,
        min = 58,
        faction = "H",
        classes = { "WARLOCK" },
        start = {
            kind = "npc",
            id = 16016,
            name = {
                enUS = "Anthion Harmon",
                zhCN = "安泰恩·哈尔蒙",
            },
            map = 1423,
            x = 26.11,
            y = 11.3,
        },
        before = { 9015 },
        after = { 9032 },
        chainOnly = true,
    },
    [9022] = {
        name = {
            enUS = "Anthion's Parting Words",
            zhCN = "告别安泰恩",
        },
        level = 60,
        min = 58,
        faction = "H",
        classes = { "WARRIOR" },
        start = {
            kind = "npc",
            id = 16016,
            name = {
                enUS = "Anthion Harmon",
                zhCN = "安泰恩·哈尔蒙",
            },
            map = 1423,
            x = 26.11,
            y = 11.3,
        },
        before = { 9015 },
        after = { 9032 },
        chainOnly = true,
    },
    [9032] = {
        name = {
            enUS = "Bodley's Unfortunate Fate",
        },
        level = 60,
        min = 58,
        faction = "H",
        start = {
            kind = "npc",
            id = 16012,
            name = {
                enUS = "Mokvar",
                zhCN = "莫克瓦尔",
            },
            map = 1454,
            x = 34.95,
            y = 38.29,
        },
        after = { 8961 },
        extra = true,
        chainOnly = true,
        beforeAny = {
            { 8957, 9016, 9017, 9018, 9019, 9020, 9021, 9022 },
        },
    },
    [9269] = {
        name = {
            enUS = "Atiesh, Greatstaff of the Guardian",
        },
        level = 60,
        min = 60,
        classes = { "DRUID" },
        start = {
            kind = "npc",
            id = 15192,
            name = {
                enUS = "Anachronos",
                zhCN = "阿纳克洛斯",
            },
            map = 1446,
            x = 65.27,
            y = 50.03,
        },
        before = { 9251 },
        extra = true,
        instances = { "stratholme" },
        sectionSlugs = { "service-gate" },
        rewards = {
            xp = 9950,
            items = {
                {
                    id = 22632,
                },
            },
        },
    },
    [9270] = {
        name = {
            enUS = "Atiesh, Greatstaff of the Guardian",
        },
        level = 60,
        min = 60,
        classes = { "MAGE" },
        start = {
            kind = "npc",
            id = 15192,
            name = {
                enUS = "Anachronos",
                zhCN = "阿纳克洛斯",
            },
            map = 1446,
            x = 65.27,
            y = 50.03,
        },
        before = { 9251 },
        extra = true,
        instances = { "stratholme" },
        sectionSlugs = { "service-gate" },
        rewards = {
            xp = 9950,
            items = {
                {
                    id = 22589,
                },
            },
        },
    },
    [9271] = {
        name = {
            enUS = "Atiesh, Greatstaff of the Guardian",
        },
        level = 60,
        min = 60,
        classes = { "WARLOCK" },
        start = {
            kind = "npc",
            id = 15192,
            name = {
                enUS = "Anachronos",
                zhCN = "阿纳克洛斯",
            },
            map = 1446,
            x = 65.27,
            y = 50.03,
        },
        before = { 9251 },
        extra = true,
        instances = { "stratholme" },
        sectionSlugs = { "service-gate" },
        rewards = {
            xp = 9950,
            items = {
                {
                    id = 22630,
                },
            },
        },
    },
    [1531] = {
        name = {
            enUS = "Call of Air",
        },
        level = 30,
        min = 30,
        faction = "H",
        classes = { "SHAMAN" },
        start = {
            kind = "npc",
            id = 5892,
            name = {
                enUS = "Searn Firewarder",
                zhCN = "希尔恩·火结",
            },
            map = 1454,
            x = 37.96,
            y = 37.73,
        },
        after = { 79360 },
        extra = true,
        chainOnly = true,
    },
    [1532] = {
        name = {
            enUS = "Call of Air",
        },
        level = 30,
        min = 30,
        faction = "H",
        classes = { "SHAMAN" },
        start = {
            kind = "npc",
            id = 5906,
            name = {
                enUS = "Xanis Flameweaver",
                zhCN = "萨尼斯·织火",
            },
            map = 1456,
            x = 25.16,
            y = 20.51,
        },
        after = { 79360 },
        extra = true,
        chainOnly = true,
    },
}
