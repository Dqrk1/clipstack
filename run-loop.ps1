# ClipStack Continuous Autonomous Worker Loop (0s pause between completed tasks)
$ErrorActionPreference = "Continue"

$RepoUrl = "https://github.com/Dqrk1/clipstack.git"
$WorkDir = "C:\Users\V2-M6\.openclaw\workspace\clipstack"
$Model = "ollama/qwen3:14b"

Write-Host "ClipStack Endlosschleife gestartet (Beenden mit Strg+C)..." -ForegroundColor Green

while ($true) {
    $ts = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    $sessionKey = "agent:main:clipstack-loop-$(Get-Date -Format 'yyyyMMdd-HHmmss')"
    Write-Host "`n[$ts] Starte Turn ($sessionKey)..." -ForegroundColor Cyan

    $prompt = @"
Arbeitsordner ist $WorkDir.
1) Pruefe ob $WorkDir\.git existiert: falls NICHT fuehre 'git clone -b dev $RepoUrl $WorkDir' aus, sonst 'git -C $WorkDir pull origin dev'.
2) Lies ZUERST mit 'read' '$WorkDir\tasks\TODO.md' und '$WorkDir\HEARTBEAT.md'. Ueberschreibe oder kuerze NIEMALS bestehende Phasen in TODO.md!
3) Nimm den ALLERERSTEN offenen Punkt '[ ]' aus '$WorkDir\tasks\TODO.md' und setze GENAU diesen einen Punkt komplett um (Dateien mit write/edit schreiben, auf Windows IMMER 'npm.cmd' und 'npx.cmd' statt 'npm'/'npx' nutzen, Checks ausfuehren).
4) Nur wenn alle Checks gruen sind: aendere mit 'edit' NUR das eine '[ ]' zu '[x]' in '$WorkDir\tasks\TODO.md', ergaenze 1 Zeile in '$WorkDir\tasks\LOG.md', fuehre 'git -C $WorkDir add -A', 'git -C $WorkDir commit -m "feat(clipstack): complete todo task"' und 'git -C $WorkDir push origin dev' aus.
WICHTIG: Gib NIEMALS 'blocked' oder 'NO_REPLY' aus.
"@ -replace "`r`n", " "

    openclaw agent --session-key $sessionKey --model $Model --thinking low --message $prompt
    Start-Sleep -Seconds 2
}
