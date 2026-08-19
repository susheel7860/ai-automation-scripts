#!/usr/bin/env bash
# askdocs — answer questions from a folder of business documents, with citations.
# Usage: ./askdocs.sh "your question" [docs_folder]
set -euo pipefail

Q="${1:?usage: askdocs.sh \"question\" [docs_folder]}"
DIR="${2:-docs}"

DOCS=""
for f in "$DIR"/*.md "$DIR"/*.txt; do
  [ -e "$f" ] || continue
  DOCS+="=== DOCUMENT: $(basename "$f") ===
$(cat "$f")

"
done

claude -p "You are a company knowledge assistant. Answer the question using ONLY the documents below.
Rules: be concise; cite the document name you used in parentheses; if the answer is not in the documents, say exactly 'Not covered in the documents' and nothing else.

$DOCS
=== QUESTION ===
$Q" --output-format text
