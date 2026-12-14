# Keep PATH entries unique while adding Linux-specific executables.
typeset -U path PATH

# apt installs bubblewrap as /usr/bin/bwrap. Codex resolves bwrap from PATH.
path=(/usr/bin $path)

# Codex CLI and other user-local commands.
[[ -d "$HOME/.local/bin" ]] && path=("$HOME/.local/bin" $path)

# SSH does not forward COLORTERM, so truecolor-capable tools such as bat fall back to 256 colors.
if [[ -n "$SSH_CONNECTION" && -z "$COLORTERM" ]]; then
  export COLORTERM=truecolor
fi
