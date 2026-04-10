#!/usr/bin/env bash
echo "🗑️ Uninstalling git-command-tracker..."

INSTALL_DIR="$HOME/.git-command-tracker"
BASHRC="$HOME/.bashrc"

rm -rf "$INSTALL_DIR"

# Remove loader block from .bashrc
if [ -f "$BASHRC" ]; then
    sed -i '/# >>> git-command-tracker loader >>>/,/# <<< git-command-tracker loader <<</d' "$BASHRC" 2>/dev/null || true
fi

echo "✅ Uninstalled successfully!"
echo "👉 Restart your terminal."