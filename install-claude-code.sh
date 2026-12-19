# Install and configure Claude

curl -fsSL https://claude.ai/install.sh | bash
echo 'export PATH="$HOME/.local/bin:$PATH"' >> "$HOME/.bashrc"

CLAUDE_CONFIG_FILE="$HOME/.claude.json"

tmp="$(mktemp)"
jq '
  .hasCompletedOnboarding = true
  | .theme = (.theme // "dark")
  | .projects = (.projects // {})
  | .projects[$HOME] = ((.projects[$HOME] // {}) + {hasTrustDialogAccepted: true})
' "$CLAUDE_CONFIG_FILE" > "$tmp" && mv "$tmp" "$CLAUDE_CONFIG_FILE"

# Fix permissions

chown onyxia:users "$CLAUDE_CONFIG_FILE"
