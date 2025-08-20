cat > scripts/pr.sh <<'EOF'
#!/usr/bin/env bash
set -euo pipefail

BASE="${1:-staging}"
TITLE="${2:-feat: [CT-000] update title}"

TEMPLATES_DIR="$(cd "$(dirname "$0")/../templates" && pwd)"
TMP_FILE="$(mktemp)"

# Build output: template + diff
{
  sed "s/{{PR_TITLE}}/${TITLE//\//\\/}/" "$TEMPLATES_DIR/pr_review.md"
  echo
  echo "### Diff (base: $BASE)"
  echo '```diff'
  git diff "$BASE"...HEAD
  echo '```'
} > "$TMP_FILE"

# Copy to clipboard (macOS pbcopy; fallbacks for Linux/Windows if available)
if command -v pbcopy >/dev/null 2>&1; then
  pbcopy < "$TMP_FILE"
elif command -v xclip >/dev/null 2>&1; then
  xclip -selection clipboard < "$TMP_FILE"
elif command -v clip >/dev/null 2>&1; then
  clip < "$TMP_FILE"
else
  echo "No clipboard tool found. Output below:"
  cat "$TMP_FILE"
  exit 0
fi

echo "✅ PR review prompt copied to clipboard."
EOF
chmod +x scripts/pr.sh
