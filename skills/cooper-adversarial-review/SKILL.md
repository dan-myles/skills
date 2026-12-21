---
name: cooper-adversarial-review
disable-model-invocation: true
description: "Adversarial review of a change or design by adversaries on different models, Claude and GPT with explicit launch settings below. Each tries to break it and must prove every finding with a run; Cooper reruns each one and keeps only what reproduces and breaks the intent. Never applies fixes. Use for 'adversarial review', 'interrogate', 'tear this apart', 'stress test this', or a contested change. Manual-only: `/cooper-adversarial-review [diff or files]` in Claude Code, `$cooper-adversarial-review ...` in Codex and Capy. `cooper` runs it from its Review step when the change is contested."
---

# Adversarial review

Adversaries try to break a change or a design. A finding survives only when a run proves it: a failing test, a repro script, or command output showing the wrong behavior. Return a verdict and change no code. Under `cooper`, its Review step acts on the verdict.

## 1. Frame

**Scope:** what the user names. Otherwise `git diff <base>...HEAD` plus the working tree, where `<base>` is the PR's target branch. For a design or plan, its files stand in for the diff and adversaries probe the current tree or a prototype. Save the head SHA and the uncommitted part (`git diff --binary HEAD > <tmp>/change.patch`) outside the repo.

**Intent:** one paragraph on what the change must do, from a design Cooper approved this session, or else the user's words, commits, PR body, and code. Ask if you can't state it with confidence.

**Decisions to keep:** the brief's DECIDED, the user's calls, and the repo's design docs, or "none recorded".

## 2. Fan out

Start two adversaries at once per [launch mechanics](../cooper/references/delegation.md), each in its own isolated checkout: `delegate_task` with `isolation: "worktree"` in T3, a `device` or `fresh` subagent in Capy. Adversary A uses `claude-opus-5-5` with `{effort: xhigh}` on provider family `claudeAgent`. Adversary B uses `gpt-6.1-sol` with `{reasoningEffort: xhigh}` on provider family `codex`. Give both the same filled [adversary prompt](references/adversary-prompt.md) with absolute paths. Keep the two-model panel unless the user explicitly changes it.

If an adversary fails, keep the survivor's evidence and report the gap. Without the user's explicit override, don't substitute a model or call the review complete.

## 3. Verify

Rerun each finding's command in a scratch worktree at the same head with the patch applied, never in the checkout under review. Keep it when the output shows a failure that breaks the intent. Drop the rest with the reason: didn't reproduce, output doesn't show the claim, or the intent asks for that behavior. Merge findings with a shared root cause.

A departure from a decision to keep needs no run, only the decision's words and the departing diff line, both checked by you. It always survives: undo it or take it to the user.

Keep every verified finding from both adversaries. Remove the scratch worktrees after.

## Output

Show it per `../cooper/references/visuals.md`.

### Intent
> the paragraph from step 1

### Adversaries
- One line each: label, model, findings reported, findings kept. Note any gap or override.

### Findings
For each: the command, its output, the output the intent requires, how it breaks the intent, and who found it. Say "no verified findings" when none survive.

### Dropped
For each adversary, how many were dropped and why.
