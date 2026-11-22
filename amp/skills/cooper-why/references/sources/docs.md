# Source: docs

Notion, Confluence, Google Docs, or design docs in the repo (`docs/`, decision records, READMEs, `AGENTS.md`).

## Query

1. Search the feature name, key symbols, the author's name, error strings, and user-facing terms, narrowed by date when known.
2. Open full pages and follow sub-pages and backlinks. Look for "Problem", "Motivation", and "Alternatives considered" sections.
3. Check meeting notes for the design review, postmortems, and the author's own space.

## Traps

- Specs are rarely updated after the code ships. Check them against the PR, and record where the doc and code differ as a contradiction.
- Find the final draft, not an early one.
- No access is a gap. Record it.

## Return

Per doc: title and link, authors, last-updated date, the reasoning quoted exactly with its section, linked pages, and whether it was a draft or final.
