---
name: verification
description: QA gate review and verification workflow. Runs post-implementation checks on code quality, security, and context completeness.
license: MIT
compatibility: opencode
metadata:
  audience: all
  workflow: verification
  opencode/autoinvoke: "false"
---

# Verification Skill

Gate-based verification for code changes. Performs post-implementation gate review: code quality, security, context completeness, and testing. Use the following checklist for review.

## Invocation

```
{"id": "verification"}
```
or mention `@verification`

## Verification Gates

All gates must pass before marking work complete:

### Gate 1: Code Quality
- [ ] Code follows project conventions
- [ ] No AI slop (verbose comments, redundant error handling, over-engineered patterns)
- [ ] Functions are focused and well-named
- [ ] No dead code left behind
- [ ] Proper error handling

### Gate 2: Security
- [ ] No secrets or credentials in code
- [ ] Input validation where needed
- [ ] No injection vulnerabilities
- [ ] Proper authentication/authorization checks

### Gate 3: Context Completeness
- [ ] All relevant files considered
- [ ] Edge cases handled
- [ ] Error handling complete
- [ ] Documentation updated if needed

### Gate 4: Testing
- [ ] Existing tests still pass
- [ ] New behavior covered by tests
- [ ] Manual verification on real surface

### Gate 5: Approval
- [ ] `@oracle` QA gate reviewer signs off (APPROVE)

## Decision

Loading this skill does not run tests or record an approval. Inspect the actual
changes and cite evidence for each applicable gate. Mark unavailable checks as
NOT RUN and explain why. Only report Oracle approval when explicitly received;
Oracle reports its own verdict without requesting another review. Report
blocking findings first with file locations and a concrete fix.
