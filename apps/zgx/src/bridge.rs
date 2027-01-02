use serde_json::Value as Json;
use zgx_script::Value;

pub(crate) async fn off_thread<T: Send + 'static>(work: impl FnOnce() -> T + Send + 'static) -> Option<T> {
    let (tx, mut rx) = zgx::task::latest();
    std::thread::spawn(move || {
        tx.send(work());
    });
    rx.recv().await
}

pub(crate) fn text(value: &Value) -> String {
    match value {
        Value::Str(s) => s.to_string(),
        _ => String::new(),
    }
}

pub(crate) fn field_text(value: Option<&Value>) -> String {
    value.map(text).unwrap_or_default()
}

pub(crate) fn opt_text(value: Option<&Value>) -> Option<String> {
    let t = field_text(value);
    (!t.is_empty()).then_some(t)
}

pub(crate) fn json_value(json: &Json) -> Value {
    Value::from_json(&json.to_string()).unwrap_or(Value::Nil)
}

pub(crate) fn value_json(value: &Value) -> Json {
    serde_json::from_str(&value.to_json()).unwrap_or(Json::Null)
}
