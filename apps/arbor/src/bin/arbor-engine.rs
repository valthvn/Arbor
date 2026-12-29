#![cfg_attr(windows, windows_subsystem = "windows")]

use arbor_cli::{Engines, Launch};

fn main() -> anyhow::Result<()> {
    if let Some(result) = arbor_mcp::cli::try_fast_path() {
        return result;
    }
    match std::env::args().nth(1).as_deref() {
        Some("--noop-browser") => Ok(()),
        Some("mcp-proxy") => arbor_mcp::proxy::run(),
        Some("--version" | "-V") => {
            println!("arbor-engine {}", arbor_update::current_version());
            Ok(())
        }
        Some("--build-id") => {
            println!("{}", arbor_engine::build_id());
            Ok(())
        }
        Some("--builtin-plugins-digest") => {
            println!("{}", arbor_engine::builtin_plugins_digest());
            Ok(())
        }
        None => arbor_app::background::run(),
        Some(_) => match arbor_cli::run(arbor_update::current_version(), Engines::InProcess) {
            Launch::Done(result) => result,
            Launch::Engine(command) => arbor_app::run_engine_command(command),
            Launch::Window { .. } => {
                anyhow::bail!("arbor-engine has no window: open the Arbor app")
            }
            #[cfg(target_os = "linux")]
            Launch::Appshot => anyhow::bail!("arbor-engine has no window: open the Arbor app"),
        },
    }
}
