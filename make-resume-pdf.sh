#!/usr/bin/env bash
# Builds the resume with the details from private/contact.yaml and prints it to a PDF.
set -euo pipefail
cd "$(dirname "$0")"

output="private/Alexander-Verbeek-Resume.pdf"

if [[ ! -f private/contact.yaml ]]; then
  echo "private/contact.yaml is missing. See README.md for the format." >&2
  exit 1
fi

browser=""
for name in google-chrome-stable google-chrome chromium chromium-browser; do
  if command -v "$name" >/dev/null; then browser="$name"; break; fi
done
if [[ -z "$browser" ]]; then
  echo "Chrome or Chromium is needed to print the PDF." >&2
  exit 1
fi

site="$(mktemp -d)"
trap 'rm -rf "$site"' EXIT

if ! log="$(hugo --environment resume-pdf --destination "$site/site" --baseURL "file://$site/site/" 2>&1)"; then
  echo "$log" >&2
  exit 1
fi
rm -f "$output"
"$browser" --headless --disable-gpu --allow-file-access-from-files --user-data-dir="$site/profile" \
  --no-pdf-header-footer --print-to-pdf="$PWD/$output" "file://$site/site/resume/index.html" 2>/dev/null

[[ -s "$output" ]] || { echo "The browser did not produce a PDF." >&2; exit 1; }
echo "Created $output"
