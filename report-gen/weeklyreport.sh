#!/usr/bin/env bash
# weeklyreport — turn a raw sales CSV into an owner-ready weekly report.
# Usage: ./weeklyreport.sh sales.csv report.md
set -euo pipefail

CSV="${1:?usage: weeklyreport.sh sales.csv [report.md]}"
OUT="${2:-report.md}"

# Compute exact numbers locally so the AI never has to do arithmetic.
TOTALS=$(awk -F, 'NR>1 {rev=$3*$4; total+=rev; prod[$2]+=rev; day[$1]+=rev; chan[$5]+=rev}
  END {
    printf "TOTAL_REVENUE=%.2f\n", total
    for (p in prod) printf "PRODUCT,%s,%.2f\n", p, prod[p]
    for (d in day)  printf "DAY,%s,%.2f\n", d, day[d]
    for (c in chan) printf "CHANNEL,%s,%.2f\n", c, chan[c]
  }' "$CSV")

claude -p "You are a concise business analyst writing for a busy restaurant owner. Using the pre-computed figures below (use them EXACTLY, do not recalculate), write a markdown weekly report with sections: ## Headline (2 sentences), ## Numbers (small table: total revenue, best day, best product, channel split), ## What stands out (3 bullets), ## Try this week (3 specific, cheap actions tied to the data). No fluff, no disclaimers.

PRE-COMPUTED FIGURES:
$TOTALS

RAW DATA (for context only):
$(cat "$CSV")" --output-format text > "$OUT"

echo "Done → $OUT" >&2
