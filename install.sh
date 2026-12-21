#!/usr/bin/env bash
set -euo pipefail

REPO_URL="https://github.com/zenpro999/web3-agent-skills.git"
TARGET_DIR="${1:-$HOME/.agents/skills}"
TMP_DIR="$(mktemp -d)"

cleanup() {
  rm -rf "$TMP_DIR"
}
trap cleanup EXIT

echo "Installing web3-agent-skills into: $TARGET_DIR"
mkdir -p "$TARGET_DIR"

git clone --depth 1 "$REPO_URL" "$TMP_DIR/repo" >/dev/null 2>&1

for skill_dir in "$TMP_DIR/repo/skills/"*; do
  skill_name="$(basename "$skill_dir")"
  rm -rf "${TARGET_DIR:?}/$skill_name"
  cp -R "$skill_dir" "$TARGET_DIR/$skill_name"
  echo "  + Installed skill: $skill_name"
done

echo "Done! Restart your AI coding agent or reload skills to use them."
