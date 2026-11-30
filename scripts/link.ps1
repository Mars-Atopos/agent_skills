param(
    [ValidateSet('dsh', 'claude', 'agents')]
    [string]$Target = 'dsh',
    [switch]$Copy,
    [switch]$Force
)

$ErrorActionPreference = 'Stop'

$repoSkills = Join-Path $PSScriptRoot '..\skills'
$repoSkills = [IO.Path]::GetFullPath($repoSkills)
if (-not (Test-Path $repoSkills)) { throw "skills directory not found: $repoSkills" }

$home_ = [Environment]::GetFolderPath('UserProfile')
$targets = @{
    dsh    = Join-Path $home_ '.dsh\skills'
    claude = Join-Path $home_ '.claude\skills'
    agents = Join-Path $home_ '.agents\skills'
}
$dest = $targets[$Target]
Write-Host "source : $repoSkills"
Write-Host "target : $dest"

if (Test-Path $dest) {
    $item = Get-Item $dest -Force
    if ($item.LinkType -in @('Junction', 'SymbolicLink')) {
        Write-Host "already a $($item.LinkType): $($item.Target)" -ForegroundColor Yellow
        if (-not $Force) { exit 0 }
        cmd /c rmdir "$dest"
    }
    elseif ($Force) {
        $backup = "$dest.bak-$(Get-Date -Format yyyyMMdd-HHmmss)"
        Move-Item $dest $backup
        Write-Host "existing directory moved to $backup" -ForegroundColor Yellow
    }
    else {
        Write-Host "target exists and is a real directory with content:" -ForegroundColor Yellow
        Get-ChildItem $dest -Force | Select-Object -First 10 Name | Format-Table -AutoSize
        Write-Host "re-run with -Force to back it up and replace it, or use -Copy" -ForegroundColor Yellow
        exit 1
    }
}

$parent = Split-Path $dest -Parent
if (-not (Test-Path $parent)) { New-Item -ItemType Directory -Path $parent -Force | Out-Null }

if ($Copy) {
    New-Item -ItemType Directory -Path $dest -Force | Out-Null
    robocopy $repoSkills $dest /E /NFL /NDL /NJH /NJS /NP | Out-Null
    if ($LASTEXITCODE -ge 8) { throw "robocopy failed with code $LASTEXITCODE" }
    Write-Host "copied to $dest" -ForegroundColor Green
}
else {
    cmd /c mklink /J "$dest" "$repoSkills" | Out-Null
    if ($LASTEXITCODE -ne 0) { throw "mklink failed with code $LASTEXITCODE (try -Copy instead)" }
    $link = Get-Item $dest -Force
    Write-Host "junction created: $dest -> $($link.Target)" -ForegroundColor Green
}

# quick sanity check: every skill dir must have SKILL.md with a name field
$missing = Get-ChildItem $dest -Directory | Where-Object { -not (Test-Path (Join-Path $_.FullName 'SKILL.md')) }
if ($missing) { Write-Host "warning: no SKILL.md in: $($missing.Name -join ', ')" -ForegroundColor Yellow }
Write-Host "done." -ForegroundColor Green
