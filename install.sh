#!/usr/bin/env bash
set -euo pipefail

TARGET_DIR="${1:-/usr/local/bin}"
SCRIPT_NAME="git-impact"

if [[ ! -f "$SCRIPT_NAME" ]]; then
  echo "Error: $SCRIPT_NAME not found in current directory."
  exit 1
fi

chmod +x "$SCRIPT_NAME"

if [[ ! -d "$TARGET_DIR" ]]; then
  echo "Error: target directory does not exist: $TARGET_DIR"
  exit 1
fi

if [[ ! -w "$TARGET_DIR" ]]; then
  echo "No write permission for $TARGET_DIR."
  echo "Try: sudo ./install.sh $TARGET_DIR"
  exit 1
fi

cp "$SCRIPT_NAME" "$TARGET_DIR/$SCRIPT_NAME"
chmod +x "$TARGET_DIR/$SCRIPT_NAME"

echo "Installed $SCRIPT_NAME to $TARGET_DIR/$SCRIPT_NAME"
echo "Run: git impact --help"
