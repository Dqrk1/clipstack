# ClipStack — Autonomous Build Roadmap

## Phase 1: Workspace, Tauri v2 & CI Bootstrap
- [ ] Tauri v2 Projekt mit React + TypeScript + Vite initialisieren (`src-tauri/`, `src/`), `package.json` Scripts (`typecheck`, `build`) prüfen und Basis-Setup committen.
- [ ] Cargo Workspace umbauen: `crates/clipstack-core` als pure-Rust Library-Crate anlegen und in `src-tauri/Cargo.toml` einbinden.
- [ ] GitHub Actions Workflow `.github/workflows/ci.yml` einrichten: `cargo test -p clipstack-core`, `cargo clippy --workspace -- -D warnings`, `npm run typecheck`, `npm run build`.
- [ ] Basis-Tray-Icon & leeres Overlay-Fenster in Tauri v2 konfigurieren (`decorations: false`, `transparent: true`, `alwaysOnTop: true`, `skipTaskbar: true`, beim Start versteckt).

## Phase 2: Verschlüsselung & Persistenter Store (`clipstack-core`)
- [ ] Crypto-Modul (`crypto.rs`): XChaCha20-Poly1305 Verschlüsselung/Entschlüsselung + Argon2id Key-Derivation + Zufalls-Nonce pro Eintrag + `zeroize` für sensible Buffer + Unit-Tests (Roundtrip, falscher Key schlägt fehl, Tamper-Check).
- [ ] Key-Manager (`keystore.rs`): OS-Keyring-Anbindung mit sauberem Trait-Interface (`KeyProvider`) und In-Memory-Mock für headless Tests.
- [ ] SQLite-Schema & Migrationen (`db.rs`): `rusqlite` (`bundled`) mit Tabellen `entries` (`id`, `content_hash`, `content_type`, `encrypted_payload`, `preview_meta`, `pinned`, `created_at`, `last_used_at`, `use_count`), `tags`, `entry_tags`, `snippets` + Unit-Tests.
- [ ] Deduplizierung & Retention-Policy: SHA-256 Content-Hash verhindert Duplikate (aktualisiert `last_used_at` + `use_count`), automatisches Pruning nach Max-Entries/Max-Alter unter Schutz gepinnter Einträge + Unit-Tests.

## Phase 3: Clipboard-Watcher & Smart Classifier (`clipstack-core` + Tauri)
- [ ] Content-Classifier (`classifier.rs`): Erkennt automatisch `color` (`#RGB/#RRGGBB/#RRGGBBAA`, `rgb()`, `hsl()`, `oklch()` inkl. normalisiertem RGBA), `url`, `code` (JSON, SQL, Shell, Rust/JS/Python-Heuristik), `text` und `image` + umfangreiche Unit-Tests.
- [ ] Clipboard-Watcher-Service im Rust-Backend (`arboard` / `clipboard-rs`): Event-/Polling-basiert mit Self-Write-Ignore-Flag (verhindert Feedback-Loop beim Zurückkopieren), Bildkompression (PNG/WebP Thumbnail + Hash) und Tauri-Event-Broadcast `clipboard://new-entry`.
- [ ] Privacy-Filter: Konfigurierbare Ignore-Liste für Passwort-Manager-App-Namen (`1Password`, `Bitwarden`, `KeePassXC`, sensitive Clipboard-Hints) + Pause-Toggle.

## Phase 4: Globaler Hotkey, Fuzzy-Suche & Paste-Back
- [ ] Global Shortcut (`tauri-plugin-global-shortcut`): Konfigurierbarer Hotkey (Standard `CmdOrCtrl+Shift+V`), toggelt Overlay zentriert auf aktivem Monitor, fokussiert Suchfeld; `Esc` versteckt Overlay.
- [ ] Schnelle In-Memory-Such-Engine (`search.rs`): Lädt entschlüsselte Such-Indizes beim Unlock, bietet Fuzzy-Matching, Typ-Filter (`type:color`, `type:image`, `type:code`, `pinned:true`) und Ranking nach Recency + Frequency + Match-Score + Benchmark-/Unit-Tests.
- [ ] Paste-Back-Pipeline: Auswahl per `Enter` oder Klick schreibt Eintrag zurück ins System-Clipboard, versteckt Overlay und triggert optional direktes Auto-Paste (`Ctrl+V`/`Cmd+V`) hinter sauberem Config-Flag.

## Phase 5: Snippets, Farb-Swatches & Overlay-UI (React + TypeScript)
- [ ] Spotlight-inspiriertes Dark-UI-Layout: Suchleiste oben, Filter-Pills (`All`, `Text`, `Code`, `Images`, `Colors`, `Snippets`), geteilte Liste links + Detail-Vorschau rechts, komplett per Tastatur steuerbar (`Up`/`Down`, `Enter`, `Ctrl+P` Pin, `Del` Löschen, `Tab` Filter).
- [ ] Spezial-Renderer im Detail-Panel: `color` (große Farbkachel + One-Click-Copy als HEX/RGB/HSL), `image` (skalierte Vorschau + Auflösung/Größe), `code` (Monospace-Syntax-Highlighting + Zeilennummern).
- [ ] Snippet-Manager: Feste Snippets mit Kürzeln (z. B. `;mail`, `;sql`) und Platzhaltern (`{{date}}`, `{{uuid}}`, `{{clipboard}}`), direkt aus Clipboard-Einträgen oder über Snippet-Editor erstellbar.
- [ ] Settings-View & Vault-Lock-Screen: Hotkey-Konfiguration, Max-History, Ignore-Apps, Auto-Lock-Timer sowie Export/Import als verschlüsseltes `.clipstack`-Backup.

## Phase 6: Packaging, Feinschliff & Performance
- [ ] Autostart (`tauri-plugin-autostart`) + Tray-Menü (Open, Pause Capture, Lock Vault, Quit).
- [ ] Benchmark-Suite in `clipstack-core` für 10.000+ Einträge (Suchzeit < 10 ms absichern).
- [ ] Multi-OS Release-Workflow `.github/workflows/release.yml` (Windows `.msi`/`.nsis`, Linux `.AppImage`/`.deb`, macOS `.dmg`) + vollständige `README.md` Doku.
