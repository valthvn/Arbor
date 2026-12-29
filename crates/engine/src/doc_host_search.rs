//! The person's search through what was said in their conversations. Each one is read from the
//! store, without opening it, and its words are kept until something new is said there.

use std::collections::HashMap;
use std::sync::{Arc, Mutex, PoisonError};

use serde::Serialize;
use arbor_doc::{MessagePart, MessageRole, SessionDoc};
use arbor_proto::Chat;

use super::DocHost;

const MOST_CHATS: usize = 150;
const MOST_MESSAGES: usize = 400;
const MOST_CHARS: usize = 4_000;
const MOST_FOUND: usize = 12;
const MOST_IN_ONE: usize = 3;
/// What stands around the words found.
const BEFORE: usize = 28;
const LINE: usize = 140;
const SETTLED: i64 = 10 * 60 * 1000;

#[derive(Debug, Clone, PartialEq, Eq, Serialize)]
#[serde(rename_all = "camelCase")]
pub struct FoundMessage {
    pub chat_id: String,
    pub message_id: String,
    pub mine: bool,
    pub text: String,
    /// In milliseconds.
    pub at: i64,
}

struct Said {
    id: String,
    mine: bool,
    text: String,
    at: i64,
}

type Read = HashMap<String, (i64, Arc<Vec<Said>>)>;
static READ: Mutex<Option<Read>> = Mutex::new(None);

fn said_in(bytes: &[u8]) -> Option<Vec<Said>> {
    let raw = loro::LoroDoc::new();
    raw.import(bytes).ok()?;
    let entries = SessionDoc::from_doc(raw).read_entries_shared().ok()?;
    let from = entries.len().saturating_sub(MOST_MESSAGES);
    Some(
        entries[from..]
            .iter()
            .filter(|entry| entry.role != MessageRole::System)
            .filter_map(|entry| {
                let mut text = String::new();
                for part in &entry.parts {
                    if let MessagePart::Text { text: words, .. } = part {
                        if !text.is_empty() {
                            text.push('\n');
                        }
                        text.push_str(words);
                    }
                }
                let text: String = text.chars().take(MOST_CHARS).collect();
                // What Arbor sends a Bot or an agent by itself wasn't said by anyone.
                let ours = entry.role == MessageRole::User && text.trim_start().starts_with("[Arbor ");
                (!ours && !text.trim().is_empty()).then(|| Said {
                    id: entry.id.clone(),
                    mine: entry.role == MessageRole::User,
                    text,
                    at: entry.created_at,
                })
            })
            .collect(),
    )
}

/// The line that holds every word, cut round the first of them.
fn line_with(text: &str, words: &[String]) -> Option<String> {
    let whole = text.to_lowercase();
    if !words.iter().all(|word| whole.contains(word.as_str())) {
        return None;
    }
    let line = text
        .lines()
        .find(|line| {
            let line = line.to_lowercase();
            words.iter().all(|word| line.contains(word.as_str()))
        })
        .or_else(|| text.lines().find(|line| line.to_lowercase().contains(words[0].as_str())))?
        .trim();
    let line: String = line.replace("**", "").replace('`', "");
    let at = line.to_lowercase().find(words[0].as_str())?;
    let at = line.to_lowercase()[..at].chars().count();
    let count = line.chars().count();
    let from = if at > LINE / 2 && count > LINE { at - BEFORE } else { 0 };
    let mut out: String = line.chars().skip(from).take(LINE).collect();
    if from > 0 {
        out.insert(0, '…');
    }
    if count > from + LINE {
        out.push('…');
    }
    Some(out)
}

fn search(said: &[(String, Arc<Vec<Said>>)], query: &str) -> Vec<FoundMessage> {
    let words: Vec<String> = query.to_lowercase().split_whitespace().map(str::to_owned).collect();
    if words.is_empty() {
        return Vec::new();
    }
    let mut found = Vec::new();
    for (chat_id, messages) in said {
        let here = messages.iter().rev().filter_map(|message| {
            Some(FoundMessage {
                chat_id: chat_id.clone(),
                message_id: message.id.clone(),
                mine: message.mine,
                text: line_with(&message.text, &words)?,
                at: message.at,
            })
        });
        found.extend(here.take(MOST_IN_ONE));
    }
    found.sort_by_key(|message| std::cmp::Reverse(message.at));
    found.truncate(MOST_FOUND);
    found
}

impl DocHost {
    pub fn search_messages(&self, mut chats: Vec<Chat>, query: &str) -> Vec<FoundMessage> {
        if query.trim().is_empty() {
            return Vec::new();
        }
        chats.retain(|chat| chat.last_message_at.is_some() && chat.parent_chat_id.is_none());
        chats.sort_by_key(|chat| std::cmp::Reverse(chat.last_message_at));
        chats.truncate(MOST_CHATS);
        let mut kept = READ.lock().unwrap_or_else(PoisonError::into_inner);
        let mut was = kept.take().unwrap_or_default();
        let mut now = Read::new();
        let mut said = Vec::new();
        let begun = chrono::Utc::now().timestamp_millis();
        for chat in chats {
            let stamp = chat.last_message_at.map_or(0, |at| at.timestamp_millis());
            let read = match was.remove(&chat.id) {
                // One that speaks now may not be saved to its end yet.
                Some((at, read)) if at == stamp && begun - stamp > SETTLED => read,
                _ => match self.inner.store.load_snapshot(&chat.id) {
                    Ok(Some(bytes)) => Arc::new(said_in(&bytes).unwrap_or_default()),
                    _ => continue,
                },
            };
            now.insert(chat.id.clone(), (stamp, read.clone()));
            said.push((chat.id, read));
        }
        *kept = Some(now);
        drop(kept);
        search(&said, query)
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn said(id: &str, mine: bool, text: &str, at: i64) -> Said {
        Said { id: id.into(), mine, text: text.into(), at }
    }

    #[test]
    fn it_finds_every_word_whatever_their_case_the_latest_first() {
        let chats = vec![
            ("a".to_owned(), Arc::new(vec![said("1", true, "Do uploads RETRY too?", 5), said("2", false, "No.", 6)])),
            ("b".to_owned(), Arc::new(vec![said("3", false, "First line\nApprove the **retry** loop first.", 9)])),
        ];
        let found = search(&chats, "retry");
        assert_eq!(found.iter().map(|f| f.message_id.as_str()).collect::<Vec<_>>(), ["3", "1"]);
        assert_eq!(found[0].text, "Approve the retry loop first.");
        assert!(found[1].mine);
        assert_eq!(search(&chats, "loop RETRY").len(), 1);
        assert!(search(&chats, "retry nowhere").is_empty());
        assert!(search(&chats, "  ").is_empty());
    }

    #[test]
    fn a_long_line_is_cut_round_the_words_in_any_script() {
        let text = format!("{}retry é{}", "é ".repeat(150), "à ".repeat(150));
        let line = line_with(&text, &["retry".to_owned()]).unwrap();
        assert!(line.starts_with('…') && line.ends_with('…') && line.contains("retry"));
        assert_eq!(line.chars().count(), LINE + 2);
    }
}
