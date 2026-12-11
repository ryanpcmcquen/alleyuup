#!/usr/bin/env bash
set -euo pipefail

REPO="ryanpcmcquen/alleyuup"
REPO_HTTPS_URL="${ALLEYUUP_REPO_URL:-https://github.com/${REPO}.git}"
REPO_SSH_URL="git@github.com:${REPO}.git"
TOOLS_DIR="${ALLEYUUP_TOOLS_DIR:-$HOME/code/alleyuup}"
BIN_DIR="${ALLEYUUP_BIN_DIR:-$HOME/bin}"

BOLD="\033[1m"
BLUE="\033[1;34m"
GREEN="\033[1;32m"
YELLOW="\033[1;33m"
RESET="\033[0m"

printf "${BLUE}==> Installing alleyuup & dots from %s...${RESET}\n" "$REPO"
mkdir -p "$HOME/code" "$BIN_DIR"

if [[ -d "$TOOLS_DIR/.git" ]]; then
  printf "Updating existing clone in %s...\n" "$TOOLS_DIR"
  git -C "$TOOLS_DIR" pull --rebase origin main
else
  printf "Cloning %s into %s...\n" "$REPO" "$TOOLS_DIR"
  if ! git clone "$REPO_HTTPS_URL" "$TOOLS_DIR" 2>/dev/null; then
    git clone "$REPO_SSH_URL" "$TOOLS_DIR"
  fi
  # Prefer SSH once authentication is known to work
  if [[ -z "${ALLEYUUP_REPO_URL:-}" ]] && \
    [[ "$(ssh -o BatchMode=yes -o ConnectTimeout=3 -T git@github.com 2>&1 || true)" == *"successfully authenticated"* ]]; then
    git -C "$TOOLS_DIR" remote set-url origin "$REPO_SSH_URL"
  fi
fi

chmod +x "$TOOLS_DIR/bin/alleyuup" "$TOOLS_DIR/bin/dots" 2>/dev/null || true
chmod +x "$TOOLS_DIR"/tests/test-*.sh 2>/dev/null || true

ln -sfn "$TOOLS_DIR/bin/alleyuup" "$BIN_DIR/alleyuup"
ln -sfn "$TOOLS_DIR/bin/dots" "$BIN_DIR/dots"

printf "${GREEN}✓ Linked:${RESET} %s/alleyuup -> %s/bin/alleyuup\n" "$BIN_DIR" "$TOOLS_DIR"
printf "${GREEN}✓ Linked:${RESET} %s/dots    -> %s/bin/dots\n" "$BIN_DIR" "$TOOLS_DIR"

# Shell completions
FISH_COMPLETIONS_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/fish/completions"
ZSH_FUNCTIONS_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/zsh/site-functions"

if [[ -f "$TOOLS_DIR/completions/alleyuup.fish" ]]; then
  mkdir -p "$FISH_COMPLETIONS_DIR"
  ln -sfn "$TOOLS_DIR/completions/alleyuup.fish" "$FISH_COMPLETIONS_DIR/alleyuup.fish"
  ln -sfn "$TOOLS_DIR/completions/dots.fish" "$FISH_COMPLETIONS_DIR/dots.fish"
  printf "${GREEN}✓ Linked:${RESET} fish completions -> %s\n" "$FISH_COMPLETIONS_DIR"
fi

if [[ -f "$TOOLS_DIR/completions/_alleyuup" ]]; then
  mkdir -p "$ZSH_FUNCTIONS_DIR"
  ln -sfn "$TOOLS_DIR/completions/_alleyuup" "$ZSH_FUNCTIONS_DIR/_alleyuup"
  ln -sfn "$TOOLS_DIR/completions/_dots" "$ZSH_FUNCTIONS_DIR/_dots"
  printf "${GREEN}✓ Linked:${RESET} zsh completions -> %s\n" "$ZSH_FUNCTIONS_DIR"
  printf "  ${YELLOW}zsh:${RESET} add 'fpath=(%s \$fpath)' to ~/.zshrc before compinit\n" "$ZSH_FUNCTIONS_DIR"
fi

if [[ ":$PATH:" != *":$BIN_DIR:"* ]]; then
  printf "\n${YELLOW}Note:${RESET} %s is not in your current PATH yet.\n" "$BIN_DIR"
  printf "Run '${BOLD}%s/dots link${RESET}' to link your shell configs, or add %s to your PATH.\n" "$BIN_DIR" "$BIN_DIR"
fi

printf "\n${BOLD}${GREEN}✨ Installed!${RESET} Run '${BOLD}alleyuup${RESET}' to upgrade, or '${BOLD}dots repo${RESET}' to connect this machine's config Gist.\n"
