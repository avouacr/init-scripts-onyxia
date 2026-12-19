#!/bin/bash
set -e

# Install and configure Claude

curl -fsSL https://claude.ai/install.sh | bash
echo 'export PATH="$HOME/.local/bin:$PATH"' >> "$HOME/.bashrc"

# Skip onboarding and the trust dialog so that `claude` opens directly (default theme)
CLAUDE_CONFIG_FILE="$HOME/.claude.json"
[ -s "$CLAUDE_CONFIG_FILE" ] || echo '{}' > "$CLAUDE_CONFIG_FILE"

tmp="$(mktemp)"
jq '
  env.HOME as $h
  | .hasCompletedOnboarding = true
  | .projects = (.projects // {})
  | .projects[$h] = ((.projects[$h] // {}) + {hasTrustDialogAccepted: true})
' "$CLAUDE_CONFIG_FILE" > "$tmp" && mv "$tmp" "$CLAUDE_CONFIG_FILE"

# Inject user settings
CLAUDE_SETTINGS_URL="https://raw.githubusercontent.com/avouacr/init-scripts-onyxia/main/claude/settings.json"
mkdir -p "$HOME/.claude"
curl -fsSL "$CLAUDE_SETTINGS_URL" -o "$HOME/.claude/settings.json"

# Fix permissions

chown -R onyxia:users "$CLAUDE_CONFIG_FILE" "$HOME/.claude"
