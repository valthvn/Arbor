# Packaging

Releases ship the **zgx** desktop app (`apps/zgx`, built with `--features beta`)
alongside `arbor-engine` built from the same commit.
[`package.yml`](../.github/workflows/package.yml) builds the Linux archive and the
Windows installer, installs each on a machine that never had Arbor, and has the fake
agent finish a task there (`crates/rpc/examples/package_smoke.rs`). It runs by hand
and on pull requests that touch packaging. Each platform packages `ui/` and
`plugins-builtin/` beside the binary so templates inherit from Arbor's scripts.
The engine must be built with `LUAU_CXXFLAGS=-DNDEBUG` (release scripts refuse
an engine compiled with Luau asserts).

## Publishing a release

Set the workspace version in `Cargo.toml`, merge it, then push the tag `v<version>`.
[`release.yml`](../.github/workflows/release.yml) builds and checks both packages and
publishes them on GitHub with:

- `manifest.json`: the version and every file's SHA-256, which the app reads. An
  update whose file has no checksum there, or another one, is refused.
- `latest.txt` and `SHA256SUMS`: the same for `scripts/install.sh`.

Installed apps look for updates in `releases/latest/download` of this repository only
(`release_base` in `crates/update/src/lib.rs`). macOS isn't published yet.

## Linux

```sh
LUAU_CXXFLAGS=-DNDEBUG cargo build --release --locked -p arbor --bin arbor-engine
ZGX_VERSION="$(grep -m1 '^version' Cargo.toml | sed 's/.*"\(.*\)".*/\1/')" \
ZGX_ENGINE="$PWD/target/release/arbor-engine" \
  scripts/package-linux.sh
```

Produces `target/package/arbor-<version>-linux-<arch>.tar.gz` containing:

- `arbor` — the ZGX desktop app and CLI dispatcher (`arbor headless` and other
  engine subcommands hand off to `arbor-engine` beside it)
- `arbor-engine` — the background engine binary
- `ui/` and `plugins-builtin/` — Arbor's Luau interface and built-in plugins
- `arbor.desktop` — XDG desktop entry template (`Exec=arbor` for packagers;
  the installers rewrite `Exec`, `TryExec`, and `Icon` to absolute paths under
  `~/.arbor/app/current`, since `~/.local/bin` is often not on a desktop
  session's `PATH`)
- `arbor.png` — 1024×1024 Arbor app icon (`scripts/make-app-icons.py`)
- `install.sh` — installs into `~/.arbor/app/<version>` behind a `current`
  symlink (the curl installer's layout, which the in-app updater manages),
  links `~/.local/bin/arbor` to it, and writes the desktop entry and icon under
  `$XDG_DATA_HOME` (default `~/.local/share`). The curl installer does the same
  from the extracted tarball; `scripts/test-linux-desktop-entry.sh` checks both

Without `ZGX_VERSION` / `ZGX_ENGINE`, `scripts/package-linux.sh` packages the
standalone `apps/arbor` CLI/engine binaries (`PROFILE=debug` for a fast CI
smoke package).

## macOS

Requires a macOS host (Apple silicon, macOS 13+ minimum) and **Zig 0.16**
(`brew install zig@0.16`, for Ghostty terminals in `apps/zgx`):

```sh
LUAU_CXXFLAGS=-DNDEBUG cargo build --release --locked -p arbor --bin arbor-engine
ZGX_VERSION="$(grep -m1 '^version' Cargo.toml | sed 's/.*"\(.*\)".*/\1/')" \
ZGX_ENGINE="$PWD/target/release/arbor-engine" \
  scripts/package-zgx-macos.sh
```

Produces, under `target/package-zgx/`:

- `Arbor.app` — with `Contents/MacOS/arbor` (the ZGX app),
  `Contents/MacOS/Arbor Engine` (the engine helper), and
  `Contents/Resources/{ui,plugins-builtin,arbor.icns,Assets.car,licenses}`
- `arbor-<version>-macos-<arch>.dmg` — distributable disk image
- `arbor-<version>-macos-<arch>-app.tar.gz` — auto-updater archive

The script runs `scripts/macos-app-icon.sh` (`Assets.car` from
`dist/macos/Arbor.icon` on Xcode 26+, plus `arbor.icns` from
`dist/macos/icon-1024.png`), ad-hoc signs by default, and signs/notarizes when
`CODESIGN_IDENTITY` and `NOTARY_KEY_PATH` / `NOTARY_KEY_ID` / `NOTARY_ISSUER_ID`
are set.

## Windows

Requires Inno Setup 6 (`winget install JRSoftware.InnoSetup`):

```powershell
$env:LUAU_CXXFLAGS = '-DNDEBUG'
cargo build --release --locked -p arbor --bin arbor-engine
$version = (Select-String -Path Cargo.toml -Pattern '^version = "([^"]+)"' | Select-Object -First 1).Matches.Groups[1].Value
./scripts/package-windows.ps1 `
  -ReleasesUrl https://github.com/valthvn/arbor/releases/latest/download `
  -ZgxVersion $version `
  -ZgxEngine "$PWD\target\release\arbor.exe"
```

Produces, under `target/package/`:

- `arbor-<version>-windows-<arch>-setup.exe` — the per-user installer built
  from `dist/windows/arbor.iss` with Inno Setup 6
- `arbor-<version>-windows-<arch>.zip` — the portable package containing
  `arbor.exe`, `arbor-update.json`, and `beta\<version>\{ui,plugins-builtin,engine\arbor.exe}`
- `arbor-<version>-windows-<arch>.exe` — the standalone executable for legacy
  in-place updaters (on first run it fetches the matching zip to populate its
  version folder; omitted on beta builds)

Omitting `-ZgxVersion` / `-ZgxEngine` packages the standalone `apps/arbor`
CLI/engine binary. `scripts/test-windows-installer.ps1` installs, inspects and
uninstalls the setup.
