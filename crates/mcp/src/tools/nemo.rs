//! Nemo's tools: what the orchestrator can do, and all it can do. None of them edits code.

use std::time::Duration;

use serde::Deserialize;
use serde_json::{Value, json};
use arbor_proto::{AgentAccountsSnapshot, Chat, HarnessId, ReasoningLevel, SessionStatus};
use arbor_rpc::methods;

use super::{
    ActArgs, AnswerArg, ChatKind, CreateChatArgs, ReadChatArgs, RespondArgs, SendArgs, ToolDef, Tools, parse,
};
use super::nemo_bots;
use crate::zeron::{resolve_chat_in, session_for, short};

const STOP_LIMIT: Duration = Duration::from_secs(15);

const LIST_PROJECTS: &str = "list_projects";
const CREATE_PROJECT: &str = "create_project";
const CREATE_DIRECTORY: &str = "create_directory";
const CREATE_GROUP: &str = "create_group";
const LIST_TASKS: &str = "list_tasks";
const READ_TASK: &str = "read_task";
const LIST_AGENTS: &str = "list_agents";
const LIST_MODELS: &str = "list_models";
const START_TASK: &str = "start_task";
const LAUNCH_TEAM: &str = "launch_team";
const MESSAGE_TASK: &str = "message_task";
const SET_TASK_MODEL: &str = "set_task_model";
const CONFIGURE_TASK: &str = "configure_task";
const RENAME_TASK: &str = "rename_task";
const SET_LEAD_BRAIN: &str = "set_lead_brain";
const ANSWER_TASK: &str = "answer_task";
const STOP_TASK: &str = "stop_task";
const CONTINUE_TASK: &str = "continue_task";
const KEEP_TASK: &str = "keep_task";
const DISCARD_TASK: &str = "discard_task";
const PUSH_PROJECT: &str = "push_project";
const SHOW: &str = "show";
const READ_MEMORY: &str = "read_memory";
const REMEMBER: &str = "remember";
const FORGET: &str = "forget";

const ASKED: &str = "Arbor asks the person: this isn't done yet. Tell them in one sentence what waits for them, then end your turn: you're told what they decided.";
const SMALL_TASK_TITLES: [&str; 3] = ["Petites tâches", "Small jobs", "小任务"];
const SMALL_JOB_REUSE_NOTE: &str = "New small job, separate from the ones before. First bring your copy up to date with the project's current branch, without losing work not kept yet.";

pub(super) fn catalog() -> Vec<ToolDef> {
    let task = json!({ "type": "string", "description": "The task's id, or its exact title." });
    let about = json!({ "type": "string", "description": "The project it is about (id or name). Omit it for what holds everywhere: the person's preferences." });
    let mut tools = vec![
        ToolDef {
            name: LIST_PROJECTS,
            description: "The person's projects: id, name and folder.",
            input_schema: json!({ "type": "object", "properties": {} }),
        },
        ToolDef {
            name: CREATE_PROJECT,
            description: "Create a new project folder (with git initialized) or register an existing git folder as a project in Arbor.",
            input_schema: json!({ "type": "object", "properties": {
                "name": { "type": "string", "description": "Name of the new project folder to create (or display name when registering an existing path)." },
                "parent": { "type": "string", "description": "Optional parent folder path where the new project directory should be created." },
                "path": { "type": "string", "description": "Existing git repository folder path to add as a project instead of creating a new one." }
            } }),
        },
        ToolDef {
            name: CREATE_DIRECTORY,
            description: "Create a folder inside a project.",
            input_schema: json!({ "type": "object", "properties": {
                "project": { "type": "string", "description": "The project's id or name (list_projects)." },
                "path": { "type": "string", "description": "Relative folder path to create inside the project." }
            }, "required": ["project", "path"] }),
        },
        ToolDef {
            name: CREATE_GROUP,
            description: "Create a sidebar group to organize tasks or an agent team, and optionally place tasks inside it.",
            input_schema: json!({ "type": "object", "properties": {
                "name": { "type": "string", "description": "Group name shown in the sidebar." },
                "tasks": { "type": "array", "items": { "type": "string" }, "description": "Optional list of task ids or exact titles to assign to this group." }
            }, "required": ["name"] }),
        },
        ToolDef {
            name: LIST_TASKS,
            description: "The tasks in every project, newest first: title, project, agent and state. Tasks the person started are listed too.",
            input_schema: json!({ "type": "object", "properties": {
                "project": { "type": "string", "description": "Only this project's (id or name)." },
                "limit": { "type": "integer", "default": 30 }
            } }),
        },
        ToolDef {
            name: READ_TASK,
            description: "A task's latest messages, and the question it is waiting on, if any.",
            input_schema: json!({ "type": "object", "properties": {
                "task": task,
                "limit": { "type": "integer", "default": 6 }
            }, "required": ["task"] }),
        },
        ToolDef {
            name: LIST_AGENTS,
            description: "The agents that can carry out a task, whether each is ready, and how much of each subscription is left. leftPercent is null when Arbor doesn't know: that isn't full.",
            input_schema: json!({ "type": "object", "properties": {} }),
        },
        ToolDef {
            name: LIST_MODELS,
            description: "List available models and reasoning effort levels for one agent or all available agents.",
            input_schema: json!({ "type": "object", "properties": {
                "agent": { "type": "string", "description": "Optional agent id (list_agents) to filter by." }
            } }),
        },
        ToolDef {
            name: START_TASK,
            description: "Give one piece of work to an agent, in one project. It works in its own copy of the project, in the background: this returns at once and you're told when it ends. For several, call it once each. When the person changes their mind about a task, name it in `replaces`: it is stopped before the new one starts.",
            input_schema: json!({ "type": "object", "properties": {
                "project": { "type": "string", "description": "The project's id or name (list_projects)." },
                "title": { "type": "string", "description": "A few words the person will recognise." },
                "prompt": { "type": "string", "description": "The whole request for the agent, which hasn't seen this conversation: the goal, what matters to the person, and how to tell it is done." },
                "agent": { "type": "string", "description": "An agent's id (list_agents). Omit it unless the person asked for one, or its quota matters." },
                "model": { "type": "string", "description": "Only when the person asked for one." },
                "effort": { "type": "string", "description": "Optional reasoning effort level offered by the model (list_models)." },
                "plan": { "type": "boolean", "description": "Start in plan mode when true." },
                "branch": { "type": "string", "description": "Optional git branch name for the task." },
                "access": { "type": "string", "enum": ["read-only", "supervised", "auto-accept-edits", "auto", "full-access"], "description": "What the agent may do without asking the person. Omit it for the project's own level (list_projects), which is also the widest you can give. read-only: it reads and searches the project, the rest is refused. supervised: it asks before every change and command. auto-accept-edits: it edits the project and asks for the rest. Only when the person wants to be asked; not every agent can." },
                "replaces": { "type": "string", "description": "A task this one takes the place of." },
                "small": { "type": "string", "enum": SMALL_TASK_TITLES, "description": "For a job of a few minutes with nothing to choose, such as adding a line to a document: it goes to the project's shared task of that name instead of a new one." }
            }, "required": ["project", "title", "prompt"] }),
        },
        ToolDef {
            name: LAUNCH_TEAM,
            description: "Launch a coordinated team/army of agents where a leader agent (on a chosen leader agent/model/effort) orchestrates worker sub-agents (on a chosen worker agent/model/effort) inside a new or existing task, optionally organized in a sidebar group.",
            input_schema: json!({ "type": "object", "properties": {
                "project": { "type": "string", "description": "The project's id or name (list_projects)." },
                "title": { "type": "string", "description": "Title for the team leader task (ignored when promoting an existing task)." },
                "prompt": { "type": "string", "description": "Overall mission and acceptance criteria for the team." },
                "task": { "type": "string", "description": "Optional existing task id or title to promote into the team leader instead of creating a new chat." },
                "leader_agent": { "type": "string", "description": "Agent id for the team leader (list_agents)." },
                "leader_model": { "type": "string", "description": "Model id for the team leader (list_models)." },
                "leader_effort": { "type": "string", "description": "Reasoning effort for the team leader." },
                "worker_agent": { "type": "string", "description": "Agent id for the worker sub-agents (list_agents)." },
                "worker_model": { "type": "string", "description": "Model id for the worker sub-agents (list_models)." },
                "worker_effort": { "type": "string", "description": "Reasoning effort for the worker sub-agents." },
                "worker_count": { "type": "integer", "minimum": 1, "maximum": 32, "description": "How many worker sub-agents the leader should spawn when explicit worker roles are not listed." },
                "workers": {
                    "type": "array",
                    "description": "Optional explicit worker roster with names, roles, and assignments for the leader to spawn and coordinate.",
                    "items": {
                        "type": "object",
                        "properties": {
                            "name": { "type": "string" },
                            "role": { "type": "string" },
                            "prompt": { "type": "string" }
                        },
                        "required": ["name", "prompt"]
                    }
                },
                "group": { "type": "string", "description": "Optional sidebar group name to create and place this team into." },
                "access": { "type": "string", "enum": ["read-only", "supervised", "auto-accept-edits", "auto", "full-access"] },
                "branch": { "type": "string", "description": "Optional git branch name for the leader task." }
            }, "required": ["project", "prompt"] }),
        },
        ToolDef {
            name: MESSAGE_TASK,
            description: "Say something more to a task's agent: a correction, or the next step once it has finished. You're told when it ends.",
            input_schema: json!({ "type": "object", "properties": {
                "task": task,
                "text": { "type": "string" }
            }, "required": ["task", "text"] }),
        },
        ToolDef {
            name: SET_TASK_MODEL,
            description: "Change a task's model or reasoning effort on its current agent, keeping its conversation.",
            input_schema: json!({ "type": "object", "properties": {
                "task": task,
                "model": { "type": "string", "description": "A model id offered by the task's current agent." },
                "effort": { "type": "string", "description": "Only when the person asked for one." }
            }, "required": ["task"] }),
        },
        ToolDef {
            name: CONFIGURE_TASK,
            description: "Switch a task's agent/provider, model, reasoning effort, or plan mode in place (keeping its conversation), and optionally send it a prompt right after.",
            input_schema: json!({ "type": "object", "properties": {
                "task": task,
                "agent": { "type": "string", "description": "Target agent/provider id (list_agents). Task must be idle to switch agent." },
                "model": { "type": "string", "description": "Model id offered by the target agent (list_models)." },
                "effort": { "type": "string", "description": "Reasoning effort offered by the model." },
                "plan": { "type": "boolean", "description": "Enable or disable plan mode." },
                "prompt": { "type": "string", "description": "Optional message to send to the task immediately after applying the configuration." }
            }, "required": ["task"] }),
        },
        ToolDef {
            name: RENAME_TASK,
            description: "Rename an existing task.",
            input_schema: json!({ "type": "object", "properties": {
                "task": task,
                "title": { "type": "string", "description": "The new task title." }
            }, "required": ["task", "title"] }),
        },
        ToolDef {
            name: SET_LEAD_BRAIN,
            description: "Change Lead's own orchestrator brain (agent, model, effort) for the next Lead conversation, or reset it to automatic.",
            input_schema: json!({ "type": "object", "properties": {
                "agent": { "type": "string", "description": "Orchestrator agent id (claude-code, codex, or antigravity)." },
                "model": { "type": "string", "description": "Optional model id offered by that agent." },
                "effort": { "type": "string", "description": "Optional reasoning effort." },
                "auto": { "type": "boolean", "description": "Set true to let Arbor pick Lead's brain automatically." }
            } }),
        },
        ToolDef {
            name: ANSWER_TASK,
            description: "Answer the question a task is waiting on (read_task shows it), with what the person said or what you already know from them. When it asks leave to act (options Yes and No), only pass on the yes or no the person just gave you for that task: Arbor checks it was said.",
            input_schema: json!({ "type": "object", "properties": {
                "task": task,
                "answers": { "type": "array", "items": { "type": "object", "properties": {
                    "question_id": { "type": "string" },
                    "labels": { "type": "array", "items": { "type": "string" }, "description": "The options chosen, or free text." }
                }, "required": ["question_id", "labels"] } }
            }, "required": ["task", "answers"] }),
        },
        ToolDef {
            name: STOP_TASK,
            description: "Stop a task's agent. Its work so far stays where it is.",
            input_schema: json!({ "type": "object", "properties": { "task": task }, "required": ["task"] }),
        },
        ToolDef {
            name: CONTINUE_TASK,
            description: "Go on with a task that is paused because its subscription ran out, the way the person chose: now, with another agent that takes over its work and conversation, or once the quota is back. Only after they chose.",
            input_schema: json!({ "type": "object", "properties": {
                "task": task,
                "when": { "type": "string", "enum": ["now", "later", "never"], "description": "later waits for the quota to come back, then goes on by itself; never gives up such a wait." },
                "agent": { "type": "string", "description": "With now: the agent that takes over (list_agents). Omit it to try the same one again." },
                "model": { "type": "string", "description": "Only when the person asked for one." },
                "at": { "type": "string", "description": "With later: when to go on (RFC 3339), only when the person said or Arbor doesn't know when the quota comes back." }
            }, "required": ["task", "when"] }),
        },
        ToolDef {
            name: KEEP_TASK,
            description: "Bring a finished task's work into its project, on the branch the person is on. Arbor asks the person first.",
            input_schema: json!({ "type": "object", "properties": { "task": task }, "required": ["task"] }),
        },
        ToolDef {
            name: DISCARD_TASK,
            description: "Throw a finished task's work away for good. Arbor asks the person first.",
            input_schema: json!({ "type": "object", "properties": { "task": task }, "required": ["task"] }),
        },
        ToolDef {
            name: PUSH_PROJECT,
            description: "Send a project's current branch to its remote (GitHub, for one). Arbor asks the person first.",
            input_schema: json!({ "type": "object", "properties": {
                "project": { "type": "string", "description": "The project's id or name (list_projects)." }
            }, "required": ["project"] }),
        },
        ToolDef {
            name: SHOW,
            description: "Open something for the person: in the right panel (`preview`, `file`, `changes`, `page`), or navigate directly to a task (`task`).",
            input_schema: json!({ "type": "object", "properties": {
                "what": { "type": "string", "enum": ["preview", "file", "changes", "page", "task"] },
                "task": task,
                "path": { "type": "string", "description": "For a file: its path in the task's folder." },
                "line": { "type": "integer", "minimum": 1, "description": "For a file: the line to go to." },
                "title": { "type": "string", "description": "For a page: a short name for its tab." },
                "html": { "type": "string", "description": "For a page: a whole HTML document, readable in a narrow panel, with its styles and scripts inside. It has no network, so no address loads: draw with SVG or canvas, embed images as data URLs. It can't act on Arbor or on files, nor send you anything." }
            }, "required": ["what"] }),
        },
        ToolDef {
            name: READ_MEMORY,
            description: "All you remember, as it is now. You were given it when this conversation began: read it again only when the person says they changed it, or before you forget a line.",
            input_schema: json!({ "type": "object", "properties": {} }),
        },
        ToolDef {
            name: REMEMBER,
            description: "Note one short sentence for later conversations. Passwords and keys are refused.",
            input_schema: json!({ "type": "object", "properties": {
                "text": { "type": "string" },
                "project": about,
                "person_asked": { "type": "boolean", "default": false, "description": "True when the person told you to remember this." }
            }, "required": ["text"] }),
        },
        ToolDef {
            name: FORGET,
            description: "Take one line out of what you remember, given word for word.",
            input_schema: json!({ "type": "object", "properties": {
                "text": { "type": "string" },
                "project": about,
                "person_asked": { "type": "boolean", "default": false, "description": "True when the person told you to forget this." }
            }, "required": ["text"] }),
        },
    ];
    tools.extend(nemo_bots::catalog());
    tools
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct ListTasksArgs {
    project: Option<String>,
    limit: Option<usize>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct ReadTaskArgs {
    task: String,
    limit: Option<usize>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct ListModelsArgs {
    agent: Option<String>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct CreateProjectArgs {
    name: Option<String>,
    parent: Option<String>,
    path: Option<String>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct CreateDirectoryArgs {
    project: String,
    path: String,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct CreateGroupArgs {
    name: String,
    tasks: Option<Vec<String>>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct StartTaskArgs {
    project: String,
    title: String,
    prompt: String,
    agent: Option<String>,
    model: Option<String>,
    effort: Option<String>,
    #[serde(default)]
    plan: bool,
    branch: Option<String>,
    access: Option<String>,
    replaces: Option<String>,
    small: Option<String>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct TeamWorkerArg {
    name: String,
    role: Option<String>,
    prompt: String,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct LaunchTeamArgs {
    project: String,
    title: Option<String>,
    prompt: String,
    task: Option<String>,
    leader_agent: Option<String>,
    leader_model: Option<String>,
    leader_effort: Option<String>,
    worker_agent: Option<String>,
    worker_model: Option<String>,
    worker_effort: Option<String>,
    worker_count: Option<usize>,
    workers: Option<Vec<TeamWorkerArg>>,
    group: Option<String>,
    access: Option<String>,
    branch: Option<String>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct MessageTaskArgs {
    task: String,
    text: String,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct SetTaskModelArgs {
    task: String,
    model: Option<String>,
    effort: Option<String>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct ConfigureTaskArgs {
    task: String,
    agent: Option<String>,
    model: Option<String>,
    effort: Option<String>,
    plan: Option<bool>,
    prompt: Option<String>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RenameTaskArgs {
    task: String,
    title: String,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct SetLeadBrainArgs {
    agent: Option<String>,
    model: Option<String>,
    effort: Option<String>,
    #[serde(default)]
    auto: bool,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct AnswerTaskArgs {
    task: String,
    answers: Vec<AnswerArg>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct ContinueArgs {
    task: String,
    when: String,
    agent: Option<String>,
    model: Option<String>,
    at: Option<String>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct OneTaskArgs {
    task: String,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct ShowArgs {
    what: String,
    task: Option<String>,
    path: Option<String>,
    line: Option<u32>,
    title: Option<String>,
    html: Option<String>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct MemoryArgs {
    text: String,
    project: Option<String>,
    #[serde(default)]
    person_asked: bool,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct PushArgs {
    project: String,
}

/// Whether what the engine answered to a command is that the person is asked first.
fn asked(id: &Value) -> bool {
    id.as_str().is_some_and(|id| id.starts_with(arbor_proto::nemo::ASKED_PREFIX))
}

impl Tools {
    pub(crate) fn is_nemo(&self) -> bool {
        self.zeron
            .origin()
            .chat_id
            .as_deref()
            .is_some_and(arbor_proto::nemo::is_nemo_chat)
    }

    pub(super) async fn nemo_call(&self, name: &str, args: Value) -> Result<Value, String> {
        let args = if args.is_null() { json!({}) } else { args };
        let result = match name {
            LIST_PROJECTS => Box::pin(self.nemo_projects()).await,
            CREATE_PROJECT => Box::pin(self.nemo_create_project(parse(args)?)).await,
            CREATE_DIRECTORY => Box::pin(self.nemo_create_directory(parse(args)?)).await,
            CREATE_GROUP => Box::pin(self.nemo_create_group(parse(args)?)).await,
            LIST_TASKS => Box::pin(self.nemo_tasks(parse(args)?)).await,
            READ_TASK => Box::pin(self.nemo_read(parse(args)?)).await,
            LIST_AGENTS => Box::pin(self.nemo_agents()).await,
            LIST_MODELS => Box::pin(self.nemo_models(parse(args)?)).await,
            START_TASK => Box::pin(self.nemo_start(parse(args)?)).await,
            LAUNCH_TEAM => Box::pin(self.nemo_launch_team(parse(args)?)).await,
            MESSAGE_TASK => Box::pin(self.nemo_message(parse(args)?)).await,
            SET_TASK_MODEL => Box::pin(self.nemo_set_model(parse(args)?)).await,
            CONFIGURE_TASK => Box::pin(self.nemo_configure_task(parse(args)?)).await,
            RENAME_TASK => Box::pin(self.nemo_rename_task(parse(args)?)).await,
            SET_LEAD_BRAIN => Box::pin(self.nemo_set_lead_brain(parse(args)?)).await,
            ANSWER_TASK => Box::pin(self.nemo_answer(parse(args)?)).await,
            STOP_TASK => Box::pin(self.nemo_stop(parse(args)?)).await,
            CONTINUE_TASK => Box::pin(self.nemo_continue(parse(args)?)).await,
            KEEP_TASK => Box::pin(self.nemo_settle(methods::KEEP_TASK, parse(args)?)).await,
            DISCARD_TASK => Box::pin(self.nemo_settle(methods::DISCARD_TASK, parse(args)?)).await,
            PUSH_PROJECT => Box::pin(self.nemo_push(parse(args)?)).await,
            SHOW => Box::pin(self.nemo_show(parse(args)?)).await,
            READ_MEMORY => Box::pin(self.nemo_memory()).await,
            REMEMBER => Box::pin(self.nemo_note(methods::REMEMBER, parse(args)?)).await,
            FORGET => Box::pin(self.nemo_note(methods::FORGET, parse(args)?)).await,
            other if nemo_bots::handles(other) => Box::pin(nemo_bots::call(self, other, args)).await,
            other => return Err(format!("unknown tool: {other}")),
        };
        result.map_err(|e| format!("{e:#}"))
    }

    /// A task by id, id prefix or title: never Nemo's own conversation, nor an agent's subagent.
    async fn task(&self, key: &str) -> anyhow::Result<Chat> {
        let mut chats = self.zeron.chats().await?;
        chats.retain(|c| c.is_top_level() && !c.archived);
        resolve_chat_in(&chats, key.trim()).map_err(|_| {
            anyhow::anyhow!("no single task matches {key:?} (see list_tasks)")
        })
    }

    async fn nemo_projects(&self) -> anyhow::Result<Value> {
        let listed = self.list_projects().await?;
        Ok(json!({
            "projects": listed["projects"].as_array().into_iter().flatten().map(|p| json!({
                "id": p["id"], "name": p["name"], "path": p["path"], "access": p["access"],
            })).collect::<Vec<_>>()
        }))
    }

    async fn nemo_tasks(&self, args: ListTasksArgs) -> anyhow::Result<Value> {
        let (mut chats, spaces, sessions) =
            tokio::try_join!(self.zeron.chats(), self.zeron.spaces(), self.zeron.sessions())?;
        chats.retain(|c| c.is_top_level() && !c.archived);
        if let Some(project) = args.project.as_deref() {
            let space = self.zeron.resolve_space(project).await?;
            chats.retain(|c| c.space_id.as_deref() == Some(space.id.as_str()));
        }
        chats.sort_by_key(|c| std::cmp::Reverse(c.last_message_at.unwrap_or(c.created_at)));
        let total = chats.len();
        let now = chrono::Utc::now();
        Ok(json!({
            "total": total,
            "tasks": chats.iter().take(args.limit.unwrap_or(30).clamp(1, 200)).map(|c| {
                let session = session_for(&sessions, c);
                json!({
                    "id": c.id,
                    "title": c.title,
                    "project": c.space_id.as_deref()
                        .and_then(|id| spaces.iter().find(|s| s.id == id))
                        .map(|s| s.display_name()),
                    "agent": c.config.as_ref().map(|config| config.harness),
                    "state": arbor_proto::view::display_status(c, session.as_ref(), now),
                    "pausedForQuota": session.as_ref().is_some_and(arbor_proto::Session::paused_for_quota),
                    "lastTurn": session.as_ref().and_then(|s| s.last_turn_outcome).map(|o| o.status),
                    "lastMessageAt": c.last_message_at,
                })
            }).collect::<Vec<_>>()
        }))
    }

    async fn nemo_read(&self, args: ReadTaskArgs) -> anyhow::Result<Value> {
        let task = self.task(&args.task).await?;
        self.read_chat(ReadChatArgs {
            chat: task.id,
            limit: Some(args.limit.unwrap_or(6).clamp(1, 40)),
            offset: 0,
            include_reasoning: false,
            include_tools: Some(false),
        })
        .await
    }

    async fn nemo_agents(&self) -> anyhow::Result<Value> {
        let harnesses = self.zeron.harnesses().await?;
        let accounts: AgentAccountsSnapshot = match self.zeron.call(methods::LIST_AGENT_ACCOUNTS, json!({})).await {
            Ok(value) => serde_json::from_value(value).unwrap_or_default(),
            Err(_) => AgentAccountsSnapshot::default(),
        };
        Ok(json!({
            "agents": harnesses.iter().filter(|h| h.available()).map(|h| json!({
                "id": h.id,
                "name": h.name,
                "ready": h.connected(),
                "subscriptions": accounts.accounts.iter().filter(|a| a.harness == h.id).map(|a| json!({
                    "plan": a.plan_label,
                    "inUse": a.active,
                    "leftPercent": left_percent(a),
                    "windows": a.usage_windows.iter().map(|w| json!({
                        "name": w.label,
                        "leftPercent": percent(1.0 - w.used_fraction),
                        "resetsAt": w.resets_at,
                    })).collect::<Vec<_>>(),
                })).collect::<Vec<_>>(),
            })).collect::<Vec<_>>()
        }))
    }

    async fn nemo_start(&self, args: StartTaskArgs) -> anyhow::Result<Value> {
        anyhow::ensure!(!args.prompt.trim().is_empty(), "prompt is empty");
        if let Some(small) = args.small.as_deref() {
            anyhow::ensure!(
                args.replaces.is_none(),
                "start_task can't use `small` with `replaces`: small jobs reuse their project's shared task; use `replaces` only for a normal new task"
            );
            anyhow::ensure!(
                SMALL_TASK_TITLES.contains(&small),
                "small must be one of: {}",
                SMALL_TASK_TITLES.join(", ")
            );
            let space = self.zeron.resolve_space(&args.project).await?;
            let (chats, sessions) = tokio::try_join!(self.zeron.chats(), self.zeron.sessions())?;
            let shared = chats
                .into_iter()
                .filter(|chat| {
                    chat.is_top_level()
                        && !chat.archived
                        && chat.space_id.as_deref() == Some(space.id.as_str())
                        && chat
                            .title
                            .as_deref()
                            .is_some_and(|title| SMALL_TASK_TITLES.contains(&title))
                })
                .filter(|chat| {
                    args.agent.as_deref().is_none_or(|agent| {
                        chat.config
                            .as_ref()
                            .is_some_and(|config| config.harness.as_str() == agent.trim())
                    })
                })
                .filter(|chat| {
                    args.model.as_deref().is_none_or(|model| {
                        chat.config
                            .as_ref()
                            .and_then(|config| config.model.as_deref())
                            == Some(model)
                    })
                })
                .filter(|chat| {
                    args.access.as_deref().is_none_or(|access| {
                        chat.config.as_ref().is_some_and(|config| json!(config.access) == access)
                    })
                })
                .filter(|chat| {
                    let has = chat.config.as_ref().map(|config| config.access).unwrap_or_default();
                    space.access.is_none_or(|level| has.capped_at(level) == has)
                })
                .filter(|chat| {
                    !session_for(&sessions, chat)
                        .is_some_and(|session| session.paused_for_quota())
                })
                .max_by_key(|chat| chat.last_message_at.unwrap_or(chat.created_at));
            if let Some(task) = shared {
                let text = format!(
                    "{}\n{}\n\n{}",
                    args.title.trim(),
                    SMALL_JOB_REUSE_NOTE,
                    args.prompt.trim()
                );
                let sent = self
                    .send_message(
                        SendArgs {
                            chat: task.id.clone(),
                            text,
                            mode: Some("queue".into()),
                            wait: false,
                            wake: Default::default(),
                            peer: true,
                            timeout_secs: None,
                        },
                        0,
                    )
                    .await?;
                let waits = asked(&sent["sent"]["id"]);
                return Ok(json!({
                    "task": task.id,
                    "title": task.title,
                    "project": space.display_name(),
                    "agent": task.config.as_ref().map(|config| config.harness),
                    "access": task.config.as_ref().map(|config| config.access),
                    "state": if waits { "waits for the person" } else { "working" },
                    "stopped": null,
                    "warning": null,
                    "note": if waits { ASKED } else { "Under way. Tell the person in one sentence, then end your turn: you're told when it ends." },
                    "reused": true,
                }));
            }
        }
        let replaces = match args.replaces.as_deref().map(str::trim).filter(|r| !r.is_empty()) {
            Some(key) => Some(self.task(key).await?),
            None => None,
        };
        let replaced = replaces.as_ref().map(|c| c.id.clone());
        let title = args.small.unwrap_or(args.title);
        let created = self
            .create_chat(
                CreateChatArgs {
                    kind: Some(ChatKind::Chat),
                    project: Some(args.project),
                    harness: args.agent,
                    model: args.model,
                    reasoning: args.effort,
                    plan: args.plan,
                    branch: args.branch,
                    title: Some(title),
                    prompt: Some(args.prompt),
                    access: args.access,
                    replaces,
                    ..Default::default()
                },
                0,
            )
            .await?;
        let waits = asked(&created["sent"]["id"]);
        Ok(json!({
            "task": created["chatId"],
            "title": created["title"],
            "project": created["project"]["name"],
            "agent": created["harness"],
            "access": created["access"],
            "state": if waits { "waits for the person" } else { "working" },
            "accessCapped": created["accessCapped"],
            "stopped": replaced,
            "warning": created["warning"],
            "note": if waits { ASKED } else { "Under way. Tell the person in one sentence, then end your turn: you're told when it ends." },
            "reused": false,
        }))
    }

    async fn nemo_message(&self, args: MessageTaskArgs) -> anyhow::Result<Value> {
        let task = self.task(&args.task).await?;
        let sent = self
            .send_message(
                SendArgs {
                    chat: task.id.clone(),
                    text: args.text,
                    mode: None,
                    wait: false,
                    wake: Default::default(),
                    peer: true,
                    timeout_secs: None,
                },
                0,
            )
            .await?;
        if asked(&sent["sent"]["id"]) {
            return Ok(json!({ "task": task.id, "title": task.title, "delivery": "waits for the person", "note": ASKED }));
        }
        Ok(json!({ "task": task.id, "title": task.title, "delivery": sent["sent"]["delivery"] }))
    }

    async fn nemo_set_model(&self, args: SetTaskModelArgs) -> anyhow::Result<Value> {
        let task = self.task(&args.task).await?;
        let current = task.config.clone().ok_or_else(|| {
            anyhow::anyhow!(
                "task {:?} has no agent or model to change",
                task.title.as_deref().unwrap_or(&task.id)
            )
        })?;
        let harness = current.harness;
        let models = self.zeron.models(harness).await?;
        let asked_model = args
            .model
            .as_deref()
            .map(str::trim)
            .filter(|m| !m.is_empty());
        let requested_effort = args
            .effort
            .as_deref()
            .map(str::trim)
            .filter(|effort| !effort.is_empty());
        anyhow::ensure!(
            asked_model.is_some() || requested_effort.is_some(),
            "specify model or effort"
        );
        let model = match asked_model {
            Some(asked_model) => {
                if let Some(model) = models.iter().find(|m| m.id == asked_model) {
                    Some(model)
                } else if let Some((prefix, _)) = asked_model.split_once('/')
                    && let Some(agent) = HarnessId::from_slug(prefix)
                    && agent != harness
                {
                    anyhow::bail!(
                        "model {asked_model:?} belongs to {}, but this task runs on {}. set_task_model keeps a task on its agent: use configure_task or continue_task to switch this task's agent, or start_task for a new task",
                        agent.as_str(),
                        harness.as_str()
                    )
                } else {
                    let candidate = asked_model
                        .split_once('/')
                        .and_then(|(prefix, rest)| (prefix == harness.as_str()).then_some(rest))
                        .unwrap_or(asked_model);
                    Some(models.iter().find(|m| m.id == candidate).ok_or_else(|| {
                        let available = models
                            .iter()
                            .map(|m| m.id.as_str())
                            .collect::<Vec<_>>()
                            .join(", ");
                        anyhow::anyhow!(
                            "model {asked_model:?} is not offered by {}; available: {}. If it belongs to another agent, use configure_task or continue_task to switch this task's agent or start_task for a new task",
                            harness.as_str(),
                            if available.is_empty() { "none" } else { &available }
                        )
                    })?)
                }
            }
            None => current
                .model
                .as_deref()
                .and_then(|id| models.iter().find(|m| m.id == id)),
        };
        let effort = match requested_effort {
            Some(word) => {
                let target_model = model.ok_or_else(|| {
                    anyhow::anyhow!("specify model to validate effort {word:?}")
                })?;
                Some(
                    target_model
                        .reasoning_levels
                        .iter()
                        .copied()
                        .find(|level| reasoning_word(*level).as_str() == word)
                        .ok_or_else(|| {
                            let available = target_model
                                .reasoning_levels
                                .iter()
                                .map(|level| reasoning_word(*level))
                                .collect::<Vec<_>>()
                                .join(", ");
                            anyhow::anyhow!(
                                "model {:?} has no effort {word:?}; available: {}",
                                target_model.id,
                                if available.is_empty() { "none" } else { &available }
                            )
                        })?,
                )
            }
            None => None,
        };

        let mut config = current.clone();
        let model_changed = model.is_some_and(|m| current.model.as_deref() != Some(m.id.as_str()));
        if let Some(m) = model {
            config.model = Some(m.id.clone());
        }
        if let Some(level) = effort {
            config.reasoning = Some(level);
            config.unrecognized_reasoning = None;
        } else if model_changed
            && let Some(m) = model
        {
            if config
                .reasoning
                .is_some_and(|level| !m.reasoning_levels.contains(&level))
            {
                config.reasoning = None;
            }
            config.unrecognized_reasoning = None;
        }
        let model_id = config.model.clone();
        let changed_effort = config.reasoning;
        if config == current {
            let note = if config.reasoning.is_some() {
                "That task already uses that model and effort."
            } else {
                "That task already uses that model."
            };
            return Ok(json!({
                "task": task.id,
                "title": task.title,
                "model": model_id,
                "effort": changed_effort,
                "changed": false,
                "note": note,
            }));
        }

        let sessions = self.zeron.sessions().await?;
        let working = session_for(&sessions, &task).is_some_and(|s| s.status == SessionStatus::Working);
        let said = self
            .zeron
            .mutate(json!({
                "op": "setChatConfig",
                "chatId": task.id,
                "config": config,
            }))
            .await?;
        if asked(&said["commandId"]) {
            return Ok(json!({
                "task": task.id,
                "title": task.title,
                "model": model_id,
                "effort": changed_effort,
                "changed": false,
                "note": ASKED,
            }));
        }
        Ok(json!({
            "task": task.id,
            "title": task.title,
            "model": model_id,
            "effort": changed_effort,
            "changed": true,
            "note": if working {
                "The task is working: the change applies to its next message."
            } else {
                "The task's next message will use it."
            },
        }))
    }

    async fn resolve_model_and_effort(
        &self,
        harness: HarnessId,
        asked_model: Option<&str>,
        asked_effort: Option<&str>,
    ) -> anyhow::Result<(Option<String>, Option<ReasoningLevel>)> {
        let asked_model = asked_model.map(str::trim).filter(|m| !m.is_empty());
        let asked_effort = asked_effort.map(str::trim).filter(|e| !e.is_empty());
        if asked_model.is_none() && asked_effort.is_none() {
            return Ok((None, None));
        }
        let models = self.zeron.models(harness).await?;
        let chosen = match asked_model {
            Some(raw) => {
                let candidate = raw
                    .split_once('/')
                    .and_then(|(prefix, rest)| (prefix == harness.as_str()).then_some(rest))
                    .unwrap_or(raw);
                Some(models.iter().find(|m| m.id == candidate).ok_or_else(|| {
                    let available = models
                        .iter()
                        .map(|m| m.id.as_str())
                        .collect::<Vec<_>>()
                        .join(", ");
                    anyhow::anyhow!(
                        "model {raw:?} is not offered by {}; available: {}",
                        harness.as_str(),
                        if available.is_empty() { "none" } else { &available }
                    )
                })?)
            }
            None => None,
        };
        let effort = match asked_effort {
            Some(word) => {
                if let Some(m) = chosen {
                    Some(
                        m.reasoning_levels
                            .iter()
                            .copied()
                            .find(|level| reasoning_word(*level).as_str() == word)
                            .ok_or_else(|| {
                                let available = m
                                    .reasoning_levels
                                    .iter()
                                    .map(|level| reasoning_word(*level))
                                    .collect::<Vec<_>>()
                                    .join(", ");
                                anyhow::anyhow!(
                                    "model {:?} has no effort {word:?}; available: {}",
                                    m.id,
                                    if available.is_empty() { "none" } else { &available }
                                )
                            })?,
                    )
                } else {
                    Some(
                        serde_json::from_value::<ReasoningLevel>(json!(word))
                            .map_err(|_| anyhow::anyhow!("unknown reasoning effort {word:?}"))?,
                    )
                }
            }
            None => None,
        };
        Ok((chosen.map(|m| m.id.clone()), effort))
    }

    async fn nemo_models(&self, args: ListModelsArgs) -> anyhow::Result<Value> {
        let harnesses = match args.agent.as_deref().map(str::trim).filter(|a| !a.is_empty()) {
            Some(slug) => {
                let id = HarnessId::from_slug(slug)
                    .ok_or_else(|| anyhow::anyhow!("unknown agent {slug:?} (see list_agents)"))?;
                vec![id]
            }
            None => self
                .zeron
                .harnesses()
                .await?
                .into_iter()
                .filter(|h| h.available())
                .map(|h| h.id)
                .collect(),
        };
        let mut out = Vec::new();
        for harness in harnesses {
            let models = self.zeron.models(harness).await.unwrap_or_default();
            out.push(json!({
                "agent": harness,
                "models": models.iter().map(|m| json!({
                    "id": m.id,
                    "name": m.label,
                    "efforts": m.reasoning_levels.iter().map(|l| reasoning_word(*l)).collect::<Vec<_>>(),
                    "default": m.default,
                })).collect::<Vec<_>>(),
            }));
        }
        Ok(json!({ "agents": out }))
    }

    async fn nemo_configure_task(&self, args: ConfigureTaskArgs) -> anyhow::Result<Value> {
        let task = self.task(&args.task).await?;
        let current = task.config.clone().ok_or_else(|| {
            anyhow::anyhow!(
                "task {:?} has no agent or model configuration",
                task.title.as_deref().unwrap_or(&task.id)
            )
        })?;
        let explicit_agent = args.agent.as_deref().map(str::trim).filter(|a| !a.is_empty());
        let model_prefix_agent = args
            .model
            .as_deref()
            .and_then(|m| m.trim().split_once('/'))
            .and_then(|(prefix, _)| HarnessId::from_slug(prefix));
        let harness = match explicit_agent {
            Some(slug) => HarnessId::from_slug(slug)
                .ok_or_else(|| anyhow::anyhow!("unknown agent {slug:?} (see list_agents)"))?,
            None => model_prefix_agent.unwrap_or(current.harness),
        };
        let (resolved_model, resolved_effort) = self
            .resolve_model_and_effort(harness, args.model.as_deref(), args.effort.as_deref())
            .await?;

        let mut config = current.clone();
        let harness_changed = harness != current.harness;
        config.harness = harness;
        if let Some(model_id) = resolved_model {
            config.model = Some(model_id);
        } else if harness_changed {
            config.model = None;
        }
        if let Some(level) = resolved_effort {
            config.reasoning = Some(level);
            config.unrecognized_reasoning = None;
        } else if harness_changed {
            config.reasoning = None;
            config.unrecognized_reasoning = None;
        }
        if let Some(plan) = args.plan {
            config.plan = plan;
        }

        let mut changed = false;
        if config != current {
            let said = self
                .zeron
                .mutate(json!({
                    "op": "setChatConfig",
                    "chatId": task.id,
                    "config": config,
                }))
                .await?;
            if asked(&said["commandId"]) {
                return Ok(json!({
                    "task": task.id,
                    "title": task.title,
                    "agent": config.harness,
                    "model": config.model,
                    "effort": config.reasoning,
                    "plan": config.plan,
                    "changed": false,
                    "note": ASKED,
                }));
            }
            changed = true;
        }

        let mut delivery = Value::Null;
        if let Some(prompt) = args.prompt.filter(|p| !p.trim().is_empty()) {
            let sent = self
                .send_message(
                    SendArgs {
                        chat: task.id.clone(),
                        text: prompt,
                        mode: None,
                        wait: false,
                        wake: Default::default(),
                        peer: true,
                        timeout_secs: None,
                    },
                    0,
                )
                .await?;
            if asked(&sent["sent"]["id"]) {
                return Ok(json!({
                    "task": task.id,
                    "title": task.title,
                    "agent": config.harness,
                    "model": config.model,
                    "effort": config.reasoning,
                    "plan": config.plan,
                    "changed": changed,
                    "delivery": "waits for the person",
                    "note": ASKED,
                }));
            }
            delivery = sent["sent"]["delivery"].clone();
        }

        Ok(json!({
            "task": task.id,
            "title": task.title,
            "agent": config.harness,
            "model": config.model,
            "effort": config.reasoning,
            "plan": config.plan,
            "changed": changed,
            "delivery": delivery,
        }))
    }

    async fn nemo_create_project(&self, args: CreateProjectArgs) -> anyhow::Result<Value> {
        let existing_path = args.path.as_deref().map(str::trim).filter(|p| !p.is_empty());
        let name = args.name.as_deref().map(str::trim).filter(|n| !n.is_empty());
        anyhow::ensure!(
            existing_path.is_some() || name.is_some(),
            "give either `name` (to create a new project folder) or `path` (to add an existing git folder)"
        );
        let repo = if let Some(path) = existing_path {
            self.zeron.call(methods::ADD_REPO, json!({ "path": path })).await?
        } else {
            self.zeron
                .call(
                    methods::CREATE_REPO,
                    json!({
                        "name": name.unwrap(),
                        "parent": args.parent.as_deref().map(str::trim).filter(|p| !p.is_empty()),
                    }),
                )
                .await?
        };
        let repo_path = repo["path"]
            .as_str()
            .ok_or_else(|| anyhow::anyhow!("engine returned no project path"))?
            .to_owned();
        let display = name
            .or_else(|| repo["name"].as_str())
            .map(str::to_owned);
        let spaces = self.zeron.spaces().await?;
        if let Some(existing) = spaces.iter().find(|s| s.path == repo_path) {
            return Ok(json!({
                "id": existing.id,
                "name": existing.display_name(),
                "path": existing.path,
                "created": false,
            }));
        }
        let space_id = uuid::Uuid::new_v4().to_string();
        let device_id = self.zeron.local_device_id().await?;
        self.zeron
            .mutate(json!({
                "op": "createSpace",
                "spaceId": space_id,
                "deviceId": device_id,
                "path": repo_path,
                "name": display,
                "gitDetected": true,
            }))
            .await?;
        Ok(json!({
            "id": space_id,
            "name": display.unwrap_or_else(|| repo_path.clone()),
            "path": repo_path,
            "created": true,
        }))
    }

    async fn nemo_create_directory(&self, args: CreateDirectoryArgs) -> anyhow::Result<Value> {
        let raw = args.path.trim().trim_matches('/');
        anyhow::ensure!(!raw.is_empty(), "directory path is empty");
        let segments: Vec<&str> = raw.split('/').filter(|s| !s.is_empty()).collect();
        anyhow::ensure!(
            !segments.is_empty() && segments.iter().all(|s| *s != "." && *s != ".."),
            "invalid relative directory path {raw:?}"
        );
        let space = self.zeron.resolve_space(&args.project).await?;
        let listed = self
            .zeron
            .call(
                methods::LIST_WORKSPACE_DIRECTORY,
                json!({ "spaceId": space.id, "directory": "" }),
            )
            .await?;
        let mut checkout_id = listed["checkoutId"]
            .as_str()
            .filter(|id| !id.is_empty())
            .ok_or_else(|| anyhow::anyhow!("project {:?} has no active checkout", space.display_name()))?
            .to_owned();
        let mut current = String::new();
        let mut last_outcome = Value::Null;
        for segment in &segments {
            if !current.is_empty() {
                current.push('/');
            }
            current.push_str(segment);
            let outcome = self
                .zeron
                .call(
                    methods::CREATE_WORKSPACE_ENTRY,
                    json!({
                        "spaceId": space.id,
                        "operationId": uuid::Uuid::new_v4().to_string(),
                        "expectedCheckoutId": checkout_id,
                        "path": current,
                        "kind": "directory",
                    }),
                )
                .await?;
            if let Some(next_id) = outcome["checkoutId"].as_str().filter(|id| !id.is_empty()) {
                checkout_id = next_id.to_owned();
            }
            if outcome["status"] == "rejected" && outcome["reason"] != "alreadyExists" {
                anyhow::bail!(
                    "could not create folder {:?}: {}",
                    current,
                    outcome["message"].as_str().unwrap_or("rejected")
                );
            }
            last_outcome = outcome;
        }
        Ok(json!({
            "project": space.display_name(),
            "path": current,
            "outcome": last_outcome,
        }))
    }

    async fn assign_group(&self, name: &str, session_ids: &[String]) -> anyhow::Result<String> {
        let section_id = format!("sec-{}", uuid::Uuid::new_v4());
        let create = arbor_proto::SidebarPinChange::Section {
            change: arbor_proto::SidebarSectionChange::Create {
                id: section_id.clone(),
                name: name.to_owned(),
            },
        };
        self.zeron
            .mutate(json!({ "op": "changeSidebarPin", "change": create }))
            .await?;
        for session_id in session_ids {
            let assign = arbor_proto::SidebarPinChange::Section {
                change: arbor_proto::SidebarSectionChange::Assign {
                    session_id: session_id.clone(),
                    section_id: Some(section_id.clone()),
                    after: None,
                    before: None,
                },
            };
            self.zeron
                .mutate(json!({ "op": "changeSidebarPin", "change": assign }))
                .await?;
        }
        Ok(section_id)
    }

    async fn nemo_create_group(&self, args: CreateGroupArgs) -> anyhow::Result<Value> {
        let name = args.name.trim();
        anyhow::ensure!(!name.is_empty(), "group name is empty");
        let mut assigned = Vec::new();
        for key in args.tasks.unwrap_or_default() {
            let task = self.task(&key).await?;
            assigned.push(task.id);
        }
        let section_id = self.assign_group(name, &assigned).await?;
        Ok(json!({
            "groupId": section_id,
            "name": name,
            "tasks": assigned,
        }))
    }

    async fn nemo_rename_task(&self, args: RenameTaskArgs) -> anyhow::Result<Value> {
        let title = args.title.trim();
        anyhow::ensure!(!title.is_empty(), "title is empty");
        let task = self.task(&args.task).await?;
        let said = self
            .zeron
            .mutate(json!({
                "op": "renameChat",
                "chatId": task.id,
                "title": title,
            }))
            .await?;
        if asked(&said["commandId"]) {
            return Ok(json!({
                "task": task.id,
                "title": title,
                "renamed": false,
                "note": ASKED,
            }));
        }
        Ok(json!({
            "task": task.id,
            "title": title,
            "renamed": true,
        }))
    }

    async fn nemo_set_lead_brain(&self, args: SetLeadBrainArgs) -> anyhow::Result<Value> {
        let brain = if args.auto || (args.agent.is_none() && args.model.is_none() && args.effort.is_none()) {
            None
        } else {
            let slug = args
                .agent
                .as_deref()
                .map(str::trim)
                .filter(|a| !a.is_empty())
                .ok_or_else(|| {
                    anyhow::anyhow!("specify `agent` (claude-code, codex, or antigravity) or `auto: true`")
                })?;
            let harness = HarnessId::from_slug(slug)
                .ok_or_else(|| anyhow::anyhow!("unknown agent {slug:?}"))?;
            anyhow::ensure!(
                arbor_proto::nemo::can_be_brain(harness),
                "Lead's brain runs on claude-code, codex, or antigravity"
            );
            let (model, reasoning) = self
                .resolve_model_and_effort(harness, args.model.as_deref(), args.effort.as_deref())
                .await?;
            Some(arbor_proto::nemo::Brain {
                harness,
                model,
                reasoning,
                fast: false,
            })
        };
        let settings = self
            .zeron
            .call(methods::SET_NEMO_BRAIN, json!({ "brain": brain }))
            .await?;
        Ok(json!({
            "brain": settings,
            "note": "Applied for Lead's next conversation.",
        }))
    }

    async fn nemo_launch_team(&self, args: LaunchTeamArgs) -> anyhow::Result<Value> {
        anyhow::ensure!(!args.prompt.trim().is_empty(), "prompt is empty");
        // Validate worker agent/model/effort upfront if specified.
        let worker_harness = match args.worker_agent.as_deref().map(str::trim).filter(|a| !a.is_empty()) {
            Some(slug) => Some(
                HarnessId::from_slug(slug)
                    .ok_or_else(|| anyhow::anyhow!("unknown worker_agent {slug:?} (see list_agents)"))?,
            ),
            None => args
                .worker_model
                .as_deref()
                .and_then(|m| m.trim().split_once('/'))
                .and_then(|(prefix, _)| HarnessId::from_slug(prefix)),
        };
        let (worker_model, worker_effort) = if let Some(wh) = worker_harness {
            self.resolve_model_and_effort(wh, args.worker_model.as_deref(), args.worker_effort.as_deref())
                .await?
        } else {
            (
                args.worker_model.as_deref().map(str::trim).filter(|m| !m.is_empty()).map(str::to_owned),
                args.worker_effort
                    .as_deref()
                    .map(str::trim)
                    .filter(|e| !e.is_empty())
                    .map(|e| serde_json::from_value::<ReasoningLevel>(json!(e)))
                    .transpose()
                    .map_err(|_| anyhow::anyhow!("unknown worker_effort"))?,
            )
        };

        let mut directive = String::new();
        directive.push_str(
            "You are the Lead Orchestrator for this team. Do NOT implement all the work alone: \
             orchestrate worker sub-agents using `create_chats` (or `create_chat` with `kind: \"subagent\"`, `wake: \"all\"`), \
             coordinate their progress, verify/review their outputs, and report back once the whole team's work is complete.\n\n",
        );
        directive.push_str("Worker configuration for every sub-agent you spawn:\n");
        if let Some(wh) = worker_harness {
            directive.push_str(&format!("- harness: `{}`\n", wh.as_str()));
        }
        if let Some(wm) = &worker_model {
            directive.push_str(&format!("- model: `{wm}`\n"));
        }
        if let Some(we) = worker_effort {
            directive.push_str(&format!("- reasoning: `{}`\n", reasoning_word(we)));
        }
        if let Some(workers) = &args.workers
            && !workers.is_empty()
        {
            directive.push_str(&format!("- count: {}\n\nAssigned worker roster:\n", workers.len()));
            for (idx, w) in workers.iter().enumerate() {
                let role = w.role.as_deref().map(str::trim).filter(|r| !r.is_empty());
                match role {
                    Some(role) => directive.push_str(&format!("{}. **{}** ({role}): {}\n", idx + 1, w.name.trim(), w.prompt.trim())),
                    None => directive.push_str(&format!("{}. **{}**: {}\n", idx + 1, w.name.trim(), w.prompt.trim())),
                }
            }
        } else {
            let count = args.worker_count.unwrap_or(3).clamp(1, 32);
            directive.push_str(&format!("- count: {count} parallel worker sub-agents\n"));
        }
        directive.push_str("\nMission:\n");
        directive.push_str(args.prompt.trim());

        let (leader_id, leader_title, leader_agent_out, leader_model_out, waits) =
            if let Some(existing_key) = args.task.as_deref().map(str::trim).filter(|t| !t.is_empty()) {
                let configured = Box::pin(self.nemo_configure_task(ConfigureTaskArgs {
                    task: existing_key.to_owned(),
                    agent: args.leader_agent.clone(),
                    model: args.leader_model.clone(),
                    effort: args.leader_effort.clone(),
                    plan: None,
                    prompt: Some(directive),
                }))
                .await?;
                let id = configured["task"].as_str().unwrap_or_default().to_owned();
                let title = configured["title"].as_str().unwrap_or_default().to_owned();
                let waits = configured["delivery"].as_str() == Some("waits for the person")
                    || configured["note"].as_str() == Some(ASKED);
                (
                    id,
                    title,
                    configured["agent"].clone(),
                    configured["model"].clone(),
                    waits,
                )
            } else {
                let title = args
                    .title
                    .as_deref()
                    .map(str::trim)
                    .filter(|t| !t.is_empty())
                    .unwrap_or("Agent team")
                    .to_owned();
                let created = self
                    .create_chat(
                        CreateChatArgs {
                            kind: Some(ChatKind::Chat),
                            project: Some(args.project),
                            harness: args.leader_agent,
                            model: args.leader_model,
                            reasoning: args.leader_effort,
                            branch: args.branch,
                            title: Some(title.clone()),
                            prompt: Some(directive),
                            access: args.access,
                            ..Default::default()
                        },
                        0,
                    )
                    .await?;
                let id = created["chatId"].as_str().unwrap_or_default().to_owned();
                let waits = asked(&created["sent"]["id"]);
                (
                    id,
                    title,
                    created["harness"].clone(),
                    created["model"].clone(),
                    waits,
                )
            };

        let group_id = if let Some(group_name) = args.group.as_deref().map(str::trim).filter(|g| !g.is_empty()) {
            Some(self.assign_group(group_name, std::slice::from_ref(&leader_id)).await?)
        } else {
            None
        };

        Ok(json!({
            "task": leader_id,
            "title": leader_title,
            "leaderAgent": leader_agent_out,
            "leaderModel": leader_model_out,
            "workerAgent": worker_harness,
            "workerModel": worker_model,
            "workerEffort": worker_effort,
            "groupId": group_id,
            "state": if waits { "waits for the person" } else { "working" },
            "note": if waits { ASKED } else { "Team leader launched and coordinating workers. Tell the person in one sentence, then end your turn." },
        }))
    }

    async fn nemo_answer(&self, args: AnswerTaskArgs) -> anyhow::Result<Value> {
        let task = self.task(&args.task).await?;
        let sent = self
            .respond_to_input(RespondArgs {
                chat: task.id.clone(),
                request_id: None,
                answers: args.answers,
                peer: true,
            })
            .await?;
        if asked(&sent["commandId"]) {
            return Ok(json!({ "task": task.id, "title": task.title, "answered": false, "note": ASKED }));
        }
        Ok(json!({ "task": task.id, "title": task.title, "answered": true }))
    }

    async fn nemo_stop(&self, args: OneTaskArgs) -> anyhow::Result<Value> {
        let task = self.task(&args.task).await?;
        self.stop_and_wait(&task).await?;
        Ok(json!({ "task": task.id, "title": task.title, "stopped": true }))
    }

    async fn nemo_continue(&self, args: ContinueArgs) -> anyhow::Result<Value> {
        let task = self.task(&args.task).await?;
        let said = self
            .zeron
            .call(
                methods::CONTINUE_TASK,
                json!({ "chatId": task.id, "when": args.when, "harness": args.agent, "model": args.model, "at": args.at }),
            )
            .await?;
        if asked(&said["commandId"]) {
            return Ok(json!({ "task": task.id, "title": task.title, "done": false, "note": ASKED }));
        }
        Ok(json!({
            "task": task.id,
            "title": task.title,
            "state": match args.when.as_str() {
                "now" => "working",
                "later" => "waits for its quota",
                _ => "paused",
            },
            "goesOnAt": said["waitsUntil"],
        }))
    }

    async fn nemo_settle(&self, method: &str, args: OneTaskArgs) -> anyhow::Result<Value> {
        let task = self.task(&args.task).await?;
        self.zeron.call(method, json!({ "chatId": task.id })).await?;
        Ok(json!({ "task": task.id, "title": task.title, "done": false, "note": ASKED }))
    }

    async fn nemo_show(&self, args: ShowArgs) -> anyhow::Result<Value> {
        let task = match args.task.as_deref().map(str::trim).filter(|t| !t.is_empty()) {
            Some(key) => Some(self.task(key).await?),
            None => None,
        };
        let params = json!({
            "what": args.what,
            "chatId": task.as_ref().map(|t| &t.id),
            "path": args.path,
            "line": args.line,
            "title": args.title,
            "html": args.html,
        });
        self.zeron.call(methods::SHOW_PERSON, params).await?;
        Ok(json!({ "shown": args.what, "task": task.map(|t| t.title) }))
    }

    async fn nemo_memory(&self) -> anyhow::Result<Value> {
        let files = self.zeron.call(methods::NEMO_MEMORY, json!({})).await?;
        Ok(json!({
            "memory": files.as_array().into_iter().flatten().map(|f| json!({
                "about": f["name"], "project": f["project"], "text": f["text"],
            })).collect::<Vec<_>>()
        }))
    }

    async fn nemo_note(&self, method: &str, args: MemoryArgs) -> anyhow::Result<Value> {
        let project = match args.project.as_deref().map(str::trim).filter(|p| !p.is_empty()) {
            Some(key) => Some(self.zeron.resolve_space(key).await?),
            None => None,
        };
        let params = json!({
            "projectId": project.as_ref().map(|p| &p.id),
            "text": args.text,
            "personAsked": args.person_asked,
        });
        let done = self.zeron.call(method, params).await?;
        Ok(json!({ "about": project.map_or("the person's preferences".into(), |p| p.display_name().to_owned()), "changed": done["changed"] }))
    }

    async fn nemo_push(&self, args: PushArgs) -> anyhow::Result<Value> {
        let project = self.zeron.resolve_space(&args.project).await?;
        self.zeron.call(methods::PUSH_PROJECT, json!({ "projectId": project.id })).await?;
        Ok(json!({ "project": project.display_name(), "done": false, "note": ASKED }))
    }

    /// Stops a task and returns once its agent has let go, so that what takes its place never runs beside it.
    pub(super) async fn stop_and_wait(&self, task: &Chat) -> anyhow::Result<()> {
        let sent = self.interrupt_chat(ActArgs { chat: task.id.clone(), peer: true }).await?;
        anyhow::ensure!(
            !asked(&sent["commandId"]),
            "the person started that task, so Arbor asks them whether to stop it: tell them so and end your turn. You're \
             told what they decided; only then start anything in its place"
        );
        let deadline = tokio::time::Instant::now() + STOP_LIMIT;
        loop {
            let sessions = self.zeron.sessions().await?;
            let busy = session_for(&sessions, task)
                .is_some_and(|s| matches!(s.status, SessionStatus::Working | SessionStatus::AwaitingInput));
            if !busy {
                return Ok(());
            }
            anyhow::ensure!(
                tokio::time::Instant::now() < deadline,
                "task {} didn't stop in time, so nothing else was started",
                short(&task.id)
            );
            tokio::time::sleep(Duration::from_millis(100)).await;
        }
    }
}

fn percent(fraction: f32) -> i64 {
    (f64::from(fraction).clamp(0.0, 1.0) * 100.0).round() as i64
}

/// What is left of a subscription: its tightest window. None when no window is known.
fn left_percent(account: &arbor_proto::AgentAccount) -> Option<i64> {
    account.left_fraction().map(percent)
}

fn reasoning_word(level: ReasoningLevel) -> String {
    serde_json::to_value(level)
        .ok()
        .and_then(|value| value.as_str().map(str::to_owned))
        .unwrap_or_default()
}
