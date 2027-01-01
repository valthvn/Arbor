//! Opening Lead's conversation, and choosing the brain of the next one.

use super::*;
use arbor_proto::lead::{Brain, BrainSettings, CHAT_PREFIX, CHAT_TITLE, LeadChat, Showing, can_be_brain};
use arbor_proto::{Chat};

#[derive(Debug, Default, serde::Deserialize)]
#[serde(default, rename_all = "camelCase")]
struct OpenParams {
    /// Leave the current conversation and start another, on the brain chosen by then.
    fresh: bool,
    /// The person is about to speak: the brain is started, so that their first words don't wait for it.
    speaking: bool,
}

#[derive(Debug, serde::Deserialize)]
#[serde(rename_all = "camelCase")]
struct ChooseParams {
    brain: Option<Brain>,
}

#[derive(Debug, serde::Deserialize)]
struct LanguageParams {
    language: Option<String>,
}

#[derive(Debug, Default, serde::Deserialize)]
#[serde(default, rename_all = "camelCase")]
struct MemoryParams {
    /// None for the person's preferences.
    project_id: Option<String>,
    text: String,
    person_asked: bool,
}

#[derive(Debug, serde::Deserialize)]
#[serde(rename_all = "camelCase")]
struct ShowParams {
    what: Showing,
    chat_id: Option<String>,
    path: Option<String>,
    line: Option<u32>,
    title: Option<String>,
    html: Option<String>,
}

#[derive(Deserialize)]
#[serde(rename_all = "camelCase")]
struct TellsParams {
    chat_ids: Vec<String>,
}

fn failed(error: impl std::fmt::Display) -> RpcError {
    RpcError::Failed(error.to_string())
}

fn fast_in(options: &serde_json::Map<String, serde_json::Value>) -> bool {
    options.get("fastMode").and_then(|v| v.as_str()) == Some("on")
        || options.get("fast_mode").and_then(|v| v.as_str()) == Some("on")
        || options.get("fast").and_then(|v| v.as_str()) == Some("true")
        || options.get("serviceTier").and_then(|v| v.as_str()) == Some("fast")
        || options.get("speed").and_then(|v| v.as_str()) == Some("fast")
}

fn config_of(brain: &Brain) -> ChatConfig {
    let mut model_options = serde_json::Map::new();
    if brain.fast {
        match brain.harness {
            HarnessId::ClaudeCode => {
                model_options.insert("fastMode".into(), serde_json::json!("on"));
            }
            HarnessId::Codex => {
                model_options.insert("serviceTier".into(), serde_json::json!("fast"));
            }
            _ => {
                model_options.insert("speed".into(), serde_json::json!("fast"));
            }
        }
    }
    ChatConfig {
        harness: brain.harness,
        model: brain.model.clone(),
        reasoning: brain.reasoning,
        unrecognized_reasoning: None,
        model_options,
        access: Default::default(),
        plan: false,
    }
}

fn brain_of(chat: &Chat) -> Option<Brain> {
    chat.config.as_ref().map(|c| Brain {
        harness: c.harness,
        model: c.model.clone(),
        reasoning: c.reasoning,
        fast: fast_in(&c.model_options),
    })
}

impl EngineRpc {
    pub(super) async fn lead(&self, method: &str, params: serde_json::Value) -> Result<RpcReply, RpcError> {
        match method {
            methods::OPEN_LEAD => {
                let p: OpenParams = parse_params(params)?;
                let opened = self.open_lead(p.fresh).await?;
                if p.speaking {
                    self.wake_lead(&opened.chat_id);
                }
                RpcReply::value(&opened)
            }
            methods::GET_LEAD_BRAIN => RpcReply::value(&self.brain_settings().await?),
            methods::SET_LEAD_BRAIN => {
                let p: ChooseParams = parse_params(params)?;
                self.lead_settings()?.choose(p.brain).map_err(failed)?;
                RpcReply::value(&self.brain_settings().await?)
            }
            methods::SET_LEAD_LANGUAGE => {
                let p: LanguageParams = parse_params(params)?;
                self.lead_settings()?.speak(p.language).map_err(failed)?;
                RpcReply::value(&serde_json::Value::Null)
            }
            methods::SHOW_PERSON => {
                self.show_person(parse_params(params)?)?;
                RpcReply::value(&serde_json::json!({ "shown": true }))
            }
            methods::WATCH_SHOWN => {
                let shown = self.lead_settings()?.watch_shown();
                let stream = futures::stream::unfold(shown, |mut shown| async move {
                    loop {
                        match shown.recv().await {
                            Ok(next) => return Some((serde_json::to_value(next).ok()?, shown)),
                            Err(tokio::sync::broadcast::error::RecvError::Lagged(_)) => {}
                            Err(tokio::sync::broadcast::error::RecvError::Closed) => return None,
                        }
                    }
                });
                Ok(RpcReply::Stream(stream.boxed()))
            }
            methods::LEAD_TELLS => {
                let p: TellsParams = parse_params(params)?;
                let lead = self.current_lead()?;
                let tells = |task: &String| {
                    lead.as_ref().is_some_and(|lead| self.sessions.delegations().tells(&lead.id, task))
                        && !crate::delegation::asks_leave(&self.doc_host, task)
                };
                RpcReply::value(&p.chat_ids.into_iter().filter(tells).collect::<Vec<_>>())
            }
            methods::LEAD_MEMORY => RpcReply::value(&self.memory()?.list().map_err(failed)?),
            methods::DELETE_LEAD_MEMORY => {
                let p: MemoryParams = parse_params(params)?;
                self.memory()?.delete(p.project_id.as_deref()).map_err(failed)?;
                RpcReply::value(&self.memory()?.list().map_err(failed)?)
            }
            methods::REMEMBER | methods::FORGET => {
                let p: MemoryParams = parse_params(params)?;
                let project = p.project_id.as_deref().map(|id| self.project(id)).transpose()?;
                let about = crate::memory::About::lead(
                    project.as_ref().map(|space| (space.id.as_str(), space.display_name())),
                );
                let changed = if method == methods::REMEMBER {
                    self.memory()?.remember(&about, &p.text, p.person_asked).map_err(failed)?
                } else {
                    self.memory()?.forget(&about, &p.text, p.person_asked).map_err(failed)?;
                    true
                };
                RpcReply::value(&serde_json::json!({ "changed": changed }))
            }
            _ => Err(RpcError::UnknownMethod(method.to_owned())),
        }
    }

    pub(super) fn lead_settings(&self) -> Result<&crate::lead::Lead, RpcError> {
        self.lead.as_ref().ok_or_else(|| failed("Lead is unavailable"))
    }

    fn show_person(&self, p: ShowParams) -> Result<(), RpcError> {
        let lead = self.lead_settings()?;
        let previews = || self.previews.as_ref().ok_or_else(|| failed("Previews are unavailable"));
        let task = || {
            let id = p.chat_id.as_deref().ok_or_else(|| RpcError::BadParams("say which task it is in".into()))?;
            self.workspace.chat(id).map_err(failed)?.ok_or_else(|| RpcError::BadParams("no such task".into()))
        };
        let shown = match p.what {
            Showing::Preview => crate::showing::preview(previews()?.catalog(), &task()?, lead),
            Showing::Changes => Ok(crate::showing::changes(&task()?, lead)),
            Showing::File => {
                let path = p.path.as_deref().ok_or_else(|| RpcError::BadParams("say which file".into()))?;
                crate::showing::file(&task()?, lead, path, p.line)
            }
            Showing::Page => {
                let html = p.html.clone().ok_or_else(|| RpcError::BadParams("a page needs its html".into()))?;
                let title = p.title.as_deref().map(str::trim).filter(|t| !t.is_empty()).unwrap_or(CHAT_TITLE);
                crate::showing::page(previews()?, title, html)
            }
            Showing::Task => Ok(crate::showing::task(&task()?, lead)),
        }
        .map_err(failed)?;
        if lead.show(shown) { Ok(()) } else { Err(failed("Arbor's window isn't open, so there is nowhere to show it")) }
    }

    fn memory(&self) -> Result<&crate::memory::Memory, RpcError> {
        self.memory.as_ref().ok_or_else(|| failed("Lead's memory is unavailable"))
    }

    async fn brain_settings(&self) -> Result<BrainSettings, RpcError> {
        Ok(BrainSettings {
            chosen: self.lead_settings()?.chosen(),
            next: self.next_brain().await?,
        })
    }

    async fn next_brain(&self) -> Result<Option<Brain>, RpcError> {
        if let Some(chosen) = self.lead_settings()?.chosen() {
            return Ok(Some(chosen));
        }
        let registry = self.registry.clone();
        let descriptors = tokio::task::spawn_blocking(move || registry.descriptors_for(false))
            .await
            .map_err(failed)?;
        let accounts = self.agent_accounts.list(false).await.unwrap_or_default();
        let ready: Vec<HarnessId> = descriptors
            .iter()
            .filter(|d| can_be_brain(d.id) && d.installed && d.enabled.unwrap_or(true))
            .filter(|d| accounts.accounts.iter().any(|a| a.harness == d.id && a.active))
            .map(|d| d.id)
            .collect();
        let Some(harness) = crate::lead::most_quota_left(&ready, &accounts) else {
            return Ok(None);
        };
        let models = match self.registry.resolve(harness) {
            Ok(agent) => agent.models().await.unwrap_or_default(),
            Err(_) => Vec::new(),
        };
        Ok(Some(crate::lead::quick_brain(harness, &models)))
    }

    pub(super) fn current_lead(&self) -> Result<Option<Chat>, RpcError> {
        crate::lead::conversation(&self.workspace, &self.engine_info.device_id).map_err(failed)
    }

    fn wake_lead(&self, chat_id: &str) {
        let Some(request) = self.doc_host.request_from_chat_row(chat_id, "") else { return };
        let Some(harness) = request.harness.filter(|h| !self.signed_out(*h)) else { return };
        let (sessions, chat_id) = (self.sessions.clone(), chat_id.to_owned());
        tokio::spawn(async move {
            // Not started, the brain starts with the first message, as it does for one that is written.
            if let Err(error) = sessions.warm_start(&chat_id, harness, request, true).await {
                tracing::info!(%error, "Lead's brain wasn't started ahead");
            }
        });
    }

    async fn open_lead(&self, fresh: bool) -> Result<LeadChat, RpcError> {
        let _one_at_a_time = self.lead_settings()?.opening.lock().await;
        let current = self.current_lead()?;
        if let Some(chat) = &current {
            let started = !self
                .doc_host
                .open(&chat.id)
                .map_err(failed)?
                .doc()
                .read_entries()
                .map_err(failed)?
                .is_empty();
            if started && !fresh {
                return Ok(LeadChat { chat_id: chat.id.clone(), brain: brain_of(chat) });
            }
            if !started {
                let next = self.next_brain().await?;
                if let Some(brain) = next.as_ref().filter(|b| brain_of(chat).as_ref() != Some(*b)) {
                    self.workspace.set_chat_config(&chat.id, &config_of(brain)).map_err(failed)?;
                }
                return Ok(LeadChat { chat_id: chat.id.clone(), brain: next.or_else(|| brain_of(chat)) });
            }
        }
        let brain = self
            .next_brain()
            .await?
            .ok_or_else(|| {
                failed("Lead needs Claude Code, Codex, or Antigravity: install one and sign in to it")
            })?;
        let chat_id = format!("{CHAT_PREFIX}{}", uuid::Uuid::new_v4());
        self.workspace
            .create_chat(
                &chat_id,
                None,
                Some(&self.engine_info.device_id),
                Some(config_of(&brain)),
                Some(arbor_proto::projectless::scratch_cwd(&chat_id, chrono::Utc::now())),
            )
            .map_err(failed)?;
        self.workspace.rename_chat(&chat_id, CHAT_TITLE).map_err(failed)?;
        if let Some(old) = current {
            // What the old conversation started goes on, and is reported in the new one.
            self.sessions.delegations().hand_over(&old.id, &chat_id);
            let _ = self.sessions.interrupt(&old.id).await;
            self.workspace.set_chat_archived(&old.id, true).map_err(failed)?;
        }
        Ok(LeadChat { chat_id, brain: Some(brain) })
    }
}
