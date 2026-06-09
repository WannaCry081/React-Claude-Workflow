#!/usr/bin/env bash
set -e

echo ""
echo "React Claude Workflow — project setup"
echo "--------------------------------------"
echo ""

printf "Project name: "
read -r PROJECT_NAME

if [ -z "$PROJECT_NAME" ]; then
  echo "Error: project name cannot be empty." >&2
  exit 1
fi

# Lowercase and replace spaces with hyphens
SAFE_NAME="$(printf '%s' "$PROJECT_NAME" | tr '[:upper:]' '[:lower:]' | tr ' ' '-')"

CURRENT_DIR="$(cd "$(dirname "$0")" && pwd)"
PARENT_DIR="$(dirname "$CURRENT_DIR")"
NEW_DIR="$PARENT_DIR/$SAFE_NAME"

echo ""
echo "  Project name : $SAFE_NAME"
echo "  Location     : $NEW_DIR"
echo ""
printf "Continue? [y/N]: "
read -r confirm
[ "$confirm" = "y" ] || [ "$confirm" = "Y" ] || { echo "Cancelled."; exit 0; }

echo ""

# Rename the directory first
if [ "$CURRENT_DIR" != "$NEW_DIR" ]; then
  mv "$CURRENT_DIR" "$NEW_DIR"
  echo "  renamed → $SAFE_NAME"
fi

# Remove template-only files from the renamed directory
cd "$NEW_DIR"

rm -rf .git       && echo "  removed .git"
rm -f  .gitignore && echo "  removed .gitignore"
rm -f  Makefile   && echo "  removed Makefile"
rm -f  favicon.svg && echo "  removed favicon.svg"
rm -f  index.html  && echo "  removed index.html"
rm -f  README.md   && echo "  removed README.md"

echo ""
echo "Done. Next steps:"
echo ""
echo "  cd ../$SAFE_NAME"
echo "  git init && git add -A && git commit -m 'chore: init'"
echo ""

# Remove self last
rm -f "$NEW_DIR/install.sh"
