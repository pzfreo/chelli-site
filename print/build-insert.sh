#!/bin/sh
# Render the purfling marker insert (one-sided A4) to PDF with headless Chrome.
# Writes purfling-marker-insert.pdf next to this file.
set -e
cd "$(dirname "$0")"
CHROME=${CHROME:-"/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"}
profile=$(mktemp -d)
"$CHROME" --headless --user-data-dir="$profile" --disable-gpu --no-pdf-header-footer \
  --allow-file-access-from-files --virtual-time-budget=5000 \
  --print-to-pdf="$PWD/purfling-marker-insert.pdf" "file://$PWD/purfling-marker-insert.html" 2>/dev/null
rm -rf "$profile"
test -s purfling-marker-insert.pdf
