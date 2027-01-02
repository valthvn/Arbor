#!/usr/bin/env bash
# Pictures of the drawn themes' pages, to look at beside a design.
#   tools/theme_shots.sh coppice home task review    # some pages
#   tools/theme_shots.sh aloft                       # every page
# WAIT: milliseconds before the picture (2500). SIZE: the window (1360x860). SCALE: 1.
set -euo pipefail
cd "$(dirname "$0")/.."
theme="${1:?a theme: obsidian, coppice or aloft}"
shift
[ $# -gt 0 ] || set -- home typed sent lead task review call bot new_bot search settings terminal
out="${OUT:-$PWD/target/theme-shots/$theme}"
mkdir -p "$out"
shots=""
for page in "$@"; do
  shots+="${shots:+,}theme_fixture.luau@${SIZE:-1360x860}|=theme_page:\"$page\"|+${WAIT:-2500}|~$page"
done
AUDIT_THEME="$theme" AUDIT_OUT="$out" AUDIT_SCALE="${SCALE:-1}" AUDIT_SHOTS="$shots" LANGUAGE=en LANG=en_US.UTF-8 \
  cargo test --locked --bin arbor-desktop -- --ignored --exact audit_shots::audit_shots --nocapture
echo "$out"
