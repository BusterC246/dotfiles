# Shareable OpenCode config

OpenCode v2 configuration for oh-my-opencode-slim. Use Git to share the
reviewed files, not a zip of the live directory: runtime files can contain
credentials. Keep the included `.gitignore` when copying to a new repository.

## Install

1. Place or symlink this directory at `${XDG_CONFIG_HOME:-$HOME/.config}/opencode`.
   Back up any existing configuration first. The local MCP servers use `npx`;
   the pinned memory server requires Node.js 24 or newer.
2. From the installed configuration directory, set up the private memory path.
   For a new installation on a Unix-like system:
   ```sh
   data_dir="${XDG_DATA_HOME:-$HOME/.local/share}/opencode"
   mkdir -p .local "$data_dir"
   test -e .local/memory-file || printf '%s\n' "$data_dir/agent-memory.jsonl" > .local/memory-file
   ```
   To reuse existing memory, put its absolute filename in `.local/memory-file`.
   A missing file can leave memory in a temporary package directory.
3. Ensure `SHELL` names an installed shell. REA is disabled by default.
   [REA 7.2.0](https://github.com/morluto/rea/blob/rea-agents-7.2.0/docs/getting-started/installation.md)
   requires Ghidra 12.x starting at 12.2 and a compatible JDK. It discovers
   Ghidra from `PATH` or `GHIDRA_INSTALL_DIR`; no Bash export or local
   configuration file is needed. To check the provider:

   ```sh
   npx -y rea-agents@7.2.0 doctor --provider ghidra --json
   ```

   The [snip plugin](https://github.com/VincentHardouin/opencode-snip/blob/v3.0.2/README.md)
   filters shell output when the separate `snip` executable is on `PATH`.
   On Gentoo there is no Portage package; install it user-local with Go:

   ```sh
   go install github.com/edouard-claude/snip/cmd/snip@v0.27.0
   ```

   This installs into `${GOPATH:-$HOME/go}/bin`; the shared shell environment
   adds `${XDG_DATA_HOME:-$HOME/.local/share}/go/bin` to `PATH`. Check with
   `snip --version` and restart OpenCode if it started before that directory
   was on `PATH`. A Go-installed binary can report `vdev` because the version
   is not stamped; `go version -m "$(command -v snip)"` shows the exact module
   version.
4. Check `opencode models` and `opencode models --standalone` before relying
   on the preset. Free models can disappear. Observer requires a separately
   configured NVIDIA provider. Never put provider secrets in these files.
5. Run `opencode reload`, `opencode debug agents` and `opencode mcp list`.
   Confirm the expected models, read-only roles and MCP connections. Use
   `prompt` rather than `autoaccept` in local CLI session permissions if you
   want to review permission requests.

## What is intentionally not synced

- `service.json` — runtime password
- `cli.json` — local TUI preferences
- `.local/` — machine-specific paths listed above
- `.omo/`, `*.write-lock`, `logs/` — runtime state
- `handoff-*.md` — default handoff notes in this directory. In other projects
  keep handoffs out of Git separately.

Before publishing, inspect `git status --short --ignored`, `git ls-files`
and `git diff --cached` from this directory. Ignore rules do not protect
previously tracked files or history. Review third-party skill licenses and
preserve attribution.

## Layout

- `opencode.jsonc` — models, plugins, MCP servers, instructions and step limits
- `oh-my-opencode-slim.jsonc` — agent/model routing, preset `free`
- `AGENTS.md` — operating rules
- `commands/`, `skills/` — slash commands and local skills

Explorer handles both repository and documentation searches in
[Slim 3.0.10](https://github.com/alvinunreal/oh-my-opencode-slim/blob/v3.0.10/docs/configuration.md).
Use project type checks, linters and tests for diagnostics:
[OpenCode v2](https://opencode.ai/docs/migrate-v1/) does not run the legacy
LSP configuration. Some imported skills include examples for other clients;
their client-specific metadata does not enable those tools in OpenCode.
