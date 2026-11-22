# Source: git and PRs

Commits, PR bodies and review threads, inline comments and TODOs, decision records, tests named after edge cases, files that changed together, changelogs, and ticket IDs in messages.

## Query

```bash
git log --follow --oneline -- <file>
git log -S '<exact text>' -- <file>
git log -G '<regex>' -- <file>
git blame -L <start>,<end> <file>
git show <hash>
git log -1 --format=%B <hash>
gh pr view <n> --json title,body,author,mergedAt,labels,closingIssuesReferences,comments,reviews,files
rg -l -i 'decision|adr' --glob '*.md'
rg -n -C2 '(TODO|FIXME|HACK|XXX|NOTE)' <file>
rg -l '<symbol>' --glob '*test*'
```

Read the PR for every commit that matters, including review comments.

## Traps

- Squash merges erase branch commits. Use the PR body and comments.
- "Small refactor" can hide a deliberate behavior change. Read the diff.
- If a pattern was copied, investigate the commit that first introduced it.
- Skip bot commits (dependency bumps, automated backports).

## Return

Per relevant commit, PR, or comment: the exact quote, its hash, PR number, or `file:line`, author and date, and whether it's direct or circumstantial.
