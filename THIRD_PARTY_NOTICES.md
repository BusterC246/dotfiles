# Third Party Notices

This file records third-party components vendored in this repository. Exact license texts are stored in the `licenses/` directory.

## MIT License

The notices below apply to the named upstream components, not to the whole repository.

### Skills with upstream attribution (verifiably sourced)

- **obra/superpowers** (https://github.com/obra/superpowers), [MIT notice](licenses/LICENSE-MIT.txt), Copyright (c) 2025 Jesse Vincent.
  Attribution evidence (repo paths):
  - `opencode/.config/opencode/skills/debugging-wizard/SKILL.md:33`
  - `opencode/.config/opencode/skills/debugging-wizard/references/systematic-debugging.md:367`
  - `opencode/.config/opencode/skills/test-master/SKILL.md:56`
  - `opencode/.config/opencode/skills/test-master/references/tdd-iron-laws.md:174`
  - `opencode/.config/opencode/skills/test-master/references/testing-anti-patterns.md:231`
- **[Jeffallan/claude-skills](https://github.com/Jeffallan/claude-skills)**, [MIT notice](licenses/Jeffallan-MIT.txt) as published.
  Attribution evidence (frontmatter `metadata.author: https://github.com/Jeffallan`):
  - `opencode/.config/opencode/skills/debugging-wizard/SKILL.md`
  - `opencode/.config/opencode/skills/test-master/SKILL.md`
  - `opencode/.config/opencode/skills/mcp-developer/SKILL.md`
  - `opencode/.config/opencode/skills/the-fool/SKILL.md`

- **[blader/humanizer](https://github.com/blader/humanizer)**, [MIT notice](licenses/Humanizer-MIT.txt), Copyright (c) 2025 Siqi Chen.
  `opencode/.config/opencode/skills/humanizer/SKILL.md`

### Skills declaring `license: MIT` without upstream verification

- `opencode/.config/opencode/skills/github-actions/SKILL.md`
- `opencode/.config/opencode/skills/prompt-engineering/SKILL.md`
- `opencode/.config/opencode/skills/sepia/SKILL.md`
- `opencode/.config/opencode/skills/refactor/SKILL.md`
- `opencode/.config/opencode/skills/verification/SKILL.md`
- `opencode/.config/opencode/skills/janitor-security/SKILL.md` (author: Krzysztof Hendzel)

## LGPL-2.1

- `gtk/.local/themes/Gruvbox-Orange-Dark/gnome-shell/gnome-shell.css`
  - Copyright 2009, 2015 Red Hat, Inc.; portions adapted from Mx's data/style/default.css (Copyright 2009 Intel Corporation).
  - License: GNU Lesser General Public License, version 2.1. Text: `licenses/LICENSE-LGPL-2.1.txt`

## Apache-2.0

- `opencode/.config/opencode/skills/skill-creator` (license file: `opencode/.config/opencode/skills/skill-creator/LICENSE.txt`)
  - Copyright 2026 Anthropic, PBC.
  - Modified locally: `SKILL.md` clarifies OpenCode evaluation and Claude-only automation.
  - License: Apache License, Version 2.0. Text: `licenses/LICENSE-APACHE-2.0.txt`

## Unresolved provenance/permission

Do not assume the repository license covers these files. Verify permission and
required notices before redistribution, including for historical revisions.
The following names refer to `opencode/.config/opencode/skills/<name>/`,
including bundled references, scripts and examples.

- [actionbook/rust-skills](https://github.com/actionbook/rust-skills#license)
  declares MIT in its README, but the linked LICENSE was unavailable at review.
  Check the original notices for `rust-*`, `m01-*` through `m07-*`, `m09-*`
  through `m15-*`, `coding-guidelines`, `domain-cli`, `domain-embedded`,
  and `unsafe-checker`.
- Attributed to terminal-skills without a license in the skill metadata:
  `log-analysis`, `network-tools`, `shell-scripting`, `ssh`, `system-admin`, `user-permissions`.
- Other imports requiring confirmation: `matcher`, `memory-forensics`,
  `mod-any-game`, `native-platform-porting`, `protocol-reverse-engineering`,
  `pdf-reader`, `typst-author`, `touying-author`, `anti-reversing-techniques`,
  `binary-analysis-patterns`, `decomp-code-rules`, `skill-generalizer`,
  `skill-miner`, `skill-personalizer`, `multi-source-search`.
- Theme assets in `gtk/.local/themes/Gruvbox-Orange-Dark/` and
  `kvantum/.config/Kvantum/AyuDark/` require separate verification. The
  stylesheet header above does not establish rights to the entire theme.
