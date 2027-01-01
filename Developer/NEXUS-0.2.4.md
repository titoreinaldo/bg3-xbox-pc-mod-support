# Nexus update for 0.2.4

The [Nexus Files tab](https://www.nexusmods.com/baldursgate3/mods/25204?tab=files) uses the **0.2.3 Main file** as the base and **0.2.4** as a small desktop update. Extract the two separately. Close the game and manager, back up your current App folder, and replace only `App/BG3ModManager.dll` with the file from the update. Keep your existing `Data` and `SetupBackups`.

For a new installation, apply the update before the first **Set up**. Existing 0.2.3 users can skip setup. If you have the full 0.2.4 GitHub bundle, you already have the same DLL.

The Nexus update contains the replacement manager library, installation notes and MIT notices. Applying the update to 0.2.3 gives exactly the same 539 files under `App/` as the [complete 0.2.4 package](https://github.com/titoreinaldo/bg3-xbox-pc-mod-support/releases/tag/v0.2.4). The native loader, Script Extender and MCM are unchanged.

## SHA-256

```text
98485c396376c95099647d85a56528c6fcfa40d4a449bb14ef46d8241b7e3c56  BG3-Xbox-Mod-Manager-Update-0.2.4.zip
a663c84710aa2ea284a63edeefeaf15fddac4cdcbc3ce8f41348dbcdbe701cd3  App/BG3ModManager.dll
```

## Notice correction

The Nexus listing currently participates in Donation Points. The opt-out sentence in the older package notices, also carried into the 0.2.4 ZIPs, is out of date. The downloads remain free and the component licenses are unchanged.
