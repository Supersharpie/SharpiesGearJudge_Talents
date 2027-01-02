# Sharpie's Gear Judge [Talents]

> ⚠️ **WoW Forever is brand new.** Blizzard may still change talents and spells with hotfixes. The builds and stat weights in this plugin are updated to keep up, but there can be a short gap after each hotfix where a build is out of date or a talent has moved. If something looks wrong, please report it on the [Discord](https://discord.gg/aYmhmtGxYs).

**A talent build guide for WoW Forever, built into Sharpie's Gear Judge.**

Pick a build once and the plugin walks you from level 10 to 60. It tells you which talent to take each time you level, highlights it in the talent window, and makes Gear Judge's stat weights follow the build. The gear advice always matches the spec you're playing.

> Requires **Sharpie's Gear Judge**. Made for **WoW Forever** (it does nothing on Classic Era or TBC).

**See every build online:** [Forever Class Builds](https://sharpiesgearjudge.web.app) shows all the builds, class by class, with their talent order by level and the leveling stat weights Gear Judge uses. It's updated as builds change, so it can be a little ahead of the latest release.

---

## 🗺️ WoW Forever Build Progress

Every build and its stat weights have been re-measured on **real gear** picked from the current items, in place of an older gear estimate: leveling builds on quest rewards and dungeon gear, raid builds from a fresh level 60 (the best leveling gear) through pre-raid best in slot (vendor gear included) to Tier 1.

| Class | Solo leveling | Dungeon leveling | PvP leveling | Raid (60) |
|---|---|---|---|---|
| Warrior | ✅ Done (3.14.0) | ✅ Done (3.14.0) | ✅ Done (3.14.0) | ✅ Tier 1 (3.14.0) |
| Rogue | ✅ Done (3.14.0) | ✅ Done (3.14.0) | ✅ Done (3.14.0) | ✅ Tier 1 (3.14.0) |
| Hunter | ✅ Done (3.14.0) | ✅ Done (3.14.0) | ✅ Done (3.14.0) | ✅ Tier 1 (3.14.0) |
| Paladin | ✅ Done (3.14.0) | ✅ Done (3.14.0) | ✅ Done (3.14.0) | ✅ Tier 1 (3.14.0) |
| Mage | ✅ Done (3.14.0) | ✅ Done (3.14.0) | ✅ Done (3.14.0) | ✅ Tier 1 (3.14.0) |
| Warlock | ✅ Done (3.14.0) | ✅ Done (3.14.0) | ✅ Done (3.14.0) | ✅ Tier 1 (3.14.0) |
| Priest | ✅ Done (3.14.0) | ✅ Done (3.14.0) | ✅ Done (3.14.0) | ✅ Tier 1 (3.14.0) |
| Shaman | ✅ Done (3.14.0) | ✅ Done (3.14.0) | ✅ Done (3.14.0) | ✅ Tier 1 (3.14.0) |
| Druid | ✅ Done (3.14.0) | ✅ Done (3.14.0) | ✅ Done (3.14.0) | ✅ Tier 1 (3.14.0) |

✅ done on real gear (raid: a fresh 60 through pre-raid to Tier 1, **Experimental** until tried in the raids) · 🔄 in progress · ⏳ planned. Tier 1 = Onyxia, Hyjal Summit and Barrow Deeps.

**December 19 leveling pass (done, 3.14.0):** every leveling build checked again and every leveling weight measured again on updated leveling gear; 9 builds got better talent orders.

**Level-60 raid pass (done, 3.14.0):** every raid spec's weights measured again on a fresh 60, pre-raid and Tier 1 gear, and they move between the three as your gear improves.

## Features

- **Next-talent reminders.** Every level-up names the next talent to take, in chat and on screen.
- **Talent window highlight.** The next talent glows gold in the talent window. Every talent your build still puts points into shows a number on its icon: the step of its next point in the build (1 is your first point, 51 your last). Hover a numbered talent to see every step the build puts into it, with the level of each. A panel beside the window shows your progress, the next five talents with the level each is planned for, and any points spent outside the build.
- **Panel beside the talent window.** Shows your build's progress and next talents. **Change Build** opens the same tabs and build list as the Builds page: Solo, Dungeon and PvP tags, how much slower each build levels, and your active build marked.
- **Learn Next.** A button in the panel picks your build's next talents in order, one for each unspent point. They are only staged: click **Apply Changes** in the talent window to keep them, or **Undo**.
- **Closest build.** Already have talents and don't want to respec? The build lists mark the builds closest to your points: solo, dungeon and PvP while leveling; raid, farming and PvP at 60. Hover any build to see how many of your points fit it and which of its talents you'd miss without a respec. If your build is off track and another fits clearly better, the panel names it.
- **Flexible points.** Hover a talent your build doesn't take to see which points you can give up for it, cheapest first, with about what each costs your build in our model. Hover one it does take, now or later, to see what a point in it is worth. The panel lists the points you have that cost your build 2% or less. Solo, dungeon, healer and tank leveling builds only; talents our model has no number for, often utility, say "not measured".
- **Gear Judge's talent window (optional).** All three trees side by side, with your build's panel next to them. Click a talent to learn it, right-click to take it back, then **Apply Changes** or **Undo**. **Flex Points** marks in green the points you have that cost your build 2% or less. It's off by default: turn it on with **Use Gear Judge's talent window** on the Talent Builds page or **Try our window** on the panel, and your talent key opens it. **Usual window** takes you back.
- **DaylightUI.** The highlight and panel also work in DaylightUI's own talent window.
- **Minimap button and Home page.** The Gear Judge minimap button's tooltip shows your talent points to spend and the next talent, and the Home page has a card with your build's progress.
- **Talent Builds page.** A page in the Gear Judge window with three columns:
  - **Your class's builds:** pick **Max Level** (raid builds), **Leveling**, **Farming** or **PvP** at the top, and every build for it is listed, grouped under **Tank**, **Healer** and **DPS**. Tags under each name show **Solo**, **Dungeon** or **PvP**, **Fastest** for your class's fastest solo build, **Experimental** for builds that come only from our model, and how much slower the other solo builds level, plus each leveling build's number from our model at your level: kills per hour solo, DPS in dungeons, healing need covered for healers, pulls per hour for tanks, and a duel score for PvP. Your current build is marked **Active**.
  - **The build:** its spec icon, a bar showing how its points split between the three trees, what it's for and which stat weights it uses. For your active build, a progress bar shows how far along you are and the next talent with the level it's planned for.
  - **The talent order:** level by level, each talent with its icon and its tree's colour. Points you've spent are green, the next one gold, and the list scrolls to where you are.
- **Gear advice that follows your build.** Choosing a build tells Gear Judge which weight profile to use, from your first talent point to level 60. A Protection tank build gets tank weights right away, before its tank talents would normally switch you over.
- **Dual Specialization.** From level 40 each spec keeps its own build. The talent window highlight follows the Primary or Secondary tab you're viewing, and the Builds page lets you pick a build for either spec.
- **Every build is checked** against WoW Forever's current talent trees: one point per level from 10, tier requirements, talents that need another talent at full rank first (the arrows in the tree), minimum levels and maximum ranks. Every build can be learned in game in the order shown.

---

## Builds

Every talent tree has a **Solo Leveling** and a **Dungeon Leveling** build, searched on the game's current talents and spells. Each one starts in its own tree at level 10, so you never pay for a respec while leveling. One build switches trees on the way, Paladin's Retribution to Protection at 40 (free on your second talent spec), and the guide tells you when. Leveling builds are ranked by how fast they get you to 60 in Gear Judge's leveling models, checked against real combat logs where there are any.

Where a class has more than one solo build, the fastest is tagged **(Fastest)** and the others say how much slower they level. **(Experimental)** builds are what our model rates best, but nobody has tried them in game yet. Some trees also have slower builds for another weapon or play style (in *italics* below), for players who prefer them.

### Leveling

| Class | Solo Leveling | Dungeon Leveling |
|---|---|---|
| Warrior | **Arms (Fastest)**, Protection, Fury, *Fury (two-hander)* | Arms, Fury, Protection (tank) |
| Paladin | **Retribution (Fastest)**, Shockadin, Retribution to Protection, Protection | Retribution, Protection (tank), Holy (healer) |
| Rogue | ***Subtlety (swords)* (Fastest)**, Combat, Subtlety, Assassination, *Combat (swords)*, *Combat (daggers)*, *Assassination (daggers)* | Combat, Assassination, Subtlety, *Combat (swords or maces)*, *Assassination (swords)*, *Subtlety (swords)* |
| Hunter | **Marksmanship (Fastest)**, Beast Mastery, Survival, *melee versions of all three* | Beast Mastery, Marksmanship, Survival, *melee versions of all three* |
| Mage | **Frost: AoE Leveling (Fastest)**, Frost, Arcane, Fire | Arcane, Frost, Fire |
| Priest | **Shadow (Fastest)**, Shadow (No Shadowform) **(Experimental)**, Discipline, Holy | Shadow, Holy (healer), Discipline (healer) |
| Warlock | **Demonology (Fastest)**, Affliction, Destruction, *Demonology (Drain Life)*, *Affliction (Drain Life)* | Affliction, Demonology, Destruction |
| Shaman | **Elemental (Fastest)**, Enhancement, Restoration | Enhancement, Elemental, Restoration (healer), Tank (shield, to 30) |
| Druid | **Feral Cat (Fastest)**, Balance, Restoration | Cat, Balance, Restoration (healer), Bear (tank) |

### PvP Leveling (Experimental)

For open-world PvP while you level on a PvP realm. A duel simulation fights each build against all nine classes at every level from 10 to 59, with each class's real tools: heals that cost cast time and mana, stuns, fears, roots and silences with their real durations, cooldowns and diminishing returns from the game client, kiting, gap closers, spell pushback and pets. The opponents are tuned to real level-30 duel results (the wowforeverranked.com ladder and The Forever Open qualifier). Choosing one also switches Gear Judge to its PvP weights at every level. They're model-only, so they're all tagged **(Experimental)**; [see how each one does level by level](https://sharpiesgearjudge.web.app).

| Class | PvP Leveling |
|---|---|
| Warrior | Arms, Fury, Protection |
| Paladin | Retribution, Holy, Protection |
| Rogue | Assassination, Combat, Subtlety (all with swords) |
| Hunter | Beast Mastery, Marksmanship, Survival (all shooting) |
| Mage | Arcane, Fire, Frost, *Frost: AoE* |
| Priest | Shadow, Discipline, Holy |
| Warlock | Affliction, Demonology, Destruction |
| Shaman | Enhancement, Elemental |
| Druid | Feral (Cat Form), Balance, Restoration |

### Max Level and Farming

| Class | Max Level (Raid) | Farming |
|---|---|---|
| Warrior | Arms, Fury (dual wield), Fury (two-hander), Protection (tank) | |
| Paladin | Retribution, Holy (healer), four Protection tanks: Vanguard, Bulwark, Bastion, Arbiter | Protection: AoE Farming |
| Rogue | Combat (swords), Combat (daggers), Assassination (Mutilate) | |
| Hunter | Beast Mastery, Marksmanship, Survival | |
| Mage | Frost, Fire, Arcane | Frost: AoE Farming |
| Priest | Shadow, Holy (healer), Discipline (healer) | Shadow: Multi-DoT Farming |
| Warlock | Demonology (Demonic Pact), Affliction, Destruction | Demonology: AoE Farming |
| Shaman | Enhancement, Elemental, Restoration (healer) | |
| Druid | Cat, Balance, Restoration (healer), Bear (tank) | Balance: Hurricane Farming |

Raid builds were searched in the simulator on pre-raid best-in-slot gear and are **(Experimental)** until tried at 60.

The four **Paladin** raid tanks:
- **Vanguard (Raid):** the recommended raid tank: the most threat and the least damage taken in the simulator.
- **Bulwark (Long Fights):** cheaper seals, Judgements and Consecration for fights long enough to run Vanguard out of mana.
- **Bastion (Max Prot):** every Protection talent.
- **Arbiter (Holy Strike):** Judgement and Holy Strike focused.

### PvP builds (level 60)

For battlegrounds and world PvP at 60 (the **PvP** tab; the leveling ones above are under **Leveling**). Each one is a full talent order from 10 to 60, with the control and survival talents placed as early as the talent tree allows (most land by level 30). Picking a PvP build also switches Gear Judge to its PvP weights at every level: Stamina, armor and burst count for more, and hit stops at the player-vs-player caps. These builds come from the talent data and a PvP model, not a simulator, since there's no sim for fights against players.

| Class | PvP builds |
|---|---|
| Warrior | Arms (Mortal Strike) |
| Paladin | Retribution, Reck-Bomb (Reckoning stores up to 4 extra attacks for one big hit), Shockadin (Holy Shock) |
| Rogue | Hemorrhage (swords or maces), Cold Blood (daggers) |
| Hunter | Marksmanship Utility (Scatter Shot, traps, Deterrence) |
| Mage | Frost (Shatter, Ice Lance, Ice Block) |
| Priest | Shadow, Discipline Healer |
| Warlock | Soul Link, Nightfall / Conflagrate |
| Shaman | Elemental, Restoration Healer |
| Druid | Feral (Cat), Restoration Healer |

---

## Commands

| Command | What it does |
|---|---|
| `/sgjt` | Show the build panel |
| `/sgjt window` | Open or close Gear Judge's talent window |
| `/sgjt list` | List your class's builds, grouped the same way |
| `/sgjt set <name>` | Choose a build, e.g. `/sgjt set solo` or `/sgjt set bulwark` |
| `/sgjt closest` | Show the builds closest to the talents you already have |
| `/sgjt next` | Show the next talent to take |
| `/sgjt clear` | Stop following a build |
| `/sgjt link on/off` | Turn whether Gear Judge's weights follow the build on or off |
| `/sgjt remind on/off` | Turn the level-up reminders on or off |

You can also do all of this from the **Talent Builds** page in the Gear Judge window (`/sgj`).

---

## Good to know

- **Works in every WoW Forever language.** Build names, notes and talent names are translated into German, Spanish (Spain and Latin America), French, Brazilian Portuguese, Russian, Korean and Traditional Chinese, and talent names match what your game client shows.
- **Builds plan one point per level from 10.** If your character gets talent points earlier (such as from WoW Forever's Legacy Talented perk), keep following the build's order: the levels shown in game already count those extra points.
- **Your choices stay yours.** If you spend points outside the build, the plugin lists them and keeps guiding you through the rest.

---

## Feedback

Found a bug, think a build could be faster, or want a build for your playstyle? Come say hi on the **[Discord](https://discord.gg/aYmhmtGxYs)**.
