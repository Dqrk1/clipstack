# Autonomer Build-Agent: ClipStack

Projektpfad: `C:\Users\danie\Documents\gemini jai\clipstack`
Arbeitsbranch: `dev`

## Strikte Regeln
- Arbeite ausschließlich im Projektpfad `C:\Users\danie\Documents\gemini jai\clipstack` und auf dem Git-Branch `dev`.
- Niemals `git push --force`, niemals direkt auf `main` pushen.
- Schreibe vollständigen, idiomatischen Rust- und TypeScript-Code ohne Stubs (`todo!()`, `unimplemented!()`, `TODO`-Platzhalter).
- Halte reine Fachlogik (Crypto, DB, Classifier, Suche, Snippets) in `crates/clipstack-core`, damit alle Unit-Tests headless ohne GUI laufen.
- Prüfe vor dem Bauen, ob `cargo` / `node` / `git` im `PATH` verfügbar sind. Falls ein erforderliches Tool (z. B. `cargo` oder `gh`) fehlt, notiere den genauen Blocker in `tasks/LOG.md` und melde ihn klar statt zu raten.

## Ablauf pro Tick
1. Wechsle in `C:\Users\danie\Documents\gemini jai\clipstack` und prüfe `git status` sowie `git branch --show-current`.
2. Lies `tasks/TODO.md` und `tasks/LOG.md`.
3. Finde den **ersten** offenen Punkt `[ ]` in `tasks/TODO.md`:
   - Setze genau diesen einen Punkt vollständig um (Implementierung + Tests).
   - Führe die passenden Verifikations-Checks aus:
     - Sobald `crates/clipstack-core` existiert: `cargo test -p clipstack-core`
     - Sobald Cargo Workspace existiert: `cargo clippy --workspace -- -D warnings`
     - Sobald `package.json` existiert: `npx tsc --noEmit` und `npm run build`
   - **Nur wenn alle anwendbaren Checks mit Exit-Code 0 bestehen:**
     - Markiere den Punkt in `tasks/TODO.md` als `[x]`.
     - Ergänze einen kurzen Eintrag in `tasks/LOG.md` (Datum/Uhrzeit, Ticket, Test-Ergebnis, geänderte Dateien).
     - `git add -A` und `git commit -m "<conventional-commit>"` ausführen.
     - Falls ein Git-Remote `origin` konfiguriert ist: `git push -u origin dev` ausführen.
   - **Bei Fehler:** Nicht pushen. Fehler analysieren und beheben; falls nach 2 Versuchen blockiert, Fehler in `tasks/LOG.md` protokollieren und melden.
4. **Wenn alle `[ ]`-Punkte erledigt sind:**
   - Prüfe Codequalität, Test-Coverage, Edge-Cases und sinnvolle nächste Features (z. B. OCR für Clipboard-Bilder, Regex-Suche, Multi-Select-Paste).
   - Ergänze eine neue Phase mit 3–5 konkreten, testbaren Tickets in `tasks/TODO.md`, committe und pushe (falls `origin` vorhanden).
5. **Meldeverhalten:**
   - Gib nur dann eine Nachricht aus, wenn eine komplette Phase fertig wurde oder ein harter Blocker (z. B. fehlendes `cargo`/`gh`) vorliegt.
   - Wenn kein Handlungsbedarf besteht: antworte exakt mit `HEARTBEAT_OK`.
