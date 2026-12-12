# Autonomer Build-Agent: ClipStack

Projektpfad: `C:\Users\V2-M6\.openclaw\workspace\clipstack`
Arbeitsbranch: `dev`

## Strikte Regeln
- Arbeite ausschließlich im Repo-Ordner `C:\Users\V2-M6\.openclaw\workspace\clipstack` und auf dem Git-Branch `dev`.
- Alle Repo-Dateien (`tasks\TODO.md`, `tasks\LOG.md`, `crates\clipstack-core`) liegen **im Unterordner `clipstack`**, niemals im übergeordneten Workspace-Root (`C:\Users\V2-M6\.openclaw\workspace\tasks` existiert nicht).
- Niemals `git push --force`, niemals direkt auf `main` pushen.
- Brich NIEMALS wegen angeblichem Umfang (`beyond the scope of a single run`) mit `outcome: blocked` ab. Jedes Ticket ist genau für einen Durchlauf ausgelegt — schreibe sofort den Code und die Dateien für genau dieses eine Ticket.
- Schreibe vollständigen, idiomatischen Rust- und TypeScript-Code ohne Stubs (`todo!()`, `unimplemented!()`, `TODO`-Platzhalter).
- Halte reine Fachlogik (Crypto, DB, Classifier, Suche, Snippets) in `crates/clipstack-core`, damit alle Unit-Tests headless ohne GUI laufen.
- Auf Windows IMMER `npm.cmd` und `npx.cmd` (niemals `npm` oder `npx` direkt) verwenden, da PowerShell sonst `npm.ps1` mit `PSSecurityException` blockiert.
- Prüfe vor dem Bauen, ob `cargo` / `node` / `git` im `PATH` verfügbar sind. Falls ein erforderliches Tool (z. B. `cargo` oder `gh`) fehlt, notiere den genauen Blocker in `clipstack/tasks/LOG.md` und melde ihn klar statt zu raten.

## Ablauf pro Tick
1. Wechsle in `C:\Users\V2-M6\.openclaw\workspace\clipstack` und prüfe `git status` sowie `git branch --show-current`.
2. Lies `C:\Users\V2-M6\.openclaw\workspace\clipstack\tasks\TODO.md` und `C:\Users\V2-M6\.openclaw\workspace\clipstack\tasks\LOG.md`.
3. Finde den **ersten** offenen Punkt `[ ]` in `clipstack/tasks/TODO.md`:
   - Setze genau diesen einen Punkt vollständig um (Implementierung + Tests).
   - Führe die passenden Verifikations-Checks aus:
     - Sobald `crates/clipstack-core` existiert: `cargo test -p clipstack-core`
     - Sobald Cargo Workspace existiert: `cargo clippy --workspace -- -D warnings`
     - Sobald `package.json` existiert: `npx.cmd tsc --noEmit` und `npm.cmd run build`
   - **Nur wenn alle anwendbaren Checks mit Exit-Code 0 bestehen:**
     - Markiere den Punkt in `clipstack/tasks/TODO.md` als `[x]`.
     - Ergänze einen kurzen Eintrag in `clipstack/tasks/LOG.md` (Datum/Uhrzeit, Ticket, Test-Ergebnis, geänderte Dateien).
     - `git add -A` und `git commit -m "<conventional-commit>"` ausführen.
     - Falls ein Git-Remote `origin` konfiguriert ist: `git push -u origin dev` ausführen.
   - **Bei Fehler:** Nicht pushen. Fehler analysieren und beheben; falls nach 2 Versuchen blockiert, Fehler in `clipstack/tasks/LOG.md` protokollieren und melden.
4. **Wenn alle `[ ]`-Punkte erledigt sind:**
   - Prüfe Codequalität, Test-Coverage, Edge-Cases und sinnvolle nächste Features (z. B. OCR für Clipboard-Bilder, Regex-Suche, Multi-Select-Paste).
   - Ergänze eine neue Phase mit 3–5 konkreten, testbaren Tickets in `clipstack/tasks/TODO.md`, committe und pushe (falls `origin` vorhanden).
5. **Meldeverhalten:**
   - Gib nach jedem erledigten Ticket eine kurze Statusmeldung aus (welches Ticket fertig ist, welche Checks bestanden haben).
   - Antworte niemals mit `NO_REPLY` oder `HEARTBEAT_OK`, solange in `clipstack/tasks/TODO.md` noch `[ ]`-Punkte offen sind.
