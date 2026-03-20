# PowerShell installer for Windows (native, not WSL)
# Layers Q protocol config on top of an existing Claude Code / CC-v3 setup.

$ErrorActionPreference = "Stop"

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$ClaudeDir = Join-Path $env:USERPROFILE ".claude"

# Ensure target dirs exist
New-Item -ItemType Directory -Force -Path (Join-Path $ClaudeDir "rules") | Out-Null

Write-Host "Installing Q protocol rules..."

# Copy rules
Get-ChildItem -Path (Join-Path $ScriptDir "rules") -Filter "*.md" | ForEach-Object {
    $dest = Join-Path $ClaudeDir "rules" $_.Name
    if (Test-Path $dest) {
        Write-Host "  updating: rules/$($_.Name)"
    } else {
        Write-Host "  adding:   rules/$($_.Name)"
    }
    Copy-Item $_.FullName $dest -Force
}

# Handle CLAUDE.md
$claudeMd = Join-Path $ClaudeDir "CLAUDE.md"
$srcMd = Join-Path $ScriptDir "CLAUDE.md"

if (Test-Path $claudeMd) {
    $content = Get-Content $claudeMd -Raw
    if ($content -match "Working with Q") {
        Write-Host "CLAUDE.md already contains Q protocol -- replacing..."
        $before = ($content -split "# Working with Q")[0]
        $qContent = Get-Content $srcMd -Raw
        Set-Content $claudeMd -Value ($before + $qContent) -NoNewline
    } else {
        Write-Host "Appending Q protocol to existing CLAUDE.md..."
        Add-Content $claudeMd -Value "`n---`n"
        Get-Content $srcMd | Add-Content $claudeMd
    }
} else {
    Write-Host "No existing CLAUDE.md -- copying Q protocol as CLAUDE.md..."
    Copy-Item $srcMd $claudeMd
}

$ruleCount = (Get-ChildItem -Path (Join-Path $ScriptDir "rules") -Filter "*.md").Count
Write-Host ""
Write-Host "Done. Installed:"
Write-Host "  - $ruleCount rule files in ~/.claude/rules/"
Write-Host "  - Q protocol in ~/.claude/CLAUDE.md"
