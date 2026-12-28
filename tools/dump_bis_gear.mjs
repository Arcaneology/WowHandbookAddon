// 输出网站 BiS（最佳升级装备）的 JSON，供 export_site_data.py 生成 WowHandbook_BisData/BisGear.lua。
// 网站的 BiS 不是现成的数据文件，而是建站时由 src/data/classLeveling.ts 的 classBands 按天赋的属性权重
// 从副本掉落、任务、商人、制造里挑出来的；这里只读导入网站自己的模块并调用同一个函数，
// 保证插件与网站 /bis/ 页面用的是同一套算法。只输出物品 ID 与获取途径，名称、图标、属性由插件运行时向客户端取。
//
// 逐级推荐：classBands 的 ranges 参数传每级一段（[[1, 1], [2, 2] …]），挑装备时只看每段的最高等级
// （物品需求等级、副本进入等级、任务等级都不超过它），就得到网站算法在每一级的结果。
// 备选装备与 60 级 PvP 组仍按网站原来的分段（leveling.ts 的 brackets）导出。
//
// 专业装备（拾取绑定的制造装备、需要专业才能装备的物品，见网站的 professionNeeded）：
// - 逐级推荐与 PvP 首选的基础组不含任何专业装备（classBands 的 professions 传 []）；
// - variants 是学了某个专业、或某两个专业时的结果，键是排好序、用 + 连接的专业 slug；
//   单个专业只在结果和基础组不同时才导出，两个专业只在两者都单独导出过时才计算（算了就导出，即使和基础组相同）；
// - 备选装备取包含全部专业装备的结果，插件运行时按 restricted（物品 ID -> 所需专业）筛掉没学的专业。
// 60 级有三套：团本前（逐级推荐的 60 级，含 T0.5）、P1 团本（raid，含 T1）、PvP。
//
// 网站没有导出候选装备与打分，这里在加载 classLeveling.ts 时只在内存里给 classBands 的返回值加上
// candidates 与 scoreOf（不改网站文件）；网站改了那一行时脚本直接报错。
// 加 --scores 时每个天赋另附 scores：挑装备时用的分数，按权重所属的段分开（early 1–39 级、late 40–59 级、
// 60、60-raid、60-pvp），副手的武器与主手打分不同，另存为“段-off”。插件数据不用它。
//
// 省计算：先算一遍包含全部专业装备的候选；某一级的候选里没有某个专业的装备时，学不学它结果都一样，直接用已算过的。
// 每个职业的每个阵营是一个任务，按处理器核数并行（约一分钟）。
// 需要 Node 22.18 及以上（直接导入 .ts 文件）。
// 用法：node tools/dump_bis_gear.mjs /path/to/WowHandbook [--scores]
import { registerHooks } from 'node:module';
import { readFileSync } from 'node:fs';
import os from 'node:os';
import path from 'node:path';
import { pathToFileURL } from 'node:url';
import { Worker, isMainThread, parentPort, workerData } from 'node:worker_threads';

const MAX_LEVEL = 60;
const PER_LEVEL = Array.from({ length: MAX_LEVEL }, (_, i) => [i + 1, i + 1]);

const BAND_RETURN = 'return { range, gear, alternatives, enchants: bandEnchants,';
registerHooks({
  load(url, context, nextLoad) {
    const loaded = nextLoad(url, context);
    if (!url.endsWith('/src/data/classLeveling.ts')) return loaded;
    const text = loaded.source.toString();
    if (text.split(BAND_RETURN).length !== 2) throw new Error('classLeveling.ts: classBands return not found, update BAND_RETURN');
    return { ...loaded, source: text.replace(BAND_RETURN, `${BAND_RETURN} scoreOf: (c) => pickScore(c, rules), candidates,`) };
  },
});

const tierOf = (level) => (level < 40 ? 'early' : level < 60 ? 'late' : '60');

const loader = (site) => (file) => import(pathToFileURL(path.join(site, file)).href);

// 获取途径压成纯值列表：[种类, 参数…]
function source(s) {
  switch (s.kind) {
    case 'drop':
      return ['drop', s.dungeon.entry.slug, s.boss];
    case 'quest':
      return ['quest', s.quest.id];
    case 'world-quest':
      return ['quest', s.questId];
    case 'vendor':
      return ['vendor', s.npcId, s.npc.name];
    case 'mob':
      return ['mob', s.npcId, s.npc.name];
    case 'trash':
      return ['trash', s.dungeon];
    case 'crafted':
      return ['crafted', s.profession, s.recipe];
    case 't05':
      return ['t05', s.quest.en, s.quest.zh, `zone:${s.zone}`];
    case 'raid-drop':
      return ['raid-drop', s.raidSlug, s.boss];
    case 'raid-quest':
      return ['raid-quest', s.questEn, s.questZh, `raid:${s.raidSlug}`];
    case 'raid-rep':
      return ['raid-rep', s.raidSlug, s.standing];
    case 't1':
      return ['t1', s.setId];
    default:
      throw new Error(`unknown gear source ${s.kind}`);
  }
}

// 装备来源数据没写地点的任务（多是职业任务）从网站的任务数据补：接任务的地方，没有就用交任务的地方；副本任务用副本
function questPlacesFrom(site) {
  const read = (file) => JSON.parse(readFileSync(path.join(site, 'src/data/generated', file), 'utf8'));
  const places = {};
  const walk = (node) => {
    if (!node || typeof node !== 'object') return;
    const slug = node.start?.slug ?? node.end?.slug;
    if (node.id && slug) places[node.id] ??= `zone:${slug}`;
    Object.values(node).forEach(walk);
  };
  walk(read('class-quests.json').classes);
  const dungeonQuests = read('dungeon-quests.json');
  for (const quest of [...dungeonQuests.quests, ...Object.values(dungeonQuests.referenceQuests ?? {})]) {
    if (quest.id && quest.instanceSlugs?.length) places[quest.id] = `dungeon:${quest.instanceSlugs[0]}`;
  }
  return places;
}

// 一个职业一个阵营的全部天赋（在工作线程里运行）
async function dumpClass(site, slug, faction, withScores) {
  const load = loader(site);
  const leveling = await load('src/data/classLeveling.ts');
  const { brackets } = await load('src/data/leveling.ts');
  const { worldGear, worldNpc, worldQuest } = await load('src/data/gearSources.ts');
  const { localizeDungeonQuest } = await load('src/data/dungeonQuests.ts');
  const { gearSourceLabel } = await load('src/data/gearSourceLabel.ts');
  const { placeName } = await load('src/data/zones.ts');
  const { zhName } = await load('src/data/officialNames.ts');
  const questPlaces = questPlacesFrom(site);

  // 可能出现专业装备的专业：制造装备里拾取绑定的、需要专业才能装备的
  const professions = new Set();
  for (const gear of worldGear) {
    for (const s of gear.sources) {
      const needs = leveling.professionNeeded(gear.item, s);
      if (needs) professions.add(needs);
    }
  }
  const allProfessions = [...professions].sort();

  const restricted = {};
  const raids = {};
  const raidBosses = {};
  // 来源的中文名与地点（网站装备来源标签用的同一套）：place 是“zone:地图 slug”或“dungeon:副本 slug”，网站也不知道时没有
  const npcs = {};
  const quests = {};
  const bosses = {};
  const placeOf = (p) => {
    const { key } = gearSourceLabel(p, 'en').group;
    if (/^(zone|dungeon):./.test(key)) return key;
    // 标签只认野外区域与主城；地点是副本时网站不写，这里照样交给导出脚本
    const zone = p.source.quest?.zone ?? p.source.npc?.zone;
    return zone ? `zone:${zone}` : undefined;
  };
  const chinese = (...names) => names.find((name) => /[一-鿿]/.test(name));
  const describe = (p) => {
    const s = p.source;
    if (s.kind === 'vendor' || s.kind === 'mob') {
      npcs[s.npcId] ??= {
        zhCN: chinese(worldNpc(s.npcId, 'zh')?.name ?? '', zhName('npcs', s.npcId, s.npc.name), placeName(s.npc.name, 'zh')),
        place: placeOf(p),
      };
    } else if (s.kind === 'quest' || s.kind === 'world-quest') {
      const id = s.kind === 'quest' ? s.quest.id : s.questId;
      if (quests[id]) return;
      const zh = s.kind === 'quest' ? localizeDungeonQuest(s.quest, 'zh').name : worldQuest(id, 'zh')?.name ?? '';
      quests[id] = { enUS: s.quest.name, zhCN: chinese(zh, zhName('quests', id, s.quest.name)), place: placeOf(p) ?? questPlaces[id] };
    } else if (s.kind === 'drop') {
      bosses[s.boss] ??= { enUS: s.boss, zhCN: chinese(placeName(s.boss, 'zh'), zhName('npcs', null, s.boss)) };
    }
  };
  const pick = (p) => {
    describe(p);
    const needs = leveling.professionNeeded(p.item, p.source);
    if (needs) restricted[p.id] = needs;
    const { kind, raidSlug, boss } = p.source;
    if (kind === 'raid-drop' || kind === 'raid-rep' || kind === 'raid-quest') {
      raids[raidSlug] ??= { enUS: gearSourceLabel(p, 'en').group.title, zhCN: gearSourceLabel(p, 'zh').group.title };
    }
    if (kind === 'raid-drop') raidBosses[boss] ??= { enUS: boss, zhCN: placeName(boss, 'zh') };
    return { id: p.id, slot: p.slot, source: source(p.source) };
  };
  const altPicks = (b) => Object.values(b.alternatives).flat();
  const same = (a, b) => JSON.stringify(a) === JSON.stringify(b);
  const top = [...brackets.at(-1)];

  const specs = leveling.specsFor(slug).map((specName) => {
    const tree = leveling.specTree(specName);
    const scores = {};
    // 同一段里先记到的分数不再改：基础组在前，专业组合只补它们独有的装备
    const keep = (tier, band, picks) => {
      if (!withScores) return;
      for (const p of picks) {
        const key = p.slot === 'Off Hand' ? `${tier}-off` : tier;
        (scores[key] ??= {})[p.id] ??= Math.round(band.scoreOf(p) * 10) / 10;
      }
    };
    const bands = leveling.classBands(slug, faction, specName);
    const bandsFor = (kind, ranges, profs) => leveling.classBands(slug, faction, specName, kind === 'pvp', ranges, profs, kind === 'raid');
    // 这一组的候选里出现了哪些专业的装备；只按其中学了的专业计算，相同的组合共用一个结果
    const made = new Map();
    const bandFor = (kind, range, profs) => {
      const id = `${kind}/${range[1]}`;
      let entry = made.get(id);
      if (!entry) {
        const all = bandsFor(kind, [range])[0];
        const needed = new Set(all.candidates.map((c) => leveling.professionNeeded(c.item, c.source)).filter(Boolean));
        made.set(id, (entry = { all, needed, byProfessions: new Map() }));
        if (!needed.size) entry.byProfessions.set('', all);
      }
      if (!profs) return entry.all;
      const own = profs.filter((p) => entry.needed.has(p));
      const key = own.join('+');
      if (!entry.byProfessions.has(key)) entry.byProfessions.set(key, bandsFor(kind, [range], own)[0]);
      return entry.byProfessions.get(key);
    };
    const sheets = (profs) => {
      const levels = PER_LEVEL.map((range) => bandFor('level', range, profs));
      const raid = bandFor('raid', top, profs);
      const pvp = bandFor('pvp', top, profs);
      levels.forEach((band, i) => {
        const level = i + 1;
        keep(tierOf(level), band, band.gear);
        keep(tierOf(level), band, altPicks(bands.find((b) => level <= b.range[1])));
      });
      keep('60-raid', raid, raid.gear);
      keep('60-pvp', pvp, pvp.gear);
      return { levels: levels.map((b) => b.gear.map(pick)), raid: raid.gear.map(pick), pvp: pvp.gear.map(pick) };
    };
    const base = sheets([]);
    // 备选装备含全部专业装备
    const raid = bandFor('raid', top);
    const pvp = bandFor('pvp', top);
    keep('60-raid', raid, altPicks(raid));
    keep('60-pvp', pvp, altPicks(pvp));
    const variants = {};
    for (const profession of allProfessions) {
      const v = sheets([profession]);
      if (!same(v, base)) variants[profession] = v;
    }
    const single = Object.keys(variants);
    for (let i = 0; i < single.length; i++) {
      for (let j = i + 1; j < single.length; j++) {
        const profs = [single[i], single[j]];
        variants[profs.join('+')] = sheets(profs);
      }
    }
    const name = specName !== tree
      ? { enUS: leveling.specShortName(specName, tree, 'en'), zhCN: leveling.specShortName(specName, tree, 'zh') }
      : undefined;
    return {
      tree,
      slug: leveling.specSlug(specName),
      ...(name ? { name } : {}),
      [faction]: {
        levels: base.levels,
        bands: bands.map((b) => ({ range: b.range, alts: altPicks(b).map(pick) })),
        raid: { range: raid.range, gear: base.raid, alts: altPicks(raid).map(pick) },
        pvp: { range: pvp.range, gear: base.pvp, alts: altPicks(pvp).map(pick) },
        ...(withScores ? { scores } : {}),
        variants,
      },
    };
  });
  return { default: leveling.levelingBuildFor(slug)?.tree ?? null, specs, restricted, raids, raidBosses, npcs, quests, bosses };
}

if (!isMainThread) {
  parentPort.on('message', async ({ slug, faction }) => {
    parentPort.postMessage(await dumpClass(workerData.site, slug, faction, workerData.withScores));
  });
} else {
  const site = process.argv[2];
  const withScores = process.argv.includes('--scores');
  if (!site) {
    console.error('usage: node tools/dump_bis_gear.mjs <site> [--scores]');
    process.exit(2);
  }
  const load = loader(site);
  const leveling = await load('src/data/classLeveling.ts');
  const { getClasses } = await load('src/data/classes.ts');
  const slugs = getClasses().map((c) => c.slug);
  const tasks = slugs.flatMap((slug) => ['alliance', 'horde'].map((faction) => ({ slug, faction })));
  const results = new Map();
  const queue = [...tasks];
  await Promise.all(Array.from({ length: Math.min(tasks.length, os.availableParallelism()) }, () => new Promise((resolve, reject) => {
    const worker = new Worker(new URL(import.meta.url), { workerData: { site, withScores } });
    let task;
    const next = () => {
      task = queue.shift();
      if (task) worker.postMessage(task);
      else worker.terminate().then(resolve);
    };
    worker.on('message', (result) => {
      results.set(`${task.slug}/${task.faction}`, result);
      next();
    });
    worker.once('error', reject);
    next();
  })));
  const classes = {};
  const restricted = {};
  const raids = {};
  const raidBosses = {};
  const npcs = {};
  const quests = {};
  const bosses = {};
  for (const slug of slugs) {
    const [alliance, horde] = ['alliance', 'horde'].map((faction) => results.get(`${slug}/${faction}`));
    classes[slug] = { default: alliance.default, specs: alliance.specs.map((spec, i) => ({ ...spec, horde: horde.specs[i].horde })) };
    for (const side of [alliance, horde]) {
      Object.assign(restricted, side.restricted);
      Object.assign(raids, side.raids);
      Object.assign(raidBosses, side.raidBosses);
      Object.assign(npcs, side.npcs);
      Object.assign(quests, side.quests);
      Object.assign(bosses, side.bosses);
    }
  }
  // 网站 BiS 页开放的组（链接可直接跳到该组）
  const siteSets = leveling.gearSets.filter((set) => leveling.openGearCheckpoints.has(set.level)).map((set) => set.id);
  process.stdout.write(JSON.stringify({ classes, siteSets, restricted, raids, raidBosses, npcs, quests, bosses }));
}
