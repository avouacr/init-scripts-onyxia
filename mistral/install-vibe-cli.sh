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
cp -R "$(dirname "$0")/skills/" "$VIBE_HOME/skills/"

# Temporary fix to make the interactive clipboard work
# Until this issue is solved : https://github.com/microsoft/vscode/issues/318254

mkdir -p "$HOME/.local/bin"
cat > "$HOME/.local/bin/xclip" <<'EOF'
#!/bin/bash
CLI=/usr/lib/code-server/lib/vscode/bin/remote-cli/code-server
LAST=/tmp/last-clipboard.txt

case "$*" in
  *-o*)
    cat "$LAST" 2>/dev/null
    exit 0
    ;;
esac

last_arg="${@: -1}"
if [ -n "$last_arg" ] && [ -f "$last_arg" ]; then
  tee "$LAST" < "$last_arg" | "$CLI" -
else
  tee "$LAST" | "$CLI" -
fi
EOF
chmod +x "$HOME/.local/bin/xclip"

# Fix permissions

chown -R onyxia:users "$VIBE_HOME"
chown onyxia:users "$HOME/.local/bin/xclip"
