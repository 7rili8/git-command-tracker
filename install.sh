#!/usr/bin/env bash
set -e

echo "🚀 Installing git-command-tracker..."

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
INSTALL_DIR="$HOME/.git-command-tracker"
BASHRC="$HOME/.bashrc"

# Create installation directory
mkdir -p "$INSTALL_DIR"

# Copy project files
cp -r "$REPO_DIR/core" "$INSTALL_DIR/"
cp -r "$REPO_DIR/modes" "$INSTALL_DIR/"

# Set default mode
echo "savage" > "$INSTALL_DIR/.git_mode"

# Create .bashrc if it doesn't exist
if [ ! -f "$BASHRC" ]; then
    echo "📄 Creating ~/.bashrc"
    touch "$BASHRC"
fi

# Add loader snippet if not already present
if ! grep -q "git-command-tracker loader" "$BASHRC"; then
    echo "🔧 Adding loader to ~/.bashrc"
    cat << 'EOF' >> "$BASHRC"

# >>> git-command-tracker loader >>>
GIT_TRACKER_HOME="$HOME/.git-command-tracker"

# Load core engine
if [ -f "$GIT_TRACKER_HOME/core/core.sh" ]; then
    source "$GIT_TRACKER_HOME/core/core.sh"
fi

# Load selected mode
MODE_FILE="$GIT_TRACKER_HOME/.git_mode"
MODE=$(cat "$MODE_FILE" 2>/dev/null || echo "savage")

if [ -f "$GIT_TRACKER_HOME/modes/$MODE.sh" ]; then
    source "$GIT_TRACKER_HOME/modes/$MODE.sh"
fi

# Initialize and show welcome message
command -v _git_init_today >/dev/null 2>&1 && _git_init_today
command -v git-welcome >/dev/null 2>&1 && git-welcome
# <<< git-command-tracker loader <<<
EOF
else
    echo "ℹ️ Loader already exists in ~/.bashrc"
fi

echo "✅ Installation complete!"
echo "👉 Restart your terminal or run: source ~/.bashrc"