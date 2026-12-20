#!/usr/bin/env bash
set -euo pipefail

# Install AGENTS.md into a target repository safely and idempotently.

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SOURCE_FILE="$ROOT_DIR/AGENTS.md"

usage() {
  cat <<'EOF'
Usage: install-agents.sh <target-repo-dir> [--symlink-claude] [--with-docs] [--force]

Options:
  --symlink-claude  Create/update CLAUDE.md -> AGENTS.md symlink in target dir
  --with-docs       Copy docs/*.md reference guides into target dir's docs/
  --force           Overwrite existing AGENTS.md, CLAUDE.md, or docs/*.md
  -h, --help        Show this help
EOF
}

TARGET_DIR=""
SYMLINK_CLAUDE=0
WITH_DOCS=0
FORCE=0

while [ "$#" -gt 0 ]; do
  case "$1" in
    --symlink-claude)
      SYMLINK_CLAUDE=1
      shift
      ;;
    --with-docs)
      WITH_DOCS=1
      shift
      ;;
    --force)
      FORCE=1
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    -*)
      printf 'ERROR: Unknown option: %s\n' "$1" >&2
      usage >&2
      exit 1
      ;;
    *)
      if [ -n "$TARGET_DIR" ]; then
        printf 'ERROR: Multiple target directories provided.\n' >&2
        exit 1
      fi
      TARGET_DIR="$1"
      shift
      ;;
  esac
done

if [ -z "$TARGET_DIR" ]; then
  usage >&2
  exit 1
fi

if [ ! -d "$TARGET_DIR" ]; then
  printf 'ERROR: Target directory does not exist: %s\n' "$TARGET_DIR" >&2
  exit 1
fi

DEST_FILE="$TARGET_DIR/AGENTS.md"

if [ -e "$DEST_FILE" ] && [ "$FORCE" -ne 1 ]; then
  printf 'SKIP: %s already exists (pass --force to overwrite).\n' "$DEST_FILE"
else
  cp "$SOURCE_FILE" "$DEST_FILE"
  printf 'INSTALLED: %s\n' "$DEST_FILE"
fi

if [ "$SYMLINK_CLAUDE" -eq 1 ]; then
  CLAUDE_LINK="$TARGET_DIR/CLAUDE.md"
  if [ -e "$CLAUDE_LINK" ] || [ -L "$CLAUDE_LINK" ]; then
    if [ "$FORCE" -ne 1 ]; then
      printf 'SKIP: %s already exists (pass --force to replace).\n' "$CLAUDE_LINK"
    else
      rm -f "$CLAUDE_LINK"
      ln -s "AGENTS.md" "$CLAUDE_LINK"
      printf 'LINKED: %s -> AGENTS.md\n' "$CLAUDE_LINK"
    fi
  else
    ln -s "AGENTS.md" "$CLAUDE_LINK"
    printf 'LINKED: %s -> AGENTS.md\n' "$CLAUDE_LINK"
  fi
fi

if [ "$WITH_DOCS" -eq 1 ]; then
  DOCS_SRC="$ROOT_DIR/docs"
  DOCS_DEST="$TARGET_DIR/docs"
  mkdir -p "$DOCS_DEST"
  shopt -s nullglob
  for doc in "$DOCS_SRC"/*.md; do
    base="$(basename "$doc")"
    dest_doc="$DOCS_DEST/$base"
    if [ -e "$dest_doc" ] && [ "$FORCE" -ne 1 ]; then
      printf 'SKIP: %s already exists (pass --force to overwrite).\n' "$dest_doc"
    else
      cp "$doc" "$dest_doc"
      printf 'INSTALLED: %s\n' "$dest_doc"
    fi
  done
fi
