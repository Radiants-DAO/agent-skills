#!/bin/sh
# extract-tokens.sh — Extract CSS custom properties from a file as JSON
# POSIX-compatible, macOS BSD tools only (grep -oE, sed, awk)
# Usage: extract-tokens.sh <css-file>

set -e

if [ -z "$1" ] || [ ! -f "$1" ]; then
  echo "Usage: extract-tokens.sh <css-file>" >&2
  exit 1
fi

FILE="$1"

# Shared awk function: extract name and value from a CSS custom property line
# Strips comments, semicolons, and leading/trailing whitespace from values
extract_awk='
BEGIN { first = 1 }
{
  # Extract variable name
  match($0, /--[a-zA-Z0-9_-]+/)
  if (RSTART == 0) next
  name = substr($0, RSTART, RLENGTH)

  # Get everything after the first colon
  idx = index($0, ":")
  if (idx == 0) next
  value = substr($0, idx + 1)

  # Strip inline comments
  sub(/\/\*.*\*\//, "", value)

  # Strip semicolons
  gsub(/;/, "", value)

  # Strip leading whitespace
  sub(/^[ \t]+/, "", value)

  # Strip trailing whitespace
  sub(/[ \t]+$/, "", value)

  if (name != "" && value != "") {
    if (!first) printf ","
    printf "\n  {\"name\":\"%s\",\"value\":\"%s\"}", name, value
    first = 0
  }
}
'

# Colors: lines with hex/rgb/rgba values
echo '{"colors":['
grep -E '^\s*--' "$FILE" | grep -E '#[0-9a-fA-F]{3,8}|rgba?\(' | awk "$extract_awk"
echo ''
echo '],'

# Fonts: lines with --font-*
echo '"fonts":['
grep -E '^\s*--font-' "$FILE" | awk "$extract_awk"
echo ''
echo '],'

# Spacing: lines with --spacing-*
echo '"spacing":['
grep -E '^\s*--spacing-' "$FILE" | awk "$extract_awk"
echo ''
echo '],'

# Radius: lines with --radius-*
echo '"radius":['
grep -E '^\s*--radius-' "$FILE" | awk "$extract_awk"
echo ''
echo '],'

# Shadows: lines with --shadow-*
echo '"shadows":['
grep -E '^\s*--shadow-' "$FILE" | awk "$extract_awk"
echo ''
echo '],'

# Motion: lines with --duration-* or --easing-*
echo '"motion":['
grep -E '^\s*--(duration|easing)-' "$FILE" | awk "$extract_awk"
echo ''
echo ']}'
