#!/usr/bin/env bash
set -euo pipefail

# unwrap uninstaller
# Removes ~/.local/bin/unwrap and the managed block (qwe alias + PATH) that
# install.sh added to ~/.zshrc. A qwe alias defined by hand elsewhere is left
# untouched.

BINDIR="$HOME/.local/bin"
ZSHRC="$HOME/.zshrc"
BEGIN="# >>> unwrap installer >>>"
END="# <<< unwrap installer <<<"

if [ -e "$BINDIR/unwrap" ]; then
    rm -f "$BINDIR/unwrap"
    echo "removed:    $BINDIR/unwrap"
else
    echo "not found:  $BINDIR/unwrap (nothing to remove)"
fi

if [ -f "$ZSHRC" ] && grep -qF "$BEGIN" "$ZSHRC"; then
    sed -i.unwrapbak "/$BEGIN/,/$END/d" "$ZSHRC"
    rm -f "$ZSHRC.unwrapbak"
    echo "updated:    $ZSHRC (removed qwe alias + PATH block)"
else
    echo "not found:  unwrap block in $ZSHRC (nothing to remove)"
fi

echo
echo "Done. Open a new terminal, or run:  source ~/.zshrc"
