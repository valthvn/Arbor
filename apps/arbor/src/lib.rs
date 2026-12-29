#[cfg(target_os = "macos")]
pub mod allocator;
pub mod background;
pub mod engine_commands;
pub mod mcp_cli;
pub mod plugin_cli;
pub mod status_cli;

pub use engine_commands::run_engine_command;
pub use arbor_cli::{init_logging, long_running_setup, open_log_file, paths};

#[cfg(target_os = "macos")]
#[global_allocator]
static ALLOC: allocator::Allocator = allocator::Allocator;

pub fn engine_config_from_env() -> arbor_engine::EngineConfig {
    #[cfg(target_os = "macos")]
    arbor_engine::heap::set_trim(allocator::trim);
    arbor_engine::EngineConfig::local(
        paths::data_dir(),
        arbor_cli::ipc_port_from_env(),
        harness_from_env(),
    )
}

pub fn harness_from_env() -> arbor_engine::HarnessId {
    match std::env::var("ARBOR_HARNESS").as_deref().map(str::trim) {
        Ok("mock") => arbor_engine::HarnessId::Mock,
        Ok("codex") => arbor_engine::HarnessId::Codex,
        Ok("cursor") => arbor_engine::HarnessId::Cursor,
        Ok("devin") => arbor_engine::HarnessId::Devin,
        Ok("grok") => arbor_engine::HarnessId::Grok,
        Ok("hermes") => arbor_engine::HarnessId::Hermes,
        Ok("pi") => arbor_engine::HarnessId::Pi,
        Ok("omp") => arbor_engine::HarnessId::Omp,
        Ok("antigravity") => arbor_engine::HarnessId::Antigravity,
        Ok("muse") => arbor_engine::HarnessId::Muse,
        _ => arbor_engine::HarnessId::ClaudeCode,
    }
}

pub fn run_mcp() -> anyhow::Result<()> {
    let runtime = tokio::runtime::Builder::new_multi_thread()
        .worker_threads(2)
        .enable_all()
        .build()?;
    let mut config = arbor_mcp::McpConfig::from_env();
    config.data_dir.get_or_insert_with(paths::data_dir);
    runtime.block_on(arbor_mcp::run(config))
}
