---
name: rust-router
description: "Answer Rust questions: errors, design, concurrency, and crate guidance"
---

# Rust Question Router

Choose the most specific available skill for the Rust task. Start with the
compiler diagnostic or the user's concrete goal. Load another skill only if
it resolves a distinct question. If no skill fits, use project evidence and
version-matched official documentation. Never assume a named tool is installed.

Respect the project's edition, minimum Rust version, features and lint policy.
For new projects check toolchain compatibility instead of imposing a fixed
minimum version. For comparisons, explain the trade-off that matters to the
user and cite the evidence. State uncertainty without adding process logs.

## Layer 1 Skills (Language Mechanics)

| Pattern | Route To |
|---------|----------|
| move, borrow, lifetime, E0382, E0597 | m01-ownership |
| Box, Rc, Arc, RefCell, Cell | m02-resource |
| mut, interior mutability, E0499, E0502, E0596 | m03-mutability |
| generic, trait, inline, monomorphization | m04-zero-cost |
| type state, phantom, newtype | m05-type-driven |
| Result, Error, panic, ?, anyhow, thiserror | m06-error-handling |
| Send, Sync, thread, async, channel | m07-concurrency |
| unsafe, FFI, extern, raw pointer, transmute | **unsafe-checker** |

## Layer 2 Skills (Design Choices)

| Pattern | Route To |
|---------|----------|
| domain model, business logic | m09-domain |
| performance, optimization, benchmark | m10-performance |
| integration, interop, bindings | m11-ecosystem |
| resource lifecycle, RAII, Drop | m12-lifecycle |
| domain error, recovery strategy | m13-domain-error |
| mental model, how to think | m14-mental-model |
| anti-pattern, common mistake, pitfall | m15-anti-pattern |

## Layer 3 Skills (Domain Constraints)

| Domain Keywords | Route To |
|-----------------|----------|
| CLI, command line, clap, terminal | domain-cli |
| no_std, microcontroller, firmware | domain-embedded |

---

## Error Code Routing

| Error Code | Route To | Common Cause |
|------------|----------|--------------|
| E0382 | m01-ownership | Use of moved value |
| E0597 | m01-ownership | Lifetime too short |
| E0506 | m01-ownership | Cannot assign to borrowed |
| E0507 | m01-ownership | Cannot move out of borrowed |
| E0515 | m01-ownership | Return local reference |
| E0716 | m01-ownership | Temporary value dropped |
| E0106 | m01-ownership | Missing lifetime specifier |
| E0596 | m03-mutability | Cannot borrow as mutable |
| E0499 | m03-mutability | Multiple mutable borrows |
| E0502 | m03-mutability | Borrow conflict |
| E0277 | m04/m07 | Trait bound not satisfied |
| E0308 | m04-zero-cost | Type mismatch |
| E0599 | m04-zero-cost | No method found |
| E0038 | m04-zero-cost | Trait not object-safe |
| E0433 | m11-ecosystem | Cannot find crate/module |

---

## Other tasks

- Crate versions, release notes and API documentation: `rust-learner`.
- Style and naming: `coding-guidelines`. Unsafe code and FFI: `unsafe-checker`.
- Navigation and callers: `rust-code-navigator` or `rust-call-graph`.
- Structure and dependency questions: `rust-symbol-analyzer` or `rust-deps-visualizer`.
- Trait implementations: `rust-trait-explorer`. Refactoring: `rust-refactor-helper`.
- For a review, report specific findings, locations, impact and checks.
