# AchievementHelper — Feature Overview

## General
- **Read-Only & Save-Safe:** Never modifies character or world save files.
- **Progress Mode:** Switch between **Character** (default; tracks only your current character) and **Global** (combines progress across all characters — adding up counters and checklists, and keeping your highest records — and unlocks achievements when combined progress reaches 100%).
- **Include Cheated Characters:** Optional setting (off by default) to include characters that have used cheats in **Global** mode.
- **Import Steam Unlocks:** Optional setting (off by default) to mark achievements already unlocked on your Steam account as completed in-game.
- **Configurable:** Individual features (tooltips, badges, filters, enemy icons, spoiler rules) can be turned on or off in the mod config, with UI changes updating live.

## 1. Achievements Tab
- **Spoiler-Free by Default:** Keeps boss and story-secret achievements concealed while showing non-spoiler hidden achievements (such as quirky survival challenges). You can turn this off in the config to keep all hidden achievements concealed like in the base game.
- **Biome Progression Grouping:** Groups checklist achievements (enemies, bosses, minibosses, craftable items, weapons, cooked dishes, edible foods, trophies, fish and build pieces) by biome progression with `completed / total` headers (e.g., `4 / 10`). Biome names stay hidden as `???` until revealed, or you can click a biome header to reveal it manually.
- **Per-Entry Reveal & Hide:** Uncompleted requirements are hidden as `???` by default. Click any `???` row to reveal it, use **Reveal** to show all requirements for that achievement, or **Hide** to conceal them again. Revealed entries are remembered.
- **Hide Completed Filter:** Lets you view only incomplete achievements on the main tab and only incomplete requirements in achievement details (hiding finished entries and completed biome sections as you browse until you turn it off).
- **Quick Wiki Links:** Click any revealed or completed entry in a checklist achievement to open its Valheim Wiki page in your browser.
- **Completion Percentage on Tiles:** Shows completion `%` directly on locked checklist and counter achievement tiles.
- **Reveal All / Hide All Button:** A single button in the corner of the achievements screen lets you reveal all hidden achievements and requirements at once, or hide them all again.
- **Always Show Counter Progress:** Milestone and counter achievements always display their numeric progress (e.g., `5 / 500`).
- **Expanded Visibility Levels:** Vanilla Valheim only has two states (**Visible** and **Concealed**). AchievementHelper expands this into four levels so you can track progress without spoilers:
  - **Always Visible:** Milestone and counter achievements show their requirements and progress (e.g., `5 / 500`) right away.
  - **Revealable:** Checklist achievements show your progress count while keeping uncompleted names hidden as `???` — click any `???` entry (or the **Reveal** button) whenever you want to see what's missing.
  - **Simple:** Straightforward one-off achievements appear on the main list without a details popup.
  - **Concealed:** Bosses and story secrets stay completely hidden until unlocked (or revealed with **Reveal All**).
- **Details Window Title:** Shows the actual achievement name at the top of the details window instead of a generic header.

## 2. Crafting
- **Not Crafted Filter & Badge:** Adds a **Not Crafted** filter button at crafting stations with a count of how many achievement recipes are left (e.g., `Not Crafted (12)`), plus a `!` badge on uncrafted achievement recipes. When active, shows only uncrafted achievement recipes and turns off when switching to Upgrade (and optionally when closing inventory).
- **Item Tooltip:** Displays `Not crafted for achievement` on uncrafted achievement items.

## 3. Cooking & Eating
- **Not Cooked Filter & Badge:** Adds a **Not Cooked** filter button (with a remaining count) and `!` badge at cooking stations for uncooked dishes, including unbaked recipes whose baked or roasted version is still missing.
- **Cooking & Eating Tooltips:** Displays `Not cooked for achievement` on uncooked dishes, `Not eaten for achievement` on uneaten edible foods, and missing cooked/eaten status on raw cookable items.

## 4. Inventory & Chests
- **Corner `!` Badge:** Displays a corner `!` badge (configurable corner) on items in your inventory and chests that are still missing for crafting, cooking, eating, trophy, or fish achievements (including raw cookable items whose cooked version is missing).
- **Trophy & Fish Tooltips:** Displays `Not collected for achievement` on uncollected trophies (counted when a trophy is added to your inventory) and `Not caught for achievement` on uncaught fish (counted only when a fish is caught with a fishing rod).

## 5. Building
- **Unbuilt Piece Indicator:** Displays a corner `!` badge on unbuilt achievement pieces in the build menu and appends `Not built for achievement` under the piece description.
- **Not Built Filter:** Adds a **Not Built** filter button to the build menu with a count of how many pieces are left. Shows only unbuilt achievement pieces, refreshes immediately after placing a piece, stays active while holding the tool (configurable), and resets when unequipping the tool.

## 6. Enemies
- **Undefeated Indicator:** Displays a crossed-swords icon next to the health bar of non-boss, non-tamed enemies not yet defeated for the achievement.
- **Missing Trophy Indicator:** Displays a trophy cup icon next to the health bar of non-boss, non-tamed enemies whose trophy has not been collected yet.
