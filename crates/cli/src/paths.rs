use std::ffi::OsString;
use std::path::PathBuf;

pub fn data_dir() -> PathBuf {
    resolve_data_dir(|name| std::env::var_os(name))
}

pub fn resolve_data_dir(mut env: impl FnMut(&str) -> Option<OsString>) -> PathBuf {
    if let Some(dir) = env("ARBOR_DATA_DIR").filter(|value| !value.is_empty()) {
        return PathBuf::from(dir);
    }
    if let Some(dir) = env("HELM_ADE_DATA_DIR").filter(|value| !value.is_empty()) {
        return PathBuf::from(dir);
    }
    #[cfg(windows)]
    {
        let local = env("LOCALAPPDATA")
            .filter(|value| !value.is_empty())
            .map(PathBuf::from)
            .or_else(|| {
                env("USERPROFILE")
                    .filter(|value| !value.is_empty())
                    .map(|home| PathBuf::from(home).join("AppData").join("Local"))
            })
            .expect("LOCALAPPDATA and USERPROFILE not set; set ARBOR_DATA_DIR");
        let primary = local.join("Arbor");
        let legacy = local.join("Helm");
        if !primary.exists() && legacy.is_dir() {
            return legacy;
        }
        primary
    }
    #[cfg(not(windows))]
    {
        let home = PathBuf::from(env("HOME").expect("HOME not set"));
        let primary = home.join(".arbor");
        let legacy = home.join(".helm-ade");
        if !primary.exists() && legacy.is_dir() {
            return legacy;
        }
        primary
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn resolve(vars: &[(&str, &str)]) -> PathBuf {
        resolve_data_dir(|name| {
            vars.iter()
                .find(|(key, _)| *key == name)
                .map(|(_, value)| value.into())
        })
    }

    #[test]
    fn explicit_data_dir_needs_no_home() {
        assert_eq!(
            resolve(&[("ARBOR_DATA_DIR", "custom data")]),
            PathBuf::from("custom data")
        );
    }

    #[test]
    fn legacy_helm_env_var_acts_as_fallback() {
        assert_eq!(
            resolve(&[("HELM_ADE_DATA_DIR", "legacy custom")]),
            PathBuf::from("legacy custom")
        );
        assert_eq!(
            resolve(&[
                ("ARBOR_DATA_DIR", "arbor custom"),
                ("HELM_ADE_DATA_DIR", "legacy custom"),
            ]),
            PathBuf::from("arbor custom")
        );
    }

    #[cfg(not(windows))]
    #[test]
    fn legacy_helm_dir_is_used_when_arbor_dir_absent() {
        let home = tempfile::tempdir().unwrap();
        let legacy = home.path().join(".helm-ade");
        std::fs::create_dir(&legacy).unwrap();
        let ours = resolve_data_dir(|name| match name {
            "HOME" => Some(home.path().into()),
            _ => None,
        });
        assert_eq!(ours, legacy);

        // Once ~/.arbor exists, it takes precedence.
        let primary = home.path().join(".arbor");
        std::fs::create_dir(&primary).unwrap();
        let ours = resolve_data_dir(|name| match name {
            "HOME" => Some(home.path().into()),
            _ => None,
        });
        assert_eq!(ours, primary);
    }

    #[cfg(not(windows))]
    #[test]
    fn zeron_data_is_never_used_or_moved() {
        let home = tempfile::tempdir().unwrap();
        for theirs in [".zeron", ".comet-native"] {
            std::fs::create_dir(home.path().join(theirs)).unwrap();
        }
        let ours = resolve_data_dir(|name| match name {
            "HOME" => Some(home.path().into()),
            "ZERON_DATA_DIR" => Some(home.path().join(".zeron").into()),
            _ => None,
        });
        assert_eq!(ours, home.path().join(".arbor"));
        assert!(home.path().join(".zeron").is_dir() && home.path().join(".comet-native").is_dir());
    }

    #[cfg(windows)]
    #[test]
    fn explorer_launch_without_home_uses_local_app_data() {
        assert_eq!(
            resolve(&[("LOCALAPPDATA", r"C:\Users\Test User\AppData\Local")]),
            PathBuf::from(r"C:\Users\Test User\AppData\Local\Arbor"),
        );
    }

    #[cfg(windows)]
    #[test]
    fn windows_profile_fallback_handles_unicode_and_apostrophes() {
        assert_eq!(
            resolve(&[("USERPROFILE", r"C:\Users\O'Brien 日本語")]),
            PathBuf::from(r"C:\Users\O'Brien 日本語\AppData\Local\Arbor"),
        );
    }

    #[cfg(windows)]
    #[test]
    fn windows_default_does_not_depend_on_shell_home() {
        assert_eq!(
            resolve(&[("HOME", r"D:\msys-home"), ("LOCALAPPDATA", r"C:\Local")]),
            PathBuf::from(r"C:\Local\Arbor"),
        );
    }
}
