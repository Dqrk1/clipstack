# ClipStack

Cross-platform, locally encrypted clipboard & snippet manager built with **Tauri v2**, **Rust**, and **React + TypeScript**.

## Core Goals
- Global hotkey overlay (`CmdOrCtrl+Shift+V`) for instant fuzzy search across copied text, code snippets, color values, URLs, and images.
- Local encryption at rest (`XChaCha20-Poly1305` + `Argon2id` / OS Keyring) with zero telemetry.
- Pure-Rust core crate (`crates/clipstack-core`) for deterministic, headless testing and fast in-memory search (< 10 ms for 10,000+ items).

## Autonomous Build Setup
This repository is structured for continuous autonomous development via **OpenClaw**:
- `tasks/TODO.md` — Phased, test-gated engineering backlog.
- `tasks/LOG.md` — Execution log of completed tickets and test runs.
- `HEARTBEAT.md` — Worker ruleset executed on each OpenClaw tick.
- `openclaw.patch.json5` — Ready-to-apply OpenClaw configuration patch.
- `setup-openclaw.ps1` — Checks prerequisites (`rustup`/`cargo`, `gh`, `git`, `node`) and registers the OpenClaw automation.
