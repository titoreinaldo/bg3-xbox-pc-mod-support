# SPDX-License-Identifier: MIT
# Self-contained order tests using one disposable LSX file.
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$tool = Join-Path $PSScriptRoot 'Test-TrialsOrder.ps1'
$temp = Join-Path ([IO.Path]::GetTempPath()) ('bg3-trials-' + [guid]::NewGuid().ToString('N') + '.lsx')
function New-ModuleXml([string]$Id,[string]$Version) {
    return "<node id='ModuleShortDesc'><attribute id='UUID' value='$Id'/><attribute id='Version64' value='$Version'/></node>"
}
function Assert-Order([string]$Expected,[string]$Data) {
    [IO.File]::WriteAllText($temp, $Data)
    $result = & $tool -ModSettings $temp
    if ($result.Status -ne $Expected) {
        throw "Expected $Expected, received $($result.Status)"
    }
    if ([IO.File]::ReadAllText($temp) -cne $Data) { throw 'Checker changed the input' }
    "PASS $Expected"
}
$trials = 'e6f0c417-36f9-42d6-9617-fd7fe2efd626'
$spells = 'fa49db03-caa7-49c8-7c76-e6c38b60267a'
$baseGame = New-ModuleXml 'cb555efe-2d9e-131f-8195-a89329d218ea' '145241946983300916'
$original = New-ModuleXml $trials '37717649026711552'
$reloaded = New-ModuleXml $trials.ToUpperInvariant() '72479817240412161'
$other = New-ModuleXml $trials '72479817240412162'
$required = New-ModuleXml $spells '36169553834672130'
$old = New-ModuleXml $spells '36169553834672129'
$start = "<save><region id='ModuleSettings'><node id='root'><children><node id='Mods'><children>$baseGame"
$end = '</children></node></children></node></region></save>'
[IO.File]::Open($temp, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::None).Dispose()
try {
    Assert-Order 'Inactive' "$start$end"
    Assert-Order 'OriginalOrder' "$start$original$end"
    Assert-Order 'ReloadedOrder' "$start$required$reloaded$end"
    Assert-Order 'MissingSpells' "$start$reloaded$end"
    Assert-Order 'CheckSpellsVersion' "$start$old$reloaded$end"
    Assert-Order 'WrongOrder' "$start$reloaded$required$end"
    Assert-Order 'UnknownVersion' "$start$required$other$end"
    Assert-Order 'DuplicateTrials' "$start$original$reloaded$end"
    Assert-Order 'DuplicateSpells' "$start$required$required$reloaded$end"
    Assert-Order 'Unreadable' "$start$original"
    Assert-Order 'Unreadable' '<save/>'
    Assert-Order 'Unreadable' "<!DOCTYPE save>$start$required$reloaded$end"
    Assert-Order 'Unreadable' "$start<node id='ModuleShortDesc'/>$end"
    Assert-Order 'Unreadable' "$start<node id='ModuleShortDesc'><attribute id='UUID' value='$trials'/><attribute id='UUID' value='$trials'/></node>$end"
} finally {
    if (Test-Path -LiteralPath $temp -PathType Leaf) { Remove-Item -LiteralPath $temp }
}
