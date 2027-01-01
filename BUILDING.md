# Build the Windows Xbox PC release

Download **[BG3-Xbox-PC-Corresponding-Source-0.2.4.zip](https://github.com/titoreinaldo/bg3-xbox-pc-mod-support/releases/download/v0.2.4/BG3-Xbox-PC-Corresponding-Source-0.2.4.zip)** and **[BG3-Xbox-Mod-Manager-0.2.4.zip](https://github.com/titoreinaldo/bg3-xbox-pc-mod-support/releases/download/v0.2.4/BG3-Xbox-Mod-Manager-0.2.4.zip)** from the [release](https://github.com/titoreinaldo/bg3-xbox-pc-mod-support/releases/tag/v0.2.4). Verify them with [SHA256SUMS-0.2.4.txt](Developer/SHA256SUMS-0.2.4.txt). The full corresponding-source ZIP contains the modified component trees, dependency records, build helpers, tests and licenses. The automatic GitHub source archives include the documentation and patches only.

## Manager

Install .NET 8 SDK (tested with 8.0.425). Extract the two archives to separate directories. Run these commands from the corresponding-source directory, using the path to the extracted player App folder.

```powershell
.\Build-Manager.ps1 -PlayerApp 'C:\path\to\player\App'
dotnet run --project Tests/SetupTests.csproj -c Release -- 'C:\path\to\player\App\Payload'
```

The script maps compiler source paths to `/_/BG3ModManager` to keep local folder names out of the rebuilt manager. The tests use temporary fixtures. The 0.2.4 player archive keeps the 0.2.3 App files and replaces only `BG3ModManager.dll` with the rebuilt file from `Build/Manager/App`. Keep the dependency DLLs, payload and notices together.

## Native libraries and MCM

The 0.2.3 native payload is unchanged. For a full rebuild follow the source ZIP's **BUILDING.md** and **Developer/Native-and-MCM-BUILDING.md**. Update the SHA256 for any rebuilt payload in `Source/BG3ModManager/src/GUI/Util/XboxPcSetup.cs` before rebuilding the manager. Compiler versions and timestamps can change the bytes.

[Settings and recovery patch](Developer/Settings-and-recovery-0.2.4.patch) applies to a clean 0.2.3 corresponding-source tree. The 0.2.4 ZIP already contains these changes. [Release record](Developer/RELEASE-0.2.4.json).
