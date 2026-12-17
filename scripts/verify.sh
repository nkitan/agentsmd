#!/usr/bin/env bash
set -euo pipefail

# Validate repository layout, docs frontmatter, script syntax, and internal links.

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ERRORS=0

fail() {
  printf 'ERROR: %s\n' "$1" >&2
  ERRORS=$((ERRORS + 1))
}

# 1. Check root directory cleanliness
for entry in "$ROOT_DIR"/*; do
  name="$(basename "$entry")"
  case "$name" in
    AGENTS.md|README.md|LICENSE|docs|scripts) ;;
    *) fail "Unexpected root entry: $name" ;;
  esac
done

# 2. Check scripts are executable and valid bash
shopt -s nullglob
SCRIPTS=("$ROOT_DIR"/scripts/*.sh)
if [ "${#SCRIPTS[@]}" -eq 0 ]; then
  fail "No .sh scripts found in scripts/"
fi

for script in "${SCRIPTS[@]}"; do
  rel="${script#"$ROOT_DIR"/}"
  if [ ! -x "$script" ]; then
    fail "$rel is not executable"
  fi
  if ! bash -n "$script"; then
    fail "$rel failed bash -n syntax check"
  fi
done

# 3. Check docs/*.md frontmatter
DOCS=("$ROOT_DIR"/docs/*.md)
if [ "${#DOCS[@]}" -eq 0 ]; then
  fail "No .md files found in docs/"
fi

REQUIRED_KEYS=(title description status owner updated tags source_of_truth_for)

for doc in "${DOCS[@]}"; do
  rel="${doc#"$ROOT_DIR"/}"
  first_line="$(head -n 1 "$doc" || true)"
  if [ "$first_line" != "---" ]; then
    fail "$rel missing YAML frontmatter opening '---'"
    continue
  fi

  frontmatter="$(awk 'NR==1{next} /^---$/{exit} {print}' "$doc")"
  if [ -z "$frontmatter" ]; then
    fail "$rel has empty or unclosed YAML frontmatter"
    continue
  fi

  for key in "${REQUIRED_KEYS[@]}"; do
    if ! printf '%s\n' "$frontmatter" | grep -qE "^${key}:[[:space:]]*.+"; then
      fail "$rel missing frontmatter key: $key"
    fi
  done

  if ! printf '%s\n' "$frontmatter" | grep -qE '^updated:[[:space:]]*[0-9]{4}-[0-9]{2}-[0-9]{2}$'; then
    fail "$rel 'updated' must be YYYY-MM-DD"
  fi
done

# 4. Check local markdown links in root docs and docs/*.md
check_links_in_file() {
  local file="$1"
  local file_dir
  file_dir="$(dirname "$file")"
  local rel_file="${file#"$ROOT_DIR"/}"

  while IFS= read -r target; do
    # Strip anchor fragment if present
    local clean="${target%%#*}"
    [ -z "$clean" ] && continue
    case "$clean" in
      http://*|https://*|mailto:*) continue ;;
    esac

    if [ ! -e "$file_dir/$clean" ] && [ ! -e "$ROOT_DIR/$clean" ]; then
      fail "$rel_file references missing target: $target"
    fi
  done < <(grep -oE '\]\(([^)]+)\)' "$file" | sed -E 's/^\]\(([^)]+)\)$/\1/' || true)
}

check_links_in_file "$ROOT_DIR/README.md"
check_links_in_file "$ROOT_DIR/AGENTS.md"
for doc in "${DOCS[@]}"; do
  check_links_in_file "$doc"
done

if [ "$ERRORS" -gt 0 ]; then
  printf 'Verification failed with %d error(s).\n' "$ERRORS" >&2
  exit 1
fi

printf 'OK: %d docs and %d scripts verified.\n' "${#DOCS[@]}" "${#SCRIPTS[@]}"
