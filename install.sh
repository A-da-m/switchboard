#!/bin/sh
# Installs switchboard: curl -fsSL https://raw.githubusercontent.com/A-da-m/switchboard/main/install.sh | sh
set -eu

SWITCHBOARD_URL="${SWITCHBOARD_URL:-https://raw.githubusercontent.com/A-da-m/switchboard/main/switchboard}"
BIN_DIR="${BIN_DIR:-$HOME/.local/bin}"

if [ -t 1 ] && [ -z "${NO_COLOR:-}" ]; then
    BOLD="$(printf '\033[1m')" GREEN="$(printf '\033[32m')" YELLOW="$(printf '\033[33m')"
    RED="$(printf '\033[31m')" CYAN="$(printf '\033[36m')" RESET="$(printf '\033[0m')"
else
    BOLD="" GREEN="" YELLOW="" RED="" CYAN="" RESET=""
fi
ok() { printf '  %s✓%s %s\n' "$GREEN" "$RESET" "$1"; }
warn() { printf '  %s⚠%s %s\n' "$YELLOW" "$RESET" "$1"; }
fail() { printf '  %s✗%s %s\n' "$RED" "$RESET" "$1" >&2; exit 1; }

printf '\n%s☎  Getting switchboard%s\n' "$BOLD" "$RESET"

if [ "$(uname -s)" != "Darwin" ]; then
    fail "switchboard only runs on macOS."
fi
if [ "$(sw_vers -productVersion | cut -d. -f1)" -lt 12 ]; then
    fail "switchboard needs macOS 12 or later."
fi
ok "macOS $(sw_vers -productVersion)"

if ! xcrun swiftc --version >/dev/null 2>&1; then
    if xcode-select -p >/dev/null 2>&1; then
        fail "Swift is installed but won't run. If you just installed Xcode, run: sudo xcodebuild -license accept"
    fi
    xcode-select --install >/dev/null 2>&1 || true
    fail "switchboard needs Apple's Command Line Tools. Finish the install window that just opened, then run this again."
fi
ok "Swift $(xcrun swiftc --version 2>/dev/null | sed -n 's/.*Swift version \([0-9.]*\).*/\1/p' | head -1)"

curl -fsSL --create-dirs -o "$BIN_DIR/switchboard" "$SWITCHBOARD_URL" || fail "Couldn't download $SWITCHBOARD_URL"
chmod +x "$BIN_DIR/switchboard"
ok "Downloaded to $BIN_DIR/switchboard"

case ":$PATH:" in
    *":$BIN_DIR:"*) ;;
    *) warn "$BIN_DIR isn't on your PATH. Add it: echo 'export PATH=\"$BIN_DIR:\$PATH\"' >> ~/.zshrc" ;;
esac

# Piped into sh, stdin is this script; give the setup walkthrough the terminal instead.
if (exec </dev/tty) 2>/dev/null; then
    "$BIN_DIR/switchboard" install </dev/tty
else
    "$BIN_DIR/switchboard" install
fi
