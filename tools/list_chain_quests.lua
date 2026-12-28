-- 列出解谜助手各条任务链（Modules/SecretChains.lua、Modules/EpicChains.lua）用到的全部任务 ID，每行一个。
-- 两个阵营各加载一遍，阵营专属的链都算进去。供 tools/export_quest_rewards.py 抓取任务奖励用。
-- 用法（仓库根目录）：lua tools/list_chain_quests.lua
tinsert = table.insert
UnitFactionGroup = function() end
local all = {}
for _, fac in ipairs({"A","H"}) do
  local ns = { L = setmetatable({}, {__index=function(_,k) return k end}), PlayerFaction=function() return fac end }
  local function load(p) local f=assert(loadfile(p)); f("WowHandbook", ns) end
  load("WowHandbook/Modules/SecretChains.lua")
  load("WowHandbook/Modules/EpicChains.lua")
  for _, c in ipairs(ns.SecretChains) do for _, s in ipairs(c.steps) do
    local function add(q) if q then all[q]=true end end
    if type(s.quest)=="table" then for _,v in pairs(s.quest) do add(v) end else add(s.quest) end
    for _,v in ipairs(s.quests or {}) do add(v) end
    for _,v in ipairs(s.doneQuests or {}) do add(v) end
  end end
end
local out = {}
for k in pairs(all) do out[#out+1]=k end
table.sort(out)
print(table.concat(out, "\n"))
