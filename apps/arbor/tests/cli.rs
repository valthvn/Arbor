use std::path::PathBuf;
use std::process::Command;

fn arbor(dir: &std::path::Path) -> PathBuf {
    let link = dir.join("arbor");
    #[cfg(unix)]
    std::os::unix::fs::symlink(env!("CARGO_BIN_EXE_arbor"), &link).unwrap();
    #[cfg(not(unix))]
    std::fs::copy(env!("CARGO_BIN_EXE_arbor"), &link).unwrap();
    link
}

#[cfg(unix)]
#[test]
fn every_subcommand_s_help_is_the_shared_command_line_s() {
    let dir = tempfile::tempdir().unwrap();
    let arbor = arbor(dir.path());
    let version = env!("CARGO_PKG_VERSION");
    for path in arbor_cli::subcommand_paths(version) {
        let out = Command::new(&arbor)
            .args(&path)
            .arg("--help")
            .env("ARBOR_DATA_DIR", dir.path())
            .output()
            .unwrap();
        assert!(out.status.success(), "{path:?}: {out:?}");
        assert_eq!(
            String::from_utf8_lossy(&out.stdout).trim_end(),
            arbor_cli::help_for(version, &path).trim_end(),
            "arbor {} --help",
            path.join(" ")
        );
    }
}

#[test]
fn version_is_arbor_and_the_workspace_s() {
    let out = Command::new(env!("CARGO_BIN_EXE_arbor"))
        .arg("--version")
        .output()
        .unwrap();
    assert!(out.status.success());
    assert_eq!(
        String::from_utf8_lossy(&out.stdout).trim(),
        format!("arbor {}", env!("CARGO_PKG_VERSION"))
    );
}

#[test]
fn a_bad_argument_exits_as_clap_does() {
    let out = Command::new(env!("CARGO_BIN_EXE_arbor"))
        .arg("--no-such-flag")
        .output()
        .unwrap();
    assert_eq!(out.status.code(), Some(2));
    assert!(String::from_utf8_lossy(&out.stderr).contains("--no-such-flag"));
}
