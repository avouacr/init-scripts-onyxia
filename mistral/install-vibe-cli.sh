#!/bin/bash
set -e

# Install Vibe CLI

curl -LsSf https://mistral.ai/vibe/install.sh | bash

# Inject Vibe user settings

VIBE_HOME="$HOME/.vibe"
mkdir -p $VIBE_HOME
cp "$(dirname "$0")/config.toml" "$VIBE_HOME/config.toml"

# Fix permissions

chown -R onyxia:users "$VIBE_HOME"
