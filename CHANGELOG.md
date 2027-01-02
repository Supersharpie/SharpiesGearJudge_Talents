# Sharpie's Gear Judge [Talents] - Version History

## 🚀 v1.6.4

### 🐛 Fixes (WoW Forever)
- **Dual spec:** talent levels and Flex Points costs are now right when you look at your other spec.
- **Gear scores:** they now update right away when you change your build, also for your other spec.
- **`/sgjt`:** opening the panel no longer turns **Panel beside the talent window** back on.
- **Korean:** Paladin Protection builds now use the Paladin name for Protection.

## 🚀 v1.6.3

### ✨ New (WoW Forever)
- **What future talents are worth:** hover a talent your build takes later to see about what a point in it is worth, and from which level. If another talent in your build needs it, it says that too.

### 🐛 Fixes (WoW Forever)
- **Flex Points:** a talent another one needs full, like Arcane Concentration for Arcane Meditation, is no longer marked as a cheap point to move while you have that other talent or your build takes it later. Its tooltip now says which talent needs it.

## 🚀 v1.6.2

### 🔧 Mage builds (WoW Forever, December 22 changes)
- **Frost: AoE Leveling:** new talent order without Improved Frostbolt, since Arcane Missiles are the better single-target spell early on. About 2% faster to 60 in quest gear in our model.
- **Frost: AoE PvP Leveling:** new talent order, now 43 Frost / 5 Fire / 3 Arcane. About 3% faster in quest gear.
- **Arcane: Raid:** 31 Arcane / 17 Fire / 3 Frost with Accelerant. About 2% more damage.
- **Fire: Solo Leveling:** new talent order that finishes Fire first and takes the Frost points from 43, since Ice Lance and Fire Blast share a cooldown. About 3% faster to 60 in quest gear.
- **Fire: PvP Leveling:** same idea, now 31 Fire / 20 Frost with Ice Block as the last point and no Impact. About 3% faster in quest gear.
- "% slower to 60" is measured again for the Mage solo builds: Frost 53%, Arcane 54%, Fire 77%. The other Mage leveling build numbers and Flex Points are measured again too.

### 🐛 Fixes (WoW Forever)
- **Build panel size:** the panel beside the talent window now grows and shrinks with it, text and all, when you scale the talent window with BlizzMove or a similar addon.
- **Gear Judge's talent window:** scroll the mouse wheel over it to make it bigger or smaller; the build panel follows. Like Gear Judge's main window, it starts at normal size each session.

## 🚀 v1.6.1

### 🐛 Fixes (WoW Forever)
- **Talented (Legacy perk):** its early talent points count now. Flex Points, talent tooltips and the level shown for each talent follow the points you have, so a level 12 with 5/5 Talented sees a number for Mental Dexterity instead of "Measured from level 15+".

## 🚀 v1.6.0

### ✨ New (WoW Forever)
- **Gear Judge's own talent window (off by default):** all three trees side by side, with your build's panel next to them. Click a talent to learn it and right-click to take it back, then **Apply Changes** or **Undo**. Turn it on with **Use Gear Judge's talent window** on the Talent Builds page or **Try our window** on the panel, and your talent key opens it. **Usual window** takes you back. Also: `/sgjt window`.
- **Flex Points:** a button in that window that marks in green the points you have that cost your build 2% or less, with what each costs: the easiest to move if you want a utility talent instead.
- **New panel beside the talent window:** talent icons, a progress bar, clear sections and the build's notes a sentence at a time, with its talents highlighted. Suggested builds are cards: click one to use it.
- Progress now counts every point of the build you have, in any order, and the next talents show the level you'll really get them.
- **Closest build:** already have talents and don't want to respec? The closest solo, dungeon and PvP builds to your points are marked **Closest** in the build lists and named in the panel when you have no build (raid, farming and PvP builds at 60). Hover any build to see how many of your points fit it and what you'd miss without a respec. Also: `/sgjt closest`.
- **Flexible points:** want a talent your build doesn't take? Hover it in the talent window to see which points you can give up for it, cheapest first, and about what each costs your build. Only swaps the talent tree allows are listed.
- Hover a talent your build does take to see about what one point in it is worth. The panel beside the window lists points you have that cost the build 2% or less.
- Works for the solo, dungeon, healer and tank leveling builds. Talents our model has no number for at your level (often utility, such as Bestial Swiftness) say "not measured".

## 🚀 v1.5.3

### 🔧 Builds (WoW Forever)
- Mage: new AoE Leveling build, about 4% faster to 60 in our model. Improved Frost Nova at 15-16 and Improved Blizzard at 20-22. Pull 3-4 mobs of level 17 or lower with Frost Nova, Flamestrike and Arcane Explosion from 16, then Blizzard packs from 22 (25 in quest gear): about 3 mobs, 4 from 25, 5 from 33 and 6 from 40, one fewer in quest gear. It now takes Ice Lance, Fingers of Frost and all of Ice Shards.
- Hunter: Marksmanship: Solo Leveling takes Ranged Weapon Specialization at 35-39, all of Improved Tracking and Sniper Shot, with fewer pet talents (no Ferocity or Spirit Bond). About 1% faster to 60.
- Rogue: Subtlety: Solo Leveling gets Premeditation at 20 and Hemorrhage at 30, all of Aggression and Composure, and drops Riposte. About 0.5% faster to 60.
- Druid: Balance: PvP Leveling keeps its talents but takes Moonkin Form at 40 (was 53), with the Restoration points after it. About 1% faster to 60.
- Rogue: Assassination: PvP Leveling keeps its talents but takes Aggression and Flawless Execution earlier, with Blade Flurry at 59. About 1% faster to 60.
- Hunter: Marksmanship: PvP Leveling takes the same talents as the new solo build: Ranged Weapon Specialization at 36-40, all of Improved Tracking and Sniper Shot, with fewer pet talents (no Ferocity or Spirit Bond). About 1% faster to 60.
- Hunter: Beast Mastery: Solo Leveling keeps its talents but takes Careful Aim earlier, all of it by 46 (was 55). About 0.3% faster to 60.
- Rogue: Subtlety: Sword Dungeon keeps its talents but takes Hemorrhage at 31 (was 38) and Combat after it. About 2.5% better overall: slower at 15-25, much faster at 26-37.
- Discipline: PvP Leveling now takes Improved Mana Burn: Mana Burn on healers from 24 and Dispel Magic on big shields, now that both are in the duel model. The build is a little faster.

### 🔧 Build list (WoW Forever)
- The solo, dungeon and duel numbers are measured again on updated leveling gear. Duels now count Mana Burn (Priest) and Recklessness (Warrior).
- "% slower to 60" is measured again for the Mage solo builds on corrected Mage health and AoE pulls (Frost 52%, Arcane 60%, Fire 71%), the Warlock solo builds (Affliction 8%, Demonology Drain Life 13%, Destruction 20%), the Hunter solo builds (Beast Mastery 4%, Survival 8%, and in melee Survival 10%, Beast Mastery 14%, Marksmanship 19%), Rogue Combat with daggers (14%) and the Paladin solo builds (Shockadin 5%, Retribution to Protection 8%, Protection 15%).
- The Raid (60) column now reads Tier 1: raid weights go from a fresh level 60 through pre-raid to Tier 1 (Gear Judge 3.14.0).
- Build descriptions corrected: the gap to shooting in the three Hunter melee dungeon builds (Beast Mastery 27%, Marksmanship 44%, Survival 29%), talent levels in Feral: PvP Leveling and PvP: Hemorrhage, and Combat: Daggers (Raid) in Tier 1 gear.

## 🚀 v1.5.2

### 🔧 December 15 class update (WoW Forever)
- Searched again after the December 15 class changes. New talent orders, each faster in both quest-reward and best gear:
  - Warrior: Arms: Solo Leveling and Arms: PvP Leveling take Mortal Strike at 40 and move Impale, Improved Slam and Cruelty. Arms: Dungeon Leveling takes Mortal Strike at 44 (was 59). Fury: Solo Leveling and Fury: PvP Leveling take Spearing Strike in place of Improved Execute. Fury: Two-Hander Solo takes Reckless Swings in place of a second Improved Berserker Rage point.
  - Paladin: Holy: Dungeon Leveling gets Holy Shock at 30 (was 38) and Infusion of Light, Holy Conduit and Boundless Light earlier, with Deflection at 60.
  - Priest: Discipline: Solo Leveling takes Improved Power Word: Shield and Soul Warding about 20 levels earlier and Power in Light at 60. Discipline: Dungeon Leveling takes Soul Warding at 27 (was 52) and Penance at 30.
  - Shaman: Restoration: Dungeon Leveling takes Improved Healing Wave at 18-19 and no longer takes Improved Reincarnation.
- Level 60:
  - Holy: Raid takes Benediction, Conviction and Light's Vigil in place of Divine Strength (about 8% more healing).
  - PvP: Arms (Mortal Strike) takes Weaponmaster, Improved Slam and Enrage in place of Improved Heroic Strike, Booming Voice and Iron Will.
  - PvP: Shockadin takes Improved Righteous Fury and Stoicism in place of Toughness and Shield Specialization.
- The Protection Warrior builds, PvP: Discipline, PvP: Restoration and Protection: Raid keep their orders.

### 🔧 Build list (WoW Forever)
- "Fastest to 60" and "% slower to 60" are measured again for Warrior and Priest. Arms: Solo Leveling is now the fastest Warrior solo build; Protection: Solo Leveling is about 8% slower.
- Kills/h, duel and healing numbers are measured again for Warrior, Paladin, Priest and Shaman.
- Build descriptions rewritten for the new orders and the December 15 changes, in every language. Retribution: Dungeon Leveling, Shadow: Dungeon Leveling, Restoration: Dungeon Leveling and PvP: Arms also give their real tree splits now.

## 🚀 v1.5.1

### 🔧 Warlock (WoW Forever)
- Searched again after the December 11 hotfix (Drain Life, Health Funnel and Healthstones). New talent orders, each faster in both quest-reward and best gear:
  - Affliction: Solo Leveling takes two Unholy Power points in place of two Demonic Embrace points.
  - Demonology: Solo Leveling takes a fifth Suppression point and a fourth Demonic Embrace point in place of a Fel Vitality point and a Pandemic point.
  - Destruction: PvP Leveling has a new order, about 1% faster to 60. It no longer takes Improved Sayaad.
- Every other Warlock build stays as it is. Destruction: Solo Leveling keeps its order, because the faster one drops Ruin.

### 🔧 Build list (WoW Forever)
- "Fastest to 60", "% slower to 60" and kills/h are measured again for Hunter, Mage and Warlock after the December 11 hotfix, and the duel numbers of the Priest PvP Leveling builds after its Power Word: Shield change.

### 🐛 Fixes
- Build descriptions corrected: Beast Mastery: Solo Leveling now gives its real tree split (25 / 22 / 4), PvP: Cold Blood Daggers its real split and talents, and PvP: Elemental no longer names Lava Burst or Improved Ghost Wolf, which aren't in the game.

## 🚀 v1.5.0

### ✨ New
- The Gear Judge minimap button's tooltip shows your talent points to spend and your build's next talent (needs core 3.12.0).
- A **Talent Builds** card on the Gear Judge Home page, with your build's tree icon and a progress bar: your build, how far along you are, the next talent and points to spend, or a nudge to pick a build (needs core 3.12.0).

### 🐛 Fixes
- Talent Builds page: a long build description no longer pushes Progress and Clear Build over the settings. It now scrolls.

## 🚀 v1.4.17

### 🔧 Hunter and Warlock (WoW Forever)
- Searched again after the December 8-10 hotfix (pet auto attacks deal 17% less). New talent orders, each faster in both quest-reward and best gear:
  - Marksmanship: Solo Leveling takes Barrage in place of Improved Arcane Shot and two Improved Tracking points.
  - Marksmanship: PvP Leveling takes Barrage and a point of Ranged Weapon Specialization in place of Improved Arcane Shot and three Improved Tracking points.
  - Marksmanship: Melee Solo: a slightly different order.
  - Affliction: Solo Leveling takes Demonic Embrace and a fourth Improved Corruption point in place of Unholy Power (the pet hits less) and a Molten Skin point.
  - Demonology: Solo Leveling takes a third Fel Vitality point in place of a Demonic Embrace point.
- Every other Hunter and Warlock build stays as it is.

### 🐛 Fixes
- The build list now says what its tags measure: "Fastest to 60" and "% slower to 60" are the whole climb from 10 to 60, and the kills/h (or DPS, duel score) after them is "now", at your level only. Hover a build for the details. A build can be ahead at your level and still be slower to 60.

## 🚀 v1.4.16

### 🔧 December 7 Class Tuning (WoW Forever)
- Druid, Paladin, Priest, Rogue and Shaman builds searched again after the December 7 tuning. New talent orders for 19 builds, each faster in both quest-reward and best gear:
  - Rogue solo: Combat (Setup in place of Lightning Reflexes), Combat Sword, Combat Dagger (Cold Blood, Lethality and Remorseless Attacks in place of Setup), Assassination (one more point of Vile Poisons), Assassination Dagger and Subtlety Sword.
  - Rogue dungeon: Combat, Combat Sword or Mace, Assassination (about 2% faster), Assassination Sword and Subtlety (about 3% faster, a third point of Aggression).
  - Rogue: Combat: PvP Leveling takes Cold Blood and Lethality.
  - Shaman: Enhancement and Elemental solo, dungeon and PvP leveling. Elemental: Solo Leveling (about 3% faster, Elemental Devastation in place of Reverberation) is now the fastest Shaman solo build; Enhancement is about 7% slower.
  - Paladin: Protection: Dungeon Leveling takes Precision in place of Divine Intellect.
- The "% slower" in the solo summaries is measured again for Rogue, Priest, Paladin and Shaman.
- Druid and Priest builds, and the other Paladin builds, stay as they are.
- Four level 60 PvP builds are back after the talent tree changes: Rogue Hemorrhage and Cold Blood Daggers, Elemental Shaman and Arms Warrior.

## 🚀 v1.4.15

### 🔧 Hunter (WoW Forever)
- Searched again after the December 4 hotfix. New talent orders, each faster in both quest-reward and best gear:
  - Survival: Solo Leveling takes Predator's Edge at 42-45 and Savage Strikes in place of Deflection.
  - Marksmanship: Melee Solo (Summon Hawk at 43, was 41) and Marksmanship: Melee Dungeon (Rapid Killing earlier).
  - Beast Mastery: Dungeon Leveling (Efficiency at 37-41, before Careful Aim).
  - Marksmanship and Survival: Dungeon Leveling no longer take Lone Wolf (15% after the hotfix): keep your pet out. Marksmanship takes two more Mortal Shots points instead.
- Survival: Raid takes three points of Improved Stings and a point of Deadly Aspects in place of a point of Efficiency and three of Mortal Shots (about 0.5% more damage). Beast Mastery and Marksmanship: Raid stay as they are.
- Dungeon summaries: Volley on a pack whenever it is ready (30 s cooldown since the hotfix). The "% slower" in the melee and solo summaries is measured again: in melee for dungeons, Beast Mastery is about 23% slower than shooting (the fastest melee Hunter in groups), Marksmanship 50% and Survival 32%.
- PvP leveling builds searched again on leveling gear without caster items. Beast Mastery: PvP Leveling takes Intimidation at 30 and Bestial Discipline at 31-32 (slightly faster). Marksmanship and Survival stay as they are.

### 🔧 Farming Builds (WoW Forever)
- Paladin Protection: AoE Farming searched again after the December 1 hotfix: Precision and a fifth point of Divine Intellect in place of two Toughness points (slightly faster).
- Mage Frost: AoE Farming searched again: Arctic Reach and Arcane Resilience in place of Winter's Chill, Wand Specialization and a point of Improved Channeling (about 1% faster), with Fingers of Frost as the last points. Its summary now says Intellect and Mp5 matter most.
- The Priest, Warlock and Druid farming builds stay as they are.

## 🚀 v1.4.14

### 🔧 Dungeon Builds (WoW Forever)
- Searched again after the December 1 hotfix. New talent orders for 23 dungeon builds, each faster in both quest-reward and best gear:
  - Warrior: Arms (about 1.6% faster, Cruelty earlier at 36-40) and Protection (Shield Slam at 40, was 45).
  - Rogue: Combat daggers (about 1.5% faster), Combat swords (about 2% faster, Assassination instead of Subtlety from 41) and Assassination swords.
  - Hunter: Beast Mastery, Marksmanship and their melee versions, and Survival melee.
  - Mage: Frost, Arcane and Fire. Warlock: Affliction and Destruction (Conflagrate at 36, was 45).
  - Paladin: Retribution and Protection. Shaman: Elemental, Enhancement and Restoration.
  - Druid: Balance, Bear and Restoration (Wild Growth stays at 60).

### 🔧 PvP Leveling Builds (WoW Forever)
- Searched again after the December 1 hotfix. New talent orders for 9 PvP leveling builds, each faster in both quest-reward and best gear:
  - Hunter: Beast Mastery. Mage: Fire and Frost (Winter's Chill and Improved Cone of Cold from 51 instead of Arcane).
  - Warlock: Destruction (Shadowburn at 20 and Conflagrate at 25, were 37 and 44).
  - Paladin: Holy (Holy Shock at 43, was 47) and Protection. Shaman: Enhancement (all of Maelstrom Weapon and Rage of the Farseer).
  - Druid: Feral and Restoration.

### 🔧 Hunter (WoW Forever)
- Solo and dungeon builds searched again on leveling gear without caster items (Spell Power doesn't help Hunters). Two get slightly faster talent orders: Beast Mastery: Solo Leveling (Pathfinding before Unleashed Fury, Improved Stings and Efficiency earlier) and Marksmanship: Melee Dungeon (Barrage at 57). The rest stay as they are.

## 🚀 v1.4.13

### 🔧 Leveling Builds (WoW Forever)
- Searched again after the December 1 hotfix (more health from Stamina, stronger food and drinks, harder-hitting outdoor mobs). New talent orders for 20 builds, each faster in both quest-reward and best gear:
  - Druid: Balance: Solo Leveling.
  - Hunter: Beast Mastery, Survival and Marksmanship: Melee Solo.
  - Paladin: Protection, Shockadin and Retribution to Protection (its Protection half).
  - Priest: Shadow, Discipline and Holy: Solo Leveling, Shadow and Holy: PvP Leveling, and Discipline: Dungeon Leveling.
  - Rogue: Assassination: Solo Leveling, Assassination: Dagger Solo (about 6% faster, Mutilate from 40) and Subtlety: Sword Solo.
  - Shaman: Elemental and Restoration: Solo Leveling (both take Restoration's mana talents late).
  - Warlock: Affliction: Solo Leveling. Warrior: Fury: Two-Hander Solo.
- The "% slower than the fastest" figures on the solo builds are measured again.
- Paladin: Retribution: Solo Leveling is now the fastest Paladin solo build in dungeon gear too. Retribution to Protection is about 5% slower (was 3%) and no longer about 1% faster in dungeon gear.

## 🚀 v1.4.12

### 🔧 Farm Builds (WoW Forever)
- The five farming builds are searched again on the new farm model, with new leveling orders. Frost: AoE Farming takes Fingers of Frost and Arcane cost talents; Protection: AoE Farming starts in Protection; Shadow: Multi-DoT Farming takes more Spirit Tap.
- Balance: Hurricane Farming is back in the build list: the November 26 hotfix renamed Improved Wrath and Improved Moonfire, removed Moonfury and cut Improved Starfire to 2 ranks, which made the build invalid; those points are replaced.

### 🔧 Shaman Builds (WoW Forever)
- Tank: AoE Farming is removed with its farming profile. Tank: Dungeon Leveling now leads to Enhancement: Raid at 60 (it led to the farming profile).

## 🚀 v1.4.11

### 🔧 Raid Builds (WoW Forever)
- All 29 raid builds are searched again on the updated simulator, the current talent trees and the new pre-raid gear. Rotation fixes: Fire casts Fireball, Combat Rogues use Shank, Dagger Rogues use Backstab and Balance follows Eclipse. A deeper search (several points at once, from more than one starting build) settled the hardest 8.
- Back after the November talent reworks: Arms: Raid, Fury: Dual Wield (Raid), Fury: Two-Hander (Raid), Combat: Raid, Combat: Daggers (Raid), Assassination: Mutilate (Raid), Elemental: Raid and Balance: Raid.
- New orders for Beast Mastery: Raid and Marksmanship: Raid (Improved Stings) and Protection: Vanguard (Raid) (Swift Judgement). Biggest gains in the simulator: Combat swords 30%, Mutilate 26%, Combat daggers 10%, Balance 6%.
- Notes rewritten for the changed builds; their Tier 1 advice is gone until Tier 1 is checked.

### 🔧 Hunter Builds (WoW Forever)
- Survival: Melee Weave (Raid) is removed. It was a theorycraft build (strong only with perfect play in the simulator) and used the Survival raid weights.

### 🐛 Fixed
- The build you picked on a character saved while the game gave no realm name moves to the real realm once it's known (needs Gear Judge 3.9.4).

## 🚀 v1.4.10

### 🔧 Mage Builds (WoW Forever)
- The AoE model is reworked: Permafrost's slow follows its points, Frost Nova and Blink are timed per cooldown (resists included), Ice Barrier counts in full, Cone of Cold is a choice with its mana cost, Ice Block saves 3 in 4 pulls that would kill you, and the model pulls mobs 1-3 levels below you when that levels faster.
- Frost: AoE Leveling (8-10% faster) and Frost: AoE PvP Leveling (6-8% faster) take their points in a better order: Permafrost before Improved Blizzard at 20-22, Ice Block at 25. The solo AoE build skips Ice Lance.
- Frost: AoE Leveling's notes now say Arcane Missiles on single mobs at 10-15 and 19, with optional Flamestrike pulls on lower-level mobs at 16-18.
- Arcane: AoE Leveling and Arcane: AoE PvP Leveling are retired: still about 47% slower than Frost: AoE Leveling.
- The single-target solo builds now read about 103% (Frost), 113% (Arcane) and 131% (Fire) slower than Frost: AoE Leveling.

## 🚀 v1.4.9

### 🔧 Druid Builds (WoW Forever, November 25 hotfix)
- The hotfix reworked Balance: Improved Wrath is now Starlight Wrath (it also speeds up Starfire), Improved Moonfire is now Moon and Stars (Starfire can't be pushed back), Improved Starfire has 2 points and only its stun, and Moonfury is gone (Dreamstate replaces it). Builds with 3 or more points in Improved Starfire had their talents reset.
- Searched again on the updated Balance model: Balance solo (now about 39% slower than Feral, was 44%), Balance dungeon, Balance PvP, Restoration solo (47%, was 54%) and Restoration PvP. Restoration dungeon only needed the Starlight Wrath rename.
- Balance: Raid and Balance: Hurricane Farming are hidden until the level-60 and farming passes.
- Starlight Wrath and Moon and Stars show in English until the game client has translations for them.

### 🔧 Hunter Builds (WoW Forever, November 25 hotfix)
- The Hawk's +5% crit is in. Every build that uses the Hawk was searched again; two take their points in a better order on both gear sets: Marksmanship: Melee Dungeon (Deadly Aspects before Improved Tracking, Summon Hawk at 41) and Beast Mastery: Dungeon Leveling (a different finish at 54-60). The other Hawk builds keep their order.

## 🚀 v1.4.8

### 🔧 PvP Leveling Builds (WoW Forever)
- Every PvP leveling build was searched again, judged on total leveling time: questing plus the world fights you run into, against opponents in the same leveling gear. 24 builds are faster in quest and in best gear: Shaman 16-18%, Hunter 7-10%, Rogue 2-6%, Arcane AoE about 5%, Warlock 0.4-2.4%, the other Mage builds 0.4-2.4%, Warrior 0.2-2%, Druid and Holy Paladin/Priest 0.1-0.3%.
- Retribution and Protection Paladin, Discipline and Shadow Priest keep their builds (the new orders were only a tie or faster in one gear set).
- Restoration Shaman PvP Leveling is removed: its search kept landing on an even three-tree split, not a real Restoration build.
- Notes rewritten for the new orders, and each PvP build's duel score refreshed.

### 🔧 Solo Leveling Builds (WoW Forever)
- Frost: AoE Leveling note fixed: until 24 you fight one or two mobs at a time (Arcane Missiles at 10-13 and 16-19, Frostbolt at 14-15 and 20-23); Blizzard pulls start at 24 with all 3 points of Improved Blizzard (was 22), with pack sizes and Cone of Cold from 26. The talent order is unchanged.

## 🚀 v1.4.7

### 🐛 Fixed
- The level-up reminder no longer prints the next talent twice.

## 🚀 v1.4.6

### 🔧 Solo Leveling Builds (WoW Forever)
- 22 solo builds searched again after model fixes (Mage AoE pulls with Blink and a check on how likely a pull kills you, Frostbite left out, Nightfall, Insect Swarm, Heart of the Wild) and a search that keeps more tree splits. Each is faster in quest and in best gear.
- Fury two-hander about 4% faster: deep Fury first, Death Wish at 30 and Bloodthirst at 40. Arcane AoE 3.5-4%, Protection Warrior and Demonology about 2%, Beast Mastery shooting about 2% (it now stops at Spirit Bond and takes Marksmanship points), Fury dual-wield and Demonology Drain 1.3-1.5%, Frost AoE 0.5-2%, the others 0.1-1%.
- Notes rewritten for the new orders, with each note's "% slower than the fastest" updated: the Mage single-target builds are further behind Frost AoE, and Retribution is now the fastest Paladin solo build in quest gear.

### 🐛 Fixed
- Korean and Traditional Chinese: Gear Judge's Spell Impact shows its own word for DPS (the Talents role filter's "DPS" replaced it). The role label is now translated in every language.

## 🚀 v1.4.5

### 🔧 Retribution Dungeon Build (WoW Forever)
- Searched again on a dungeon model checked against 20 logged Ret Paladins: always a two-hander, mana over a run of pulls, Seal of Command at 7 procs a minute. About 1.9% faster in quest and in dungeon gear.
- The note now says Blessing of Wisdom (Might before 14), Consecration on most packs and only now and then on bosses, and which points only open the next row.

### 🔧 Dungeon DPS Builds (WoW Forever)
- Six dungeon builds were searched again on dungeon models checked against logs (Rain of Fire and Hellfire on packs, Shadow Word: Pain on every pack mob, Hurricane share, Enhancement mana). Each is faster in quest gear and in dungeon gear.
- Affliction about 4% faster: Affliction 33 / Demonology 18 with Wrack at 40 (was Affliction / Destruction).
- Shadow Priest about 2-3%: Shadowform at 40, then Discipline for mana.
- Balance 1.5-3.5%: Insect Swarm at 25 and Vengeance before Eclipse.
- Demonology 0.5%: Improved Corruption 3 instead of Grim Reach. Enhancement 0.5%: Tidal Focus and Mindfulness for mana. Destruction 0.3%.
- The notes say when to use Rain of Fire and Hellfire on packs.
- Hunter (ranged) dungeon builds were searched again after fixing the Hunter dungeon model from 40 logged Hunters: Multi-Shot hits about 2.6 mobs a pack (it counted 1.2), Explosive Trap 2.6, and Volley stops Auto Shot while you channel it. Beast Mastery about 2.5-3.3% faster, Survival 2-2.6% (now with Clever Traps, Resourcefulness and Lone Wolf at 44), Marksmanship 0.9% (Lone Wolf at 40).
- The Hunter notes say when to use Multi-Shot, Explosive Trap and Volley, and for Lone Wolf builds to dismiss the pet for trash and call it back for bosses.
- Cat dungeon build searched again after fixing the Cat dungeon model from logged Feral Druids: Rip and Rake no longer tick after a trash mob dies (logged trash Rips got about half their ticks). About 0.5% faster: Predatory Discipline at 31, Genesis at 55-59 instead of Natural Reaction and Reflection.
- The Cat note says to Rip bosses and finish trash with Ferocious Bite from 32.

### 🐛 Fixed
- A leveling build's page and Gear Judge's profile name show the build's own name for its leveling weights (a Marksmanship build said "Beast Mastery: Solo Leveling").
- "Panel beside the talent window" no longer unticks itself. The panel's X now hides it until you open the talent window again; untick the box to turn it off.

## 🚀 v1.4.4

### 🔧 Dungeon Tank Builds (WoW Forever)
- All four dungeon tank builds were searched again on the tank model checked against dungeon logs. Each is faster in quest gear and in dungeon gear.
- Protection Paladin about 0.7% faster: Divine Intellect early, more Toughness and Benediction, Holy Shield still at 30. Its note now says Blessing of Wisdom and Retribution Aura nearly all the way.
- Protection Warrior 0.15%: Last Stand at 20, Shield Slam at 45, Impale instead of Cruelty.
- Bear 0.05%: all Feral past Restoration, with Lacerate at 32 and Rend and Tear instead of Balance.
- Shaman tank 0.1%: Ancestral Knowledge first; the build still ends at 30.

### 🐛 Fixes
- WoW Forever: your build choice no longer looks reset on logins where the game gives no realm name (needs Gear Judge 3.7.0).

## 🚀 v1.4.3

### 🔧 Dungeon Healer Builds (WoW Forever)
- All five dungeon healer builds were searched again on a healer model checked against dungeon logs: real overheal for each spell, Oath of Light, Water Shield, Riptide, Bloom, Swiftmend, Prayer of Mending, how often healers get hit, and the tank damage spikes a fast heal can save.
- Restoration Shaman about 4.5% faster (no Elemental damage points; Ancestral Healing and Totemic Focus), Holy Priest 4% (Inspiration, Prayer of Mending), Restoration Druid 1.5% (Wild Growth at 60; take it from 40 if your group takes a lot of party damage), Holy Paladin 1.4% (Spiritual Focus with Concentration Aura, Divine Intellect 5/5), Discipline 0.9%.
- Damage talents now only fill points a healer can't spend on anything better.

## 🚀 v1.4.2

### 🔧 Mage PvP Leveling Builds (WoW Forever)
- Mage PvP leveling builds are judged by your total leveling time, as the Paladin, Warrior, Priest and Druid ones are: questing plus the time random world fights cost you.
- Frost, Arcane and Fire quest single target (one or two mobs at a time) and take nearly their solo talents: 5-8% faster. They win fewer world fights (Fire the most) but level faster.
- New: Frost: AoE PvP Leveling and Arcane: AoE PvP Leveling, for players who pull packs. They take the solo AoE talents; Frost AoE is the fastest Mage PvP build by far.

### 🔧 Arcane: AoE Leveling (WoW Forever)
- New talent order, about 6% faster: Arcane Resilience and Improved Channeling early, Frost from 29 with Permafrost before Improved Blizzard. It is now about 35% slower than Frost: AoE Leveling (was 44%).

### 🔧 Warlock PvP Leveling Builds (WoW Forever)
- Warlock PvP leveling builds are judged by your total leveling time, questing plus the time random world fights cost you, with the Succubus out.
- Affliction and Demonology now take their solo talents, and Destruction gets a new order: 8-12% faster. They win a few fewer world fights (Destruction the most) but level faster.

## 🚀 v1.4.1

### 🐛 Fixes
- Priest Shadow and Discipline build notes showed Dark Inspiration in English on non-English clients. They now use the talent name in your language.

### 🔧 Druid PvP Leveling Builds (WoW Forever)
- Druid PvP leveling builds are judged by your total leveling time, as the Paladin, Warrior and Priest ones are: questing alone plus the time random world fights cost you.
- Feral now fights in Cat Form from 20 (it wins more world fights than Bear Form) and takes the solo Feral talents: about 10% faster. Balance takes the solo Balance talents (about 4% faster) and Restoration nearly its solo talents (about 9% faster). Balance and Restoration win a few fewer world fights but level faster.

## 🚀 v1.4.0

### ✨ Learn Next (WoW Forever)
- New Learn Next button in the build panel beside the talent window: it picks your build's next talents in order, one for each unspent point. They are only staged: click Apply Changes in the talent window to keep them, or Undo. It works in the game's window and in DaylightUI's, and is off in combat or on a spec that isn't active.

### 🐛 Fixes
- Paladin PvP leveling builds showed a duel score of about 130 by level (it should be about 1-2, like the other classes). They now show their real duel score.

### 🔧 Warrior PvP Leveling Builds (WoW Forever)
- Warrior PvP leveling builds are now judged by your total leveling time, as Paladin's are: questing alone plus the time random world fights cost you (deaths, fight time, eating back up).
- Arms, Fury and Protection now take nearly their solo talents, with the PvP ones late. Arms is about 7% faster, Fury and Protection about 3%. Protection wins a few fewer world fights (Improved Shield Bash and Iron Will are gone) but levels faster.

### 🔧 Priest PvP Leveling Builds (WoW Forever)
- Priest PvP leveling builds are judged the same way: questing alone plus the time random world fights cost you. World fights now count Contingency Plan.
- Shadow now takes the solo Shadow talents, and Discipline and Holy nearly theirs. Shadow is about 13% faster, Discipline about 12% and Holy about 9%. Holy wins a few fewer world fights but levels faster.

## 🚀 v1.3.8

### 🔧 Dungeon Builds Re-checked (WoW Forever)
- All 35 dungeon, tank and healer builds were searched again on the updated leveling gear (latest Forever item changes), in quest-reward gear and checked in dungeon gear.
- Druid Restoration takes Swiftmend at 29 (was 40) and Genesis at 33-37, then Moonglow and Nature's Splendor before Improved Regrowth: about 0.4% more healing.
- Shaman Restoration takes Totemic Focus at 18-23, Mana Tide Totem at 25 and Healing Way at 30, with Thundering Strikes moved to 40-44: up to 0.6% more healing.
- Hunter Survival shooting and Warlock Affliction got slightly faster orders from the late 40s (under 0.1%).
- The other builds keep their orders.

## 🚀 v1.3.7

### 🔧 Solo Leveling Builds Re-checked (WoW Forever)
- Solo builds for the melee classes were searched again now that the models count expertise, then all nine classes once more on the updated leveling gear (latest Forever item changes), and checked in quest-reward and dungeon gear.
- Warrior: Fury with a two-hander now mixes Fury and Arms and skips Bloodthirst (about 0.8% faster). Arms and Protection got slightly faster orders (up to 0.5%).
- Paladin: Protection, and the Protection half of Retribution to Protection, take Benediction at 41-45 and more Toughness (about 1% and 0.3% faster). Retribution takes Sanctified Judgement at 17-19, and Retribution and Holy got slightly faster orders (up to 0.3%).
- Rogue: Assassination, Combat with daggers and Combat with swords got slightly faster orders (up to 0.4%).
- Hunter: all three shooting builds and Survival melee got slightly faster orders (about 0.2%).
- Druid Feral and Shaman Enhancement got slightly faster orders (0.1% or less).
- Mage Frost and Fire, Druid Balance, Priest Discipline, Shaman Elemental, Warlock Affliction (Drain Life) and Destruction, and Rogue Assassination with swords got slightly faster orders (0.1% or less).

### 🌐 Talent Names (Korean, Latin American Spanish)
- Korean: Starfire, Moonfire, Improved Starfire and Improved Moonfire now use the game's own names (별빛섬광, 달빛섬광).
- Latin American Spanish: Nature's Splendor is written the same way in every note.

### 🔧 Paladin PvP Leveling Builds (WoW Forever)
- PvP leveling builds are now judged by your total leveling time: questing alone plus the time random world fights cost you (deaths, fight time, eating back up), with fight rates from real Forever PvP realms.
- Retribution now takes almost the solo talents, about 10% faster. Holy quests like Retribution and fights with Holy Shock, about 12% faster. Protection keeps the solo tank talents to 40, then Retribution damage, about 7% faster.

## 🚀 v1.3.6

### 🔧 Dungeon Tank Builds (WoW Forever)
- All four dungeon tank builds were searched again in their own tank gear, with how often tanks die and how much group damage hits other mobs in a pack taken from real Forever logs. Warrior, Paladin, Bear and Shaman all got faster orders (see each class below).

### 🔧 Warlock Dungeon Builds (WoW Forever)
- Dungeon builds re-searched with a mana budget in groups: Life Tap while walking to the next pull, then eat or drink it back yourself. Mana is now the limit, so Affliction and Destruction take Improved Life Tap and Cataclysm early, for about 5% more damage. Demonology keeps its order.

### 🔧 Mage Dungeon Builds (WoW Forever)
- Dungeon builds re-checked in quest-reward gear and dungeon gear, with Arcane Intellect and Mage Armor. All three keep their orders; the search found nothing better.

### 🔧 Hunter Dungeon Builds (WoW Forever)
- Dungeon builds re-searched in quest-reward gear and checked in dungeon gear.
- Beast Mastery shooting takes Careful Aim and Trueshot Aura in the 50s (0.3% faster). Survival shooting and Survival melee got small reshuffles.
- Marksmanship shooting keeps its order: the new one was faster in quest gear but slower in dungeon gear. The other two melee builds keep theirs too.

### 🔧 Rogue Dungeon Builds (WoW Forever)
- Dungeon builds re-searched in quest-reward gear and checked in dungeon gear.
- Assassination with swords, Combat with swords and Subtlety with daggers got slightly faster orders (0.1-0.3%). The other three keep theirs.
- The Combat sword note now says that its points at 18-24 do nothing for a sword or mace Rogue in a group: nothing better is open yet.

### 🔧 Warrior Dungeon Builds (WoW Forever)
- Dungeon builds re-searched in quest-reward gear and checked in dungeon gear, with Battle Shout in the group.
- Protection is now Protection 34 / Arms 16: Deflection and Defiance come earlier, Shield Slam moves to 49, and the Arms points buy Tactical Mastery, Charge and Deep Wounds. About 2.5% faster.
- Arms and Fury keep their orders; the search found nothing better.

### 🔧 Priest Dungeon Builds (WoW Forever)
- Dungeon builds re-searched in quest-reward gear and checked in dungeon gear, with Divine Spirit on the healers.
- Discipline takes Improved Renew at 24-26 and Penance at 34 (was 30): about 3% more healing. It stays the stronger Priest healer.
- Shadow and Holy keep their orders; the search found nothing better.
- Every note reminds you to keep Fortitude up, and Divine Spirit from 30.

### 🔧 Shaman Dungeon Builds (WoW Forever)
- Dungeon builds re-searched in quest-reward gear and checked in dungeon gear, with your own totems in the group.
- Enhancement takes Flurry at 26-29 and Improved Stormstrike at 30 and 32, then the Elemental shock talents: about 4% more damage. Its notes now say Rockbiter Weapon (Windfury Weapon only wins in the 30s with a slow two-hander), with Windfury Totem from 32 and Strength of Earth Totem.
- Restoration takes Totemic Focus at 23-26 and Mana Tide Totem at 27: about 2% more healing. The tank build now ends at 30 (Shaman tanks are rare past 30): its note says to switch to a damage or healing build after that.
- Elemental keeps its order; the search found nothing better.

### 🔧 Druid Dungeon Builds (WoW Forever)
- Dungeon builds re-searched in quest-reward gear and checked in dungeon gear, with your own buffs in the group.
- Restoration takes Genesis at 34-38 and Swiftmend at 40 (was 52): about 1% more healing per run.
- Bear takes Thick Hide at 24-26 and its Restoration talents before Balance: 0.2-0.5% faster.
- Cat and Balance keep their orders; the search found nothing better.
- The notes add Mark of the Wild on yourself, Tiger's Fury before each Cat pull from 24, and Thorns on the Bear.

### 🔧 Paladin Dungeon Builds (WoW Forever)
- Dungeon builds re-searched in quest-reward gear and checked in dungeon gear, with your own blessing in the group.
- Protection takes Retribution talents after 30 (Vindication, Improved Judgement, Swift Judgement, Reckoning) in place of the Holy ones: about 3% more pulls per hour, up to 6% near 60.
- Retribution and Holy keep their orders; the search found nothing better.
- Protection takes Holy Shield at 30, and Toughness and Improved Righteous Fury earlier: 0.4-0.7% faster. Its note says to cast Consecration about every other cooldown (often rank 1 from 38), and to use Devotion Aura at 40-52.
- The notes say which blessing to keep on yourself: Might for Retribution, Wisdom for Holy, and Wisdom then Kings from the late 30s for Protection.

## 🚀 v1.3.5

### 🔧 Shaman Builds (WoW Forever)
- Solo builds re-searched in quest-reward gear. All three got a little faster.
- Enhancement stays the fastest Shaman solo build. On real leveling gear the gap is much smaller: Elemental is about 4% slower (was 19%), Restoration 8% (was 22%).
- Enhancement goes into Elemental earlier (Convection from 36) and finishes Maelstrom Weapon at 44-47. Elemental takes Concussion at 23-25 and Lightning Overload at 42-44.
- Windfury Totem stays the Air totem to use from 32; Grace of Air does less.

### 🔧 Priest Builds (WoW Forever)
- Solo builds re-searched in quest-reward gear, with Power Word: Fortitude and Divine Spirit. Discipline and Holy got a little faster; the Shadow order stays.
- Shadow without Shadowform now takes the Shadow talents first and Discipline from 42. It is about 25% slower than Shadow (was 41%).
- Shadow stays the fastest Priest solo build. Discipline is about 41% slower, Holy 53%.
- Every build reminds you to keep Fortitude up, and Divine Spirit from 30.

### 🔧 Warlock Builds (WoW Forever)
- Solo builds re-searched in quest-reward gear, with Firestone and Spellstone. Affliction, Affliction Drain Life and Destruction got a little faster; the Demonology orders stay.
- Demonology stays the fastest Warlock solo build. Affliction is about 8% slower, both Drain Life builds 16%, Destruction 21%.
- Every build says which stone to keep on the weapon: Firestone from 28, Spellstone from 36, and for most builds Firestone again from the mid 50s.
- Affliction drops its Destruction talents (now Affliction 37 / Demonology 14) and takes Nightfall, Fel Concentration and Improved Sayaad late. Destruction takes Ruin at 54-58.

## 🚀 v1.3.4

### 🔧 Paladin Builds (WoW Forever)
- Solo builds re-searched in quest-reward gear. All four got faster (Protection about 3%, Retribution 3%).
- Retribution to Protection at 40 is now the fastest Paladin solo build. Retribution is about 2% slower, Protection 6%, Shockadin 8%.
- Each build says which blessing to use and when (Might, Kings or Wisdom). Seal of Wisdom and Seal of Light were checked and lose to Seal of Command and Righteousness.
- Protection takes Iron Creed, Shieldsworn and Deflection by 45, and plays Holy Strike over Hammer of the Righteous with quest-reward weapons.

### 🔧 Druid Builds (WoW Forever)
- Solo builds re-searched in quest-reward gear, with Cat and Bear hitting with the weapon you hold. Talent orders barely change.
- Feral stays the fastest Druid solo build. Balance is about 45% slower, Restoration 55%.
- Feral takes Rend and Tear at 44-48 and Heart of the Wild later, at 49-53. The notes now say to keep Mark of the Wild up and use Tiger's Fury before the opener.

### 🔧 Mage Builds (WoW Forever)
- Solo builds re-checked in quest-reward gear with Arcane Intellect up. No faster talent order turned up, so the orders stay.
- Frost AoE stays the fastest Mage solo build. The others are closer to it: Arcane AoE about 44% slower, Frost 50%, Arcane 59%, Fire 73%.


## 🚀 v1.3.3

### 🔧 Warrior Builds (WoW Forever)
- Solo builds re-searched in quest-reward gear. All four got faster (up to 3%).
- Protection is now the fastest Warrior solo build in quest gear. Arms is about 2% slower, Fury dual-wield 4%, Fury two-hander 22%.
- Arms takes Mortal Strike at 41. Fury two-hander now mixes in Arms talents (Deep Wounds, Two-Handed Weapon Specialization, Impale) and skips Bloodthirst.

### 🔧 Rogue Builds (WoW Forever)
- Solo builds re-searched in quest-reward gear. Four got slightly faster (Assassination and Combat, swords and daggers).
- Subtlety with swords is now the fastest Rogue solo build, level with Combat maces. Dagger builds fall further behind in quest gear: Assassination daggers about 22% slower.
- Assassination swords takes Improved Slice and Dice and Seal Fate in place of Lethality and Blade Flurry. Assassination daggers takes Malice first and Deflection earlier.

### 🔧 Hunter Builds (WoW Forever)
- Solo builds re-searched in quest-reward gear. Five got slightly faster (all three shooting builds, Beast Mastery and Survival melee).
- Marksmanship stays the fastest Hunter solo build. Beast Mastery is about 6% slower, Survival 9%, Survival melee 14%.
- Beast Mastery takes Careful Aim early and Summon Hawk at 33, with Bestial Wrath at 56. Marksmanship adds Mortal Shots and Scatter Shot in place of Improved Arcane Shot.

## 🚀 v1.3.2

### 🔧 Solo Leveling Builds, All Classes (WoW Forever)
- Every solo build re-searched after the Spirit regen fix and the November 13 model fixes. 13 got faster (up to 1%); the rest stay as they were.
- Beast Mastery solo: Summon Hawk at 26, Bestial Wrath at 41 and Hawk Eye, in place of Careful Aim. About 1% faster.
- Fury two-hander solo: Protection after 40 (Iron Will, Anticipation, Last Stand) in place of Lingering Rage and Piercing Howl. About 1% faster.
- Frost AoE: Improved Blizzard at 21-23 and Shatter at 33-36. Destruction solo: Aftermath from 28, Improved Drains at 31-33.
- Small order changes for Hunter Survival and melee builds, Drain Life Affliction, Balance, Holy Priest, Subtlety swords and Arms.
- The "% slower" tags and notes on every solo build now match the current models.

### 🔧 Paladin Builds (WoW Forever)
- Re-searched for the November 11 hotfix: Judgement is a ranged attack, so it can't be dodged or parried.
- Retribution PvP leveling: Divine Favor at 34, and Two-Handed Weapon Specialization in place of Divine Intellect at 60. About 0.5% stronger.
- Holy PvP leveling: Divine Intellect at 39-43, then Protection (Guardian's Favor, Templar's Bulwark, Improved Hammer of Justice) in place of the late Retribution and Holy talents. About 1% stronger.
- The other Paladin builds are unchanged: their new orders were not faster.

### 🔧 Mage Builds (WoW Forever)
- Re-searched with Frost Nova at rank 1 (the root is what counts, and rank 1 costs far less mana).
- Frost AoE: Shatter's last point at 35 and Cold Snap at 39. About 0.3% faster.
- Arcane PvP leveling: Arcane Concentration from 20, and Arcane Resilience in place of Arcane Shielding at 40.
- Fire solo notes: now about 88% slower than Frost AoE. Arcane AoE notes: about 15% faster than Arcane solo.
- The "% slower" tags on Arcane solo, Arcane AoE and Fire solo now match their notes.

### 🔧 Shaman Builds (WoW Forever)
- The "% slower" tags on Elemental and Restoration solo now match their notes (19% and 22%). No talent order changed.

## 🚀 v1.3.1

### 🔧 Paladin Builds (WoW Forever)
- Protection solo: its notes now say how many mobs to pull with tank gear (three from about 30, four from about 40).

### 🔧 Hunter Builds (WoW Forever)
- Re-searched for the November 10 hotfixes: Arcane Shot and Summon Hawk cost 11% of base mana at every rank (lower ranks no longer save mana), the Hawk's melee damage is about 80% higher, and pets have 115% of their health.
- Beast Mastery solo: Careful Aim from 50, Rapid Recuperation at 54 and Frenzy at 57-58, in place of Improved Arcane Shot and Improved Mend Pet. About 0.5% faster.
- Beast Mastery dungeon: built around the pet now, with Summon Hawk at 25, Frenzy at 35-39 and Bestial Wrath at 40. About 1% more damage.
- Beast Mastery PvP leveling: Summon Hawk at 26 and Survival from 43. About 7.5% stronger in duels.
- Marksmanship PvP leveling: Beast Mastery from 31 (Unleashed Fury, Summon Hawk at 46, Intimidation) in place of Survival. About 1% stronger.
- Survival dungeon: no Lone Wolf, so the pet stays out. Rapid Recuperation from 51.
- The melee builds: Summon Hawk earlier and other small order changes. Beast Mastery melee solo is about 0.7% faster.
- The other Hunter builds are unchanged: their new orders were not faster.

### 🔧 Mage Builds (WoW Forever)
- Re-searched for the November 9 hotfix: Arcane Concentration now gives about one Clearcasting chance per Arcane Missiles cast, so Arcane is about 1-4% slower to level.
- Arcane solo and Arcane AoE notes: now about 71% and 44% slower than Frost AoE.
- Arcane dungeon: Arcane Blast at 24. Fire dungeon: Accelerant in place of Combustion at 60. Arcane PvP leveling: Arcane Concentration from 25.
- The other Mage builds are unchanged: their new orders were not faster.

### 🔧 Druid Builds (WoW Forever)
- Re-searched with bleed crits: Feral levels about 4-6% faster in the model.
- Cat dungeon: Sharpened Claws and Savage Fury at 20-23 before Shredding Attacks, Natural Instinct at 31-32, Heart of the Wild and Naturalist at 42-51.
- Restoration dungeon: Living Spirit at 30-32 and more Balance (Restoration 33 / Balance 18), Swiftmend at 52.
- Feral solo and Feral PvP leveling: small order changes. Balance and Restoration solo notes: now about 47% and 57% slower than Feral solo.
- Nature's Swiftness on Wild Growth (November 10 hotfix) doesn't change any leveling build.

### 🔧 Warlock Builds (WoW Forever)
- Re-searched for the November 10 hotfixes: Wrack, Soul Siphon, the Imp's Firebolt and demon health.
- Destruction solo: Demonic Aegis and Fel Vitality in place of Pandemic and Malevolence (Destruction 19 / Demonology 18 / Affliction 14). About 1.9% faster.
- Affliction Drain Life solo: Siphon Life at 33, Demonic Aegis in place of the late Improved Corruption points. About 1.3% faster.
- Demonology Drain Life solo: a small order change at 13-19.
- The other Warlock builds are unchanged: their new orders were not faster.

### 🔧 Shaman Builds (WoW Forever)
- Re-searched for the November 10 hotfixes (Stormstrike, Mental Dexterity, Maelstrom Weapon), with Windfury Totem beside Windfury Weapon when questing and in dungeons.
- Enhancement solo: Anticipation at 21-24, Rage of the Farseer at 40 and Elemental from 41, with Toughness in place of two Tidal Focus points. About 0.3% faster. Its notes now mention Windfury Weapon and Windfury Totem.
- Enhancement dungeon: Convection, Call of Flame and Reverberation at 26-36, before Flurry, and Convection in place of Concussion. About 0.7% more damage.
- Enhancement PvP leveling: Restoration from 22 and Stormstrike at 40, without Flurry. About 4.5% stronger in duels.
- Enhancement solo levels about 12% slower than before the hotfixes, so Elemental solo is now about 19% and Restoration solo about 22% slower than it (were 33% and 37%).
- The other Shaman builds are unchanged: their new orders were not faster.

### 📊 Hunter Build Numbers (WoW Forever)
- The kills per hour shown for Hunter leveling builds now count the five-second rule after each fight: about 3-5% lower. The talent orders are unchanged.

### 🌐 Translations
- Build steps now show every talent name in your game's language. 54 names (Pathfinding, Bane of Havoc and others) were still in English.

## 🚀 v1.3.0

### ✨ Build Numbers
- Every leveling build in the build list shows its model number at your level: kills per hour for solo builds, DPS for dungeon builds, how many times over a healer covers a pull's healing need, pulls per hour for tanks, and a duel score for PvP builds.

### 🔧 Druid Builds (WoW Forever)
- Bear builds no longer take caster-only talents: Bear dungeon takes Heart of the Wild in place of Nature's Focus and Furor in place of Improved Wrath, and Feral PvP leveling takes Genesis in place of Improved Wrath.
- Restoration dungeon: Improved Rejuvenation at 27-29 and Improved Regrowth from 36, before Genesis.
- Cat dungeon, Balance solo and dungeon, Restoration solo and PvP leveling: small order changes.

### 🔧 Priest Builds (WoW Forever)
- Discipline PvP leveling: Improved Mind Blast from 49, Twilight Focus, Improved Inner Fire and Improved Psychic Scream in place of Divine Aegis, Renewed Hope and Improved Mana Burn. About 0.8% stronger in duels.
- Discipline dungeon: Holy Specialization at 31-34 and the Holy healing talents before Renewed Hope and Divine Aegis. About 0.6% more healing.
- Holy dungeon and Discipline solo: small order changes.

### 🔧 Warlock Builds (WoW Forever)
- Builds no longer take talents for a pet they don't use: Demonology PvP leveling (Succubus) drops Improved Imp and Improved Felhunter, and Demonology dungeon (Imp, then Succubus) drops Improved Voidwalker.
- Demonology PvP leveling: Suppression first, Improved Drains at 46-50 for Drain Life, Soul Link at 33 and Demonic Pact at 43. About 1.3% stronger in duels.
- Affliction PvP leveling: small order changes.

### 🔧 Mage Builds (WoW Forever)
- Arcane AoE: Permafrost at 35 instead of 60 for a longer slow on the packs. About 3% faster to level (now about 40% slower than Frost AoE).
- Arcane solo: Incineration and Ignite from 44 in place of the late Frost talents (Ice Lance, Shatter, Frost Channeling). About 0.5% faster.
- Frost and Arcane PvP leveling, Fire solo and the other leveling builds: small order changes (Cold Snap at 38 for Frost PvP, Arcane Concentration from 20 for Arcane PvP, Incineration at 41 for Frost solo).

### 🔧 Shaman Builds (WoW Forever)
- Enhancement dungeon and solo: Tidal Focus earlier (from 26 in dungeons, 42-44 solo), with the Elemental talents a few levels later. Up to 0.6% faster.
- Enhancement and Restoration PvP leveling, Elemental dungeon and the shield tank: small order changes (Improved Stormstrike at 39 for Enhancement PvP, Thundering Strikes at 49 for Elemental dungeon).

### 🔧 Hunter Builds (WoW Forever)
- Melee Beast Mastery builds no longer take ranged-only talents (Hawk Eye, Improved Concussive Shot). Beast Mastery melee dungeon takes Lethal Attacks at 41-45 instead, about 1.4% faster.
- Marksmanship and Survival PvP leveling, Marksmanship dungeon and solo, and Beast Mastery melee solo: re-ordered with other builds' openings, up to 0.9% stronger or faster. Marksmanship dungeon takes Deadly Aspects from 32 in place of Clever Traps, Scatter Shot and Savage Strikes.
- Small order changes on the other Hunter leveling builds.

### 🔧 Warrior Builds (WoW Forever)
- Fury PvP leveling: Blood Craze, Gore Drinker and Improved Intercept at 43-49, then Booming Voice at 52-56 in place of Improved Bloodrage, Reckless Swings and Shield Specialization. About 4% stronger in duels from the mid 40s.
- Fury solo: Improved Whirlwind one level earlier, at 50-51.
- Builds that don't dual-wield no longer take off-hand talents (Furious Precision, Dual Wield Specialization). Fury two-hander solo takes Deflection, Reckless Swings, Improved Intercept and Improved Bloodrage instead, Arms dungeon takes Cruelty at 52-54, and Protection solo takes Deflection at 59.

### 🔧 Paladin Builds (WoW Forever)
- Retribution solo: Champion of the Light at 35-39, Repentance at 34 and Unsealed Wrath at 40, with Divine Strength later at 41-45, and one Vindication point moves to Divine Intellect. A little faster to level.
- Protection solo: Benediction and Sanctified Judgement a level earlier, then Divine Strength at 45-49, Reverence, Improved Seals and Holy Conduit in place of Iron Creed, Shieldsworn and Sacred Arbiter. About 1% faster to level.
- Holy and Protection PvP leveling: small order changes (Divine Favor at 20 and Sacred Arbiter at 42 for Holy; Guardian's Favor by 16 for Protection).
- Retribution dungeon: Divine Strength at 41.

## 🚀 v1.2.9

### 🎨 Build Picker (talent window)
- Change Build now opens the Builds page's layout: Max Level, Leveling, Farming and PvP tabs, builds grouped by role, Solo, Dungeon and PvP tags, Fastest or how much slower, Experimental, and your active build marked.
- Click a build to use it; No build clears it.
- The panel beside the talent window is on again for everyone after this update, also if you closed it before. Close it with its X to turn it off, or switch it in the settings.

### 🔧 Hunter Builds (WoW Forever)
- Re-searched with your Hit now also counting for your pet, and mana that varies from pull to pull.
- Marksmanship solo drops Barrage, Improved Tracking and Improved Aspect of the Monkey for more Beast Mastery: Endurance Training, Unleashed Fury by 48, Ferocity and Spirit Bond. It is still the fastest Hunter solo build.
- Small level changes for Marksmanship melee solo.
- Beast Mastery re-searched again with the pet's Bite and Claw and the hawks' damage from combat logs: small changes to solo, melee solo, dungeon and melee dungeon.
- Survival solo keeps its pet: it drops Lone Wolf and Barrage for Improved Stings at 49-51, Rapid Recuperation at 52-53 and Deadly Aspects.
- PvP leveling: faster orders for all three. Beast Mastery takes its talents a few levels earlier, with Endurance Training, Bestial Swiftness and Summon Hawk at 33. Marksmanship takes Trueshot Aura at 25 and Scatter Shot at 51. Survival takes Surefooted from 28 and Counterattack at 46, without Entrapment or Careful Aim.
- The Marksmanship and Survival dungeon builds are unchanged: their new orders were not faster.
- Speed notes updated. Against the fastest Hunter solo build: Beast Mastery solo about 5% slower (was 4%), Beast Mastery melee solo 18% (was 21%), Marksmanship melee solo 25% (was 26%), Survival solo 8% (was 7%). Melee dungeon builds against shooting: Beast Mastery 20% (was 29%), Marksmanship 40% (was 51%), Survival 13% (was 19%).

### 🔧 Rogue Builds (WoW Forever)
- Re-searched with Deadly Poison growing with your Attack Power on every tick.
- Assassination solo takes Vile Poisons and Venom earlier. Swords: Venom at 43, and Blade Flurry at 60 instead of Seal Fate. Daggers: Lethality from 30, Venom at 38 and Deflection at 39-40; now about 14% slower than the fastest Rogue solo build, down from 16%.
- Assassination sword dungeon: Lethality at 30, a point of Relentless Strikes at 39 and Blood Splatter at 58.
- Combat dagger dungeon: Efficient Strikes at 13 and Deflection at 28, with Serrated Blades and Premeditation instead of Deflection and Riposte in the late 50s.
- Small late-level changes for Combat swords and daggers solo, Subtlety swords solo and Subtlety PvP leveling. Combat swords solo is now 32 Combat / 19 Assassination.
- Combat maces solo, the other dungeon builds and the Assassination and Combat PvP leveling builds are unchanged: their new orders were not faster.

### 🔧 Shaman Builds (WoW Forever)
- Re-searched with mana that varies from pull to pull.
- Enhancement dungeon: Shamanistic Focus at 20 and Elemental Devastation from 49.
- Elemental dungeon: Concussion from 22, Trial by Fire at 25, Elemental Fury at 43-47 and Lightning Mastery at 48, with Water Shield and Ancestral Knowledge later.
- PvP leveling: Enhancement goes into Restoration from 33 (Nature's Swiftness, Healing Way) instead of Rage of the Farseer. Elemental no longer takes Lava Burst (removed at launch) and is back in the addon. Restoration takes Purification from 35.
- The solo builds and the tank and healer dungeon builds are unchanged: their new orders were not faster.

### 🔧 Warlock Builds (WoW Forever)
- Re-searched with mana that varies from pull to pull and the Voidwalker's extra health.
- Demonology Drain Life solo: most Demonology talents a level earlier, Demonic Pact at 47. Now about 12% slower than the fastest Warlock solo build, down from 13%.
- PvP leveling: Affliction takes Improved Bane of Agony at 20 and Fel Concentration in the 50s, plus Agonizing Flames. Destruction takes the rest of Bane instead of Ruin and Soul Siphon, with Shadow and Flame from 41. Both still play the Succubus, which tested best.
- The other solo builds, the dungeon builds and Demonology PvP leveling are unchanged: their new orders were not faster.

## 🚀 v1.2.8

### 🔧 Paladin PvP Leveling Builds (WoW Forever)
- Re-searched against opponents updated for this week's class changes.
- Holy takes Conviction before Improved Judgement, Holy Shock at 47, Two-Handed Weapon Specialization at 50 and Holy Power at 58, without Divine Precision or Purifying Power.
- Protection takes Improved Righteous Fury before Holy Shield, a full Toughness and Vindication in the 50s, without Deflection or Spiritual Focus.
- Retribution is unchanged: its new order was slower.

### 🔧 Mage, Druid, Priest and Rogue PvP Leveling Builds (WoW Forever)
- Re-searched against the same updated opponents.
- Faster orders for Arcane and Fire Mage and for every Druid, Priest and Rogue build.
- Rogue builds no longer use talents removed at launch, and Subtlety now uses two swords instead of daggers.
- Frost Mage is unchanged: its new order was slower.

### 🔧 Protection Paladin Builds (WoW Forever)
- Re-searched with Hammer of the Righteous, which replaces Holy Strike from 40 on packs.
- Protection solo takes Benediction at 35-39 and Sanctified Judgement at 40, with Iron Creed and Shieldsworn moved to the 50s. It is now about 9% slower than the fastest Paladin solo build (was 11%).
- Retribution to Protection: the Protection half takes Benediction and Sanctified Judgement at the respec, then Divine Strength and Holy, without Iron Creed or Shieldsworn. It is now about 1% slower (was 4%).
- The dungeon tank build takes Divine Strength at 31-35, Sacred Duty at 43 and Holy Shield at 50, without Toughness.
- Retribution and Holy are unchanged: a one-hander for Hammer of the Righteous was slower than their two-hander.

### 🔧 Warrior Builds (WoW Forever)
- Re-searched after the Unbridled Wrath fix (it now procs on Heroic Strike, each Cleave target and weapon specials).
- Fury PvP leveling is back: its old order used Raging Blows, which was removed at launch. It now takes Enrage at 21-24, Improved Whirlwind at 36-37 and Bloodthirst at 41.
- Arms PvP leveling is back: its old order had 5 points in Bloodthrill, which has 2 ranks since launch. It now takes Improved Charge, Spearing Strike at 25 and Defiance, without Improved Heroic Strike.
- Protection PvP leveling takes Vanguard, Iron Will and Enrage, without Improved Disarm, Improved Rend or Cruelty.
- Protection solo takes most of its talents two levels earlier, with Shield Slam at 43. Arms dungeon takes Furious Precision and Reckless Swings, with Mortal Strike last.
- Arms and Fury solo, Fury dungeon and the dungeon tank are unchanged.

## 🚀 v1.2.7

### 🔧 Druid Solo Builds (WoW Forever)
- Druid solo builds re-searched after changes to how the models value Rip and mana.
- Feral takes Thick Hide at 53 and a second point of Natural Reaction, instead of Predatory Discipline and Shredding Attacks.
- Balance takes Vengeance at 53-56 and Moonkin Form last, without Nature's Focus.
- Tags updated to match: Balance is now about 38% slower and Restoration about 46%.

### 🔧 Mage Builds (WoW Forever)
- Mage solo and dungeon builds re-searched after changes to how the models pick spells, value mana and charge the global cooldown.
- Frost takes Cold Snap at 39, Ice Barrier at 40 and Arcane from 41. Arcane Impact and Arcane Meditation replace Improved Blizzard and most of Incineration.
- Fire and Arcane solo move only a few points, and Arcane is now about 63% slower.
- In dungeons, Fire takes Critical Mass at 33-35 and Blast Wave at 36, and Arcane moves Presence of Mind to 59.

### 🔧 Priest Solo Builds (WoW Forever)
- Priest solo builds re-searched after the mana change.
- Shadow takes Inner Focus at 59 instead of Improved Mind Blast at 60.
- Discipline takes Shadow Focus and Improved Mind Blast a level earlier, and drops Penance and Blackout for more Renewed Hope.
- Shadow without Shadowform is now tagged about 39% slower. The old 31% was out of date.

## 🚀 v1.2.6

### 🧭 DaylightUI's Talent Window (WoW Forever)
- The gold glow, the step numbers, the steps in the tooltip and the build panel now work in **DaylightUI**'s talent window. Points you've picked but not applied count there too.

### 🔧 Enhancement Shaman (WoW Forever)
- Enhancement solo re-searched after two model fixes, and it levels about 3% faster. From level 41 it takes all of Convection instead of Concussion, plus a third point of Flurry at 57.
- Tags updated to match: Elemental is now about 33% slower and Restoration about 37% slower.

### 🔧 Paladin Solo Builds (WoW Forever)
- Paladin solo builds re-searched with Hammer of Wrath added to the models.
- Retribution is a hair faster with a new order: Deflection first, Sanctified Judgement before Seal of Command at 20, Champion of the Light at 44-48 and Unsealed Wrath at 53.
- The Protection half of Retribution to Protection levels about 5% faster: Divine Intellect, more Toughness and Deflection, no Sacred Duty or Anticipation.
- Tags updated to match: Retribution to Protection is now about 4% slower, Shockadin about 5% and Protection about 11%.

### 🔧 Paladin Dungeon Builds (WoW Forever)
- Paladin dungeon builds re-searched. Retribution and Protection didn't change. Holy takes its second point of Reverence before Healing Light, at level 16.

### 🏷️ Shockadin (WoW Forever)
- The Paladin build called Holy: Solo Leveling is now **Shockadin: Solo Leveling**, listed under DPS instead of Healer. It's a melee and Holy Shock build, not a healing one. The talents haven't changed.

## 🚀 v1.2.5

### 🔧 November 4 Hotfix (WoW Forever)
- Elemental and Restoration Shaman builds re-searched for the 2-second Chain Lightning. The builds didn't change, but they level about 1% faster, so their tags now read 29% and 32% slower.

## 🚀 v1.2.4

### 🚀 Launch Builds (WoW Forever)
- Every solo leveling build re-searched on Blizzard's launch notes and the November 3 hotfix, with new descriptions in every language. Most got faster: Arcane Mage about 9%, Subtlety Rogue 6%, Combat Rogue 3%. Elemental Shaman (no more Lava Burst) and Fury Warrior (Flurry has 3 ranks, Raging Blows is gone) are rebuilt.
- The Fastest and "% slower" tags are updated: Feral Druid is now well ahead of Balance, and Shadow without Shadowform is about 31% slower.
- Every dungeon leveling build re-searched the same way. Subtlety Rogue got about 10% faster, Combat and Assassination Rogue 3-4%, Survival Hunter 2%, Arcane Mage and Protection Paladin 2%.
- Caster and healer dungeon builds re-searched again with the new dungeon mana pacing (Gear Judge 3.2.8). Fire Mage got about 3% faster, Arcane and Frost Mage and Holy Priest about 1%. All three Mage dungeon builds now split their points differently: Arcane goes into Fire, Fire stays in Fire to 40, and Frost moves into Arcane.
- Raid and PvP builds that use removed talents are hidden until they're re-searched.

### 🔀 Other Plays
- Slower weapon and play-style builds are their own builds now, for players who prefer them: Hunter melee, Rogue swords and daggers, Demonology Drain Life, Fury two-hander and Arcane AoE.

### 🌾 Farming Builds
- The Dire Maul and Maraudon farm builds are removed: those farms may not work the same in this version.

## 🚀 v1.2.3

### 🎨 New Look
- Matches Gear Judge's new window: colored section titles, slimmer bars and your class color as the accent.

### ⚔️ Raid Builds
- Every raid spec has a build now, searched in the simulator on pre-raid best-in-slot gear. New: Fury dual wield and two-hander, Marksmanship, Survival, Combat daggers, Mutilate, Fire, Arcane, Affliction and Destruction.
- Raid builds are Experimental until tried at 60. Descriptions say what changes for Tier 1.
- New Theorycraft tag: **Survival: Melee Weave (Raid)** is strong only with perfect play in the simulator.

### 🔄 Every Leveling Build Re-searched
- All solo, dungeon and PvP leveling builds re-searched on our updated models; most got faster. The Fastest and "% slower" tags are updated.
- New plays where they're faster: Survival Hunters shoot, Combat Rogues use maces, Assassination Rogues swords, and Affliction Warlocks tank with Drain Life. In PvP, Subtlety uses daggers, and Affliction and Destruction the Succubus.
- New Warlock builds: Demonology and Destruction for solo and dungeon leveling. Demonology is the fastest Warlock solo build.
- Mage solo builds are single-target now; Frost: AoE Leveling is back as its own build and is the fastest way to level a Mage.

### 🌾 Farming Builds
- Farm builds re-searched, plus new Arms two-hander and Balance Hurricane farms.
- New dungeon farm builds for the Dire Maul East jump run and lashers, the Dire Maul North tribute run and the Maraudon Princess run.
- Every changed build has a new description, in every language.

### 🛡️ Paladin Leveling Builds Updated
- All six Paladin leveling builds re-searched on our updated models: Retribution, Holy and Protection, solo and dungeon. The Protection dungeon build now also weighs the risk of the tank dying, measured from dungeon and raid logs.
- New **Retribution to Protection: Solo Leveling**, the fastest Paladin leveling build: Retribution from 10 to 39, then Protection from 40. The guide tells you when to switch; put Protection on your second talent spec at 40 and it costs nothing.
- Solo leveling is now close between the trees: Retribution is the fastest single tree (about 4% slower than switching at 40), Protection about 8% and Holy about 11% (were Protection fastest, Retribution 21% and Holy 29% slower).
- The three Paladin PvP Leveling builds (still Experimental) re-searched on a corrected duel model that now matches real level-30 duel results for Paladins. Protection PvP drops Holy Shield (it only blocks melee) for armor, longer stuns and Iron Creed; Retribution and Holy PvP drop Holy Shock.
- Retribution solo takes Deflection first and Twist of Light at 40. Holy dungeon gets Holy Shock at 32 and Light's Vigil at 42.
- Build descriptions say how many mobs to pull and when to use Hammer of Justice. The AoE Farming description now has the current Retribution Aura numbers.

## 🚀 v1.2.2

### ❄️ Mage Builds Updated for the October 20 Hotfix
- The October 20 hotfix removed **Piercing Ice** from the Frost tree and cut **Elemental Precision** to 3 ranks (2% hit each), which made every Mage build impossible to follow. All 13 Mage builds now place those points elsewhere, picked by our models (Frost talents such as Improved Frostbolt, Ice Shards, Frost Channeling and Improved Frost Nova for most builds; Frost Warding, which now also strengthens Ice Barrier, on the raid and farming builds). Build descriptions no longer mention Piercing Ice.
- Mage solo leveling: **Frost** stays the fastest; Arcane and Fire are about 3% slower (the old 59-72% labels were out of date).

### 🏷️ "Slower" Labels Refreshed
- The "how much slower" labels on the solo leveling builds now come from the current models: Warrior Fury 9% and Protection 37% slower than Arms; Rogue Combat 1% and Assassination 5% slower than Subtlety; Hunter Beast Mastery and Marksmanship 2% slower than Survival; Shaman Elemental 43% and Restoration 51% slower than Enhancement.

### ✨ Priest: Shadow Is the Fastest Solo Build
- **Shadow: Solo Leveling** is now marked fastest for Priests. Our model had given every Priest Starshards, but it's a Night Elf spell in WoW Forever too; without it Discipline and Holy level more slowly. Now: Shadow without Shadowform 15% slower, Discipline 29% slower, Holy 36% slower (Discipline was marked fastest).

## 🚀 v1.2.1

### ⚔️ New: PvP Leveling Builds (Experimental)
- Every talent tree of every class now has a **PvP Leveling** build for open-world PvP while you level, listed under Leveling with a red PvP tag. Choosing one also switches Gear Judge to its PvP weights at every level.
- The builds come from a new duel simulation that fights each build against all nine classes at every level from 10 to 59, with each class's real tools: heals that cost cast time and mana, stuns, fears, roots and silences with their real durations, cooldowns and diminishing returns from the game client, kiting, gap closers, spell pushback and pets. The opponents are tuned to real level-30 duel results (the wowforeverranked.com ladder and The Forever Open qualifier); the model picks the winner of 63 of 72 real class matchups.
- Some picks stand out: Feral duels in Bear Form, Restoration Shaman and Discipline/Holy Priest win by outlasting, Survival shoots rather than melees, and Warriors mostly lose the average duel below 40.
- They're model-only and marked **Experimental**: nobody has tried these exact builds in game yet, and everything above level 30 is an estimate until the beta goes past 30.

### 📏 Builds Checked Against the Game's Own Ability Data
- Gear Judge's leveling models now take every ability's cooldown, duration, cast time and cost from the Forever client itself, and a few didn't match. Druid shapeshifting costs 55% of base mana in Cat and Bear Form (we had 30-35%), Rage of the Farseer has a 3-minute cooldown (we had 2), Sniper Shot has a 4-second cast, Aimed Shot a 2-second one, and Aspect of the Cheetah isn't learned until 20. Every affected leveling build was searched again; almost all are unchanged.
- **Fire: Solo Leveling** is rebuilt and levels faster: Improved Fire Blast by 14, Ignite at 18, Master of Elements to save mana, and no Arcane Blast or Arcane Wrath. It's now about 66% slower than AoE leveling, from 75%.
- The "% slower" lines are updated for Beast Mastery solo (15%) and Arcane solo (72%).

## 🚀 v1.2.0

### 🎨 Talent Builds Page Redesigned
- **One row of tabs, every build in view.** Max Level, Leveling, Farming and PvP sit in one row at the top; the Tank / Healer / DPS and Solo / Dungeon button rows are gone. Every build for the chosen tab is listed below, grouped under Tank, Healer and DPS headers with their role icons, so the whole choice is in front of you without clicking through filters.
- **Tags on each build:** Solo or Dungeon, Fastest, Experimental, and how much slower the other solo builds level. Your current build says Active.
- **Build header:** the spec icon of the build's main tree, its category, and a bar showing how its points split between the three trees (tree names in your language, from the game).
- **Progress box** for your active build: a progress bar, the next talent with the level it's planned for, points waiting to be spent and any points outside the build. "Use This Build" becomes an Active mark when the build is already yours.
- **Talent order:** each line has the talent's icon and a stripe in its tree's colour; single-rank talents (abilities like Holy Shield) are outlined. A talent you're part way through is split, so the points you've taken show green and the rest gold. The list scrolls to your next talent.

### 🔗 Every Build Can Be Learned In Game
- Forever's talent trees have arrows: some talents need another talent at full rank before you can put a point in them (Mortal Strike needs Sweeping Strikes, Shield Slam needs Concussion Blow, Shadowform needs Vampiric Embrace, Bestial Wrath needs Intimidation, Soul Link needs Demonic Sacrifice, and so on). Our build checker and talent searches ignored them, so **48 builds** across all nine classes asked for a talent before the game allows it. Every build now follows the arrows, and the checker refuses any build that doesn't.
- **Leveling builds** were searched again with the arrows in place. Most come out within half a percent of before:
	- **Warrior**: Arms takes Sweeping Strikes before Mortal Strike (now at 44) and fills Improved Tactical Mastery for Anger Management, about 1% slower solo and in dungeons. Protection takes Concussion Blow before Shield Slam at the same speed. Fury: Dungeon Leveling came out about 1.5% faster.
	- **Mage**: Frost solo drops Ice Barrier (it needs Cold Snap) at the same speed. Fire solo is rebuilt (Improved Fireball, Pyroblast at 23, Arcane Blast before Arcane Wrath) and about 3% faster. The search also found faster dungeon builds: **Fire** about 5% (Ice Shards, Piercing Ice and Frost Channeling for Blizzard in place of Critical Mass, Combustion and Blast Wave) and **Arcane** about 1.5% (Arcane Mind, Arcane Instability, Shatter and Improved Cone of Cold in place of the Fire talents).
	- **Druid**: Feral solo takes Shredding Attacks for Shifting Power and drops Thick Hide, Leader of the Pack and Berserk, about 0.6% slower. Cat: Dungeon Leveling is rebuilt and about 2% faster. Bear tanking gets Primal Bite at 51, after Savage Fury.
	- **Priest**: Vampiric Embrace now comes before Shadowform (Shadow solo and dungeon). Discipline takes Soul Warding before Renewed Hope, and Discipline solo drops Power Infusion (it needs Penance).
	- **Hunter**: Beast Mastery solo takes Intimidation for Bestial Wrath and Survival takes Deterrence for Counterattack, both within 0.3%. Beast Mastery: Dungeon Leveling now gets Summon Hawk at 25.
	- **Rogue**: Combat solo drops Improved Slice and Dice and gets Blade Flurry at 45, about 0.5% slower. Assassination: Dungeon Leveling came out about 0.7% faster with Combat talents (Dual Wield Specialization, Blade Flurry at 53, Hack and Slash) in place of Lethality, Vile Poisons and Seal Fate.
	- **Paladin**: Retribution dungeon takes Sanctified Judgement before Vengeance, and Holy solo takes Reverence for Illumination, at the same speed.
- **Raid builds** move one to four points each, at no cost in the simulator or our healing model: Beast Mastery takes Intimidation, Frost takes Cold Snap, Arms takes Improved Tactical Mastery 5/5 and Sweeping Strikes (for Improved Charge and Improved Execute), Restoration Druid takes Naturalist 5/5 (for Subtlety), Holy Priest takes Spirit of Redemption and Discipline takes Soul Warding.
- **Farming and PvP builds** take the missing talents in place of points their notes don't rely on: Shadow farming fills Blackout and Improved Power Word: Shield, Demonology farming and PvP: Soul Link take Demonic Sacrifice (never use it), the Curse of Exhaustion builds take Amplify Curse, Marksmanship PvP takes Trueshot Aura, the Retribution PvP builds take Sanctified Judgement, and Shockadin takes Redoubt in place of Anticipation.
- Build notes are updated where a level or talent changed, in all eight languages.

### 🛡️ Warrior: A Leveling Build for Every Tree
- Every Warrior talent tree now has a **Solo Leveling** and a **Dungeon Leveling** build, found by a full talent search on Gear Judge's leveling models, now checked against beta combat logs.
	- **Solo Leveling**: Arms (two-hander) is still the fastest. **Fury** (dual wield) is new and levels about 1% slower. **Protection** (sword and board) is new: about 22% slower, but you take far less damage and rarely stop to eat. Fury with a two-hander came out about 15% slower than dual wield, so the Fury builds assume two one-handers.
	- **Dungeon Leveling**: Arms is retuned (Sweeping Strikes for packs at 30). **Fury** is new, about 11% behind Arms in groups. **Protection** tanking is retuned: 31 Protection points, then Arms talents for rage and threat, for about 3% faster runs.
	- **Arms: Solo Leveling** is retuned too: Bloodthrill and Weaponmaster now come before Mortal Strike.
- Protection: AoE Farming stays as it is: a new level-60 check in the simulator found it still the best farmer, about 4-6% ahead of the new Protection builds.
- Some builds end with a few points the model gives no value (Booming Voice, Lingering Rage). Their notes say so.

### ✝️ Paladin: Leveling Builds Retuned
- The Paladin's leveling builds were re-searched on the same models, each tree starting in its own tree from level 10.
	- **Solo Leveling**: **Protection** is now the fastest Paladin leveler in our model, about 7% faster than its previous version: from 20 you pull two mobs at a time, from 35 three, with Holy Shield at 40. **Retribution** levels about 21% slower (about 1% faster than before) and **Holy** about 29% slower. Holy now opens with Divine Strength and Improved Seals so you start in your own tree, which costs about 3% against its previous version (that one opened in Retribution). The Protection result comes from Gear Judge's model (a solo pull mode of the Protection tank model), not the simulator.
	- **Dungeon Leveling**: **Retribution** gets about 5% more damage (Retribution 28 / Holy 23: Holy Shock and Purifying Power in place of Repentance and Instrument of Law, which add no damage). **Protection** tanking runs about 5% faster (Iron Creed and Templar's Bulwark before Holy Shield, then Benediction and Holy Conduit). **Holy** is unchanged: the search found nothing better.
	- Protection: AoE Farming stays as it is; the level-60 farming model still rates it first.
	- **Re-checked after the 2026-10-15 beta patch** (Consecration's spell power share cut by more than half, Champion of the Light halved, Seal of Righteousness and Judgement of Righteousness spell power fixed, Reckoning storing up to 4 charges, Righteous Fury's threat up): no build changed, since each is still within 1% of the best the search finds. Protection solo leveling is about 1.5% slower than before the patch and still the fastest, and Protection: AoE Farming still farms best.

### 🐾 Druid: A Leveling Build for Every Tree
- Every Druid talent tree now has a **Solo Leveling** and a **Dungeon Leveling** build. Balance and Restoration solo use a new caster model in Gear Judge (Wrath, Starfire, Moonfire, Insect Swarm, Hurricane on dungeon packs, from the Forever client's spell values).
	- **Solo Leveling**: **Feral** (Bear Form until 20, then Cat) is still the fastest, and about 2% faster than before. **Balance** is new, about 31% slower: Moonkin Form at 40, Starfire with Moonfire. **Restoration** is new, about 41% slower: its damage comes from the Balance talents, and the Restoration points keep it your main tree but add little to solo leveling.
	- **Dungeon Leveling**: **Cat** is retuned (about 4% more damage; Claw instead of Shred, since with Ferocity it does more per Energy). **Balance** is new, about 18% behind Cat in groups, with Hurricane on packs from 40. **Restoration** healing is retuned: about 3% more healing per pull, Wild Growth at 40. **Bear** tanking keeps its talents: the search found nothing better.

### 🏹 Hunter: A Leveling Build for Every Tree
- Every Hunter talent tree now has a **Solo Leveling** and a **Dungeon Leveling** build. Survival uses a new melee model in Gear Judge (Raptor Strike, Strider Kick, Mongoose Bite, Counterattack, Immolation Trap, a two-hander or two one-handers), checked against the Survival Hunters in the beta dungeon logs: every one of them melees.
	- **Solo Leveling**: **Survival** (melee) is new and now the fastest Hunter leveler in our model, about 15% faster than the old Beast Mastery build (roughly 20 hours less /played to 60), mostly because melee costs far less mana than shooting, so you drink much less. **Beast Mastery** is retuned (about 2% faster than before, Pathfinding early, Summon Hawk at 36) and levels about 14% slower than Survival. **Marksmanship** is new, about as fast as Beast Mastery. There are no solo logs to check the melee result against yet.
	- **Dungeon Leveling**: **Beast Mastery** now starts in its own tree (the old build opened in Marksmanship) at the same damage. **Marksmanship** is new, level with Beast Mastery. **Survival** (melee) is new, about 12% behind them in our model; in the logs the melee Survival players did at least as well as the shooters, so that gap may be smaller in play.
	- **Survival: Dungeon Leveling** now uses its own dungeon weights in Gear Judge (Survival: Melee Dungeon Leveling) instead of the solo melee ones.

### 🔮 Mage: A Leveling Build for Every Tree
- Every Mage talent tree now has a **Solo Leveling** and a **Dungeon Leveling** build, each played with its own tree's spells, built on the **2026-10-15 beta patch** talent tree (Missile Barrage in the first row, Arcane Wrath, Improved Fire Blast in place of Wake of Fire, the new Arcane Blast, Fire Power and Winter's Chill). Gear Judge's Mage model now covers Arcane Missiles, Arcane Blast, Arcane Wrath, Pyroblast with Heating Up, Blast Wave, Master of Elements, Combustion and Cone of Cold with Winter's Chill, from the Forever client's spell values.
	- **Solo Leveling**: **Frost: AoE Leveling** is the fastest (about 1% slower than before the patch). Single-target **Frost** takes about 59% longer than AoE grinding but is the easiest way to level; the patch's Ice Lance cut (x3 on frozen targets, was x4) makes it about 13% slower than before, and it now takes Winter's Chill for Cone of Cold. **Arcane** (Arcane Missiles and Arcane Wrath, four Arcane Blasts first from about 50) is new and takes about 73% longer. **Fire** (Fireball, Fire Blast and Pyroblast at 3 Heating Up stacks) is new and takes about 75% longer.
	- **Dungeon Leveling**: **Arcane** is new and now the strongest Mage in groups: four Arcane Blasts (each adds Spell Damage for 15 seconds), then Arcane Missiles. **Frost** is about 3% behind it (about 5% less damage than before the patch). **Fire** is new, about 20% behind. Before the patch the beta dungeon logs had Arcane at about 0.88 and Fire at 0.71 of Frost's boss damage.
	- Bosses can no longer be frozen in the dungeon model (Frost Nova and Frostbite counted on them before).
- Frost: AoE Farming stays as it is: the level-60 farming model still rates it first.

### ✨ Priest: A Leveling Build for Every Tree
- Every Priest talent tree now has a **Solo Leveling** and a **Dungeon Leveling** build, on the 2026-10-15 talent tree. Gear Judge has a new Priest damage model for them (Shadow Word: Pain, Mind Blast, Mind Flay, Devouring Plague, Starshards, Shadow Word: Death, Smite, Holy Fire, Penance and the wand, from the Forever client's spell values), checked against the Shadow Priests in the beta dungeon logs.
	- **Solo Leveling**: the Priest model now counts damage over time crits (the beta logs show they crit in Forever) and lets you use the wand between spells, which favours the Discipline mana talents. **Discipline** (Smite) is new and now the fastest Priest leveler in our model. **Shadow** is about 2% slower, with more Shadow points (Shadow Weaving, Darkness, Improved Mind Flay, Dark Inspiration) and Shadowform at 40. **Holy** (Smite) is new, about 3% slower.
	- **Shadow: Solo Leveling (No Shadowform)** is new and marked **(Experimental)**: the build the search finds fastest on that model, Shadow with the Discipline mana talents in place of Shadowform and Vampiric Embrace, about 3% faster than Shadow: Solo Leveling. Nobody has tried it in game yet, so treat it as a model result.
	- **Dungeon Leveling**: **Shadow** deals about 8% more damage: Shadow Word: Pain on every mob in a pack, Mind Blast only now and then, as logged players do (it makes a lot of threat). **Holy** healing is about 6% better per pull and is now the stronger Priest healer; **Discipline** is about 3% better and about 5% behind Holy. Both healers are now scored with the log-calibrated healing model the other healers use.
	- **Shadow: Multi-DoT Farming** keeps its talents; Devouring Plague's shorter cooldown and Devouring Contagion now spreading to 2 mobs make it stronger.

### 🗡️ Rogue: A Leveling Build for Every Tree
- Every Rogue talent tree now has a **Solo Leveling** and a **Dungeon Leveling** build, each searched with swords and with daggers (and a mace for Combat). Gear Judge's Rogue model now also counts Cold Blood, Venom, Vigor, Quietus, Cutthroat, Setup and Riposte, and dungeons use the logged pull mix.
	- **Solo Leveling**: all three trees level within about 2% of each other in our model. **Subtlety** (two daggers: Ambush opener, Ghostly Strike, Hemorrhage from 33) is new and the fastest by a hair. **Combat** (swords) is retuned, about 2% faster than before and about 2% slower than Subtlety; a mace levels about as fast. **Assassination** (two daggers, Mutilate at 42) is new, about 2% slower.
	- **Dungeon Leveling**: **Combat** with daggers (Backstab) stays the strongest, about 1% more damage than before. **Assassination** (Mutilate from 43) is new, about 1.5% behind. **Subtlety** is new, about 5% behind; in groups it Backstabs rather than using Hemorrhage or Ghostly Strike.
	- The 2026-10-15 patch made Cold Blood get used up by Mutilate crits. Before that, Mutilate crit about 99% of the time in the beta logs; Gear Judge never counted that bug, so the Assassination builds don't depend on it.

### ⚡ Shaman: A Leveling Build for Every Tree
- Every Shaman talent tree now has a **Solo Leveling** and a **Dungeon Leveling** build, on the 2026-10-15 talent tree (Elemental Mastery as the 31-point talent, Lava Burst at 21 points, Trial by Fire in place of Improved Fire Nova, the cheaper Stormstrike and Chain Lightning, the weaker Fire Nova). Gear Judge has a new caster model for Elemental and Restoration (Lightning Bolt, Chain Lightning, Flame Shock, Earth Shock, Lava Burst, Fire Nova, Searing and Magma Totems, from the Forever client's spell values).
	- **Solo Leveling**: **Enhancement** is still the fastest and about 6% faster than before. **Elemental** is new, about 33% slower: casters spend more time drinking. **Restoration** is new, about 35% slower, played like Elemental.
	- **Dungeon Leveling**: **Enhancement** stays as it is (within 1% of the best the search found). **Elemental** is new, about 8% behind: Fire Nova and Magma Totem on packs; Lava Burst isn't worth a point in groups in our model. **Restoration** healing is about 6% better per pull and is now scored with the log-calibrated healing model. **Tank: Dungeon Leveling** runs about 1.4% faster.
	- **Tank: AoE Farming** now takes Mental Dexterity in place of Flurry (Flurry needs Mental Dexterity at full rank first), for the same speed: about 150 mobs an hour with 4 mobs.

### 🩹 Priest, Shaman and Warlock: Kept Legal After the Patch
- The 2026-10-15 beta patch removed Shadow Affinity (Priest), Call of Thunder (Shaman) and Malediction (Warlock), and moved Improved Power Word: Shield, Mental Strength, Totemic Focus and Tidal Focus to other rows. The builds that used them now take a stand-in in the same tree (Dark Inspiration, Trial by Fire, Grim Reach and the build's own Affliction talents) and learn moved talents once their row opens. Priest and Shaman have since had their full leveling pass (above).

### 🏁 Fastest Solo Build Marked
- With more than one Solo Leveling build per class, the fastest one is now tagged **(Fastest)** in the build list. Each of the others says how much slower it levels in our model.
- Builds that come only from our model and haven't been tried in game are tagged **(Experimental)**, and their build info says so.

### ⚔️ Retribution: Dungeon Leveling Tip
- The build note now says to keep **Judgement of the Crusader** up on bosses (about a fifth more damage) and to skip it on trash, where each mob dies before it pays back. Beta combat logs show most Retribution Paladins never use it. Gear Judge's dungeon weights for this build now assume you do, on bosses. Updated in all eight languages.

### 🌍 Talent Names From the Game
- Talent names in the build guide now come from Gear Judge itself, which uses the game's own name in every language. They read the same as before, except in Russian, where Shifting Power and Improved Shifting Power now show in English, as the current Forever client does.
- Two older Cat build notes now write Natural Instinct in English in every language, and the Russian Cat notes do the same for Shifting Power, matching the names the Forever client shows.

## 🚀 v1.1.4

### ⚔️ Enhancement: Raid Rebuilt
- **New Talents**: Enhancement: Raid is now Enhancement 33 / Restoration 16 / Elemental 2 instead of Elemental 19 / Enhancement 32. A full talent search on the current wowsims Forever simulator found it about 6% stronger against both raid and dungeon bosses. Tidal Focus adds 5% melee hit, and Mana Tide Totem and Mindfulness carry the mana that Fire Nova and the shocks burn through. Spirit Weapons is gone (it added no damage) and Ancestral Knowledge goes to 5.
- **Leveling Order**: The new order still levels faster than Enhancement: Solo Leveling (about 5% in our model). Mana Tide Totem is the last point, at 60.
- The build note is updated in all eight languages.

### 🐻 Bear: Raid Rebuilt
- **New Talents**: Bear: Raid is now Balance 9 / Feral 42. It drops Furor, Naturalist, Primal Bite and Berserk (worth nothing or less against a raid boss in the simulator) for Heart of the Wild, Rend and Tear and Shredding Attacks: about 12% more threat and 16% more health at the same damage taken.
- **Level With Bear: Dungeon Leveling**: Bear: Raid no longer shares its talents with Bear: Dungeon Leveling, which still levels faster (Furor and Primal Bite help on packs). Level with that one and respec at 60.
- The build note is updated in all eight languages.

### 🩸 Affliction: Solo Leveling Drains
- **New Order, Same Talents**: Affliction: Solo Leveling now takes Improved Drains at 17-19 and Fel Concentration at 20 (they used to come in the 50s), and from there plays Drain Life instead of the wand to fill each fight. Forever's Drain Life deals its damage and heals you for it, so you rarely stop to eat. Pandemic and Malevolence follow at 22-28, Soul Siphon and Siphon Life at 30-33, and Malediction moves to 42-46. The 51 talents at 60 are the same.
- **About 22% Less Leveling Time** than the same build with a wand, in our model. The model can't see damage pushing back your channel; Fel Concentration is there to cut that.
- The build note is updated in all eight languages.

### ✨ Easier-to-See Next Talent
- **Gold Highlight**: The glow on the next talent to learn is now gold and brighter instead of green. Before, it blended into the green border that every learnable talent already has.
- **Order Numbers on the Tree**: Every talent your build still puts points into now shows a number in the top-left corner of its icon: the step of its next point in the build (1 is your first point at level 10, 51 your last at 60). Read the numbers in order to see the whole build on the tree; as you learn a rank, that talent's number moves on to its next step.
- **Steps in the Tooltip**: Hover a numbered talent to see every step the build puts into it, with the level of each, such as "12 (L21), 13 (L22), 20 (L29)". Ranks you already have are greyed out. Translated into all eight languages.

## 🚀 v1.1.3

### 📊 Build Notes Re-Simulated
- **Updated Build Notes**: The level-60 builds were re-run on the current wowsims Forever simulator (the 2026-10-08 build). No talents change, but eight build notes quoted old numbers and now say what the simulator says today: Arcane is within a few percent of Frost (Frost stays the raid build for Winter's Chill and its freezes); Summon Hawk is a smaller share of Beast Mastery's damage and its leads over Marksmanship and Survival are 10% and 20%; the Cat skips Furor because Forever refunds no energy for shifting, and Intellect no longer counts for it; Bear makes about the same threat as a Protection Warrior; Combat's leads over Mutilate and Hemorrhage are 10% and 14%; Enhancement is about 1.7 times Elemental. All eight languages updated.

### ⚔️ PvP Builds
- **New: PvP Category**: The Builds page has a fourth group, PvP, next to Max Level, Leveling and Farming, with DPS and Healer builds. A PvP build is a full 10-to-60 talent order for open-world PvP while leveling and for battlegrounds at 60.
- **PvP Weights Follow the Build**: With a PvP build active, Gear Judge scores your gear with its PvP weights at every level (more Stamina, armor and burst; hit stops at the player-vs-player caps), even if Gear for PvP is off.


### 🔀 Dual Specialization
- **A Build for Each Spec**: WoW Forever unlocks a second spec at level 40. Each spec now keeps its own build: reminders, the "next talent", off-build warnings and respec prompts follow the spec you're in, and Gear Judge's weights switch with it. Your current build choice moves to the spec you're in.
- **Talent Window Tabs**: the highlight and the panel follow the Primary or Secondary tab you're looking at, so you can plan your other spec with its own build.
- **Builds Page**: once you have two specs, Primary and Secondary buttons at the top choose which spec's build you're picking (* marks the active one).
- **Gear Judge's Other-Spec Line**: Gear Judge's tooltip line for your other spec uses that spec's build (including a PvP build's PvP weights).
- Nothing changes for characters with one spec. Dual Specialization can't be reached in the beta yet (level cap 30), so this has only been tested with simulated specs.

### 🛠️ Beta Patch 1.60.1.70291
- **Warrior Builds Updated**: The patch removed Boundless Rage, Improved Cleave, Precision and Toughness, added Furious Precision, Lingering Rage and Gore Drinker, and moved several talents (Anticipation is now Protection tier 2, Bastion tier 6, and Iron Will moved from Fury to Protection tier 1). The builds that used them would have stopped short of 51 points:
	- Arms: Raid takes Booming Voice instead of Boundless Rage (it now also lowers your shouts' rage cost). Arms: Dungeon Leveling and Arms: Solo Leveling take Lingering Rage, which keeps your rage longer between pulls.
	- Protection: Raid, Dungeon Leveling and AoE Farming spend Toughness's 5 points on Improved Sunder Armor, Concussion Blow, Vanguard and Last Stand (Improved Shield Wall and Iron Will for farming), in a new order for the moved tiers. Shield Slam still comes at 43 (48 for farming).
	- PvP: Arms keeps 3 points of Iron Will in Protection and adds Booming Voice to stay deep enough in Fury.
- **Druid Builds**: Predatory Instincts is now called Natural Instinct (and also adds healing from Intellect). The 6 builds with it use the new name.
---

## 🚀 v1.1.2

### 🌍 Translations
- **Translated**: The Talents plugin is now translated into every language WoW Forever launches with: German, Spanish (Spain and Latin America), French, Brazilian Portuguese, Russian, Korean and Traditional Chinese. Build names, build summaries and talent names are translated; talent names use the game's own names.
- **Fixed: Builds on Non-English Clients**: The plugin compared your talents to its builds by English name, but the game reports talent names in your language, so build tracking (next talent, on-track count, off-build points) couldn't work on non-English clients. It now matches the game's names to the builds' talents.

### 🐛 Bug Fixes
- **Fixed: Talents That Share a Translated Name**: In some languages two talents of one class have the same name (Portuguese Arcane Concentration and Arcane Focus, Portuguese Bane and Ruin, Korean Bane and Wrack, Traditional Chinese Divine Strength and Holy Power). One of them looked unlearned, so the panel asked for points you had already spent and called others off-build. Talents are now matched by their spell, not their name, so every talent is read correctly in every language.
- **Fixed: Talents From Other Classes' Builds**: In German, Spanish and other languages, a talent name could be mistaken for another class's talent with the same translation. Only your own class's talents are matched now.
- **Fixed: Missing Builds in the Talent Window**: The build picker beside the talent window had room for 8 buttons, so Paladins couldn't pick 5 of their 13 builds and classes with 8 builds lost "No build". It now shows every build.
- **Fixed: Panel Jumping Back**: The build panel snapped back beside the talent window every time it refreshed, even after you dragged it away. It now stays where you put it until you close and reopen the talent window.
- **Fixed: Gear Judge's "Back" and "Clear" Wording**: In German, French and Spanish the plugin's Back and Clear buttons changed the wording of Gear Judge's own Back (cloak) slot and Clear Baseline button. They now have their own text ("Go Back" and "Clear Build"), and shared words (slot, stat and profile names) use Gear Judge's own translations.
- **Fixed: Korean Protection Build Names**: In Korean, Warrior and Paladin Protection builds showed the same tree name. Paladin builds now say 보호 and Warrior builds 방어, like the game.
- **Fixed: Characters With the Same First Name**: WoW Forever names have two parts, and characters sharing a first name shared one build choice. Each character now keeps its own; your current choice carries over.

### ⚡ Performance
- **Less Work per Talent Point**: Spending a point fired three talent events, and each one read your whole talent tree several times (10–15 reads per point). The plugin now reads the tree once and refreshes once per change.
- **Faster Panel Updates**: The panel and the highlight now update as soon as you pick a talent in the window.

## 🚀 v1.1.1

### 🖼️ Redesigned for the Bigger Window
Gear Judge 3.2.0 makes the main window wider and taller, and the Talent Builds page now uses the room in three columns.
- **Left**: the category buttons (Max Level, Leveling or Farming; Tank, Healer or DPS; Solo or Dungeon) and the build list.
- **Middle**: the chosen build's name, summary, weights and progress, with **Use This Build** and **Clear** under them and the three settings at the bottom.
- **Right**: the talent order, which now scrolls the full height of the window with a colour key (taken, next, later). Before, it only got the space left under the build details, so a long summary left it very short.
- With all eight builds listed, the settings no longer run off the bottom of the page.
- **Fixed: Talent Order Out of Line**: A long talent line (for example "Improved Hammer of Justice 1-2/3") could wrap onto a second line, which pushed every talent below it one line away from its level. Each talent now has its own row beside its level, and a name too long for the column is cut short instead of wrapping.

---
## 🚀 v1.1.0

### ✨ Improvements
- **Builds Sorted by What You're Doing**: The Talent Builds page now groups builds the way you'd look for them. Choose **Max Level** (raid builds), **Leveling** or **Farming**, then **Tank**, **Healer** or **DPS**, then **Solo** or **Dungeon** for leveling builds. The role and Solo/Dungeon buttons show how many builds they hold, empty groups are greyed out, and the page opens on your active build's group (otherwise Max Level at 60 and Leveling before that). `/sgjt list` groups builds the same way.
- **Weights Labels Match the Builds**: The build page now names Gear Judge's profiles the same way as the builds (for example "Holy: Dungeon Leveling" while leveling, "Holy: Raid" at 60), and always shows the same name for a leveling profile. Gear Judge's own profiles were renamed to match every class's builds.
- **Builds for Every Class**: Each class now has raid builds and, where they make sense, Dungeon Leveling and Farming builds beside its Solo Leveling build. They were built with the wowsims Forever simulator (level-60 damage and tanking) and our leveling, healing and tank models, and each Dungeon Leveling build uses Gear Judge's matching Dungeon Leveling weights. The numbers quoted below come from those runs.

### ⚔️ Warrior
- **Arms: Raid** (`/sgjt set arms`): the level-60 build (Arms 34 / Fury 17, two-hander). Keep Rend up so Bloodthrill procs Overpower, Mortal Strike on cooldown, Slam and Spearing Strike to fill. About 12% more damage than dual-wield Fury and 20% more than two-hander Fury in the simulator.
- **Protection: Raid** (`/sgjt set prot`): the level-60 tank (Prot 38 with Deflection, Improved Heroic Strike and Cruelty). Improved Thunder Clap in place of Improved Sunder Armor; more threat and less damage taken than the Fury-Prot and Arms-Prot hybrids in the simulator.
- **Arms: Solo Leveling** (`/sgjt set solo`, updated): Improved Rend first and Bloodthrill at 30 (Overpower procs on a bleeding target), with Deflection, Improved Charge and Unbridled Wrath kept and Improved Heroic Strike and Sweeping Strikes dropped. About 11% faster than the old order in our model. At 60 it uses Gear Judge's Arms: Raid weights.
- **Arms: Dungeon Leveling** (`/sgjt set armsdungeon`): the solo Arms core with Sweeping Strikes at 30 for packs and Improved Heroic Strike in place of Deflection.
- **Protection: Dungeon Leveling** (`/sgjt set protdungeon`): tanking groups from 15 to 59. Avoidance first (the healer's mana slows a group most), Improved Revenge and Improved Thunder Clap for pack threat, then Toughness, Bastion, Cruelty and Shield Slam.
- **Protection: AoE Farming** (`/sgjt set farm`): level-60 pack farming. A Protection Warrior kills 3-5 level-60 mobs about as fast as Arms or Fury but takes a third of the damage: about 200 mobs an hour against 150. The raid tank's talents with Improved Sunder Armor in place of Defiance.

### 🛡️ Paladin
- **Raid tanks**: the Protection builds are listed as Max Level tank builds.
	- **Protection: Vanguard (Raid)** (was "Vanguard (Battle Tank)"), now the recommended raid tank: in the simulator's tank test it makes the most threat of the Paladin tank builds and takes the least damage, about 5% more threat and 4% less damage taken than Bulwark, because Vindication lowers the boss's attack power.
	- **Protection: Bulwark (Long Fights)** (was "Bulwark (Dungeon / Raid)"): keeps its cheaper seals, Judgements and Consecration for fights long enough to run Vanguard out of mana. Your selection stays as it is.
	- **Bastion** and **Arbiter**: unchanged.
- **Retribution: Raid** (`/sgjt set ret`): the level-60 build (Retribution 33 / Holy 18), built around seal-twisting with Twist of Light at 40: put Seal of Righteousness up just before each swing, then Seal of Command again, and the Echo applies the replaced seal on your next swing. About 19% more damage than without Twist of Light in the simulator, but it means re-sealing before almost every swing. Takes Instrument of Law for 20% less threat; no Holy Shock (Twist of Light leaves too few Holy points for it).
- **Holy: Raid** (`/sgjt set holy`): the level-60 raid healer, one of the first healer builds. Healing Light, Divine Favor, Reverence and Illumination first; Flash of Light is your main heal before raid gear, with Holy Light, Holy Shock and Light's Vigil for spikes. Pursuit of Justice and Guardian's Favor for raid utility.
- **Protection: Solo Leveling** (`/sgjt set solo`): renamed from Protection/Retribution Solo Leveling and listed as a Solo Leveling tank build.
- **Protection: Dungeon Leveling** (`/sgjt set protdungeon`): tanking groups through dungeons from 15 to 59. Precision early so your attacks land, Improved Seal of Fury at 20 (more mana back from higher-level dungeon mobs), Swift Judgement at 25 as an emergency taunt, Templar's Bulwark at 30, then Reckoning for threat in the 30s, Holy Shield at 40, then Benediction and Holy Conduit for cheaper Consecration, then Iron Creed.
- **Retribution: Solo Leveling** (`/sgjt set retsolo`) and **Retribution: Dungeon Leveling** (`/sgjt set retdungeon`): two-hander Retribution (Retribution 30 / Holy 21), split by how you play. Solo takes Pursuit of Justice (+15% speed) in the 20s for faster travel between mobs. Dungeon adds Repentance at 30 (crowd control for humanoids) and Instrument of Law at 40 (20% less threat, instant Hammer of Wrath), with Holy Conduit earlier for cheaper Consecration on packs and Purifying Power earlier for Exorcism against the Undead.

	All Retribution builds take Seal of Command at 20 and Sacred Arbiter at 25. Open each fight with Seal of the Crusader and Judgement: your melee hits keep Judgement of the Crusader on the target, and it adds its full bonus to Seal of Command, Holy Strike, Judgement, Exorcism and Holy Shock.
- **Holy: Solo Leveling** (`/sgjt set holysolo`): questing alone as Holy. Divine Strength and Improved Seals for damage, Holy Shock at 30, Light's Vigil at 40 (Vigil your target, then Holy Shock it again with no cooldown), then Retribution for Seal of Command and Pursuit of Justice. Slower than Retribution until the 50s, as expected for a healer.
- **Holy: Dungeon Leveling** (`/sgjt set holydungeon`): healing groups through dungeons. Mana talents first (your rest between pulls slows the group most), Holy Shock at 30, Light's Vigil at 40 for party healing, then Toughness, Guardian's Favor and Sacred Duty for when mobs turn on you.
- **Protection: AoE Farming** (`/sgjt set farm`): the first Farming build, replacing Consecrator (anyone who had Consecrator selected moves to it automatically). Gather 15-20 normal mobs, keep Consecration and Holy Shield up, and let Retribution Aura (30 + 10% of your spell power on every hit you take) do most of the killing. Holy Shield and Templar's Bulwark let you pull big packs, and Pursuit of Justice gathers the next pack faster.

### 🗡️ Rogue
- **Combat: Raid** (`/sgjt set combat`): the level-60 build (Assassination 18 / Combat 33) with swords. Slice and Dice up, Sinister Strike, Eviscerate at five combo points, Adrenaline Rush and Blade Flurry on cooldown. About 4% more damage than Backstab daggers, 8% more than Mutilate and 19% more than Hemorrhage in the simulator. It also farms best: Blade Flurry on two mobs at a time.
- **Combat: Solo Leveling** (`/sgjt set solo`): unchanged; checked against the new model, it's within 1% of the fastest Rogue leveling build. At 60 it now uses Gear Judge's Combat: Raid weights.
- **Combat: Dungeon Leveling** (`/sgjt set dungeon`): daggers for leveling through dungeons, where you stand behind the mob and can Backstab. Puncturing Wounds and Opportunity early, Murder for the many humanoid dungeon mobs, Blade Flurry for packs.

### 🏹 Hunter
- **Beast Mastery: Raid** (`/sgjt set bm`): the level-60 build (BM 34 / MM 17), with Trueshot Aura in place of Intimidation (bosses ignore the stun). About 19% more damage than Marksmanship and 23% more than Survival in the simulator.
- **Beast Mastery: Solo Leveling** (`/sgjt set solo`, replaces Marksmanship/Beast Mastery: Solo Leveling): Summon Hawk at 25, cast whenever it's ready to keep two hawks attacking (about 9% more kills an hour on its own), then Lethal Attacks, Efficiency, Ferocity, Careful Aim, Frenzy and Bestial Wrath at 40. About 7% faster than the old build in our model.
- **Beast Mastery: Dungeon Leveling** (`/sgjt set dungeon`): the same talents ordered for groups (your own damage talents first, Summon Hawk at 38).

### 🔮 Mage
- **Frost: Raid** (`/sgjt set frost`): the level-60 build. Ice Lance whenever Fingers of Frost is up. About 6% more damage than Arcane and 17% more than Fire in the simulator.
- **Frost: Solo Leveling** (`/sgjt set solo`): unchanged; it's still the best single-target leveling build in our model. At 60 it now uses Gear Judge's Frost: Raid weights.
- **Frost: AoE Leveling** (`/sgjt set aoe`): AoE grinding, the Mage leveling staple. Pull packs, Frost Nova, Blizzard. Harder to learn, but about 30% less leveling time than single-target Frost in our model. Mages get two solo leveling builds because not everyone can AoE grind.
- **Frost: Dungeon Leveling** (`/sgjt set dungeon`): the single-target Frost talents ordered for groups, with Blizzard and Cone of Cold on held packs.
- **Frost: AoE Farming** (`/sgjt set farm`): level-60 pack farming with Ice Barrier and Ice Block for safer big pulls.

### ✝️ Priest
- **Shadow: Raid** (`/sgjt set shadow`): the level-60 build (Discipline 20 / Shadow 31). Shadow Affinity, Shadow Reach and Silence in place of the solo build's Spirit Tap and Improved Psychic Scream. About 35-60% more damage than Smite in the simulator.
- **Holy: Raid** (`/sgjt set holy`) and **Discipline: Raid** (`/sgjt set disc`): the level-60 healers. Holy (Prayer of Mending, Spiritual Guidance) heals about 15% more in our model; Discipline (Penance, Divine Aegis, Power Infusion) is the stronger tank healer and brings Power Infusion.
- **Shadow: Solo Leveling** (`/sgjt set solo`): unchanged; it's still the fastest Priest leveling build in our model. At 60 it now uses Gear Judge's Shadow: Raid weights.
- **Shadow: Dungeon Leveling** (`/sgjt set shadowdungeon`): Shadow Affinity early for less threat, Mind Flay and Vampiric Embrace so your damage heals the group, Silence for casters, Shadowform at 40.
- **Holy: Dungeon Leveling** (`/sgjt set holydungeon`) and **Discipline: Dungeon Leveling** (`/sgjt set discdungeon`): healing groups through dungeons, mana talents first since your rest between pulls slows the group most. Discipline is about 6% faster until Prayer of Mending; Holy grows into the Holy raid healer.
- **Shadow: Multi-DoT Farming** (`/sgjt set farm`): Shadow Word: Pain and Devouring Plague on 4-5 mob packs, with shields and fears. Risky, but about 225 mobs an hour against 120 single-target in our rough model.

### 💀 Warlock
- **Demonology: Raid** (`/sgjt set demo`): the level-60 Demonic Pact build. About 19% more damage than Affliction and 28% more than DS/Ruin in the simulator.
- **Affliction: Solo Leveling** (`/sgjt set solo`): now Affliction all the way, with no respec at 30. About 20% faster than the old Affliction-to-Demonology respec in our model, and no respec cost. If you already made the old respec to Demonology, the guide will now flag those points as off-build: switch to Demonology: Raid (it levels as Demonology too), or reset to Affliction at a trainer.
- **Affliction: Dungeon Leveling** (`/sgjt set dungeon`): the Affliction talents ordered for groups, DoTs on every pack mob.
- **Demonology: AoE Farming** (`/sgjt set farm`): Soul Link with Rain of Fire or Hellfire on 4-5 mob packs. Rough and risky, but several times the kills of single-target farming.

### ⚡ Shaman
- **Enhancement: Raid** (`/sgjt set enh`): the level-60 two-hander build (Elemental 19 / Enhancement 32), with Elemental Devastation turning shock crits into melee crits. About 1.8 times the damage of Elemental in the simulator, and it levels about 2.6% faster than the solo build in our model.
- **Elemental: Raid** (`/sgjt set ele`): Elemental 31 with Enhancement and Restoration mana talents. About 43% behind Enhancement in the simulator, because Elemental runs out of mana in Forever.
- **Restoration: Raid** (`/sgjt set resto`): Chain Heal with Riptide, Water Shield (mana back on heal crits), Mana Tide and Nature's Swiftness. Heals about as much as a Holy Priest in our model.
- **Enhancement: Solo Leveling** (`/sgjt set solo`): unchanged. At 60 it now uses Gear Judge's Enhancement: Raid weights.
- **Enhancement: Dungeon Leveling** (`/sgjt set enhdungeon`): the raid talents ordered for groups.
- **Restoration: Dungeon Leveling** (`/sgjt set restodungeon`): the Restoration raid talents with the mana talents first.
- **Tank: Dungeon Leveling** (`/sgjt set tank`): a one-hander, a shield and Rockbiter Weapon with Spirit Weapons (+30% threat), Earth Shock, Fire Nova, Lightning Shield and Stormstrike. Weaker than a Warrior below 25, then about 10-17% faster runs in our model.
- **Tank: AoE Farming** (`/sgjt set farm`): pull about 4 normal mobs at 60 and burn them with Magma Totem, Fire Nova and Lightning Shield. About 170 mobs an hour against 78 single-target in our rough model.

### 🐾 Druid
- **Cat: Raid** (`/sgjt set cat`): the level-60 Feral build (Balance 9 / Feral 35 / Restoration 7), the same talents as the solo build. About 49% more damage than Balance in the simulator.
- **Balance: Raid** (`/sgjt set balance`), replacing Balance: Leveling (anyone who had it selected moves to it automatically): Improved Starfire instead of Improved Wrath, Reflection and Subtlety, Moonkin Form at 42. About a third behind Cat in the simulator.
- **Restoration: Raid** (`/sgjt set resto`): Rejuvenation and Regrowth with Nature's Splendor, Wild Growth, Swiftmend and Nature's Swiftness.
- **Bear: Raid** (`/sgjt set bear`): Maul, Swipe and Primal Bite with Thick Hide, Feral Swiftness, Natural Reaction and Furor. In the simulator's raid test it takes about 6% less damage than a Warrior but makes about 13% less threat.
- **Feral Cat: Solo Leveling** (`/sgjt set solo`, updated): now the Cat raid talents in a questing order, dropping Furor and Natural Shapeshifter: in the simulator, powershifting loses about 5% damage, so don't powershift. About 3% faster in our model, and no respec at 60. If you followed the old build, the guide will flag your Furor and Natural Shapeshifter points as off-build.
- **Cat: Dungeon Leveling** (`/sgjt set catdungeon`): the raid talents ordered for groups, where you can Shred from behind.
- **Restoration: Dungeon Leveling** (`/sgjt set restodungeon`): the Restoration raid talents with the mana talents first.
- **Bear: Dungeon Leveling** (`/sgjt set beardungeon`): the Bear: Raid talents. About as fast a dungeon tank as a Protection Warrior from 20 in our model (weak before Swipe).

-------------------------------------------------------------------------

## 🚀 v1.0.0

### ✨ New Plugin
- **Talent Build Guide for WoW Forever**: Pick a talent build and the plugin guides you from level 10 to 60:
	- On level-up it names the next talent to take, in chat and on screen.
	- In the talent window the next talent glows, and a panel beside the window shows your progress, the next five talents with the level each is planned for, and any points spent off-build.
	- When a point goes into a talent the build doesn't use, you get a one-time warning.
	- Builds can include a respec: at the set level you're told to reset your talents at a trainer, and once you have, the guide and the stat weights switch to the new spec. A respec that differs from the build by a few points still counts. The guide ends the old spec the level before the respec, so it never plans points you won't spend.
	- Gear Judge's stat weights follow the build: its leveling role (for example the Protection tank weights) applies from your first point, and its level-60 profile applies at 60. Turn this off with `/sgjt link off`.
- **Builds at Launch**: Every class has a **Solo Leveling** build, listed first: the fastest way to level alone without being a glass cannon. Each spec was compared on kill speed, time spent resting and surviving an extra mob:
	- **Warrior:** Arms with a two-hander.
	- **Paladin:** Protection with a Retribution dip, built for pulling packs.
	- **Rogue:** Combat swords.
	- **Hunter:** Marksmanship/Beast Mastery, with the pet tanking.
	- **Mage:** Frost.
	- **Priest:** Shadow.
	- **Warlock:** Affliction to 30, then a respec to Demonology (Soul Link) for the rest of the way.
	- **Shaman:** Enhancement.
	- **Druid:** Feral Cat, with Shifting Power.

	Paladins also get five Protection builds:
	- **Bulwark (Dungeon / Raid)**: the default tank build.
	- **Consecrator (Pack-Puller)**: big pulls, mana-neutral with Consecration down.
	- **Bastion (Max Prot)**: every Protection talent.
	- **Arbiter (Holy Strike)**: Judgement and Holy Strike focused.
	- **Vanguard (Battle Tank)**: more damage for a little less survival.

	Druids also get a Balance (Moonkin) leveling build, slower than Cat to about 45 but faster and safer after that. Every build is checked against Forever's talent rules: one point per level from 10, tier requirements, minimum levels and maximum ranks.
- **Talent Builds Page in the Gear Judge Window**: A new sidebar button opens a page listing your class's builds. Click one to see:
	- what it's for;
	- which Gear Judge weight profiles it uses while leveling and at 60, and its respec if it has one;
	- your progress and next talent;
	- the full level-by-level talent order, with points you've already spent in green and the next one in gold.

	**Use This Build** and **Clear** set the build. Checkboxes turn on or off whether the weights follow the build, the level-up reminders, and the panel beside the talent window.
- **Commands**: `/sgjt` opens the build panel. The panel's **Change Build** button picks a build. You can also use these commands:
	- `/sgjt list` lists your class's builds.
	- `/sgjt set <name>` picks one, for example `/sgjt set solo` or `/sgjt set bulwark`.
	- `/sgjt next` shows the next talent.
	- `/sgjt clear` removes the build.
	- `/sgjt remind on|off` turns the level-up reminders on or off.
