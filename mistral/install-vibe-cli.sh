#!/bin/bash
set -e

# Install Vibe CLI

echo 'export PATH="$HOME/.local/bin:$PATH"' >> "$HOME/.bashrc" && source "$HOME/.bashrc"
curl -LsSf https://mistral.ai/vibe/install.sh | bash

# Inject Vibe user settings

VIBE_HOME="$HOME/.vibe"
mkdir -p $VIBE_HOME
cp "$(dirname "$0")/config.toml" "$VIBE_HOME/config.toml"

# Install xclip to copy/paste paste from vibe

apt update && apt install xclip

# Fix permissions

chown -R onyxia:users "$VIBE_HOME"
