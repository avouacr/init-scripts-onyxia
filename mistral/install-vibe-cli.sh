#!/bin/bash
set -e

# Install Vibe CLI

export PATH="$HOME/.local/bin:$PATH"
curl -LsSf https://mistral.ai/vibe/install.sh | bash
echo 'export PATH="$HOME/.local/bin:$PATH"' >> "$HOME/.bashrc"

# Inject Vibe user settings

VIBE_HOME="$HOME/.vibe"
mkdir -p "$VIBE_HOME"
cp "$(dirname "$0")/config.toml" "$VIBE_HOME/config.toml"
cp "$(dirname "$0")/trusted_folders.toml" "$VIBE_HOME/trusted_folders.toml"
cp "$(dirname "$0")/AGENTS.md" "$VIBE_HOME/AGENTS.md"

# Install xclip to copy/paste from vibe

sudo apt update && sudo apt install -y xclip

# Fix permissions

chown -R onyxia:users "$VIBE_HOME"
