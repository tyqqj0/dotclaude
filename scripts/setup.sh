#!/bin/bash
# Setup script: symlinks this repo's config into ~/.claude/
# Run once per machine after cloning.
#
# Usage:
#   git clone <your-repo-url> ~/dotclaude
#   cd ~/dotclaude && bash scripts/setup.sh

set -euo pipefail

REPO_DIR="$(cd "$(dirname "$0")/.." && pwd)"
CLAUDE_DIR="$HOME/.claude"

echo "=== dotclaude setup ==="
echo "Repo:   $REPO_DIR"
echo "Target: $CLAUDE_DIR"
echo ""

# --- 1. Ensure ~/.claude exists ---
mkdir -p "$CLAUDE_DIR"

# --- 2. Symlink agents directory ---
if [ -L "$CLAUDE_DIR/agents" ]; then
    echo "[agents] Symlink already exists, updating..."
    rm "$CLAUDE_DIR/agents"
elif [ -d "$CLAUDE_DIR/agents" ]; then
    echo "[agents] Directory exists. Backing up to $CLAUDE_DIR/agents.bak"
    mv "$CLAUDE_DIR/agents" "$CLAUDE_DIR/agents.bak"
fi
ln -s "$REPO_DIR/agents" "$CLAUDE_DIR/agents"
echo "[agents] ✓ Linked $CLAUDE_DIR/agents -> $REPO_DIR/agents"

# --- 3. Symlink CLAUDE.md ---
if [ -L "$CLAUDE_DIR/CLAUDE.md" ]; then
    echo "[CLAUDE.md] Symlink already exists, updating..."
    rm "$CLAUDE_DIR/CLAUDE.md"
elif [ -f "$CLAUDE_DIR/CLAUDE.md" ]; then
    echo "[CLAUDE.md] File exists. Backing up to $CLAUDE_DIR/CLAUDE.md.bak"
    mv "$CLAUDE_DIR/CLAUDE.md" "$CLAUDE_DIR/CLAUDE.md.bak"
fi
ln -s "$REPO_DIR/CLAUDE.md" "$CLAUDE_DIR/CLAUDE.md"
echo "[CLAUDE.md] ✓ Linked $CLAUDE_DIR/CLAUDE.md -> $REPO_DIR/CLAUDE.md"

# --- 4. Shell env hints ---
echo ""
echo "=== Optional: add to your shell profile (.zshrc / .bashrc) ==="
echo ""
echo '  # Claude Code: subagents default to Sonnet'
echo '  export CLAUDE_CODE_SUBAGENT_MODEL="claude-sonnet-4-5-20250929"'
echo ""
echo "=== Done ==="
