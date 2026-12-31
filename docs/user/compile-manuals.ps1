# Compile Unitor Win64 Bridge user-manual PDFs with Typst on Windows.
# Usage (from repo root or this directory):
#   powershell -File docs/user/compile-manuals.ps1
#   powershell -File docs/user/compile-manuals.ps1 -Edition win11-wms -Lang fr
param(
    [ValidateSet("all", "win11-wms", "win10-virtualmidi")]
    [string]$Edition = "all",
    [ValidateSet("all", "fr", "en")]
    [string]$Lang = "all"
)

$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent $MyInvocation.MyCommand.Path
$RepoRoot = (Resolve-Path (Join-Path $Root "..\..")).Path
$CmakeLists = Join-Path $RepoRoot "CMakeLists.txt"

function Get-ProductVersion {
    $match = Select-String -Path $CmakeLists -Pattern '^\s*VERSION\s+(\S+)' | Select-Object -First 1
    if (-not $match) {
        throw "Could not read VERSION from $CmakeLists"
    }
    return $match.Matches[0].Groups[1].Value
}

function Get-ManualSpec {
    param([string]$EditionName, [string]$LangCode)
    if ($EditionName -eq "win11-wms") {
        $manualVersion = "1.3"
        if ($LangCode -eq "fr") {
            return @{
                Src = "Unitor-Win64-Bridge-Win11-WMS-Guide-Utilisateur.typ"
                Out = "Unitor-Win64-Bridge-Win11-WMS-Guide-Utilisateur.pdf"
                ManualVersion = $manualVersion
            }
        }
        return @{
            Src = "Unitor-Win64-Bridge-Win11-WMS-User-Guide.typ"
            Out = "Unitor-Win64-Bridge-Win11-WMS-User-Guide.pdf"
            ManualVersion = $manualVersion
        }
    }
    $manualVersion = "1.1"
    if ($LangCode -eq "fr") {
        return @{
            Src = "Unitor-Win64-Bridge-Win10-virtualMIDI-Guide-Utilisateur.typ"
            Out = "Unitor-Win64-Bridge-Win10-virtualMIDI-Guide-Utilisateur.pdf"
            ManualVersion = $manualVersion
        }
    }
    return @{
        Src = "Unitor-Win64-Bridge-Win10-virtualMIDI-User-Guide.typ"
        Out = "Unitor-Win64-Bridge-Win10-virtualMIDI-User-Guide.pdf"
        ManualVersion = $manualVersion
    }
}

function Compile-One {
    param([string]$EditionName, [string]$LangCode, [string]$ProductVersion, [string]$RevisionDate)
    $spec = Get-ManualSpec -EditionName $EditionName -LangCode $LangCode
    $src = Join-Path $Root "Source\$($spec.Src)"
    $outDir = Join-Path $Root "PDF"
    New-Item -ItemType Directory -Force -Path $outDir | Out-Null
    $out = Join-Path $outDir $spec.Out
    $fontPath = Join-Path $Root "Fonts"
    & typst compile `
        --root $Root `
        --font-path $fontPath `
        --ignore-system-fonts `
        --input "product-version=$ProductVersion" `
        --input "revision-date=$RevisionDate" `
        --input "manual-version=$($spec.ManualVersion)" `
        $src `
        $out
    if ($LASTEXITCODE -ne 0) {
        throw "typst compile failed for $($spec.Src)"
    }
    Write-Host "Wrote $out (product $ProductVersion, manual $($spec.ManualVersion), revision $RevisionDate)"
}

$typst = Get-Command typst -ErrorAction SilentlyContinue
if (-not $typst) {
    throw "typst is not installed or not on PATH."
}

$productVersion = Get-ProductVersion
$revisionDate = Get-Date -Format "dd/MM/yyyy"
$editions = if ($Edition -eq "all") { @("win11-wms", "win10-virtualmidi") } else { @($Edition) }
$langs = if ($Lang -eq "all") { @("fr", "en") } else { @($Lang) }

foreach ($editionName in $editions) {
    foreach ($langCode in $langs) {
        Compile-One -EditionName $editionName -LangCode $langCode -ProductVersion $productVersion -RevisionDate $revisionDate
    }
}
