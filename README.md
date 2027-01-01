# WoW Handbook

An all-in-one companion addon for **World of Warcraft: Forever** (client 1.60.x). Version 0.12.0.

## Summary

WoW Forever companion: dungeon guides with quest chains, loot and maps, BiS gear by level, recommended talent builds in the talent window, spells by level, rare hunter pets, auction prices and crafting profit, a loot and roll window, mail templates, a flight timer, a secrets helper, trainers, herb and ore nodes, zeppelins, boats and zone paths on your maps, auto quests, red out-of-range buttons. Type /wh to open.

## Description

WoW Handbook answers the questions you ask yourself every play session in World of Warcraft: Forever: where to go, what to learn, where your trainer is, and what to do next. Everything runs inside the game, and every feature can be switched on or off.

### Dungeons and quests

- **Dungeon guide**: dungeons matched to your level (including the new Excavation Site: Wetlands), the quests to pick up before you go in, full quest chains, and boss loot you can filter by class and armor type.
- **Dungeon helper**: a slim window that knows where you are. Outside, pick a dungeon (the ones suited to your level come first) and see the quests to pick up before you go in, with full chains; click a quest to mark its quest giver on the map. Inside, it shows boss progress in its title bar, folds killed bosses into one line, and marks your dungeon quests with the familiar quest icons (? ready to turn in, ! pick up here) and counts such as 3/8.
- **Quest rewards in chat**: quests in the dungeon helper, the dungeon guide and the secrets helper show their rewards. Shift-click a quest to put it and its rewards in the chat box.
- **Dungeon maps**: inside a classic dungeon or raid, the world map shows the dungeon's own map, with a floor picker for multi-level dungeons.
- **Map pins** for quest givers and dungeon entrances.
- **Auto quest**: accept quests and turn in finished ones as soon as you talk to an NPC. When a quest offers several rewards, pick one yourself (default) or let the addon choose: a usable reward first, the most valuable one otherwise. Hold Shift while talking to an NPC to skip it once. A quest that cannot be accepted or turned in is not retried in the same conversation; talk to the NPC again and the addon tries once more. Works with DialogueUI too.
- **Quest item glow**: one switch makes quest items, and the monsters that drop them, glow. It shows the game's real setting and offers to reload the interface when you change it.

### Loot and rolls

- **Roll window**: when your group rolls for an item, a window shows who chose need, greed or pass, what each player rolled and who has yet to roll, along with the current leader, the time left and the winner.
- **Loot popups and history**: items and money you receive pop up as small cards, with the total in your bags. The window keeps the last 24 hours of loot and rolls grouped by dungeon and zone, and its Currency tab sums up the gold, honor and other currencies you gained, by area and hour. `/wh loot` opens it, or use the minimap button's right-click menu.

### Secrets

- **Secrets helper**: a small window for the long hidden quest chains, the Cozy Sleeping Bag and Dawn Waker. It follows your quests, bags, bank and gear, ticks off the steps you have done and tells you what to do next. Missing items show in red; click a location to mark it on the map. It also follows the classic epic quest lines: the Onyxia attunement for your faction, In Dreams, the Battle of Darrowshire, Linken's Adventure, Save the Princess and the Skull of Impending Doom, plus Bloodmaster's Ring for the Horde and, for the Alliance, the Missing Diplomat, Raene's Cleansing, the Legend of Stalvan and three Duskwood stories. Puzzles that span several zones are covered too: the Stone Key, Highway Robbery and, for the Horde, the Bloody Map. The Secrets page in the handbook lays out every step in full.
- **Library books**: all 40 books for the library, with where each one can be found (track it on the map with one click), which ones you already carry or have donated, where to hand them in, and the rewards at each stage.

### Auction house and professions

- **Auction prices**: prices are recorded as you search the auction house, and a "Scan auction house" button in its bottom right corner scans everything at once. The neutral (goblin) auction house is kept apart from your faction's, and item tooltips show both prices and how old they are. A handful of listings far below everyone else's, the bait that tricks people into underpricing, are skipped when the lowest price is recorded. Prices are kept day by day for as long as you choose in Settings (7, 30 or 180 days, or your own number). With Auctionator installed, its prices fill in whatever you have not recorded yourself.
- **Auction workbench**: a window of its own that opens with the auction house and puts the neutral and your faction's auction house side by side. By default it lists what is cheaper at the neutral house, to resell where buyers are plentiful; switch to the reverse or to every item. Each item shows both prices, the profit per item after the sale cut (5% at your faction's house, 15% at the neutral one) and the margin; click a column header to sort. Pick an item to see how many are listed, how often it turns up in your scans and a daily price trend over 7, 30 or 180 days. Filter by item category, choose which way to trade, and hide or single out prices far from their usual level. Shift-click an item to search the auction house for it. Collapse it to a small button while you trade; `/wh auction` opens it any time.
- **Merchant's Favor calculator**: a tab in the auction workbench prices all 30 waylaid crates and 150 Craftsman's Writs, finds the cheapest way to fill each one and shows what every hundred reputation costs. `/wh favor` opens it.
- **Profit per craft**: the crafting page of the profession window works out each recipe as a simple sum: sale price, minus the auction house cut, minus materials, equals profit, with a one-line verdict. When a material can be made with one of your own recipes (Bolt of Woolen Cloth from Wool Cloth), it compares buying with crafting and shows the most profitable plan; hover to compare every plan. The sale uses the vendor price whenever a vendor pays more than the auction house.
- **Profession workbench**: opening a profession docks a two-column workbench beside the window. On the left, one list with four lenses and a shared search (recipe, pattern, product or material names): *Leveling* lays out the cheapest route from your skill to the next cap at today's auction and vendor prices, counting what you can sell the results for (bags and materials sell well, gear mostly goes to a vendor), with Fastest, Balanced, Cheapest or the handbook's fixed route; *Trainers* groups your faction's trainers by the rank they teach, the one you need next first (pick one to see where they stand, what they teach and the recipes you can learn from them now); *Recipe sources* groups every recipe into learned, learnable now and later, with the skill it needs and where it comes from; *Make money* ranks recipes by profit, margin, cost or how well they sell. On the right, the selected recipe in full: a skill bar from learnable to gray, a cost breakdown with each material's share (and the cheaper make-it-yourself option), the sale price, profit and payback, its step on the leveling route, and where to learn it, with buttons to search the auction house, open it in the professions window or mark the vendor on the map. The route overview adds the totals, shopping list, recipes to buy, where each product goes and, for enchanters, which enchants to do for customers. Choose where each material comes from (a vendor, either auction house or crafting it yourself) and the cost and profit follow at once; the shopping list is split by vendor and auction house and counts what is already in your bags, and you can lock a leveling route so price swings do not change what you buy. Picking a recipe in the professions window brings it up in the workbench. It opens expanded every time you open the professions window; collapse it to a small button and drag it wherever you like. A price chart under each recipe shows how its product has been selling. Pick any of the 12 professions from the row of icons at the top, learned or not, gathering ones included, and open it on its own from Professions in the main window. Your professions' trainers also appear on the world map.
- **Fishing**: the workbench's fishing views list every fishing zone and its waters with the chance of each catch, side by side with your own catch rates, and estimate what 100 casts are worth at auction prices. Equip a fishing pole and a small window shows this trip's catches, the standard chances for these waters next to yours, and your past trips; `/wh fishing` opens it any time.
- **Enchant all**: when enchanting gear, one button enchants once per click and shows how many casts are left; the "replace enchant" prompt is confirmed for you.
- **Waylaid crates**: the tooltip of an identified crate lists every kind of goods it takes and what filling it costs at auction prices, with the cheapest one in green.

### Inside the game's own windows

- **Spells by level** in the spellbook: a tab next to the game's own categories lists the spells you can train now and the ones coming at each level, drawn just like the game's spellbook. Warlocks see each demon's abilities in its own group.
- **Talent plans** in the talent window: pick a recommended build from wowhandbook.com, for leveling or for level 60 PvE and PvP, and drag the level slider to see exactly which point goes where at every level. The game's own talent buttons also show the levels at which the build takes them.
- **BiS gear** in the character window: a tab with your character model wearing the best gear for your spec and level, slot by slot, with where each piece comes from. Hover a slot for the item tooltip and the stat change; hold Alt for alternatives. At level 60, choose between pre-raid, phase 1 raid and PvP sets. Only gear your faction can get is listed.
- **Item level and durability** on every equipped item in the character window.

### Talents, spells and trainers

- **Talent plans**: a Talent plans tab inside the game's own talent window shows your class's three trees. Left-click adds a point, right-click removes one, and the game's own rules apply: 51 points, five points per row, prerequisites first. One button copies a link that opens the same build in the talent calculator on wowhandbook.com. It only simulates; your character's real talents are never touched. Choose a recommended build and drag the level slider to follow it from level 10 to 60.
- **Spells by level**: every spell your class learns at each level, with a reminder when new ranks are waiting. Race-only spells are tagged with their race: green for yours, grey for the others. Warlocks get demon abilities and grimoires in clear groups.
- **Action bar upgrades**: new ranks replace lower ranks on your bars, and new active spells go into empty slots.
- **Out of range in red**: when your target is out of range, the whole action button turns red, not just the small hotkey number.
- **Class trainers on the map**, with how many spells you can train right now.
- **Rare pets** (hunters): every rare beast you can tame, filtered by what you can tame now, what needs more levels and what you already have. Each one shows its attack speed, special abilities and where it roams; click to mark it on the map. Tamed pets are checked off automatically.

### World map and minimap

- **Herbs and mining nodes** on the world map and minimap, shown once you learn Herbalism or Mining. Each spot shows the main node of the zone, with every possible node and its required skill in the tooltip. Nodes above your skill are tinted red. On the minimap, choose item icons or small circles that frame the game's own tracking dots. Spots you gather yourself are remembered and added to the map; quest-only nodes are left out.
- **Trainers and spirit healers on the minimap**: the class trainers, profession trainers and spirit healers you chose to see on the world map also appear on the minimap as small borderless icons. One switch turns them off.
- **Zeppelins and boats**: every zeppelin tower and boat landing on the world map and minimap, one icon per berth, using the game's own travel icon in your faction's color (blue for the Alliance, red for the Horde, gold for neutral boats). The tooltip names the route, for example "Auberdine → Stormwind (boat)", and the next two stops for the Menethil Harbor, Southshore and Auberdine loop. Includes the Zephras Isle airships to Dalaran and Thunder Bluff.
- **Zone paths**: arrows on the world map mark where one zone connects to the next (for example Ashenvale to Stonetalon Mountains) and the entrances to the capitals. Each arrow points toward the zone it leads to, and the tooltip names it.
- **Transmogrifiers** on the world map and minimap, for your faction, with a click to set a waypoint.
- **Riding trainers** on the world map and minimap: every race's trainer for your faction plus the Skyborne trainer both factions share, with your own race's trainer marked.
- **Resurrection areas**: along with the spirit healers for your faction, gold lines on the world map show which healer you return to when you die in each part of the zone.
- Zone level ranges, flight points (grey when not yet discovered), dungeon entrances, spirit healers, the full map including unexplored areas, and map scaling.

### Flying

- **Flight timer**: see your destination and the time left while you fly. Routes you have flown use your own recorded times; the others are estimates marked with ~. The flight map shows the time before you leave.
- **Azeroth Connections**: a word puzzle to play on the way, with 44 levels. Sort 16 Warcraft terms into four groups; `/wh game` opens it any time.

### Look and language

- **Color scheme**: the accent color follows your class by default. Switch to the classic handbook gold or any class color in Settings; the change applies at once.
- **Background opacity**: make the main window translucent, from 100% down to 30%. Text, borders and menus stay solid.
- **Interface language**: follow the game, or pick English or Simplified Chinese.
- **About**: the version, author and links live in Settings > About; the title bar shows the handbook's own wordmark.

### Convenience

- **Quick settings**: right-click the minimap button for a compact menu: the most-used switches up front, everything else in groups.
- **Right-click menus** across the handbook: mark on the map, open in the handbook, mark as done. Small windows can be locked and resized from their right-click menu.
- **Main window**: remembers where you put it, and its size can be changed in Settings > Appearance. Each settings category starts with a list of its features and their switches, and changes that need a reload are marked.
- **Mail helper**: pick a recipient from your own characters, people you mailed recently and friends, and save mail templates with recipient, money and attachments, for the whole account or one character.
- Automatic sale of grey items at vendors.
- One-click copy links to the full guides on wowhandbook.com.

### Commands

- `/wh` or `/wowhandbook`: open or close the handbook.
- `/wh home`, `/wh dungeons`, `/wh spellbook`, `/wh professions`, `/wh pets`, `/wh settings`: open that page.
- `/wh secrets`: show or hide the secrets helper.
- `/wh auction`: open or close the auction workbench.
- `/wh favor`: open the Merchant's Favor calculator.
- `/wh fishing`: show or hide the catch window.
- `/wh loot`: show or hide the loot window. `/wh loot test` previews it, `/wh loot move` moves the popups and `/wh loot clear` clears the records.
- `/wh flight`: preview or hide the flight timer.
- `/wh game`: open or close Azeroth Connections.
- `/wh reset`: move the handbook back to the center of the screen.
- `/wh quests`: show or hide the dungeon helper.
- `/wh test`: preview the dungeon helper with a sample dungeon.

---

## 简体中文

为《魔兽世界：无限》（客户端 1.60.x）打造的一站式游戏助手。当前版本 0.12.0。

### 简介

《魔兽世界：无限》一站式助手：按等级推荐副本与任务链、首领掉落与副本地图，逐级 BiS 装备，天赋窗口里的推荐加点方案，按等级技能书，猎人稀有宠物，拍卖价格与制作利润，战利品与掷骰窗口，邮件模板，飞行计时，解谜助手，地图上的训练师、草药、矿点、飞艇与船、区域路口，自动接交任务，超出距离的技能整块染红，动作条自动升级与自动卖灰。游戏内输入 `/wh` 打开。

### 详细介绍

WoW 手册帮你解决每次上线都会遇到的问题：去哪升级、学什么技能、训练师在哪、下一步做什么。全部在游戏内完成，每项功能都可以单独开关。

#### 副本与任务

- **副本手册**：按等级推荐副本（含新副本“挖掘场：湿地”），列出进本前要接的任务与完整任务链，首领掉落可按职业与护甲类型筛选。
- **副本助手小窗**：副本外选一个副本（适合你等级的排最前），列出进本前要接的任务与完整任务链，点任务在地图上标出接任务的人；进副本后显示首领进度与本副本任务。首领进度放在标题栏，已击杀的合并成一行；任务用熟悉的任务标记（? 可交、! 可接）和 3/8 这样的数量显示。悬停看任务奖励，Shift 点击把任务和奖励发到聊天。
- **副本地图**：在经典地下城与团队副本里打开大地图就是这个副本的地图，多层副本可以选层。
- **地图图钉**：接交任务 NPC 与副本入口。
- **自动任务**：和 NPC 对话时自动接任务、自动交已完成的任务。有多个奖励时可以自己选（默认），也可以交给插件：优先选能用的，其次选最值钱的。按住 Shift 对话可跳过一次；接不下或交不了的任务在同一次对话里不会反复尝试，关掉对话再点 NPC 会重新处理一次。兼容 DialogueUI。
- **任务物品发光**：一个开关让任务物品和掉落任务物品的怪物发光；开关显示游戏里的实际设置，改动后可一键重新载入界面生效。

#### 战利品与掷骰

- **掷骰窗口**：队伍掷骰时弹出，逐人列出需求、贪婪、放弃与点数，谁还没掷一目了然，并显示领先者、剩余时间与赢家。
- **获得提示与记录**：获得物品和钱时弹出小卡片，写出背包里的总数；窗口按副本与地图分组，保留最近 24 小时的战利品与掷骰结果；“货币”标签按地区与小时汇总获得的金币、荣誉等货币。`/wh loot` 打开，也可以从小地图按钮的右键菜单打开。

#### 解谜

- **解谜助手**：为“舒适的睡袋”“黎明唤醒者”这两条隐藏长任务链准备的小窗。它跟着你的任务、背包、银行与装备自动勾掉已完成的步骤，并告诉你下一步做什么；缺的物品标红，点地点就在地图上标出。同样跟进石刻钥匙、高岭越货案与染血的地图（部落）这几条跨图解谜；也跟进经典史诗长线任务：本阵营的奥妮克希亚开门任务、爱与家庭、达隆郡之战、林克的冒险、黑石深渊拯救公主、末日颅骨，部落的血领主之环，联盟的失踪的使节、莱恩的净化、斯塔文的传说与暮色森林三线。手册里的“解谜”页完整展开每一步。每一步写出任务奖励；Shift 点击步骤或右键“发到聊天”，就能把任务和奖励链接分享给队友。
- **图书馆藏书**：列出图书馆要收的全部 40 本书，每本书在哪里能找到（一键在地图上追踪）、哪些已经在包里或已经捐过、交给谁，以及各阶段的奖励。

#### 拍卖行与专业

- **拍卖价格**：搜索拍卖行时自动记下价格，拍卖行右下角的“扫描拍卖行”按钮一次扫描全部。中立拍卖行（地精拍卖行）与本阵营拍卖行分开记，物品鼠标提示同时显示两边的价格与记录时间。零星几件挂得远低于行情的诱饵低价不会被当成最低价。价格按天保存，保留多久在设置里选（7、30、180 天或自定义）。装了 Auctionator 时，自己没记到的物品自动用它的价格补上。
- **拍卖行工作台**：独立窗口，随拍卖行一起打开，把中立拍卖行与本阵营拍卖行并排对比。默认列出中立更便宜、适合买来回本阵营卖的物品，也可以切到反过来或全部物品。每件物品写两边的价格、扣掉卖出手续费（本阵营 5%、中立 15%）后的每件利润与利润率，点表头排序。选中一件可以看在售数量、在扫描里出现的频率，以及 7、30、180 天的每日价格走势。可以按物品大类筛选、选择买卖方向，排除或只看偏离行情的价格；Shift 点击物品直接在拍卖行搜索。交易时可收成小按钮，`/wh auction` 随时打开。
- **商人青睐测算**：拍卖行工作台的一个标签页，给 30 种遭劫的板条箱与 150 份工匠文书算出最省的装填办法与每百声望的花费，`/wh favor` 直接打开。
- **每次制作的利润**：专业窗口的制作页把每个配方算成一道算式：成品卖价减去拍卖行手续费、减去材料，就是利润，再用一句话给出结论。材料能用你自己的配方做出来时（毛布卷用毛料做），会比较直接买与自己做，显示利润最高的方案，悬停可对比全部方案。商人收购价高于拍卖行时按卖给商人算。
- **专业工作台**：打开专业窗口时，右侧贴出两栏工作台。左栏是一张列表，有四种视角，搜索框四种视角共用（配方、图纸、成品、材料的名字都能搜）。“练级”按现在的拍卖与商人价格，算出从当前技能到下一档的最省路线，并计入成品能卖回的钱（背包、材料好卖，装备多半卖给商人），路线可选效率优先、均衡、省钱优先，或手册的固定路线；“训练师”按能教到的等级列出本阵营的训练师，下一档该找的排最前（点一位就能看到他在哪、教到哪一档、现在能跟他学哪些配方）；“图纸”把全部配方按已学、现在可学、以后可学分组，列出所需技能与来源；“赚钱”可以按利润、利润率、成本或好不好卖给配方排序。右栏展开选中的配方：从学习到变灰的难度色条；成本构成，标出每种材料占多少，自己做更便宜时一并列出；卖价、每次利润与回本率；它在练级路线里的那一步；学习来源。底部按钮可以在拍卖行搜索、在专业窗口打开配方，或在地图上标出商人。路线总览汇总花费，列出购物清单、要买的图纸和每件成品的去向；附魔师可以在这里勾选接代工的附魔。每种材料可以自己选来源（商人、两个拍卖行或自己做），成本与利润立即跟着变；购物清单按商人与拍卖行分开，并扣掉背包里已有的；练级路线可以锁定，拍卖行价格波动不再改变要买的东西。在专业窗口里选中配方，工作台会跟着切过去。每次打开专业窗口，工作台都会展开；也可以收起成小按钮，拖到任意位置。选中配方时，下方的走势图显示成品价格的变化。顶栏的一排专业图标可以换成 12 个专业里的任意一个，没学的、采集类的都能看；点主窗口里的“专业”可以直接单独打开工作台。已学专业的训练师也显示在大地图上。
- **钓鱼**：工作台的钓鱼视角列出全部钓鱼地区与水域、每种渔获的几率，旁边并排你自己的几率，并按拍卖价格估算每 100 钓的收益。换上鱼竿时浮出渔获小窗：本次钓到的东西、这片水域的标准几率与你的几率，以及历次钓鱼；`/wh fishing` 随时打开。
- **全部附魔**：附魔到装备时，每点一次附魔一次，按钮显示剩余次数；“替换附魔”的确认框自动确认。
- **遭劫的板条箱**：已辨认的板条箱鼠标提示列出可装的每种货物与装满所需的拍卖行价格，最便宜的一种标绿。

#### 嵌入游戏自带窗口

- **技能书里的“按等级学习”**：在游戏技能书的分类标签旁多一页，按游戏技能书的样子列出现在可学与之后每一级要学的技能；术士的恶魔技能按恶魔分组。
- **天赋窗口里的“天赋方案”**：选 wowhandbook.com 的推荐方案（练级方案之外，每个职业还有 60 级 PvE / PvP 毕业方案），拖动等级条查看每一级点在哪里；游戏自己的天赋按钮上也标出方案在第几级点它。
- **角色窗口里的 BiS 装备**：一页显示你的角色模型穿上当前天赋与等级的最佳装备，逐格列出获取途径；悬停看物品提示与属性变化，按住 Alt 看备选。60 级可选团本前、P1 团本与 PvP 三套，只列出本阵营拿得到的装备。
- **装等与耐久度**：角色面板身上每件装备直接标出装等与耐久度。

#### 天赋、技能与训练师

- **天赋方案**：游戏天赋窗口里多一个“天赋方案”标签，显示本职业的三棵天赋树。左键加点、右键减点，规则与游戏一致：共 51 点，每层 5 点，前置天赋先点满。一键复制链接即可在 wowhandbook.com 的天赋模拟器里打开同一套加点。只做模拟，不会改动角色的真实天赋。可选推荐方案，拖动等级条从 10 级看到 60 级。
- **按等级技能书**：列出职业每一级能学的全部技能，有新等级可学时提醒；种族专属技能带种族标签，本种族绿色、其他种族灰色；术士的恶魔技能与魔典分类清楚。
- **动作条自动升级**：学会高等级技能后替换动作条上的低等级版本，新的主动技能放进空位。
- **超距染红**：目标超出技能距离时，整个动作条按钮染红，不再只是右上角的小数字变红。
- **职业训练师地图标记**：显示本职业训练师，并提示现在可学几个技能。
- **稀有宠物**（猎人）：列出全部可驯服的稀有野兽，按现在能抓、等级不够、已抓到筛选；每只显示攻击速度、特殊技能与出没位置，点一下标到地图；驯服后自动打勾。

#### 大地图与小地图

- **草药与矿点**：学会草药学或采矿后在大地图和小地图上显示。每个点显示该区域的主要草药或矿，悬停列出可能刷出的全部种类与所需技能；技能不够的染红。小地图可选物品图标或小圆圈（圆圈正好框住游戏自带的采集追踪点）。自己采过的点会记下并显示在地图上（只掉任务物品的任务采集物不记）。
- **小地图上的训练师与灵魂医者**：大地图上选了要显示的职业训练师、专业训练师与灵魂医者，小地图上也以无边框小图标显示，可单独关闭。
- **飞艇与船**：大地图与小地图上标出每个飞艇塔与码头，一个泊位一个图标，用游戏自带的交通图标，颜色按阵营（联盟蓝、部落红、中立金）。悬停写航线，例如“奥伯丁 → 暴风城（船）”，米奈希尔港、南海镇、奥伯丁的环线写接下来两站；包括泽风岛往返达拉然与雷霆崖的飞艇。
- **区域路口**：大地图上用箭头标出区域之间的路口（比如灰谷到石爪山脉）与通往首都的入口，箭头指向通往的区域，悬停写出去向。
- **幻化师**：大地图与小地图显示本阵营的幻化师，点击设为导航。
- **复活区域**：显示本阵营灵魂医者的同时，用金色分界线标出在区域各处死亡后会回到哪个灵魂医者。
- 区域等级范围、飞行点（未发现的灰显）、副本入口、灵魂医者、完整地图（含未探索区域）与地图缩放。

#### 飞行

- **飞行计时器**：飞行时显示目的地与剩余时间。飞过的航段用你自己的实测耗时，没飞过的给出估算并标 ~；在飞行地图上悬停站点，出发前就能看到要飞多久。
- **艾泽拉斯谜题**：飞行途中可以玩的词条分组小游戏，把 16 个魔兽词条分成四组，共 44 关；`/wh game` 随时打开。

#### 外观与语言

- **配色方案**：强调色默认跟随你的职业，可在设置里改回手册金色或任一职业色，改动立即生效。
- **背景不透明度**：主窗口可调成半透明（100% 到 30%），文字、边框与菜单保持清晰。
- **界面语言**：跟随游戏，或指定 English / 简体中文。
- **关于**：版本号、作者与链接在“设置 → 关于”里；标题栏显示手册自己的字标。

#### 便利功能

- **快捷设置**：右键小地图按钮弹出精简菜单，最常用的开关直接列出，其余按分类折叠。
- **右键菜单**：手册各处右键可在地图上标记、在手册中查看、标记完成；小窗右键可锁定位置、调整大小。
- **主窗口**：记住拖动后的位置，可在“设置 → 外观”里调整大小；设置页每一类顶部集中列出功能与开关，需要重新载入的改动会标出来。
- **邮件助手**：收件人从自己的角色、近期寄过信的人与好友里选；邮件模板保存收件人、金额与附件，可以全账号共享或只给一个角色用。
- 与商人对话时自动出售灰色物品。
- 一键复制 wowhandbook.com 上对应的完整攻略链接。

#### 游戏内命令

- `/wh` 或 `/wowhandbook`：打开或关闭手册。
- `/wh home`、`/wh dungeons`、`/wh spellbook`、`/wh professions`、`/wh pets`、`/wh settings`：直接打开对应页面。
- `/wh secrets`：显示或隐藏解谜助手小窗。
- `/wh auction`：打开或关闭拍卖行工作台。
- `/wh favor`：打开商人青睐测算。
- `/wh fishing`：显示或隐藏渔获小窗。
- `/wh loot`：显示或隐藏战利品窗口；`/wh loot test` 预览，`/wh loot move` 移动提示位置，`/wh loot clear` 清空记录。
- `/wh flight`：预览或关闭飞行计时条。
- `/wh game`：打开或关闭艾泽拉斯谜题。
- `/wh reset`：把手册窗口放回屏幕中央。
- `/wh quests`：显示或隐藏副本助手小窗。
- `/wh test`：用示例副本预览副本助手小窗。

---

## Installation

WoW Handbook is an addon: it runs inside the World of Warcraft: Forever client, not on its own.

1. Install it with the CurseForge app, or download the release and unzip it.
2. Make sure the `WowHandbook` and `WowHandbook_BisData` folders sit in the `Interface\AddOns` folder of your WoW Forever installation.
3. Start the game (restart it if it was running: a newly installed addon is only picked up at startup), and check that WoW Handbook and WoW Handbook: BiS data are enabled in the AddOns list on the character select screen.
4. Type `/wh` in game.

安装：本插件在《魔兽世界：无限》客户端内运行，不能单独运行。用 CurseForge 应用安装，或下载后解压，确认 `WowHandbook` 与 `WowHandbook_BisData` 两个文件夹位于游戏目录的 `Interface\AddOns` 下；启动游戏（游戏开着的话需要重启，新装的插件只在启动时识别），在角色选择界面的插件列表里确认已启用，然后输入 `/wh`。

## Credits

Zeppelin tower locations also come from QuestieDB. Class trainer, profession trainer, riding trainer, herb and mining node locations come from [QuestieDB](https://github.com/Questie/QuestieDB) (the Questie project, GPL-3.0), with positions checked in WoW: Forever. Spirit healer locations come from [Questie](https://github.com/Questie/Questie) (GPL-3.0). Hunter pet locations come from QuestieDB as well. Some quest rewards come from [wuxianwow.com](https://wuxianwow.com). The title wordmark is set in Metamorphous by Sorkin Type (SIL Open Font License 1.1).

## Author

AntaresBuild, ArcaneStudio.

## License

GPL-3.0. See [LICENSE](LICENSE).

WoW Handbook is an unofficial, fan-made addon. It is not affiliated with or endorsed by Blizzard Entertainment. World of Warcraft and its game data are trademarks and property of Blizzard Entertainment.

## Full guides on wowhandbook.com

The addon covers what you need in game. The free companion site [wowhandbook.com](https://wowhandbook.com/) has the full guides:

- [Dungeons](https://wowhandbook.com/zones/dungeons/): level 10 to 60 dungeon progression with locations, quests, bosses and loot.
- [Spellbook](https://wowhandbook.com/spellbook/): every trainable spell for all nine classes, with full tooltips and what is new since Classic.
- [Talent calculator](https://wowhandbook.com/talents/): open the builds you copy from the in-game simulator and keep adjusting them.
- [Classes](https://wowhandbook.com/classes/): what changed for each class and where it shines.
- [Professions](https://wowhandbook.com/professions/): materials, current recipes and leveling routes.
- [World map](https://wowhandbook.com/zones/): regions by level, capital maps, quest routes and dungeon entrances.
- [Addon page](https://wowhandbook.com/addon/): download and release notes.

中文完整攻略：[副本](https://wowhandbook.com/zh/zones/dungeons/) · [技能书](https://wowhandbook.com/zh/spellbook/) · [天赋模拟器](https://wowhandbook.com/zh/talents/) · [职业](https://wowhandbook.com/zh/classes/) · [专业](https://wowhandbook.com/zh/professions/) · [世界地图](https://wowhandbook.com/zh/zones/) · [插件下载与更新](https://wowhandbook.com/zh/addon/)
