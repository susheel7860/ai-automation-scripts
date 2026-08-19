#!/usr/bin/env bash
# followup — draft a personalized follow-up email for every lead in a CSV.
# Usage: ./followup.sh leads.csv out/
set -euo pipefail

CSV="${1:?usage: followup.sh leads.csv [out_dir]}"
OUT="${2:-out}"
mkdir -p "$OUT"
TODAY="$(date +%Y-%m-%d)"
SIGNER="${SIGNER:-Your Name}"
CONTACT_EMAIL="${CONTACT_EMAIL:-your@email.com}"

tail -n +2 "$CSV" | while IFS= read -r line; do
  name=$(echo "$line" | cut -d, -f1)
  slug=$(echo "$name" | tr 'A-Z ' 'a-z-')
  echo "Drafting follow-up for $name ..." >&2
  claude -p "Today is $TODAY. You write follow-up emails for $SIGNER, an independent AI-automation developer ($CONTACT_EMAIL). Voice: warm, direct, zero corporate filler, under 120 words. Reference the specific notes. End with ONE low-friction ask. Sign as '$SIGNER'.

Write a follow-up email for this lead (CSV row: name,company,last_contact,stage,notes):
$line

Output only: a Subject: line, blank line, then the email body." --output-format text < /dev/null > "$OUT/$slug.txt"
done
echo "Done → $OUT/" >&2
