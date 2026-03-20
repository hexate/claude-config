#!/bin/bash
# Layers Q protocol config on top of an existing Claude Code / CC-v3 setup.
# Works on macOS, Linux, and WSL2. Safe to re-run.

set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
CLAUDE_DIR="$HOME/.claude"

# Ensure target dirs exist
mkdir -p "$CLAUDE_DIR/rules"

echo "Installing Q protocol rules..."

# Copy rules (won't overwrite CC-v3 rules -- filenames are unique)
for f in "$SCRIPT_DIR/rules/"*.md; do
    name="$(basename "$f")"
    if [ -f "$CLAUDE_DIR/rules/$name" ]; then
        echo "  updating: rules/$name"
    else
        echo "  adding:   rules/$name"
    fi
    cp "$f" "$CLAUDE_DIR/rules/$name"
done

# Handle CLAUDE.md -- append if CC-v3's exists, otherwise copy
if [ -f "$CLAUDE_DIR/CLAUDE.md" ]; then
    # Check if Q protocol is already in there
    if grep -q "Working with Q" "$CLAUDE_DIR/CLAUDE.md"; then
        echo "CLAUDE.md already contains Q protocol -- replacing..."
        # Remove old Q section and append fresh version
        # Use a temp file to safely edit
        tmp="$(mktemp)"
        sed '/^# Working with Q/,$d' "$CLAUDE_DIR/CLAUDE.md" > "$tmp"
        echo "" >> "$tmp"
        cat "$SCRIPT_DIR/CLAUDE.md" >> "$tmp"
        mv "$tmp" "$CLAUDE_DIR/CLAUDE.md"
    else
        echo "Appending Q protocol to existing CLAUDE.md..."
        echo "" >> "$CLAUDE_DIR/CLAUDE.md"
        echo "---" >> "$CLAUDE_DIR/CLAUDE.md"
        echo "" >> "$CLAUDE_DIR/CLAUDE.md"
        cat "$SCRIPT_DIR/CLAUDE.md" >> "$CLAUDE_DIR/CLAUDE.md"
    fi
else
    echo "No existing CLAUDE.md -- copying Q protocol as CLAUDE.md..."
    cp "$SCRIPT_DIR/CLAUDE.md" "$CLAUDE_DIR/CLAUDE.md"
fi

echo ""
echo "Done. Installed:"
echo "  - $(ls "$SCRIPT_DIR/rules/"*.md | wc -l | tr -d ' ') rule files in ~/.claude/rules/"
echo "  - Q protocol in ~/.claude/CLAUDE.md"
