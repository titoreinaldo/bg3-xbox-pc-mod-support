# BG3 Mod Support for the Xbox App on PC

**[Download the 0.2.4 player ZIP](https://github.com/titoreinaldo/bg3-xbox-pc-mod-support/releases/download/v0.2.4/BG3-Xbox-Mod-Manager-0.2.4.zip)** · [Release notes, checksums and source](https://github.com/titoreinaldo/bg3-xbox-pc-mod-support/releases/tag/v0.2.4) · [Nexus Mods](https://www.nexusmods.com/baldursgate3/mods/25204)

This unofficial build of BG3 Mod Manager detects your Xbox PC game and mod profile. It installs the compatible Script Extender and, optionally, Mod Configuration Menu (MCM). You can import mods and export a load order from the desktop app. The ZIP includes the .NET runtime.

**0.2.4** fixes settings that stayed on their previous value, including **Enable Achievements**, and adds a way to recover desktop preferences if the manager stops opening.

If you use Nexus, follow the [0.2.3 base and 0.2.4 update instructions](Developer/NEXUS-0.2.4.md). The GitHub player ZIP includes the complete app.

## Upgrade from 0.2.3

1. Close BG3 and the desktop manager. Back up the entire existing **App** folder.
2. Extract the new download to a separate folder. Copy only `App/BG3ModManager.dll` into your original **App** folder, replacing the same file.
3. Start your usual `BG3ModManager.exe`. The window should show **0.2.4**. Leave **Data** and **SetupBackups** in place. You can skip **Set up**.

This upgrade changes one manager DLL. The bundled Xbox loader, Script Extender and MCM are unchanged from 0.2.3. Keep older setup records if you are upgrading from an earlier package.

## First installation

1. Keep a save from before modding. Start BG3 once through the Xbox app, open its in-game Mod Manager and quit the game.
2. Extract the complete **BG3-Xbox-Mod-Manager-0.2.4.zip** to a writable folder outside the game.
3. Open **App/BG3ModManager.exe** and click **Set up**. Leave MCM checked if you want its in-game menu. If prompted for a folder, use **Xbox app → BG3 → Manage → Files → Browse** to find **Content**.
4. Launch BG3 normally. On the main menu look for **Script Extender v33 loaded** and, if installed, **Mod Configuration Menu**.

Keep the files in **App** together. **Xbox PC → Undo setup** uses the original backups and stops if a file has since changed. Keep any later changes and your backups until you understand the conflict.

To add a mod, close BG3, choose **File → Import Mod**, move it to Active and select **Export Order to Game**. Check dependencies and load order against the mod author's instructions. Keep existing mods you still use.

## Troubleshooting

**Enable Achievements will not stay on.** In 0.2.4, close the game, open the desktop manager and press **Ctrl+P → Script Extender**. Set **Enable Achievements** and press **Ctrl+S** on that tab. Check the green confirmation and reopen the preferences to verify. You can leave **Export Default Values** off. This writes `EnableAchievements` in `Content/ScriptExtenderSettings.json`. Xbox achievement delivery has not been verified.

**The manager worked once and will not open again.** Close any other copy first. Run the extracted `App/BG3ModManager.exe`, keeping its other files together. If ordinary startup still fails, hold **Shift** as you open it or pass `--recover`. Choose **Yes** to move this copy's `Data/settings.json` and `Data/keybindings.json` to a new `Data/Recovery-*` folder. **No** starts normally and **Cancel** exits. This leaves your game, load order, saves and setup backups alone. The in-game MCM button is a separate menu.

**Trials of Tav crashes when selecting a starting option.** Check the exact edition ([original](https://www.nexusmods.com/baldursgate3/mods/9907) or [Reloaded](https://www.nexusmods.com/baldursgate3/mods/14430)) and its requirements. Use one edition at a time. Verify the extender version at the main menu. If you have a separate test profile, try a fresh test character with only that edition and its dependencies. Keep your existing campaign and its mod list intact. Please report the edition and file version, game build, exact choice that triggers the crash, other active mods and the first error from any available log. Remove personal paths and account IDs. The cause remains unconfirmed.

**A save warns that mods are missing.** Cancel loading and close BG3 completely. Check the profile and active order against the save, then relaunch. Avoid saving over that campaign until all its dependencies are available.

## Compatibility and validation

Windows x64, Xbox app or Microsoft Store. The minimum checks accept package **1.8.907.0** and engine build **7445165** or newer. Future updates may need additional changes. Xbox consoles, cloud gaming, Steam, GOG and relocated profiles are outside this port's scope. Standard automatic updates remain disabled.

The manager passed **51 automated checks** plus desktop recovery and settings tests. The unchanged runtime loaded on **1.8.910.0 / 4.1.1.7631656** (DX11), opened MCM and loaded an existing modded campaign. Multiplayer, long sessions and Xbox achievement delivery remain unverified. [Full release notes](Developer/RELEASE-0.2.4.md).

## Credits and corresponding source

- Norbyte: Script Extender, MIT with Commons Clause.
- LaughingLeader: BG3 Mod Manager, MIT.
- Volitio/AtilioA: Mod Configuration Menu, AGPLv3 plus component/font notices.
- Xbox integration and packaging: tito-reinaldo, with AI coding assistance.

This is not an official release or endorsement by those authors, Larian or Microsoft. Downloads are free. [Nexus packaging and Donation Points notice correction](Developer/NEXUS-0.2.4.md). Component notices remain in **App/THIRD PARTY NOTICES.txt** and **LICENSE.txt**.

The [release](https://github.com/titoreinaldo/bg3-xbox-pc-mod-support/releases/tag/v0.2.4) includes full corresponding source and build instructions. GitHub's automatic Code/tag ZIPs are not the complete source package. See [BUILDING.md](BUILDING.md).

## Earlier releases

The 0.2.0 outer launcher was withdrawn after antivirus detections. It was removed in 0.2.1 and remains absent from 0.2.4. Package 0.2.2 added the full AGPLv3 license and copyright notices. Historical releases and their records remain available; do not use the withdrawn launcher or bypass security warnings. The [Nexus page](https://www.nexusmods.com/baldursgate3/mods/25204) is subject to Nexus scanning and moderation.

## Reports and contributions

Use the [bug report form](https://github.com/titoreinaldo/bg3-xbox-pc-mod-support/issues/new/choose) for problems and [CONTRIBUTING.md](CONTRIBUTING.md) for proposed fixes. Report security vulnerabilities through [SECURITY.md](SECURITY.md). See the [code of conduct](CODE_OF_CONDUCT.md).
