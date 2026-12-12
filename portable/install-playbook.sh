#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

usage() {
  cat <<'EOF'
Usage:
  install-playbook.sh --cursor <project_dir> [--force]
  install-playbook.sh --claude <project_dir> [--force]
  install-playbook.sh --both   <project_dir> [--force]

Options:
  --cursor <dir>   Install Cursor rule into <dir>/.cursor/rules/master-build-os.mdc
  --claude <dir>   Install Claude Code playbook into <dir>/CLAUDE.md
  --both   <dir>   Install both Cursor and Claude Code playbooks
  --force          Overwrite existing target file(s) if they already exist
  -h, --help       Show this help message
EOF
}

MODE=""
TARGET_DIR=""
FORCE=0

while [ "$#" -gt 0 ]; do
  case "$1" in
    --cursor|--claude|--both)
      if [ -n "$MODE" ]; then
        echo "Error: specify only one of --cursor, --claude, or --both." >&2
        exit 1
      fi
      MODE="$1"
      shift
      if [ "$#" -eq 0 ]; then
        echo "Error: $MODE requires a <project_dir> argument." >&2
        exit 1
      fi
      TARGET_DIR="$1"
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
    *)
      echo "Error: unknown argument: $1" >&2
      usage
      exit 1
      ;;
  esac
done

if [ -z "$MODE" ] || [ -z "$TARGET_DIR" ]; then
  usage
  exit 1
fi

if [ ! -d "$TARGET_DIR" ]; then
  echo "Error: target directory does not exist: $TARGET_DIR" >&2
  exit 1
fi

copy_safe() {
  local src="$1"
  local dst="$2"
  local dst_dir
  dst_dir="$(dirname "$dst")"

  if [ ! -f "$src" ]; then
    echo "Error: source file missing: $src" >&2
    exit 1
  fi

  if [ -e "$dst" ] && [ "$FORCE" -ne 1 ]; then
    echo "Refused to overwrite existing file: $dst" >&2
    echo "Re-run with --force to overwrite." >&2
    exit 1
  fi

  mkdir -p "$dst_dir"
  cp "$src" "$dst"
  echo "Installed: $dst"
}

case "$MODE" in
  --cursor)
    copy_safe "$SCRIPT_DIR/cursor/master-build-os.mdc" "$TARGET_DIR/.cursor/rules/master-build-os.mdc"
    ;;
  --claude)
    copy_safe "$SCRIPT_DIR/CLAUDE.md" "$TARGET_DIR/CLAUDE.md"
    ;;
  --both)
    copy_safe "$SCRIPT_DIR/cursor/master-build-os.mdc" "$TARGET_DIR/.cursor/rules/master-build-os.mdc"
    copy_safe "$SCRIPT_DIR/CLAUDE.md" "$TARGET_DIR/CLAUDE.md"
    ;;
esac

echo "Done."
