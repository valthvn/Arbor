# AGENTS.md

Guidelines for human and AI contributors working on **Arbor**.

## Repository overview

- **Engine & CLI workspace** (`Cargo.toml`): `apps/arbor` (`arbor`, `arbor-engine`) and `crates/*` (`arbor-*`, `zatex`).
- **Desktop app** (`apps/zgx/Cargo.toml`): `arbor-desktop` built on the external [`zgx`](https://github.com/zeronsh/zgx) runtime with Luau UI in `apps/zgx/ui/`.
- **Packaging**: `dist/` (Linux `.desktop`, macOS `.plist`/`.icon`, Windows Inno Setup) and `scripts/package-*.{sh,ps1}`.

## Essential commands

```bash
# Check workspace
cargo check --locked --workspace --features arbor-harness/native-fixture

# Engine & core tests
scripts/ci/test-core.sh -p arbor --test background_engine --test cli --test e2e --test update_transaction

# Desktop app tests
scripts/ci/test-zgx.sh rust
scripts/ci/test-zgx.sh tests
```

## Agent skills & conventions

### Issue tracker

Issues and specs live in GitHub Issues on `valthvn/arbor`, via the `gh` CLI. See `docs/agents/issue-tracker.md`.

### Triage labels

The five canonical triage roles, each using its default label name. See `docs/agents/triage-labels.md`.

### Domain docs

Single-context: one `GLOSSARY.md` and `docs/adr/` at the repo root. Read them before introducing new domain concepts or changing architecture. See `docs/agents/domain.md`.
