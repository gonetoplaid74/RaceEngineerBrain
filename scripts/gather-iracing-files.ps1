<#
.SYNOPSIS
    Finds iRacing files on V:\ and copies them into RaceEngineerBrain raw folders.

.DESCRIPTION
    Searches all of V:\ for .sto (setups), .ibt (telemetry), .ld and .ldx
    (MoTeC data) files. Organises by year into:
        raw\setups\    for .sto files
        raw\sessions\  for .ibt, .ld, .ldx files

    Run with no args for a dry run preview. Use -DryRun:$false to actually copy.

.PARAMETER DryRun
    Default $true. Set to $false to perform the copy.

.PARAMETER SourceRoot
    Root of the drive to scan. Default: V:\

.PARAMETER SetupsDest
    Destination for .sto files. Default: D:\AWVault\RaceEngineerBrain\raw\setups

.PARAMETER SessionsDest
    Destination for .ibt, .ld, .ldx files. Default: D:\AWVault\RaceEngineerBrain\raw\sessions

.EXAMPLE
    .\gather-iracing-files.ps1
    .\gather-iracing-files.ps1 -DryRun:$false
#>

param(
    [bool]$DryRun       = $true,
    [string]$SourceRoot   = "V:\",
    [string]$SetupsDest   = "D:\AWVault\RaceEngineerBrain\raw\setups",
    [string]$SessionsDest = "D:\AWVault\RaceEngineerBrain\raw\sessions"
)

$SetupExts   = @(".sto")
$SessionExts = @(".ibt", ".ld", ".ldx")
$AllExts     = $SetupExts + $SessionExts

function Format-Size($bytes) {
    if     ($bytes -ge 1GB) { return ("{0:N2} GB" -f ($bytes / 1GB)) }
    elseif ($bytes -ge 1MB) { return ("{0:N2} MB" -f ($bytes / 1MB)) }
    elseif ($bytes -ge 1KB) { return ("{0:N2} KB" -f ($bytes / 1KB)) }
    else                    { return "$bytes B" }
}

function Get-YearFromPath($path) {
    if ($path -match '\\(20\d{2}|19\d{2})\\') { return $matches[1] }
    return "Unknown"
}

function Get-SafeDestPath($destFolder, $fileName) {
    $base = [System.IO.Path]::GetFileNameWithoutExtension($fileName)
    $ext  = [System.IO.Path]::GetExtension($fileName)
    $dest = Join-Path $destFolder $fileName
    $n = 2
    while (Test-Path $dest) {
        $dest = Join-Path $destFolder ("${base}_${n}${ext}")
        $n++
    }
    return $dest
}

# ---- Header ----------------------------------------------------------------
Write-Host ""
Write-Host "RaceEngineerBrain - iRacing File Gatherer" -ForegroundColor Cyan
Write-Host "==========================================" -ForegroundColor Cyan

if ($DryRun) {
    Write-Host "MODE: DRY RUN -- no files will be copied" -ForegroundColor Yellow
} else {
    Write-Host "MODE: LIVE -- files will be copied now" -ForegroundColor Green
}

Write-Host "Source   : $SourceRoot"
Write-Host "Setups   : $SetupsDest"
Write-Host "Sessions : $SessionsDest"
Write-Host ""
Write-Host "Scanning $SourceRoot ... (may take a moment on a large drive)" -ForegroundColor Gray

# ---- Scan ------------------------------------------------------------------
$allFiles = Get-ChildItem -Path $SourceRoot -Recurse -File -ErrorAction SilentlyContinue |
    Where-Object { $AllExts -contains $_.Extension.ToLower() }

if (-not $allFiles) {
    Write-Host "No matching files found on $SourceRoot" -ForegroundColor Red
    exit
}

# ---- Summary by extension --------------------------------------------------
$grouped   = $allFiles | Group-Object { $_.Extension.ToLower() }
$grandSize = ($allFiles | Measure-Object Length -Sum).Sum

Write-Host "Found:" -ForegroundColor White
foreach ($g in ($grouped | Sort-Object Name)) {
    $sz = ($g.Group | Measure-Object Length -Sum).Sum
    Write-Host ("  {0,-6}  {1,5} files   {2}" -f $g.Name, $g.Count, (Format-Size $sz))
}
Write-Host ("  " + ("-" * 36))
Write-Host ("  TOTAL  {0,5} files   {1}" -f $allFiles.Count, (Format-Size $grandSize)) -ForegroundColor Cyan
Write-Host ""

# ---- IBT size warning ------------------------------------------------------
$ibtFiles = $allFiles | Where-Object { $_.Extension.ToLower() -eq ".ibt" }
if ($ibtFiles) {
    $ibtSize = ($ibtFiles | Measure-Object Length -Sum).Sum
    if ($ibtSize -gt 1GB) {
        Write-Host ("WARNING: .ibt files total {0} -- ensure D:\ has enough free space." -f (Format-Size $ibtSize)) -ForegroundColor Yellow
        Write-Host ""
    }
}

# ---- Build copy plan -------------------------------------------------------
Write-Host "File list:" -ForegroundColor White
Write-Host ""

$plan = @()

foreach ($file in ($allFiles | Sort-Object { $_.Extension }, { $_.Name })) {
    $ext  = $file.Extension.ToLower()
    $year = Get-YearFromPath $file.FullName

    if ($SetupExts -contains $ext) {
        $destFolder = Join-Path $SetupsDest $year
    } else {
        $destFolder = Join-Path $SessionsDest $year
    }

    $destPath = Get-SafeDestPath $destFolder $file.Name

    $plan += [PSCustomObject]@{
        Source = $file.FullName
        Dest   = $destPath
        SizeB  = $file.Length
    }

    Write-Host ("  [" + $year + "] " + $file.Name) -ForegroundColor Gray
    Write-Host ("    from: " + $file.FullName) -ForegroundColor DarkGray
    Write-Host ("    to  : " + $destPath) -ForegroundColor DarkGreen
    Write-Host ""
}

# ---- Dry run exit ----------------------------------------------------------
if ($DryRun) {
    Write-Host ""
    Write-Host "DRY RUN complete -- $($plan.Count) files would be copied." -ForegroundColor Yellow
    Write-Host "To perform the copy run:" -ForegroundColor White
    Write-Host "  .\gather-iracing-files.ps1 -DryRun:`$false" -ForegroundColor Cyan
    Write-Host ""
    exit
}

# ---- Execute copy ----------------------------------------------------------
Write-Host ""
Write-Host "Copying $($plan.Count) files..." -ForegroundColor Cyan
Write-Host ""

$copied = 0
$errors = 0

foreach ($item in $plan) {
    $folder = Split-Path $item.Dest -Parent
    try {
        if (-not (Test-Path $folder)) {
            New-Item -ItemType Directory -Path $folder -Force | Out-Null
        }
        Copy-Item -Path $item.Source -Destination $item.Dest -Force
        Write-Host ("  OK  " + $item.Dest) -ForegroundColor Green
        $copied++
    }
    catch {
        Write-Host ("  ERR " + $item.Source + " -- " + $_.Exception.Message) -ForegroundColor Red
        $errors++
    }
}

Write-Host ""
Write-Host "Done." -ForegroundColor Cyan
Write-Host ("  Copied : $copied") -ForegroundColor Green
if ($errors -gt 0) {
    Write-Host ("  Errors : $errors") -ForegroundColor Red
}
Write-Host ""
Write-Host "NOTE: Original files on V:\ have NOT been deleted." -ForegroundColor Yellow
Write-Host "Verify the copies look correct, then delete from V:\ manually if you wish." -ForegroundColor Yellow
Write-Host ""
