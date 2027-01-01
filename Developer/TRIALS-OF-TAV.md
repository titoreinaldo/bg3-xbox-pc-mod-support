# Trials of Tav on Xbox PC

If the game closes when you accept a starting prompt, check the exported order first. The exact cause of the [reported crash](https://www.nexusmods.com/baldursgate3/mods/25204?tab=posts) remains unconfirmed. Keep an existing campaign and its mod list intact. Use a separate test profile and a fresh character for experiments.

## Check the edition

Both editions use the file **CombatMod.pak**, the folder **CombatMod** and the same mod ID. Installing one can replace the other. A previously saved order references that same ID, so check the name and version in the desktop manager before exporting. Use one edition at a time. Avoid switching editions partway through a campaign.

| Edition inspected on 1 January 2027 | Active order, from top to bottom | Script Extender minimum in the package |
| --- | --- | --- |
| [Original 1.12.1](https://www.nexusmods.com/baldursgate3/mods/9907?tab=files) | Trials of Tav | 18 |
| [Reloaded 2.3.5.1](https://www.nexusmods.com/baldursgate3/mods/14430?tab=files) | [Advanced Tabletop Spells 1.1.9.2](https://www.nexusmods.com/baldursgate3/mods/14429?tab=files), then Trials of Tav Reloaded | 30 |

The Reloaded download prompt mentions 1.1.9.1. The [author's pinned post](https://www.nexusmods.com/baldursgate3/mods/14430?tab=posts), the main file description, and the dependency embedded in Reloaded 2.3.5.1 all specify **1.1.9.2**. Follow the author's matching instructions for other releases.

1. With BG3 closed, open the desktop manager. Verify the selected Xbox profile.
2. For Reloaded, put **Advanced Tabletop Spells** in **Active** above Reloaded. Leaving it inactive excludes it from the exported order when automatic dependency inclusion is off.
3. Choose **Export Order to Game**. Start BG3 normally from the Xbox app. Check the main menu for **Script Extender v33 loaded**.
4. If the game warns about missing mods, cancel. Recheck the selected profile, files and edition before loading the save.

## Optional read-only check

[Check the exported order](Test-TrialsOrder.ps1) with PowerShell 7 if you already use it. The script looks for a single Xbox profile or checks the file you select. It leaves the file unchanged. Review it before running. The manual steps above also work if scripts are disabled.

From the repository's Developer directory, run the following command for a single Xbox profile.

~~~powershell
.\Test-TrialsOrder.ps1
~~~

If you have more than one profile, specify a local copy of the intended order.

~~~powershell
.\Test-TrialsOrder.ps1 -ModSettings '.\modsettings.lsx'
~~~

**OriginalOrder** and **ReloadedOrder** identify the known exported versions. **Inactive** means the order has no Trials entry. Other results explain what to check. The script cannot verify which package is currently on disk, which mods the game loaded, or whether the renderer initialized correctly.

## If it still crashes

Include the Xbox package version, in-game build, Script Extender version, exact Trials edition, dependency version and active order. Say whether the crash occurs before the welcome prompt, after choosing to start, when skipping to camp, or when enabling roguelike mode. Include the first relevant error if a log is available. Redact personal paths, account IDs and save information. There is no need to share executables or a full save.

## What was tested

The 0.2.4 manager libraries parsed the PAK files from both Nexus downloads separately. Both orders survived export and re-import. With automatic inclusion enabled the manager placed the available spells dependency first. In a separate Lua simulation, Reloaded displayed a dependency warning for a missing or outdated package and continued initialization. An absent UI root caused a Lua error in both simulated clients. The simulation used mock game services and does not establish a cause for a native crash. Neither edition was added to an existing campaign.

The [fixture tests](Test-TrialsOrder.Tests.ps1) cover both recognized orders, wrong order, missing or different versions, duplicate entries and invalid XML. Run them on a local checkout with PowerShell 7.
