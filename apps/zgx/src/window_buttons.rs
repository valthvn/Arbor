//! The window's own buttons on Linux. zgx draws libadwaita's, each on a grey
//! circle that never leaves; Helm asks it for none and draws these: a bare
//! sign at rest, a wash under the pointer, red under Close. They stand where
//! zgx's would, so what keeps clear of those keeps clear of these.

use zgx::{reactive::Signal, scene::Rect};
use zgx_desktop::{Titlebar, WindowContext};
use zgx_script::ScriptHost;

/// The title bar Helm's windows ask zgx for.
pub fn titlebar() -> Titlebar {
    if cfg!(target_os = "linux") { Titlebar::Hidden } else { Titlebar::Inset }
}

/// Tell the interface where the window's buttons are.
pub fn tell(cx: &mut WindowContext, host: &ScriptHost) {
    let (area, controls) = places(cx);
    host.window_chrome(area, controls);
}

type Place = Signal<Option<Rect>>;

#[cfg(not(target_os = "linux"))]
fn places(cx: &mut WindowContext) -> (Place, Place) {
    (cx.window_info.titlebar_area.clone(), cx.window_info.controls.clone())
}

#[cfg(target_os = "linux")]
fn places(cx: &mut WindowContext) -> (Place, Place) {
    let (area, controls): (Place, Place) = (cx.ui.runtime.signal(None), cx.ui.runtime.signal(None));
    let (viewport, fullscreen) = (cx.viewport.clone(), cx.window_info.fullscreen.clone());
    let (strip, buttons) = (area.clone(), controls.clone());
    let follow = cx.ui.runtime.effect(move || {
        let (now, at) = if fullscreen.get() { (None, None) } else { linux::strip(viewport.get().0, linux::layout()) };
        strip.set(now);
        buttons.set(at);
    });
    let keep = std::cell::RefCell::new(Some(follow));
    cx.on_closed(move || {
        keep.borrow_mut().take();
    });
    (area, controls)
}

/// Draw them over what the window shows. Called once its view is there.
#[cfg(not(target_os = "linux"))]
pub fn draw(_cx: &mut WindowContext) {}

#[cfg(target_os = "linux")]
pub fn draw(cx: &mut WindowContext) {
    let view = linux::view(cx);
    cx.ui.mount(view);
}

#[cfg(target_os = "linux")]
mod linux {
    use std::sync::OnceLock;

    use zgx::{
        compose::prelude::*,
        reactive::Signal,
        scene::{Color, Rect},
        style::Styled,
        theme::tok,
    };
    use zgx_desktop::{WindowContext, WindowHandle};

    const BUTTON: f32 = 24.;
    const GAP: f32 = 8.;
    const MARGIN: f32 = 8.;
    const STRIP: f32 = 40.;

    const CLEAR: Color = Color(0, 0, 0, 0);
    const RED: Color = Color(0xd9, 0x2d, 0x20, 0xff);
    const RED_PRESSED: Color = Color(0xb4, 0x23, 0x18, 0xff);

    #[derive(Clone, Copy, Debug, PartialEq, Eq)]
    pub enum Kind {
        Minimize,
        Maximize,
        Close,
    }

    /// The buttons at the left of the window, and at its right, in order.
    #[derive(Clone, Debug, PartialEq, Eq)]
    pub struct Layout {
        pub left: Vec<Kind>,
        pub right: Vec<Kind>,
    }

    impl Default for Layout {
        fn default() -> Self {
            Self { left: Vec::new(), right: vec![Kind::Minimize, Kind::Maximize, Kind::Close] }
        }
    }

    impl Layout {
        /// GNOME's `button-layout`: `"appmenu:minimize,maximize,close"`.
        pub fn parse(said: &str) -> Self {
            let side = |names: &str| {
                names
                    .split(',')
                    .filter_map(|name| match name.trim() {
                        "minimize" => Some(Kind::Minimize),
                        "maximize" => Some(Kind::Maximize),
                        "close" => Some(Kind::Close),
                        _ => None,
                    })
                    .collect()
            };
            let (left, right) = said.split_once(':').unwrap_or(("", said));
            Self { left: side(left), right: side(right) }
        }
    }

    /// The side and order the desktop asks for, read once.
    pub fn layout() -> &'static Layout {
        static ASKED: OnceLock<Layout> = OnceLock::new();
        ASKED.get_or_init(|| {
            let said = std::process::Command::new("gsettings")
                .args(["get", "org.gnome.desktop.wm.preferences", "button-layout"])
                .output()
                .ok()
                .filter(|out| out.status.success())
                .map(|out| String::from_utf8_lossy(&out.stdout).trim().trim_matches('\'').to_owned());
            said.map_or_else(Layout::default, |said| Layout::parse(&said))
        })
    }

    /// The strip an app may draw in, and the buttons', in a window `width` wide.
    pub fn strip(width: f32, layout: &Layout) -> (Option<Rect>, Option<Rect>) {
        let span = |n: usize| if n == 0 { 0. } else { 2. * MARGIN + n as f32 * BUTTON + (n - 1) as f32 * GAP };
        let left = span(layout.left.len()).min(width);
        let right = span(layout.right.len()).min(width - left);
        let area = Rect::new(left, 0., width - left - right, STRIP);
        let controls = if right > 0. {
            Some(Rect::new(width - right, 0., right, STRIP))
        } else {
            (left > 0.).then(|| Rect::new(0., 0., left, STRIP))
        };
        (Some(area), controls)
    }

    pub fn view(cx: &WindowContext) -> View {
        let layout = layout();
        let side = |kinds: &[Kind]| {
            row()
                .absolute()
                .top((STRIP - BUTTON) / 2.)
                .gap(GAP)
                .children(kinds.iter().map(|kind| button_of(*kind, cx.window.clone(), cx.maximized.clone())))
        };
        let fullscreen = cx.window_info.fullscreen.clone();
        div()
            .absolute()
            .top(0.)
            .left(0.)
            .w_full()
            .h(STRIP)
            .pointer_events(false)
            .reactive_style(move || if fullscreen.get() { Styles::new().hidden() } else { Styles::new().flex() })
            .child(side(&layout.left).left(MARGIN))
            .child(side(&layout.right).right(MARGIN))
    }

    fn button_of(kind: Kind, window: WindowHandle, maximized: Signal<bool>) -> View {
        let now = maximized.clone();
        let close = kind == Kind::Close;
        button()
            .size(BUTTON, BUTTON)
            .p(0.)
            .border(0.)
            .rounded(BUTTON / 2.)
            .items_center()
            .justify_center()
            .shadow_none()
            .focusable(false)
            .pointer_events(true)
            .bg(CLEAR)
            .hover(move |s| if close { s.bg(RED) } else { s.bg(tok::HOVER) })
            .active(move |s| if close { s.bg(RED_PRESSED) } else { s.bg(tok::HOVER) })
            .accessible_label(match kind {
                Kind::Minimize => "Minimize",
                Kind::Maximize => "Maximize",
                Kind::Close => "Close",
            })
            .on_click(move || match kind {
                Kind::Minimize => window.set_minimized(true),
                Kind::Maximize => window.set_maximized(!now.with_untracked(|on| *on)),
                Kind::Close => window.request_close(),
            })
            .child(sign(kind, maximized))
    }

    /// The button's sign, in the text's colour.
    fn sign(kind: Kind, maximized: Signal<bool>) -> View {
        let bar = |w: f32| div().size(w, 1.5).rounded(0.75).bg(tok::TEXT_PRIMARY);
        match kind {
            Kind::Minimize => bar(10.),
            Kind::Maximize => div().reactive_style(move || {
                let size = if maximized.get() { 7. } else { 9. };
                Styles::new().size(size, size).rounded(1.5).border(1.5).border_color(tok::TEXT_PRIMARY)
            }),
            Kind::Close => {
                let line = |turn: f32| bar(12.).absolute().left(0.).top(5.25).rotate(turn);
                div().size(12., 12.).child(line(std::f32::consts::FRAC_PI_4)).child(line(-std::f32::consts::FRAC_PI_4))
            }
        }
    }

    #[cfg(test)]
    mod tests {
        use super::{Kind::*, Layout, strip};
        use zgx::scene::Rect;

        #[test]
        fn the_desktops_order_is_read_as_gnome_writes_it() {
            assert_eq!(Layout::parse("appmenu:minimize,maximize,close"), Layout::default());
            assert_eq!(Layout::parse("close,minimize:").left, [Close, Minimize]);
            assert_eq!(Layout::parse("appmenu:close").right, [Close]);
        }

        #[test]
        fn the_interface_is_told_where_the_buttons_are() {
            let (area, controls) = strip(800., &Layout::default());
            assert_eq!(controls, Some(Rect::new(696., 0., 104., 40.)));
            assert_eq!(area, Some(Rect::new(0., 0., 696., 40.)));
            let (area, controls) = strip(800., &Layout::parse("close:"));
            assert_eq!(controls, Some(Rect::new(0., 0., 40., 40.)));
            assert_eq!(area, Some(Rect::new(40., 0., 760., 40.)));
        }
    }
}
