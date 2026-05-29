#!/usr/bin/env bash
set -euo pipefail

# unwrap installer
# Copies the `unwrap` script to ~/.local/bin, ensures that directory is on your
# PATH, and wires up the `qwe` clipboard alias in ~/.zshrc.
# Safe to re-run: it rewrites its own managed block instead of duplicating lines.

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BINDIR="$HOME/.local/bin"
ZSHRC="$HOME/.zshrc"
BEGIN="# >>> unwrap installer >>>"
END="# <<< unwrap installer <<<"

# 1. Python 3 check — the script needs it to run.
if ! command -v python3 >/dev/null 2>&1; then
    echo "warning: python3 was not found on your PATH."
    echo "  unwrap is a Python 3 script and won't run without it."
    echo "  On macOS, install it with:  xcode-select --install"
    echo "  Continuing with the install anyway..."
    echo
fi

# 2. Install the script.
mkdir -p "$BINDIR"
install -m 755 "$SCRIPT_DIR/unwrap" "$BINDIR/unwrap"
echo "installed:  $BINDIR/unwrap"

# 3 & 4. Manage the PATH + alias block in ~/.zshrc.
[ -f "$ZSHRC" ] || touch "$ZSHRC"

if grep -qF "$BEGIN" "$ZSHRC"; then
    # Drop the existing managed block so we can rewrite it cleanly.
    sed -i.unwrapbak "/$BEGIN/,/$END/d" "$ZSHRC"
    rm -f "$ZSHRC.unwrapbak"
fi

cat >> "$ZSHRC" <<'EOF'
# >>> unwrap installer >>>
export PATH="$HOME/.local/bin:$PATH"
alias qwe='pbpaste | unwrap | pbcopy'
# <<< unwrap installer <<<
EOF
echo "updated:    $ZSHRC (qwe alias + PATH)"

echo
echo "Done. Open a new terminal, or run:  source ~/.zshrc"
echo "Then copy some wrapped text, run  qwe , and paste the cleaned-up version."
