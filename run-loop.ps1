# ClipStack Continuous Autonomous Worker Loop (0s pause between completed tasks)
$ErrorActionPreference = "Continue"

$RepoUrl = "https://github.com/Dqrk1/clipstack.git"
$WorkDir = "C:\Users\V2-M6\.openclaw\workspace\clipstack"
$Model = "ollama/gpt-oss-20b-neo:latest"

Write-Host "ClipStack Endlosschleife gestartet (Beenden mit Strg+C)..." -ForegroundColor Green

while ($true) {
    $ts = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    $sessionKey = "agent:main:clipstack-loop-$(Get-Date -Format 'yyyyMMdd-HHmmss')"
    Write-Host "`n[$ts] Starte Turn ($sessionKey)..." -ForegroundColor Cyan

    $prompt = @"
Arbeitsordner ist $WorkDir.
1) Falls $WorkDir\.git nicht existiert: fuehre 'git clone -b dev $RepoUrl $WorkDir' aus. Sonst fuehre 'git -C $WorkDir pull origin dev' aus.
2) Lies '$WorkDir\tasks\TODO.md' und '$WorkDir\HEARTBEAT.md'.
3) Suche den ALLERERSTEN offenen Punkt '[ ]' in '$WorkDir\tasks\TODO.md'. Wenn keiner mehr offen ist, plane 3 neue konkrete Aufgaben unter einer neuen Phase ein.
4) Setze GENAU diesen einen offenen Punkt sofort komplett um (Dateien mit write/edit schreiben, Befehle mit exec ausfuehren — auf Windows IMMER 'npm.cmd' und 'npx.cmd' statt 'npm'/'npx' nutzen, Tests & Build laufen lassen).
5) Nur wenn alle Checks gruen sind: markiere den Punkt in '$WorkDir\tasks\TODO.md' mit '[x]', ergaenze 1 Zeile in '$WorkDir\tasks\LOG.md', fuehre 'git -C $WorkDir add -A', 'git -C $WorkDir commit -m "feat(clipstack): complete next todo task"' und 'git -C $WorkDir push origin dev' aus.
WICHTIG: Gib NIEMALS 'blocked' oder 'NO_REPLY' aus, sondern schreibe die Dateien fuer diesen einen Schritt direkt.
"@ -replace "`r`n", " "

    openclaw agent --session-key $sessionKey --model $Model --message $prompt
    Start-Sleep -Seconds 2
}
