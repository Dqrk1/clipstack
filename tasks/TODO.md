# ClipStack â€” Autonomous Build Roadmap

## Phase 1: Workspace, Tauri v2 & CI Bootstrap
- [x] Frontend-GrundgerÃ¼st anlegen: `package.json` (React 18 + TypeScript + Vite + Scripts `dev`, `build`, `typecheck`), `tsconfig.json`, `vite.config.ts`, `index.html`, `src/main.tsx`, `src/App.tsx`. Danach `npm.cmd install`, `npm.cmd run typecheck` und `npm.cmd run build` ausfÃ¼hren.
- [ ] Pure-Rust Core-Crate `crates/clipstack-core` anlegen (`Cargo.toml` im Root als Workspace + `crates/clipstack-core/Cargo.toml` + `crates/clipstack-core/src/lib.rs` mit `pub fn version() -> &'static str` + erstem Unit-Test) und mit `cargo test -p clipstack-core` prÃ¼fen.
- [ ] Tauri v2 Backend unter `src-tauri/` anlegen (`src-tauri/Cargo.toml` mit Dependency auf `clipstack-core`, `src-tauri/tauri.conf.json`, `src-tauri/build.rs`, `src-tauri/src/main.rs`, `src-tauri/src/lib.rs`) und mit `cargo check --workspace` prÃ¼fen.
- [ ] GitHub Actions Workflow `.github/workflows/ci.yml` einrichten (`cargo test -p clipstack-core`, `cargo clippy --workspace -- -D warnings`, `npm run typecheck`, `npm run build`).
- [ ] Basis-Tray-Icon & leeres Overlay-Fenster in `src-tauri/tauri.conf.json` + `src-tauri/src/lib.rs` konfigurieren (`decorations: false`, `transparent: true`, `alwaysOnTop: true`, `skipTaskbar: true`, beim Start versteckt).

## Phase 2: VerschlÃ¼sselung & Persistenter Store (`clipstack-core`)
- [ ] Crypto-Modul (`crypto.rs`): XChaCha20-Poly1305 VerschlÃ¼sselung/EntschlÃ¼sselung + Argon2id Key-Derivation + Zufalls-Nonce pro Eintrag + `zeroize` fÃ¼r sensible Buffer + Unit-Tests (Roundtrip, falscher Key schlÃ¤gt fehl, Tamper-Check).
- [ ] Key-Manager (`keystore.rs`): OS-Keyring-Anbindung mit sauberem Trait-Interface (`KeyProvider`) und In-Memory-Mock fÃ¼r headless Tests.
- [ ] SQLite-Schema & Migrationen (`db.rs`): `rusqlite` (`bundled`) mit Tabellen `entries` (`id`, `content_hash`, `content_type`, `encrypted_payload`, `preview_meta`, `pinned`, `created_at`, `last_used_at`, `use_count`), `tags`, `entry_tags`, `snippets` + Unit-Tests.
- [ ] Deduplizierung & Retention-Policy: SHA-256 Content-Hash verhindert Duplikate (aktualisiert `last_used_at` + `use_count`), automatisches Pruning nach Max-Entries/Max-Alter unter Schutz gepinnter EintrÃ¤ge + Unit-Tests.

## Phase 3: Clipboard-Watcher & Smart Classifier (`clipstack-core` + Tauri)
- [ ] Content-Classifier (`classifier.rs`): Erkennt automatisch `color` (`#RGB/#RRGGBB/#RRGGBBAA`, `rgb()`, `hsl()`, `oklch()` inkl. normalisiertem RGBA), `url`, `code` (JSON, SQL, Shell, Rust/JS/Python-Heuristik), `text` und `image` + umfangreiche Unit-Tests.
- [ ] Clipboard-Watcher-Service im Rust-Backend (`arboard` / `clipboard-rs`): Event-/Polling-basiert mit Self-Write-Ignore-Flag (verhindert Feedback-Loop beim ZurÃ¼ckkopieren), Bildkompression (PNG/WebP Thumbnail + Hash) und Tauri-Event-Broadcast `clipboard://new-entry`.
- [ ] Privacy-Filter: Konfigurierbare Ignore-Liste fÃ¼r Passwort-Manager-App-Namen (`1Password`, `Bitwarden`, `KeePassXC`, sensitive Clipboard-Hints) + Pause-Toggle.

## Phase 4: Globaler Hotkey, Fuzzy-Suche & Paste-Back
- [ ] Global Shortcut (`tauri-plugin-global-shortcut`): Konfigurierbarer Hotkey (Standard `CmdOrCtrl+Shift+V`), toggelt Overlay zentriert auf aktivem Monitor, fokussiert Suchfeld; `Esc` versteckt Overlay.
- [ ] Schnelle In-Memory-Such-Engine (`search.rs`): LÃ¤dt entschlÃ¼sselte Such-Indizes beim Unlock, bietet Fuzzy-Matching, Typ-Filter (`type:color`, `type:image`, `type:code`, `pinned:true`) und Ranking nach Recency + Frequency + Match-Score + Benchmark-/Unit-Tests.
- [ ] Paste-Back-Pipeline: Auswahl per `Enter` oder Klick schreibt Eintrag zurÃ¼ck ins System-Clipboard, versteckt Overlay und triggert optional direktes Auto-Paste (`Ctrl+V`/`Cmd+V`) hinter sauberem Config-Flag.

## Phase 5: Snippets, Farb-Swatches & Overlay-UI (React + TypeScript)
- [ ] Spotlight-inspiriertes Dark-UI-Layout: Suchleiste oben, Filter-Pills (`All`, `Text`, `Code`, `Images`, `Colors`, `Snippets`), geteilte Liste links + Detail-Vorschau rechts, komplett per Tastatur steuerbar (`Up`/`Down`, `Enter`, `Ctrl+P` Pin, `Del` LÃ¶schen, `Tab` Filter).
- [ ] Spezial-Renderer im Detail-Panel: `color` (groÃŸe Farbkachel + One-Click-Copy als HEX/RGB/HSL), `image` (skalierte Vorschau + AuflÃ¶sung/GrÃ¶ÃŸe), `code` (Monospace-Syntax-Highlighting + Zeilennummern).
- [ ] Snippet-Manager: Feste Snippets mit KÃ¼rzeln (z. B. `;mail`, `;sql`) und Platzhaltern (`{{date}}`, `{{uuid}}`, `{{clipboard}}`), direkt aus Clipboard-EintrÃ¤gen oder Ã¼ber Snippet-Editor erstellbar.
- [ ] Settings-View & Vault-Lock-Screen: Hotkey-Konfiguration, Max-History, Ignore-Apps, Auto-Lock-Timer sowie Export/Import als verschlÃ¼sseltes `.clipstack`-Backup.

## Phase 6: Packaging, Feinschliff & Performance
- [ ] Autostart (`tauri-plugin-autostart`) + Tray-MenÃ¼ (Open, Pause Capture, Lock Vault, Quit).
- [ ] Benchmark-Suite in `clipstack-core` fÃ¼r 10.000+ EintrÃ¤ge (Suchzeit < 10 ms absichern).
- [ ] Multi-OS Release-Workflow `.github/workflows/release.yml` (Windows `.msi`/`.nsis`, Linux `.AppImage`/`.deb`, macOS `.dmg`) + vollstÃ¤ndige `README.md` Doku.
