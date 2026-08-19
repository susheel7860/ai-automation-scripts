#!/usr/bin/env bash
# invoice2csv — extract structured data from a folder of invoices into one CSV.
# Usage: ./invoice2csv.sh <invoice_folder> [output.csv]
set -euo pipefail

DIR="${1:?usage: invoice2csv.sh <invoice_folder> [output.csv]}"
OUT="${2:-output.csv}"

PROMPT='You are an invoice data extractor. From the invoice text below, output EXACTLY one CSV line with these fields in order:
vendor,invoice_number,date,total_amount,currency
Rules: date in YYYY-MM-DD format; total_amount as a plain number with no symbols; currency as a 3-letter code; quote any field containing a comma. Output ONLY the CSV line, nothing else.'

echo 'file,vendor,invoice_number,date,total_amount,currency' > "$OUT"

for f in "$DIR"/*.txt; do
  name=$(basename "$f")
  echo "Processing $name ..." >&2
  row=$(claude -p "$PROMPT

--- INVOICE TEXT ---
$(cat "$f")" --output-format text | tail -n 1)
  echo "$name,$row" >> "$OUT"
done

echo "Done → $OUT" >&2
column -s, -t < "$OUT"
