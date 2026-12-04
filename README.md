# AchievementHelper

[![Ko-fi](https://img.shields.io/badge/Ko--fi-Support-FF5E5B?style=flat-square&logo=ko-fi&logoColor=white)](https://ko-fi.com/bokeher)

A quality-of-life mod that enhances Valheim's built-in achievement system — making tracking easier with **more detailed progress**, **in-game filters**, and **clear indicators showing what's missing**, while staying spoiler-free by default and **100% safe for existing characters and worlds**.

## What It Does
- **Spoiler-Free by Default** — Bosses, story secrets, uncompleted entries, and undiscovered biomes stay hidden as `???` until you choose to reveal them.
- **Grouped by Biome Progression** — Checklist achievements are organized by biome with `completed / total` headers, plus a **Hide Completed** filter to show only what's left.
- **Merge Progress Across All Characters (Optional)** — Track only your current character (default) or combine progress across all your characters, with optional Steam unlock import.
- **In-Game Filters, Badges & Tooltips** — Filter crafting, cooking, and building menus to show only missing achievement items, with `!` badges and tooltips in stations, inventory, and chests.
- **Enemy Health Bar Icons** — Spot undefeated enemies and missing trophies in the world at a glance.
- **One-Click Valheim Wiki** — Click any revealed or completed checklist entry to open its Valheim Wiki page in your browser.
- **100% Client-Side & Save-Safe** — Runs only on your PC (not required by other players on the server) and never modifies save files. Safe to add, turn off, or remove at any time.
- **Fully Configurable** — Every feature can be turned on or off individually.

> **Want every detail?** See the full [Feature Overview (concept.md)](https://github.com/Bokeher/AchievementHelper/blob/main/concept.md).

---

## Feature Showcase

### Achievements Tab
Track `%` progress directly on locked achievement tiles while keeping bosses and story secrets concealed until you choose to reveal them.

![Achievements Tab](https://raw.githubusercontent.com/Bokeher/AchievementHelper/main/docs/screenshots/01-achievements-tab.jpg)

### Biome Progression & Hide Completed
Checklist achievements are grouped by biome progression with `completed / total` headers. Toggle **Hide Completed** to instantly show only what's left, or click any `???` entry whenever you want to reveal it.

| Filter OFF | Filter ON |
| :---: | :---: |
| ![Biome Grouping - Filter OFF](https://raw.githubusercontent.com/Bokeher/AchievementHelper/main/docs/screenshots/02-biome-grouping.jpg) | ![Biome Grouping - Filter ON](https://raw.githubusercontent.com/Bokeher/AchievementHelper/main/docs/screenshots/02-biome-grouping-on.jpg) |

### One-Click Valheim Wiki
Click any revealed entry in a checklist to open its Valheim Wiki page directly in your browser.

![One-Click Valheim Wiki](https://raw.githubusercontent.com/Bokeher/AchievementHelper/main/docs/screenshots/07-wiki-links.jpg)

### Crafting & Cooking Filters
Filter any crafting or cooking station to show only recipes still needed for achievements (`Not Crafted` / `Not Cooked` with remaining count), with `!` badges marking missing recipes.

| Filter OFF | Filter ON |
| :---: | :---: |
| ![Crafting Filter - OFF](https://raw.githubusercontent.com/Bokeher/AchievementHelper/main/docs/screenshots/03-crafting-cooking.jpg) | ![Crafting Filter - ON](https://raw.githubusercontent.com/Bokeher/AchievementHelper/main/docs/screenshots/03-crafting-cooking-on.jpg) |

### Inventory & Chest Badges + Tooltips
Spot missing achievement items directly in your inventory and chests with a corner `!` badge (configurable corner) and clear tooltips for uncrafted items, uncooked dishes, uneaten food, uncollected trophies, and uncaught fish.

![Inventory Badges and Tooltips](https://raw.githubusercontent.com/Bokeher/AchievementHelper/main/docs/screenshots/04-inventory-tooltips.jpg)

### Building Menu Filter & Indicator
Use the **Not Built** filter in your build menu to show only unbuilt achievement pieces, marked with a corner `!` badge and `Not built for achievement` under the piece description.

**Filter OFF**

![Building Menu - Filter OFF](https://raw.githubusercontent.com/Bokeher/AchievementHelper/main/docs/screenshots/05-building-menu.jpg)

**Filter ON**

![Building Menu - Filter ON](https://raw.githubusercontent.com/Bokeher/AchievementHelper/main/docs/screenshots/05-building-menu-on.jpg)

### Enemy Health Bar Indicators
Undefeated achievement enemies display a **crossed-swords** icon next to their health bar, and enemies whose trophy you haven't collected yet display a **trophy cup** icon.

![Enemy Health Bar Icons](https://raw.githubusercontent.com/Bokeher/AchievementHelper/main/docs/screenshots/06-enemy-hud.jpg)

For the complete list of features and behavior, see [concept.md](https://github.com/Bokeher/AchievementHelper/blob/main/concept.md).

---

## Configuration
All features can be turned on or off and customized.

- **In-Game (Recommended):** Install [ConfigurationManager](https://thunderstore.io/c/valheim/p/Azumatt/Official_BepInEx_ConfigurationManager/) and press **`F1`** in-game to change any setting live — changes apply immediately without restarting.
- **Config File:** Edit `Valheim/BepInEx/config/com.bokeher.achievementhelper.cfg` (or use your mod manager's built-in config editor).

### Key Settings
- **Progress Mode (`Character` / `Global`):** Defaults to `Character` (current character only). Switch to `Global` to combine progress across all your characters without ever editing save files.
- **Import Steam Unlocks (`Off` / `On`):** Turn on to mark achievements already unlocked on your Steam account as completed in-game.
- **Inventory Badge Position:** Defaults to `TopLeft` — can be moved to any corner (`TopLeft`, `TopRight`, `BottomLeft`, `BottomRight`).

---

## Installation

### Thunderstore (Recommended)
Install using the [Thunderstore Mod Manager](https://www.overwolf.com/app/Thunderstore-Thunderstore_Mod_Manager) (or **r2modman** / **Gale**) and launch Valheim through your mod manager.

### Manual
1. Install [BepInExPack_Valheim](https://thunderstore.io/c/valheim/p/denikson/BepInExPack_Valheim/).
2. Place `AchievementHelper.dll` into `Valheim/BepInEx/plugins/AchievementHelper/`.

---

## Contact & Bug Reports
Found a bug, a misclassified item, or have a suggestion?

- **Discord:** `@bokeher` *(feel free to send a friend request / DM)*
- **GitHub Issues:** [Report a bug or suggestion](https://github.com/Bokeher/AchievementHelper/issues)

This mod is open source — view the code on [GitHub](https://github.com/Bokeher/AchievementHelper).

## Support
If this mod helped you, please consider supporting me on Ko-fi:

[![Support me on Ko-fi](https://img.shields.io/badge/Support%20me%20on%20Ko--fi-FF5E5B?style=for-the-badge&logo=ko-fi&logoColor=white)](https://ko-fi.com/bokeher)

## Credits
- `crossed-swords` icon by [Lorc](https://game-icons.net/1x1/lorc/crossed-swords.html) (CC BY 3.0)
- `trophy-cup` icon by [Delapouite](https://game-icons.net/1x1/delapouite/trophy-cup.html) (CC BY 3.0)

---

## Building from Source

### Prerequisites
- [.NET SDK](https://dotnet.microsoft.com/download)
- Valheim installed with [BepInExPack_Valheim](https://thunderstore.io/c/valheim/p/denikson/BepInExPack_Valheim/)

### Steps
1. Clone the repository:
   ```powershell
   git clone https://github.com/Bokeher/AchievementHelper.git
   cd AchievementHelper
   ```
2. Copy `Directory.Build.props.example` to `Directory.Build.props` and set `<ValheimDir>` to your Valheim installation folder:
   ```xml
   <ValheimDir>C:\Program Files (x86)\Steam\steamapps\common\Valheim</ValheimDir>
   ```
   *(Alternatively, pass `-p:ValheimDir="C:\Path\To\Valheim"` directly to `dotnet build`.)*
3. Restore dependencies and build:
   ```powershell
   dotnet restore
   dotnet build
   ```
   - Output DLL: `bin/Debug/net48/AchievementHelper.dll`
   - To copy it directly into `Valheim/BepInEx/plugins/AchievementHelper/`, run:
     ```powershell
     dotnet build -p:CopyToPlugins=true
     ```

### Useful Commands
- Build, copy the plugin to `BepInEx/plugins/`, and launch Valheim via Steam:
  ```powershell
  .\run-valheim.cmd
  ```
- Create a Release Thunderstore `.zip` package (`dist/AchievementHelper-<version>.zip`):
  ```powershell
  .\pack-release.ps1
  ```
