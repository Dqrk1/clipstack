## Tauri v2 Backend Setup

### src-tauri/Cargo.toml
[package]
name = "clipstack-tauri"
version = "0.1.0"
authors = ["Your Name <you@example.com>"]
edition = "2021"

[dependencies]
clipstack-core = { path = "../crates/clipstack-core" }
tauri = "1.0.0"

[workspace]
members = [
  "../crates/clipstack-core",
  "clipstack-tauri",
]

### src-tauri/tauri.conf.json
{
  "tauri": {
    "bundle": {
      "identifier": "com.example.clipstack",
      "icon": ["src-tauri/icon.png"],
      "window": {
        "title": "ClipStack",
        "width": 600,
        "height": 400,
        "resizable": false,
        "decorations": false,
        "transparent": true,
        "alwaysOnTop": true,
        "skipTaskbar": true
      }
    }
  }
}

### src-tauri/build.rs
fn main() {
  tauri::Builder::default()
    .plugin(tauri_plugin_clipboard::init())
    .run(tauri::generate_context![]("src-tauri/tauri.conf.json"))
    .expect("failed to run tauri application");
}

### src-tauri/src/main.rs
use tauri::*;

fn main() {
  tauri::Builder::default()
    .setup(|ctx| {
      let window = ctx.get_window("main");
      window.set_focus();
      Ok(())
    })
    .run(tauri::generate_context![]("src-tauri/tauri.conf.json"))
    .expect("failed to run tauri application");
}

### src-tauri/src/lib.rs
use tauri::*;

pub fn init() {
  tauri::register_plugin(|ctx| {
    ctx.register_command("clipboard", |_, payload| {
      let text = payload.as_str().unwrap();
      
      // Clipboard logic here
      Ok(serde_json::json!({"status": "success"}))
    });
    Ok(())
  });
}