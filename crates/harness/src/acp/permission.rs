use serde_json::{Value, json};
use arbor_proto::{AccessMode, ToolCall, UserInputQuestion};

use crate::approval::{self, Action};

fn action(params: &Value) -> Option<Action> {
    match params["toolCall"]["kind"].as_str() {
        Some("read" | "search" | "think") => None,
        Some("edit" | "delete" | "move") => Some(Action::Edit),
        _ => Some(Action::Other),
    }
}

pub(super) fn allowed_without_asking(access: AccessMode, params: &Value) -> bool {
    if access == AccessMode::Auto {
        return false;
    }
    action(params).is_none_or(|action| approval::allowed_without_asking(access, action))
}

/// Lead runs in orchestrator mode: allow Arbor's MCP coordination and read/think calls
/// automatically, while rejecting direct code edits and local shell execution.
pub(super) fn orchestrator_allows(params: &Value) -> bool {
    let tool = &params["toolCall"];
    if matches!(
        tool["kind"].as_str(),
        Some("edit" | "delete" | "move" | "execute")
    ) {
        return false;
    }
    if matches!(
        super::normalize::typed_call(tool),
        ToolCall::Exec { .. }
            | ToolCall::EditFile { .. }
            | ToolCall::WriteFile { .. }
            | ToolCall::ApplyPatch { .. }
    ) {
        return false;
    }
    let title = tool["title"]
        .as_str()
        .unwrap_or_default()
        .trim()
        .to_ascii_lowercase();
    if title.starts_with("mcp__") {
        return true;
    }
    let head = title.split([' ', ':', '(']).next().unwrap_or_default();
    if matches!(
        head,
        "write"
            | "edit"
            | "multiedit"
            | "notebookedit"
            | "bash"
            | "shell"
            | "exec"
            | "delete"
            | "remove"
            | "move"
            | "apply_patch"
            | "write_file"
            | "edit_file"
            | "write_to_file"
            | "replace_file_content"
            | "multi_replace_file_content"
            | "run_command"
            | "send_command_input"
    ) {
        return false;
    }
    if let Some(raw) = tool.get("rawInput").and_then(Value::as_object) {
        let is_exec = raw.contains_key("command") || raw.contains_key("CommandLine");
        let has_target_file = raw.contains_key("file_path")
            || raw.contains_key("filePath")
            || raw.contains_key("TargetFile")
            || raw.contains_key("path");
        let is_write_or_edit = has_target_file
            && (raw.contains_key("content")
                || raw.contains_key("CodeContent")
                || raw.contains_key("old_string")
                || raw.contains_key("new_string")
                || raw.contains_key("ReplacementContent")
                || raw.contains_key("ReplacementChunks"));
        if is_exec || is_write_or_edit {
            return false;
        }
    }
    true
}

pub(super) fn outcome(options: &[Value], allow: bool) -> Value {
    let kinds: &[&str] = if allow {
        &["allow_once"]
    } else {
        &["reject_once", "reject_always"]
    };
    let option = kinds
        .iter()
        .find_map(|kind| options.iter().find(|o| o["kind"] == *kind))
        .and_then(|o| o["optionId"].as_str());
    match option {
        Some(id) => json!({ "outcome": { "outcome": "selected", "optionId": id } }),
        None => json!({ "outcome": { "outcome": "cancelled" } }),
    }
}

pub(super) const REVIEW_NOTE: &str = " Auto review flagged this: ";

const REVIEW_REASON_MAX: usize = 300;

fn review_reason(text: &str) -> String {
    let flat = text.split_whitespace().collect::<Vec<_>>().join(" ");
    let capped = match flat.char_indices().nth(REVIEW_REASON_MAX) {
        Some((at, _)) => format!("{}…", flat[..at].trim_end()),
        None => flat,
    };
    capped.trim_end_matches(['.', '!', '?']).to_owned()
}

pub(super) fn question(agent: &str, params: &Value) -> UserInputQuestion {
    let mut question = base_question(agent, params);
    let reason = review_reason(
        params["_meta"]["autoReview"]["explanation"]
            .as_str()
            .unwrap_or_default(),
    );
    if !reason.is_empty() {
        let asked = question.question.trim_end_matches(" Allow it?");
        question.question = format!("{asked}{REVIEW_NOTE}{reason}. Allow it?");
        question.note = Some(reason);
    }
    question
}

fn base_question(agent: &str, params: &Value) -> UserInputQuestion {
    let tool = &params["toolCall"];
    match super::normalize::typed_call(tool) {
        ToolCall::Exec { command } if !command.is_empty() => approval::command(agent, &command),
        ToolCall::EditFile { path, .. } | ToolCall::WriteFile { path, .. } => {
            approval::edit(agent, &[&path])
        }
        ToolCall::ApplyPatch { path } => approval::edit(agent, &Vec::from_iter(path.as_deref())),
        _ => {
            let title = tool["title"].as_str().map(str::trim).unwrap_or_default();
            let kind = tool["kind"].as_str().unwrap_or_default();
            match (title, action(params)) {
                ("", Some(Action::Edit)) => approval::edit(agent, &[]),
                ("", _) if kind == "execute" => approval::command(agent, ""),
                ("", _) => approval::tool(agent, "a tool", None),
                (title, _) => approval::tool(agent, title, None),
            }
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn permission(tool: Value) -> Value {
        json!({ "sessionId": "s", "toolCall": tool })
    }

    #[test]
    fn modes_ask_by_tool_kind() {
        use AccessMode::*;
        let kind = |kind: &str| permission(json!({ "toolCallId": "t", "kind": kind }));
        for harmless in ["read", "search", "think"] {
            assert!(
                allowed_without_asking(Supervised, &kind(harmless)),
                "{harmless}"
            );
        }
        for edit in ["edit", "delete", "move"] {
            assert!(!allowed_without_asking(Supervised, &kind(edit)), "{edit}");
            assert!(
                allowed_without_asking(AutoAcceptEdits, &kind(edit)),
                "{edit}"
            );
        }
        for other in ["execute", "fetch", "other", "switch_mode"] {
            assert!(
                !allowed_without_asking(AutoAcceptEdits, &kind(other)),
                "{other}"
            );
            assert!(allowed_without_asking(FullAccess, &kind(other)), "{other}");
        }
        let kindless = permission(json!({ "toolCallId": "t" }));
        assert!(!allowed_without_asking(AutoAcceptEdits, &kindless));
    }

    #[test]
    fn auto_asks_about_everything_it_receives() {
        for kind in ["read", "search", "think", "edit", "execute"] {
            let params = permission(json!({ "toolCallId": "t", "kind": kind }));
            assert!(!allowed_without_asking(AccessMode::Auto, &params), "{kind}");
        }
    }

    #[test]
    fn the_reviewers_reason_joins_the_question() {
        let mut params =
            permission(json!({ "kind": "execute", "rawInput": { "command": "git push" } }));
        let plain = question("Grok", &params).question;
        assert_eq!(plain, "Grok wants to run `git push`. Allow it?");
        params["_meta"] = json!({ "autoReview": { "outcome": "blocked", "explanation": "Force-push is not allowed to auto-run." } });
        assert_eq!(
            question("Grok", &params).question,
            "Grok wants to run `git push`. Auto review flagged this: Force-push is not allowed to auto-run. Allow it?"
        );
        params["_meta"]["autoReview"]["explanation"] =
            json!(format!("Line one.\nLine two?!{}", "x".repeat(400)));
        let asked = question("Grok", &params).question;
        let reason = asked
            .split(REVIEW_NOTE)
            .nth(1)
            .unwrap()
            .trim_end_matches(" Allow it?");
        assert!(reason.starts_with("Line one. Line two?!xxx"), "{reason}");
        assert!(reason.ends_with("…."), "{reason}");
        assert_eq!(reason.chars().count(), REVIEW_REASON_MAX + 2);
        assert_eq!(
            question("Grok", &params).note.as_deref(),
            Some(reason.trim_end_matches('.'))
        );
        params["_meta"]["autoReview"]["explanation"] = json!("Blocked!");
        assert!(question("Grok", &params).question.ends_with("flagged this: Blocked. Allow it?"));
    }

    #[test]
    fn answers_pick_the_once_options_and_never_allow_always() {
        let options = vec![
            json!({ "optionId": "always", "kind": "allow_always" }),
            json!({ "optionId": "once", "kind": "allow_once" }),
            json!({ "optionId": "never", "kind": "reject_always" }),
            json!({ "optionId": "no", "kind": "reject_once" }),
        ];
        let picked =
            |options: &[Value], allow| outcome(options, allow)["outcome"]["optionId"].clone();
        assert_eq!(picked(&options, true), "once");
        assert_eq!(picked(&options, false), "no");
        assert_eq!(
            outcome(&options[..1], true),
            json!({ "outcome": { "outcome": "cancelled" } })
        );
        assert_eq!(picked(&options[..3], false), "never");
        assert_eq!(
            outcome(&options[..2], false),
            json!({ "outcome": { "outcome": "cancelled" } })
        );
    }

    #[test]
    fn questions_name_the_command_or_the_files() {
        let ask = |tool| question("Antigravity", &permission(tool)).question;
        assert_eq!(
            ask(
                json!({ "kind": "execute", "title": "Run", "rawInput": { "command": "cargo test" } })
            ),
            "Antigravity wants to run `cargo test`. Allow it?"
        );
        assert_eq!(
            ask(json!({ "kind": "edit", "locations": [{ "path": "/w/src/lib.rs" }] })),
            "Antigravity wants to modify /w/src/lib.rs. Allow it?"
        );
        assert_eq!(
            ask(json!({ "kind": "delete" })),
            "Antigravity wants to modify files. Allow it?"
        );
        assert_eq!(
            ask(json!({ "kind": "fetch", "title": "Fetch https://example.com" })),
            "Antigravity wants to use Fetch https://example.com. Allow it?"
        );
        let asked = question("Antigravity", &permission(json!({ "kind": "execute" })));
        assert_eq!(asked.options, ["Yes", "No"]);
    }

    #[test]
    fn orchestrator_allows_mcp_and_reads_but_blocks_edits_and_exec() {
        assert!(orchestrator_allows(&permission(json!({ "kind": "other", "title": "mcp__arbor__start_task" }))));
        assert!(orchestrator_allows(&permission(json!({ "kind": "read" }))));
        assert!(orchestrator_allows(&permission(json!({ "kind": "think" }))));
        assert!(!orchestrator_allows(&permission(json!({ "kind": "edit", "locations": [{ "path": "/w/a.rs" }] }))));
        assert!(!orchestrator_allows(&permission(json!({ "kind": "delete" }))));
        assert!(!orchestrator_allows(&permission(json!({ "kind": "move" }))));
        assert!(!orchestrator_allows(&permission(json!({ "kind": "execute", "rawInput": { "command": "rm -rf /" } }))));
        assert!(!orchestrator_allows(&permission(json!({ "title": "Write", "rawInput": { "file_path": "/w/a.rs", "content": "x" } }))));
    }
}
