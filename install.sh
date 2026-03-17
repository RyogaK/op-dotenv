#!/usr/bin/env bash
set -euo pipefail

REPO="RyogaK/op-direnv"
LIB_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/direnv/lib"
DEST="$LIB_DIR/op_dotenv.sh"

main() {
  if ! command -v op &>/dev/null; then
    echo "Error: 1Password CLI (op) is not installed." >&2
    echo "  https://developer.1password.com/docs/cli/get-started/" >&2
    exit 1
  fi

  if ! command -v direnv &>/dev/null; then
    echo "Error: direnv is not installed." >&2
    echo "  https://direnv.net/docs/installation.html" >&2
    exit 1
  fi

  mkdir -p "$LIB_DIR"

  echo "Installing op_dotenv to $DEST ..."
  curl -fsSL "https://raw.githubusercontent.com/$REPO/main/op_dotenv.sh" -o "$DEST"

  echo "Done. 'op_dotenv' is now available in your .envrc files."
}

main
