---
description: Save a concise, redacted continuation note in the project.
---

Optional output path: $ARGUMENTS

Write a Markdown note for the next session. Default to `handoff-<timestamp>.md`
using the actual UTC timestamp. Treat the argument as a path, not a command.
Stay inside the project, reject paths escaping through symlinks, and ask before
overwriting. If writing is blocked, return the note in chat and explain why.

Include the current goal and constraints, decisions and rationale, completed
work with project-relative paths, checks and observed results, blockers, and
the next concrete step. Distinguish unverified assumptions from facts.
Omit credentials, personal identifiers, session IDs, absolute paths and raw logs.
Confirm the saved relative path. Do not stage or commit the note.
