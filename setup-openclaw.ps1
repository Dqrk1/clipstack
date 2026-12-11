# ClipStack — OpenClaw Prerequisites & Automation Setup (Windows PowerShell)
$ErrorActionPreference = "Stop"
$ProjectDir = "C:\Users\danie\Documents\gemini jai\clipstack"

Write-Host "=== 1. Tooling Check ===" -ForegroundColor Cyan
$missing = @()
foreach ($cmd in @("git", "node", "npm", "cargo", "rustc", "gh", "openclaw")) {
    if (Get-Command $cmd -ErrorAction SilentlyContinue) {
        Write-Host "[OK] $cmd" -ForegroundColor Green
    } else {
        Write-Host "[MISSING] $cmd" -ForegroundColor Red
        $missing += $cmd
    }
}

if ($missing -contains "cargo" -or $missing -contains "rustc") {
    Write-Host "`nRust/Cargo fehlt. Installieren mit: winget install Rustlang.Rustup" -ForegroundColor Yellow
}
if ($missing -contains "gh") {
    Write-Host "GitHub CLI fehlt (für automatisches Repo/Push). Installieren mit: winget install GitHub.cli" -ForegroundColor Yellow
}

Write-Host "`n=== 2. OpenClaw Config Dry-Run ===" -ForegroundColor Cyan
openclaw config patch --file "$ProjectDir\openclaw.patch.json5" --dry-run

Write-Host "`n=== 3. Zum Aktivieren folgende Befehle ausführen ===" -ForegroundColor Cyan
Write-Host @"
# A) OpenClaw Workspace + 15m Heartbeat aktivieren:
openclaw config patch --file "$ProjectDir\openclaw.patch.json5"

# B) Alternativ/Zusätzlich einen expliziten Cron-Worker für ClipStack anlegen:
openclaw cron add --name "ClipStack-Autonomous-Dev" --every "15m" --session isolated --light-context --message "Lies HEARTBEAT.md in C:\Users\danie\Documents\gemini jai\clipstack und führe genau den nächsten offenen Schritt aus tasks/TODO.md aus."
"@
