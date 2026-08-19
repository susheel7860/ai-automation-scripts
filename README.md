# AI Automation Scripts

Five small, working automation tools that use an LLM to handle the parts of business admin that
people still do by hand. Each is 30–50 lines of bash on purpose: short enough to read in one
sitting, change, and trust.

They run on the [Claude CLI](https://claude.com/claude-code) (`claude -p`), so there's no API key
plumbing — if `claude` runs in your terminal, these run.

| Tool | What it does | Run |
|---|---|---|
| [`invoice2csv/`](invoice2csv) | A folder of invoices in any layout → one clean CSV (vendor, number, date, amount, currency) | `./invoice2csv.sh invoices out.csv` |
| [`docbot/`](docbot) | Answers questions from your own documents, cites the source file, and refuses when the answer isn't there | `./askdocs.sh "what is the refund policy?"` |
| [`lead-followup/`](lead-followup) | A CSV of leads + notes → a personalised follow-up email draft per lead | `SIGNER="Your Name" ./followup.sh leads.csv out` |
| [`report-gen/`](report-gen) | A raw sales CSV → an owner-ready weekly report | `./weeklyreport.sh sales.csv report.md` |
| [`social-repurpose/`](social-repurpose) | One blog post → Instagram caption, LinkedIn post, X thread, story poll | `./social.sh post.md pack.md` |

Every folder ships with sample data, so each script does something real the moment you clone.

## Two design decisions worth stealing

**Compute the numbers in code, let the model do the prose.** `weeklyreport.sh` calculates every
total, best-day and channel split in `awk`, then hands the finished figures to the model with an
instruction not to recalculate. You get an analyst's write-up with an accountant's arithmetic —
LLMs are unreliable at mental maths and excellent at explaining numbers they're given.

**Make refusal the default.** `askdocs.sh` is told to answer only from the supplied documents and
to reply exactly `Not covered in the documents` otherwise. A document assistant that invents a
plausible policy is worse than no assistant, so the grounding is enforced in the prompt and
visible in the output as a citation.

## Requirements

- bash (Linux/macOS; WSL on Windows)
- The Claude CLI, authenticated: https://claude.com/claude-code

## Customising

The prompt is plain English inside each script — change what `invoice2csv` extracts or the voice
`social-repurpose` writes in by editing a sentence, not by programming.

## Honest limits

- Extraction is very good, not infallible. Spot-check money-critical fields.
- AI-drafted emails and posts need a human read before they go out.
- These are deliberately small tools, not a framework.

## Licence

MIT — see [LICENSE](LICENSE).

---
Built by [Susheel Pandey](https://github.com/susheel7860) — AI engineer (production LLM, RAG and
computer-vision systems). A packaged release with setup help is available
[on Gumroad](https://susheelpandey.gumroad.com/l/critrr) if you'd rather not wire it up yourself.
