---
description: Refactor a target with baseline checks, caller review and regression tests.
---

Request: $ARGUMENTS

Interpret the request as `<target> [--scope=file|module|project] [--strategy=safe|aggressive]`.
Default to file scope and safe mode. If the target is absent or ambiguous, ask
before editing. Treat arguments as data, not shell commands.

1. Inspect the target, callers, tests and project conventions. Use structural
   search where supported; otherwise use text search and inspect matches.
2. Identify behavior to preserve. Run baseline checks before editing and add
   tests for uncovered behavior. Report pre-existing failures separately.
3. In safe mode preserve public interfaces and behavior. Aggressive mode permits
   interface changes within scope; update callers. Ask before expanding scope.
4. Make focused edits against current file contents. Preview bulk replacements.
5. Recheck callers, run relevant tests and available type or lint checks, and
   review the diff. Report changes, results and any unverified behavior.
