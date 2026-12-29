use anyhow::bail;
use arbor_update::{InstallKind, Offer};

pub async fn update(edge_url: &str, check_only: bool) -> anyhow::Result<()> {
    arbor_update::channel::set_data_dir(&super::paths::data_dir());
    let manifest = arbor_update::fetch_latest(edge_url).await?;
    let current = arbor_update::app_version();
    let running_engine = match arbor_update::detect_install() {
        InstallKind::MacApp { bundle } => arbor_update::bundle_engine_version(&bundle),
        _ => None,
    };
    match arbor_update::offer(
        &manifest,
        current,
        manifest.channel,
        running_engine.as_deref(),
        arbor_update::channel::macos_version(),
    ) {
        Offer::Newer | Offer::Switch => {}
        Offer::Held(why) => {
            println!("arbor {current}: {} isn't installable here. {why}", manifest.version);
            return Ok(());
        }
        Offer::Current => {
            println!(
                "arbor {current} is up to date (latest: {}).",
                manifest.version
            );
            return Ok(());
        }
    }
    println!("arbor {current} → {} available", manifest.version);
    if check_only {
        std::process::exit(1);
    }

    let install = arbor_update::detect_install();
    if let Some(blocker) = install.desktop_update_blocker() {
        bail!("{blocker}");
    }
    match install {
        InstallKind::Managed { app_root } if service_running() => {
            println!(
                "downloading {}…",
                arbor_update::headless_artifact(&manifest.version)
            );
            let data_dir = super::paths::data_dir();
            arbor_update::prepare_install(edge_url, &manifest, &app_root, &data_dir).await?;
            let from = arbor_update::installed_version(&InstallKind::Managed {
                app_root: app_root.clone(),
            })
            .unwrap_or_else(|| arbor_update::current_version().to_owned());
            let requested = arbor_update::transaction::request(
                &data_dir,
                arbor_update::transaction::Layout::Versioned { app_root: app_root.clone() },
                &from,
                &manifest.version,
                arbor_update::transaction::RestartMode::Service {
                    unit: arbor_update::service_unit(),
                },
            )?;
            if let Err(err) = arbor_update::restart_service() {
                arbor_update::transaction::fail_request(
                    &data_dir,
                    &requested.id,
                    "Arbor couldn't restart to install the update, so nothing changed.".into(),
                );
                bail!("couldn't restart the engine service: {err:#}");
            }
            println!("engine service restarting; waiting for {} to prove it's ready…", manifest.version);
            wait_for_outcome(&data_dir, &requested).await
        }
        InstallKind::Managed { app_root } => {
            println!(
                "downloading {}…",
                arbor_update::headless_artifact(&manifest.version)
            );
            arbor_update::stage_headless(edge_url, &manifest, &app_root).await?;
            arbor_update::apply_headless(&app_root, &manifest.version)?;
            println!(
                "installed {} (current → {})",
                app_root.join(arbor_update::managed_dir(&manifest.version)).display(),
                manifest.version
            );
            match arbor_update::restart_service() {
                Ok(()) => println!("engine service restarted."),
                Err(err) => println!(
                    "note: service restart failed ({err:#}) — restart the engine manually to finish."
                ),
            }
            Ok(())
        }
        InstallKind::MacApp { bundle } => {
            println!(
                "downloading {}…",
                arbor_update::mac_app_artifact(&manifest.version)
            );
            let data_dir = super::paths::data_dir();
            let staged = arbor_update::stage_mac_app(edge_url, &manifest, &data_dir).await?;
            arbor_update::apply_mac_app(&staged, &bundle)?;
            println!("updated {} — relaunch Arbor to finish.", bundle.display());
            Ok(())
        }
        #[cfg(windows)]
        InstallKind::WindowsPortable { directory } => {
            let staged = arbor_update::windows::stage(edge_url, &manifest, &directory).await?;
            arbor_update::windows::apply(&staged, &directory, false)?;
            println!(
                "updated to {} — relaunch Arbor to finish.",
                manifest.version
            );
            Ok(())
        }
        InstallKind::Unmanaged => {
            bail!(
                "this binary is not update-managed (source build or hand-copied).\n\
                 Linux: curl -fsSL https://raw.githubusercontent.com/valthvn/arbor/main/scripts/install.sh | sh, or run install.sh from the release tarball\n\
                 macOS: download the new Arbor.app dmg, or rebuild from source.\n\
                 Windows: install with the Arbor setup .exe from {}, or rebuild from source.",
                arbor_update::LATEST_RELEASE_PAGE
            )
        }
    }
}

fn service_running() -> bool {
    let unit = arbor_update::service_unit();
    cfg!(target_os = "linux")
        && arbor_update::user_systemctl()
            .args(["--quiet", "is-active", &unit])
            .status()
            .is_ok_and(|status| status.success())
}

async fn wait_for_outcome(
    data_dir: &std::path::Path,
    requested: &arbor_update::transaction::Transaction,
) -> anyhow::Result<()> {
    use arbor_update::UpdateState;
    let limit = std::time::Duration::from_secs(requested.deadline_secs + 120);
    let started = std::time::Instant::now();
    while started.elapsed() < limit {
        let report = arbor_update::transaction::report(data_dir).filter(|r| r.id == requested.id);
        match report.as_ref().map(|report| report.state) {
            Some(UpdateState::Updated) => {
                println!("updated to {}.", requested.target);
                return Ok(());
            }
            Some(UpdateState::RolledBack | UpdateState::Failed) => {
                let reason = report.and_then(|report| report.reason).unwrap_or_default();
                bail!("the update didn't go through. {reason}");
            }
            _ => tokio::time::sleep(std::time::Duration::from_millis(500)).await,
        }
    }
    bail!(
        "the update hasn't finished after {} min. Check `arbor daemon status`.",
        limit.as_secs() / 60
    )
}
