# ☎ switchboard

Pick which browser opens each link on your Mac.

Switchboard becomes your default browser. Every time you click a link, it opens it in the browser (and profile) your config picks.

## Install

```sh
curl -fsSL https://raw.githubusercontent.com/A-da-m/switchboard/main/install.sh | sh
```

It checks you have macOS 12+ and Apple's Command Line Tools (and starts their install if not), puts `switchboard` in `~/.local/bin`, then opens each System Settings page you need and tells you what to click. If you have Xcode, it also builds the Liquid Glass app icon.

## Config

Run `switchboard config` to edit it. Changes apply on the next click.

```toml
[default]
browser = "Safari"

[[rules]]
match = ["*.zoom.us", "meet.google.com"]
browser = "Google Chrome"

[[rules]]
match = "github.com/my-company/*"
browser = "Safari"
profile = "Work"
```

- The first rule that matches wins. Links that match nothing go to `[default]`.
- `match` is a pattern, or a list of them. `*.zoom.us` matches `acme.zoom.us` but not `zoom.us`. Add a `/` to match the path too.
- `profile` works for Safari and Chrome.

## Commands

```
switchboard install     build the app and set it up
switchboard setup       redo the System Settings steps
switchboard config      edit the config
switchboard which URL   show where a link would go
switchboard help        show help
```

## Safari profiles

Safari doesn't let other apps pick a profile, so if a Work window is already open on your current Space, Switchboard adds a tab to it. Otherwise it clicks **File › New Window › New Work Window** for you. That needs two permissions:

- **Accessibility**: click **Choose Apps** and pick **Safari**. Don't pick **Override System Protections**. Switchboard doesn't need it.
- **Automation**: click **Allow** when it asks to control Safari.

## Uninstall

1. Pick another default browser in System Settings › Desktop & Dock.
2. Delete the app and config: `rm -rf ~/Applications/Switchboard.app ~/.config/switchboard ~/.local/bin/switchboard`
