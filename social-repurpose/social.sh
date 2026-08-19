#!/usr/bin/env bash
# social — turn one blog post / announcement into platform-ready social content.
# Usage: ./social.sh blog-post.md social-pack.md
set -euo pipefail

POST="${1:?usage: social.sh post.md [out.md]}"
OUT="${2:-social-pack.md}"

claude -p "You are a social media copywriter for small businesses. Voice: warm, specific, lightly funny, never corporate. Turn the post below into a markdown pack with these sections:
## Instagram caption — 80-120 words, line breaks for rhythm, 5 niche hashtags (no #food-level generics)
## LinkedIn post — 100-150 words, angle: the business lesson in the story
## X thread — exactly 3 tweets, numbered, each under 260 chars
## Story poll — one question + two answer options for an Instagram story
Use only facts from the post; invent nothing. Start your output directly with the first ## heading — no preamble, no commentary.

--- POST ---
$(cat "$POST")" --output-format text > "$OUT"

echo "Done → $OUT" >&2
