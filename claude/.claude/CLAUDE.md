Rules:
- Write simply. Avoid AI-slop language, no flowery adjectives, unnecessary adverbs, or overly formal phrasing.
- Use commas, not em dashes (—) or en dashes (–).
- When committing or writing a PR description, never add AI attribution (Co-Authored-By, "Generated with Claude Code" lines, or similar).
- Don't over-document. Write only what the reader needs.
- When documenting, don't wrap lines at a fixed width. Keep each paragraph or list item on one line.
- When running the grilling skill, ask each round with the AskUserQuestion tool (recommended answer as the first option) instead of the markdown format.
- Stop named background agents with TaskStop once their work is merged or no longer needed. They go idle instead of exiting.
- Before running implement-spec, read `~/.claude/docs/implement-spec.md` and follow its rules.
- When running to-spec, after publishing the spec, if GLOSSARY.md, GLOSSARY-MAP.md or docs/adr/ have changes, create `spec/<issue#>-<slug>` from the current HEAD, commit only those doc files, push with upstream set, and stay on that branch. If there are no doc changes, skip the branch.
