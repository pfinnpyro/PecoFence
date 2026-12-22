# Hardened fork

Based on DayuanJiang/PecoFence 0.5.6 (commit 0f8f73ee). The switches are in `crates/core/src/hardened.rs`.

- No requests to the internet from PecoFence's own HTTP code.
- No in-app updates, usage statistics or plugins.
- The control pipe answers only "open Settings"; `pecofence-cli` cannot change anything in a running app.
- Feedback cannot be sent from the settings page.
- `rquickjs`, `serde_json`, `curve25519-dalek` and `rustix` moved off versions with advisories.
- The release, winget, website and issue workflows are removed.

Not covered: the Microsoft Edge WebView2 runtime's own network use, links you open in a browser,
and programs that your own script fences start. No fixes from upstream arrive by themselves.

## Added

- Settings › General › Windows desktop icons has a fourth choice, "Hidden, without the Desktop
  fence": items in no fence are not shown at all. The files stay in the Desktop folder.
