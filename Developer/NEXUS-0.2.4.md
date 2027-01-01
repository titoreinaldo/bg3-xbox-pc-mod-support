# Nexus downloads for 0.2.4

**New installation.** Use the **full 0.2.4 ZIP**. It contains the manager, its .NET runtime, the Xbox PC Script Extender and optional MCM. Extract it to a writable folder outside the game, keep the files together and follow [First installation](../README.md#first-installation). Skip the small upgrade. You do not need 0.2.3.

[Full GitHub release](https://github.com/titoreinaldo/bg3-xbox-pc-mod-support/releases/tag/v0.2.4) · [Nexus Files](https://www.nexusmods.com/baldursgate3/mods/25204?tab=files)

On Nexus, look for **BG3 Xbox Mod Manager 0.2.4 - Full download** under **Main files** (file 141428). The upload is identical to the GitHub player ZIP. If Nexus displays a scan or review notice, wait for the **Manual download** button next to this file. The Nexus listing is opted out of Donation Points.

## Optional upgrade for an existing 0.2.3 installation

Use [Optional upgrade from 0.2.3 to 0.2.4](https://www.nexusmods.com/baldursgate3/mods/25204?tab=files&file_id=141424) under **Update files**. This 398 KB download contains one replacement manager library, instructions and MIT notices. It requires the existing 0.2.3 app.

1. Close BG3 and the desktop manager. Back up your existing **App** folder.
2. Extract the small update to a separate folder. Copy only `App/BG3ModManager.dll` over the matching file in your existing **App** folder. Keep **Data** and **SetupBackups**.
3. Launch your usual `BG3ModManager.exe` and check for **0.2.4** in the title. You can skip **Set up**.

This gives the same 539 files under `App/` as the full 0.2.4 download. The desktop executable, native loader, Script Extender and MCM are unchanged. [What changed in 0.2.4](RELEASE-0.2.4.md) · [Source and build steps](../BUILDING.md)

## SHA-256

```text
7cbc8e2fb6254d1387f632d184cc7586b87eae8788b0bac3a8544da0ce3be5bf  BG3-Xbox-Mod-Manager-0.2.4.zip
98485c396376c95099647d85a56528c6fcfa40d4a449bb14ef46d8241b7e3c56  BG3-Xbox-Mod-Manager-Update-0.2.4.zip
a663c84710aa2ea284a63edeefeaf15fddac4cdcbc3ce8f41348dbcdbe701cd3  App/BG3ModManager.dll
```
