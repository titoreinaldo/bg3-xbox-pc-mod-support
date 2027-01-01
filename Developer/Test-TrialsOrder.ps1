# SPDX-License-Identifier: MIT
# Read one local modsettings.lsx, or the only Xbox PC profile if none was specified.
# Results describe the exported order. No game files or downloads are changed.
[CmdletBinding()]
param([string]$ModSettings)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Get-TrialsResult([string]$Status, [string]$Detail) {
    [pscustomobject]@{ Status = $Status; Detail = $Detail }
}

function Get-SingleField([Xml.XmlElement]$Node, [string]$Field) {
    $items = $Node.SelectNodes("attribute[@id='$Field']")
    if ($items.Count -ne 1) { return '' }
    return $items[0].GetAttribute('value').Trim()
}

if (-not $PSBoundParameters.ContainsKey('ModSettings')) {
    $mods = Join-Path ([Environment]::GetFolderPath('LocalApplicationData')) 'Packages\LarianStudiosGamesLtd.baldurssgate3_551z37b1dechw\LocalCache\Local\Mods'
    $profiles = @()
    if ([IO.Directory]::Exists($mods)) {
        $profiles = @(Get-ChildItem -LiteralPath $mods -Directory | Where-Object {
            $id = [guid]::Empty
            [guid]::TryParse($_.Name, [ref]$id) -and
            -not ($_.Attributes -band [IO.FileAttributes]::ReparsePoint) -and
            [IO.File]::Exists((Join-Path $_.FullName 'modsettings.lsx'))
        })
    }
    if ($profiles.Count -ne 1) {
        return Get-TrialsResult 'SelectProfile' 'Supply -ModSettings with the modsettings.lsx for the profile you want to check.'
    }
    $ModSettings = Join-Path $profiles[0].FullName 'modsettings.lsx'
}

try {
    $file = Get-Item -LiteralPath $ModSettings -ErrorAction Stop
    if ($file -isnot [IO.FileInfo] -or $file.Extension -ne '.lsx' -or
        ($file.Attributes -band [IO.FileAttributes]::ReparsePoint) -or
        $file.Length -gt 8MB) { throw 'Unsupported file' }
    $options = [Xml.XmlReaderSettings]::new()
    $options.DtdProcessing = [Xml.DtdProcessing]::Prohibit
    $options.XmlResolver = $null
    $options.MaxCharactersInDocument = 8MB
    $doc = [Xml.XmlDocument]::new()
    $doc.XmlResolver = $null
    $stream = $file.OpenRead()
    try {
        $reader = [Xml.XmlReader]::Create($stream, $options)
        try { $doc.Load($reader) } finally { $reader.Dispose() }
    } finally { $stream.Dispose() }
    $lists = $doc.SelectNodes("/save/region[@id='ModuleSettings']/node[@id='root']/children/node[@id='Mods']/children")
    if ($lists.Count -ne 1) { throw 'Invalid or ambiguous order' }
    $entries = $lists[0].SelectNodes("node[@id='ModuleShortDesc']")
    $trials = @()
    $spells = @()
    for ($i=0; $i -lt $entries.Count; ++$i) {
        $item = $entries[$i]
        $uuid = [guid]::Empty
        if (-not [guid]::TryParse((Get-SingleField $item 'UUID'), [ref]$uuid)) { throw 'Unreadable mod ID' }
        $entry = @{ Position = $i; Version = (Get-SingleField $item 'Version64') }
        switch ($uuid.ToString('D')) {
            'e6f0c417-36f9-42d6-9617-fd7fe2efd626' { $trials += $entry }
            'fa49db03-caa7-49c8-7c76-e6c38b60267a' { $spells += $entry }
        }
    }
} catch {
    return Get-TrialsResult 'Unreadable' 'Choose a readable, valid modsettings.lsx (up to 8 MB) containing one Mods list.'
}

if ($trials.Count -eq 0) {
    return Get-TrialsResult 'Inactive' 'No Trials of Tav entry in this order. Check the selected profile and export.'
}
if ($trials.Count -gt 1) {
    return Get-TrialsResult 'DuplicateTrials' 'There are multiple CombatMod entries. Keep a single edition in a separate test profile.'
}
if ($trials[0].Version -eq '37717649026711552') {
    return Get-TrialsResult 'OriginalOrder' 'Original 1.12.1. This edition does not require Advanced Tabletop Spells.'
}
if ($trials[0].Version -ne '72479817240412161') {
    return Get-TrialsResult 'UnknownVersion' 'This Trials version was not tested. Check the requirements on its own Files tab.'
}
if ($spells.Count -eq 0) {
    return Get-TrialsResult 'MissingSpells' 'Reloaded 2.3.5.1 needs Advanced Tabletop Spells 1.1.9.2 active above it.'
}
if ($spells.Count -gt 1) {
    return Get-TrialsResult 'DuplicateSpells' 'Multiple Advanced Tabletop Spells entries. Check the installed version and export one copy.'
}
if ($spells[0].Version -ne '36169553834672130') {
    return Get-TrialsResult 'CheckSpellsVersion' 'Check Advanced Tabletop Spells. The verified version for Reloaded 2.3.5.1 is 1.1.9.2.'
}
if ($spells[0].Position -gt $trials[0].Position) {
    return Get-TrialsResult 'WrongOrder' 'Move Advanced Tabletop Spells 1.1.9.2 above Reloaded 2.3.5.1 and export again.'
}
return Get-TrialsResult 'ReloadedOrder' 'Advanced Tabletop Spells 1.1.9.2 precedes Reloaded 2.3.5.1. The exported order matches the tested pair.'
