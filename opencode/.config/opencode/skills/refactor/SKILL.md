---
name: refactor
description: Refactor within an agreed scope and check callers, behavior and tests.
license: MIT
compatibility: opencode
metadata:
  audience: fixer
  workflow: refactor
  opencode/autoinvoke: "false"
---

# Refactor Skill

Use the target and scope given by the user or Orchestrator. Preserve behavior
and interfaces by default. Change an interface only when authorized and when
its callers can be updated in scope.

1. Inspect the target and callers. Search with grep or `ast_grep_search` where
   supported. Flag unresolved references rather than assuming coverage.
2. Run focused baseline tests. Add coverage for untested behavior before edits.
3. Re-read changed files before patching. Preview bulk replacements with
   `ast_grep_replace` in dry-run mode and check the target list.
4. Review the diff and run regression tests and available type checks. Report
   changed files, baseline failures, results and unresolved risks to the
   Orchestrator for independent Oracle review. Do not claim approval yourself.
