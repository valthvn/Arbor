#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/../.."

skip=" codex_availability windows_native managed_install muse_account_live pi_live omp_live real_acp_lifecycle real_quiet_survey "
tests=()
for f in crates/harness/tests/*.rs crates/preview/tests/*.rs crates/doc/tests/*.rs crates/store/tests/*.rs; do
  name="$(basename "$f" .rs)"
  [[ "$skip" == *" $name "* ]] || tests+=(--test "$name")
done
for t in misc geometry workspace_rows e2e restart_resume side_chats message_queue voice_runtime local_requests previews registry_login local_first restart_hook nemo bots; do
  tests+=(--test "$t")
done

exec cargo nextest run --config-file scripts/ci/nextest.toml --locked --no-fail-fast \
  -p arbor-harness -p arbor-engine -p arbor-store -p arbor-update -p arbor-doc -p arbor-preview \
  -p arbor-mcp -p arbor-proto -p arbor-rpc -p arbor-orb -p arbor-voice-session -p arbor-voice-media \
  -p arbor-cli -p arbor-launch -p arbor-notify -p arbor-voice \
  --features arbor-harness/native-fixture \
  --lib --bins "${tests[@]}" \
  -E 'not ((package(arbor-proto) & not test(voice)) | (package(arbor-rpc) & kind(lib)))' "$@"
