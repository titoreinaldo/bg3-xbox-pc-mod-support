## What changed

- **Enable Achievements** now saves both on and off, even with **Export Default Values** off. Returning other Script Extender settings to their defaults also clears stale overrides. The manager preserves unknown options and keeps the Xbox updater local.
- **Startup recovery** is available if desktop preferences or shortcuts prevent the manager from reopening. Hold **Shift** while launching `App/BG3ModManager.exe` and confirm the reset. Your old preferences go to a new `App/Data/Recovery-*` folder. Mod order, saves and setup backups stay in place.
- The window now shows 0.2.4 and the update link goes to the current repository. Script Extender v33, MCM and the native loader are unchanged from 0.2.3.

## Upgrade from 0.2.3

Close BG3 and the manager. Back up your existing App folder. Extract **BG3-Xbox-Mod-Manager-0.2.4.zip** separately and copy just `App/BG3ModManager.dll` over the matching file in your existing App folder. Keep `Data` and `SetupBackups`. Open the same manager shortcut as before. No need to run **Set up** again.

For a first installation, follow the [installation instructions](https://github.com/titoreinaldo/bg3-xbox-pc-mod-support/blob/v0.2.4/README.md#first-installation).

## Checks and limits

51 automated checks passed. In a separate test folder the desktop UI saved **Enable Achievements** on, kept it on across a restart, then saved it off again. The recovery prompt preserved both damaged preference files. The unchanged runtime loaded on Xbox PC package **1.8.910.0**, BG3 **4.1.1.7631656** (DX11). MCM opened and an existing modded campaign loaded.

The setting controls the extender flag. Xbox achievement delivery remains unverified. A reported Trials of Tav crash remains open. See [troubleshooting](https://github.com/titoreinaldo/bg3-xbox-pc-mod-support/blob/v0.2.4/README.md#troubleshooting) for the details needed to investigate.

## Downloads

- **BG3-Xbox-Mod-Manager-0.2.4.zip** for players on Windows x64 using the Xbox app or Microsoft Store.
- **BG3-Xbox-PC-Corresponding-Source-0.2.4.zip** for developers, with full corresponding sources, licenses and build instructions.
- **SHA256SUMS-0.2.4.txt** for archive and binary verification.

Experimental community port. Norbyte's Script Extender, LaughingLeader's manager, Volitio/AtilioA's MCM and other components retain their licenses.
