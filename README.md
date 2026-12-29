<img src="assets/icon.svg" width="64" height="64" alt="Arbor">

# Arbor

**Arbor** is a free, open-source, local-first desktop development environment for orchestrating coding agents — by voice or text.

One permanent orchestrator (**Lead**) runs tasks and agent teams across your own AI coding subscriptions (such as Claude Code and Codex), switches models/providers, creates projects and groups, manages recurring **Bots**, and surfaces diffs, files, previews, and terminals in one desktop workspace. Everything runs locally on your machine with no cloud account required.

## Architecture at a glance

Arbor is split into two cooperating layers:

1. **Background Engine (`apps/arbor` + `crates/*`)** — A Rust workspace that owns sessions, worktrees, agent harnesses, local voice (speech-to-text & text-to-speech), bots/routines, MCP servers, permissions, and the local RPC server.
   - `arbor` — CLI entry point and launcher
   - `arbor-engine` — Background engine daemon (`arbor headless`)
2. **Desktop App (`apps/zgx`)** — A GPU-accelerated native desktop client (`arbor-desktop`) built on [`zgx`](https://github.com/zeronsh/zgx) with Luau UI screens (`apps/zgx/ui/`), built-in themes, and plugins.

See [ARCHITECTURE.md](ARCHITECTURE.md) for the full technical architecture and crate map.

## Repository layout

```text
apps/
  arbor/          CLI (`arbor`) and engine binary (`arbor-engine`)
  zgx/            Native desktop app (`arbor-desktop`) and Luau UI (`ui/`)
crates/           Internal Rust workspace crates (`arbor-*` and `zatex`)
assets/           App icon, UI icons, and notification sounds
dist/             Linux (.desktop), macOS (.plist / .icon), and Windows (Inno Setup) packaging
docs/             ADRs, architecture notes, reference guides, and agent conventions
scripts/          Build, CI, packaging, installer, and verification scripts
```

## Quick start

### Prerequisites

- Rust toolchain pinned in [`rust-toolchain.toml`](rust-toolchain.toml)
- On Linux: system dev libraries installed by [`scripts/ci/apt-install.sh`](scripts/ci/apt-install.sh)
- Optional: [`cargo-nextest`](https://nexte.st/) for fast parallel test execution

### Build

```bash
# Check the Rust workspace (CLI + engine + crates)
cargo check --workspace

# Build the CLI and engine
cargo build -p arbor

# Build the desktop app
cargo build --manifest-path apps/zgx/Cargo.toml --bin arbor-desktop
```

### Run tests

```bash
# Core Rust & end-to-end engine tests (requires cargo-nextest)
scripts/ci/test-core.sh -p arbor --test background_engine --test cli --test e2e --test update_transaction

# Desktop app Rust unit & integration tests
scripts/ci/test-zgx.sh rust
scripts/ci/test-zgx.sh tests

# Luau interface tests (after building the zgx CLI via scripts/ci/build-zgx-cli.sh)
scripts/ci/test-zgx.sh ui ~/zgx-cli/bin/zgx
```

## Data directory & environment variables

By default, Arbor stores its local state in:

- **Linux / macOS**: `~/.arbor` *(automatically falls back to `~/.helm-ade` if `~/.arbor` does not exist yet)*
- **Windows**: `%LOCALAPPDATA%\Arbor` *(automatically falls back to `%LOCALAPPDATA%\Helm` if `Arbor` does not exist yet)*

Override with `ARBOR_DATA_DIR` (legacy `HELM_ADE_DATA_DIR` is also honored as a fallback).

## Documentation

- [Glossary](GLOSSARY.md) & [Theme Context](CONTEXT.md)
- [Architecture](ARCHITECTURE.md)
- [Architecture Decision Records](docs/adr/)
- [Desktop app development](apps/zgx/README.md)
- [Packaging & installers](dist/README.md)
- [CI pipeline](docs/reference/ci.md)
- [Agent & contributor conventions](AGENTS.md)

## Contributing

1. Read [GLOSSARY.md](GLOSSARY.md) and relevant ADRs in [`docs/adr/`](docs/adr/) before starting work.
2. Branch off `main` and open a pull request — keep changes focused and ensure engine, desktop, and UI checks pass.
3. Issues and specs are tracked on GitHub Issues ([`valthvn/arbor`](https://github.com/valthvn/arbor/issues)).

## Attribution & Licence

[MIT](LICENSE).

Arbor originated as a hard fork of [Zeron](https://github.com/zeronsh/zeron) by Wing and its contributors (starting from version `0.3.39`, commit `1b961e6`), and is developed independently. See [ADR 0001](docs/adr/0001-hard-fork-of-zeron.md) and [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).
