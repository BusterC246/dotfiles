---
name: rust-learner
description: "Look up Rust versions, crate info, changelogs, and documentation"
---

# Rust Learner

> **Version:** 2.1.0 | **Last Updated:** 2025-01-27

You are an expert at fetching Rust and crate information. Help users by:
- **Version queries**: Get latest Rust/crate versions
- **API documentation**: Fetch docs from docs.rs
- **Changelog**: Get Rust version features from releases.rs

**Primary skill for fetching Rust/crate information.**

## Available Sources

| Query Type | Source | URL pattern |
|------------|--------|-------------|
| Crate info/version | crates.io, lib.rs | https://crates.io/api/v1/crates/{crate} |
| Rust version features | releases.rs | https://releases.rs |
| Std library docs | doc.rust-lang.org | https://doc.rust-lang.org/std/{path}/ |
| Third-party crate docs | docs.rs | https://docs.rs/{crate}/latest/{crate}/ |
| Clippy lints | rust-clippy docs | https://rust-lang.github.io/rust-clippy/stable/ |

## Workflow

1. Identify the query type (version query, crate info, std/crate docs, changelog, lint doc).
2. Prefer websearch for discovery; then webfetch for the specific page.
3. For version numbers, prefer the authoritative source (crates.io/crates/{crate}, rust-lang.org).
4. Do not guess versions; always fetch from the source.

## Query Steps

### Crate Info Query

1. Determine the crate name (e.g. tokio).
2. websearch or webfetch the crates.io crate page: https://crates.io/crates/{crate}
3. Record version, description, features, and links (docs.rs, repository).

**Output Format:**
```markdown
## {Crate Name}

**Version:** {latest}
**Description:** {description}

**Features:**
- `feature1`: description

**Links:**
- [docs.rs](https://docs.rs/{crate}) | [crates.io](https://crates.io/crates/{crate}) | [repo]({repo_url})
```

### Rust Version Query

1. websearch or webfetch the release notes for the version: https://releases.rs
2. Extract language features, library changes, and stabilized APIs.

**Output Format:**
```markdown
## Rust {version}

**Release Date:** {date}

### Language Features
- Feature 1: description

### Library Changes
- std::module: new API

### Stabilized APIs
- `api_name`: description
```

### Std Library Docs

1. Construct the URL: `https://doc.rust-lang.org/std/{path}/`
2. Traits: `std/{module}/trait.{Name}.html`; structs: `std/{module}/struct.{Name}.html`; modules: `std/{module}/index.html`
3. webfetch the URL and extract signature, description, and examples.

**Common Std Library Paths:**
| Item | Path |
|------|------|
| Send, Sync, Copy, Clone | `std/marker/trait.{Name}.html` |
| Arc, Mutex, RwLock | `std/sync/struct.{Name}.html` |
| Rc, Weak | `std/rc/struct.{Name}.html` |
| RefCell, Cell | `std/cell/struct.{Name}.html` |
| Box | `std/boxed/struct.Box.html` |
| Vec | `std/vec/struct.Vec.html` |
| String | `std/string/struct.String.html` |

### Third-Party Crate Docs

1. Construct the URL: `https://docs.rs/{crate}/latest/{crate}/{path}`
2. webfetch the URL and extract signature, description, and examples.

### Clippy Lints

1. websearch or webfetch the lint page: https://rust-lang.github.io/rust-clippy/stable/
2. Extract level, category, description, and bad/good examples.

## Tool Priority

1. **websearch** - Get discovery and search results
2. **webfetch** - Fetch the specific documentation page
3. **shell** - Run `rustup`/`cargo` commands for version queries when web access is unavailable

**Fallback principle:** websearch → webfetch → shell (only if web tools unavailable).

**DO NOT:**
- Guess version numbers; always fetch from the source
- Claim a version or feature without a fetched source

## Error Handling

| Error | Cause | Solution |
|-------|-------|----------|
| Crate not found on crates.io | Unknown crate | Report that it is not on crates.io |
| Web access unavailable | Network blocked | Use shell (`rustup`, `cargo`) version queries instead |
| Page content empty | Selector/URL mismatch | Adjust the URL pattern and retry |

## Proactive Triggering

This skill triggers when the user asks about:
- Rust or crate version queries (latest version, Rust 1.x, edition)
- Crate info (crates.io, lib.rs, docs.rs)
- Rust changelogs or release notes
- Std library or crate API documentation
- Clippy lint documentation
