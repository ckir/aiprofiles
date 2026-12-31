// Copyright (c) 2026 Costas Kirgoussios
//
// This software is licensed under the PolyForm Noncommercial License 1.0.0.
// You may obtain a copy of the License at:
// https://polyformproject.org/licenses/noncommercial/1.0.0/

//! One end-to-end launch per real adapter through the `agent-profile` binary (SP2 design §8.2). The
//! `fake-agent` fixture is copied under each agent's executable name onto a `PATH` holding only that
//! directory, so no real agent ever runs.

mod support;

use std::fs;
use std::path::{Path, PathBuf};
use std::process::{Output, Stdio};

use support::Root;

fn stderr(output: &Output) -> String {
    String::from_utf8_lossy(&output.stderr).into_owned()
}

/// A directory holding the fixture under `name` (with `.exe` on Windows).
fn bin_with(name: &str) -> tempfile::TempDir {
    let bin = tempfile::tempdir().unwrap();
    let file = if cfg!(windows) { format!("{name}.exe") } else { name.to_owned() };
    fs::copy(env!("CARGO_BIN_EXE_fake-agent"), bin.path().join(file)).unwrap();
    bin
}

fn profile_dir(root: &Root, agent: &str) -> PathBuf {
    root.path().join("profiles").join("work").join(agent)
}

fn canonical(path: &Path) -> PathBuf {
    path.canonicalize().unwrap()
}

#[test]
fn env_dir_agents_receive_their_home_argv_cwd_and_exit_code() {
    for (agent, executable, var) in [
        ("claude", "claude", "CLAUDE_CONFIG_DIR"),
        ("codex", "codex", "CODEX_HOME"),
        ("gemini", "gemini", "GEMINI_CLI_HOME"),
        ("copilot", "copilot", "COPILOT_HOME"),
        ("opencode", "opencode", "OPENCODE_CONFIG_DIR"),
        ("pi", "pi", "PI_CODING_AGENT_DIR"),
        ("kiro", "kiro-cli", "KIRO_HOME"),
        ("cursor", "cursor-agent", "CURSOR_CONFIG_DIR"),
        ("cline", "cline", "CLINE_DATA_DIR"),
    ] {
        let root = Root::empty();
        let bin = bin_with(executable);
        let cwd = tempfile::tempdir().unwrap();
        let output = root
            .agent_profile([agent, "work", "--", "--flag", "a b"])
            .env("PATH", bin.path())
            .env(var, "/wrong")
            .env("FAKE_AGENT_ECHO_ENV", var)
            .env("FAKE_AGENT_EXIT", "5")
            .current_dir(cwd.path())
            .output()
            .unwrap();
        assert_eq!(output.status.code(), Some(5), "{agent}: {}", stderr(&output));
        let report = support::report(&output.stdout);
        assert_eq!(report["argv"], serde_json::json!(["--flag", "a b"]), "{agent}");
        let dir = profile_dir(&root, agent);
        assert_eq!(report["env"][var], serde_json::json!(dir.to_str().unwrap()), "{agent}");
        assert_eq!(
            canonical(Path::new(report["cwd"].as_str().unwrap())),
            canonical(cwd.path()),
            "{agent}"
        );
        assert!(dir.is_dir(), "{agent}");
    }
}

#[test]
fn aider_receives_its_config_file_first_and_the_file_is_created() {
    let root = Root::empty();
    let bin = bin_with("aider");
    let cwd = tempfile::tempdir().unwrap();
    let output = root
        .agent_profile(["aider", "work", "--", "--model", "x"])
        .env("PATH", bin.path())
        .env("FAKE_AGENT_EXIT", "5")
        .current_dir(cwd.path())
        .output()
        .unwrap();
    assert_eq!(output.status.code(), Some(5), "{}", stderr(&output));
    let file = profile_dir(&root, "aider").join(".aider.conf.yml");
    let report = support::report(&output.stdout);
    assert_eq!(
        report["argv"],
        serde_json::json!(["--config", file.to_str().unwrap(), "--model", "x"])
    );
    assert_eq!(canonical(Path::new(report["cwd"].as_str().unwrap())), canonical(cwd.path()));
    assert_eq!(fs::read(&file).unwrap(), b"{}\n");
}

#[test]
fn continue_receives_its_config_file_first_and_the_file_is_created() {
    let root = Root::empty();
    let bin = bin_with("cn");
    let cwd = tempfile::tempdir().unwrap();
    let output = root
        .agent_profile(["continue", "work", "--", "--model", "x"])
        .env("PATH", bin.path())
        .env("FAKE_AGENT_EXIT", "5")
        .current_dir(cwd.path())
        .output()
        .unwrap();
    assert_eq!(output.status.code(), Some(5), "{}", stderr(&output));
    let file = profile_dir(&root, "continue").join("config.yaml");
    let report = support::report(&output.stdout);
    assert_eq!(
        report["argv"],
        serde_json::json!(["--config", file.to_str().unwrap(), "--model", "x"])
    );
    assert_eq!(canonical(Path::new(report["cwd"].as_str().unwrap())), canonical(cwd.path()));
    // The agent accepts an empty file (candidate sweep, all exit 0); the smallest accepted content
    // that sets no option is the zero-byte file, so that is what ships.
    assert_eq!(fs::read(&file).unwrap(), b"");
}

#[test]
fn amp_receives_its_settings_file_first_and_the_file_is_created() {
    let root = Root::empty();
    let bin = bin_with("amp");
    let cwd = tempfile::tempdir().unwrap();
    let output = root
        .agent_profile(["amp", "work", "--", "--model", "x"])
        .env("PATH", bin.path())
        .env("FAKE_AGENT_EXIT", "5")
        .current_dir(cwd.path())
        .output()
        .unwrap();
    assert_eq!(output.status.code(), Some(5), "{}", stderr(&output));
    let file = profile_dir(&root, "amp").join("settings.json");
    let report = support::report(&output.stdout);
    assert_eq!(
        report["argv"],
        serde_json::json!(["--settings-file", file.to_str().unwrap(), "--model", "x"])
    );
    assert_eq!(canonical(Path::new(report["cwd"].as_str().unwrap())), canonical(cwd.path()));
    // The agent accepts an empty file (candidate sweep, all exit 0); the smallest accepted content
    // that sets no option is the zero-byte file, so that is what ships.
    assert_eq!(fs::read(&file).unwrap(), b"");
}

#[test]
fn amp_conflict_is_refused_before_anything_launches_or_is_created() {
    let root = Root::empty();
    let bin = bin_with("amp");
    let output = root
        .agent_profile(["amp", "work", "--", "--settings-file", "f"])
        .env("PATH", bin.path())
        .output()
        .unwrap();
    assert_eq!(output.status.code(), Some(2), "{}", stderr(&output));
    assert!(output.stdout.is_empty(), "the agent must not run");
    assert!(
        stderr(&output)
            .contains("`--settings-file` conflicts with how agent-profile selects the amp profile"),
        "{}",
        stderr(&output)
    );
    assert!(!profile_dir(&root, "amp").exists());
}

#[test]
fn continue_conflict_is_refused_before_anything_launches_or_is_created() {
    let root = Root::empty();
    let bin = bin_with("cn");
    let output = root
        .agent_profile(["continue", "work", "--", "--config", "f"])
        .env("PATH", bin.path())
        .output()
        .unwrap();
    assert_eq!(output.status.code(), Some(2), "{}", stderr(&output));
    assert!(output.stdout.is_empty(), "the agent must not run");
    assert!(
        stderr(&output)
            .contains("`--config` conflicts with how agent-profile selects the continue profile"),
        "{}",
        stderr(&output)
    );
    assert!(!profile_dir(&root, "continue").exists());
}

#[test]
fn aider_concurrent_first_launches_all_succeed() {
    let root = Root::empty();
    let bin = bin_with("aider");
    let children: Vec<_> = (0..8)
        .map(|_| {
            root.agent_profile(["aider", "work"])
                .env("PATH", bin.path())
                .stdout(Stdio::piped())
                .stderr(Stdio::piped())
                .spawn()
                .unwrap()
        })
        .collect();
    for child in children {
        let output = child.wait_with_output().unwrap();
        assert_eq!(output.status.code(), Some(0), "{}", stderr(&output));
    }
    assert_eq!(fs::read(profile_dir(&root, "aider").join(".aider.conf.yml")).unwrap(), b"{}\n");
}

#[test]
fn aider_conflict_is_refused_before_anything_launches_or_is_created() {
    let root = Root::empty();
    let bin = bin_with("aider");
    let output = root
        .agent_profile(["aider", "work", "--", "--conf", "f"])
        .env("PATH", bin.path())
        .output()
        .unwrap();
    assert_eq!(output.status.code(), Some(2), "{}", stderr(&output));
    assert!(output.stdout.is_empty(), "the agent must not run");
    assert!(
        stderr(&output)
            .contains("`--conf` conflicts with how agent-profile selects the aider profile"),
        "{}",
        stderr(&output)
    );
    assert!(!profile_dir(&root, "aider").exists());
}

#[test]
fn aider_conflict_is_reported_even_when_aider_is_not_installed() {
    let root = Root::empty();
    let output = root
        .agent_profile(["aider", "work", "--", "--conf", "f"])
        .env("PATH", "")
        .output()
        .unwrap();
    assert_eq!(output.status.code(), Some(2), "{}", stderr(&output));
}

/// `-vc f` is `-v` then `-c f` to Aider, so it is refused like `-c f`; after the agent's own `--` it is
/// positional data and is not scanned.
#[test]
fn aider_conflict_inside_a_cluster_of_value_less_flags_is_refused() {
    let root = Root::empty();
    for cluster in ["-vc", "-hc"] {
        let output = root
            .agent_profile(["aider", "work", "--", cluster, "f"])
            .env("PATH", "")
            .output()
            .unwrap();
        assert_eq!(output.status.code(), Some(2), "{cluster}: {}", stderr(&output));
        assert!(
            stderr(&output)
                .contains("`-c` conflicts with how agent-profile selects the aider profile"),
            "{cluster}: {}",
            stderr(&output)
        );
    }
    let output = root
        .agent_profile(["aider", "work", "--", "--", "-vc", "f"])
        .env("PATH", "")
        .output()
        .unwrap();
    assert_eq!(
        output.status.code(),
        Some(3),
        "not refused, so it reaches discovery: {}",
        stderr(&output)
    );
}

#[test]
fn an_invalid_profile_name_wins_over_a_conflict() {
    let root = Root::empty();
    let output = root
        .agent_profile(["aider", ".hidden", "--", "--conf", "f"])
        .env("PATH", "")
        .output()
        .unwrap();
    assert_eq!(output.status.code(), Some(4), "{}", stderr(&output));
    assert!(stderr(&output).contains("invalid profile name"), "{}", stderr(&output));
}

#[test]
fn setup_errors_win_over_a_conflict() {
    let conflict = ["--", "--conf", "f"];
    let relative = Root::empty();
    let mut command = relative.agent_profile(["aider", "work"].iter().chain(&conflict));
    let output = command.env("AGENT_PROFILE_HOME", "relative").env("PATH", "").output().unwrap();
    assert_eq!(output.status.code(), Some(4), "relative root: {}", stderr(&output));
    assert!(
        stderr(&output).contains("AGENT_PROFILE_HOME must be an absolute path"),
        "{}",
        stderr(&output)
    );

    let corrupt = Root::empty();
    corrupt.write_config("[agents\n");
    let output = corrupt
        .agent_profile(["aider", "work"].iter().chain(&conflict))
        .env("PATH", "")
        .output()
        .unwrap();
    assert_eq!(output.status.code(), Some(4), "corrupt config: {}", stderr(&output));
    assert!(stderr(&output).contains("config.toml"), "{}", stderr(&output));

    let no_profile = Root::empty();
    let output = no_profile
        .agent_profile(["aider"].iter().chain(&conflict))
        .env("PATH", "")
        .current_dir(no_profile.path())
        .output()
        .unwrap();
    assert_eq!(output.status.code(), Some(4), "no profile: {}", stderr(&output));
    assert!(stderr(&output).contains("no profile selected for `aider`"), "{}", stderr(&output));
}

#[test]
fn a_failed_initialization_prints_no_verbose_report() {
    let root = Root::new();
    fs::create_dir_all(root.profile_dir("work").parent().unwrap()).unwrap();
    fs::write(root.profile_dir("work"), b"a file where a directory belongs").unwrap();
    let output = root.agent_profile(["fake", "work", "--verbose"]).output().unwrap();
    assert_eq!(output.status.code(), Some(4), "{}", stderr(&output));
    assert!(!stderr(&output).contains("agent-profile: agent:"), "{}", stderr(&output));
    assert!(output.stdout.is_empty(), "the agent must not run");
}

#[test]
fn the_fake_agent_conflict_is_refused_end_to_end() {
    let root = Root::new();
    let output =
        root.agent_profile(["fake", "work", "--", "--fake-profile", "x"]).output().unwrap();
    assert_eq!(output.status.code(), Some(2), "{}", stderr(&output));
    assert!(output.stdout.is_empty(), "the agent must not run");
    assert!(!root.profile_dir("work").exists());
}

#[test]
fn codex_dry_run_notes_a_new_profile_and_lists_what_would_be_created() {
    let root = Root::empty();
    let bin = bin_with("codex");
    let output = root
        .agent_profile(["codex", "work", "--dry-run"])
        .env("PATH", bin.path())
        .output()
        .unwrap();
    assert_eq!(output.status.code(), Some(0), "{}", stderr(&output));
    let text = String::from_utf8_lossy(&output.stdout).into_owned();
    let dir = profile_dir(&root, "codex");
    assert!(
        text.contains(&format!("creates:      {} (would be created)", dir.display())),
        "{text}"
    );
    assert!(
        text.contains(
            "note:         new profile starts logged out; run codex login with this profile"
        ),
        "{text}"
    );
    assert!(!dir.exists());
}

#[test]
fn a_relative_path_entry_holding_the_agent_is_ignored() {
    let root = Root::empty();
    let bin = bin_with("codex");
    let output = root
        .agent_profile(["codex", "work"])
        .env("PATH", ".")
        .current_dir(bin.path())
        .output()
        .unwrap();
    assert_eq!(output.status.code(), Some(3), "{}", stderr(&output));
    assert!(
        stderr(&output).contains("(1 relative PATH entries were ignored)"),
        "{}",
        stderr(&output)
    );
    assert!(output.stdout.is_empty());
}

#[cfg(windows)]
#[test]
fn a_cmd_shim_on_path_is_refused_with_the_config_hint() {
    let root = Root::empty();
    let bin = tempfile::tempdir().unwrap();
    fs::write(bin.path().join("codex.cmd"), b"@echo off\r\n").unwrap();
    let output = root.agent_profile(["codex", "work"]).env("PATH", bin.path()).output().unwrap();
    assert_eq!(output.status.code(), Some(6), "{}", stderr(&output));
    let text = stderr(&output);
    assert!(
        text.contains("codex.cmd, which agent-profile cannot launch without a shell"),
        "{text}"
    );
    assert!(text.contains(&root.path().join("config.toml").display().to_string()), "{text}");
}
