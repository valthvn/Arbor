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

Issues and specs live in GitHub Issues on `valthvn/arbor`, via the `gh` CLI (use `gh repo view --json nameWithOwner` before the first `gh issue create` in a fork so issues target the right repo). PRs are not used as a triage request surface.

### Triage labels

Use the five canonical default labels: `needs-triage`, `needs-info`, `ready-for-agent`, `ready-for-human`, and `wontfix`.

### Domain docs

Single-context repo: read `GLOSSARY.md` and relevant ADRs in `docs/adr/` before introducing new domain concepts or changing architecture. Use the glossary's vocabulary and flag any contradiction with an existing ADR explicitly.
