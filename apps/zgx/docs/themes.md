# Themes

A theme is the colours Helm's window wears. It's only colours, so it works with any template, and it can't run anything. The person picks one for light and one for dark (Settings → Themes, or Settings → Appearance). Agents read, make, change and switch themes with Helm's MCP tools; this guide is the whole reference.

## The drawn themes

Coppice, Aloft and Pharos bring more than colours: a drawing that moves, a sign, a typeface, how each task's state looks, and one layout they share. The person picks one in Settings → Appearance; Coppice is worn until they do. They're the only themes the window wears for now: Helm's first look is no longer a choice, and a choice of colours alone is left aside.

- **Colours:** a palette in `crates/theme/src/builtins.rs`, like any built-in theme's.
- **The rest:** `ui/ds/theme_art/<id>.luau`, in the shape `Art` gives in `init.luau` (`Home`, `Fleet`, `Working` or `Along`, `Ask`, `Call`, `Mark`, `Logo`, `tokens`…). `Voice`, `Day`, `Seed` and `Bot` may be left out: the page goes without them, or with Helm's own sign. `parts.luau` has what they share: `Moving` runs a shader's clock only while it shows, in the window in front, with motion allowed; `Drawn` makes one picture of a drawing for a shader to move, so nothing is drawn again as it moves.
- **The layout:** `screens/shell/nav.luau` (tasks by whose turn it is), `screens/chat/lead.luau` (Lead: what they have in hand, and a call), `screens/shell/search.luau`, `screens/shell/terminal_dock.luau` (under a task), `screens/settings/main.luau`, `screens/bots/side.luau` and `screens/bots/new.luau`. Code that must differ asks `theme_art.on()`, or swaps with `theme_art.Switch`.
- **The one colour kept for the person's turn** is `$zeron.hot.bg`, with `$zeron.hot.ink` on it.
- They're dark. A light or dark mode chosen before is kept but changes nothing while one is worn. A template with its own `ds/tokens.luau` that doesn't turn them on (Helm v2) keeps its look.
- **Plugins** run apart and can't ask `theme_art`: the token `zeron.drawn` is 1 while one is worn (`git.drawn()` in `ds/git.luau`).

To add one: its palette, its module, its id in `palettes.DRAWN` and in `DRAWN` (`src/themes.rs`), its words under `theme.<id>` in the locales. `ui/theme_fixture.luau` shows every page with it: `tools/theme_shots.sh <id> [page…]` takes their pictures.

## The tools

- **`list_themes`**: every theme, with its `id`, `name`, where it comes from (`built in`, `a template's`, `yours`), whether you can change it (`editable`), its variant for each scheme (`variants: { light?, dark? }`) and which schemes it's worn for now (`in_use`). `wearing` says what each scheme wears now.
- **`get_theme { id }`**: a theme's colours, a palette for each scheme it has, in the shape the next two take. `adjusted` lists what the window moves to keep it legible.
- **`create_theme { name, light?, dark? }`**: a new theme of yours from palettes (one at least). Or **`create_theme { name?, vscode }`** from a VS Code colour theme's JSON (`colors`, `tokenColors`, `type`), through the importer Settings → Themes uses.
- **`update_theme { id, name?, light?, dark? }`**: change one of yours. A palette replaces that scheme's; `null` takes it away. Its ids stay the same, so while it's worn the window restyles at once.
- **`delete_theme { id }`**: yours only. A scheme it was worn for goes back to the template's theme, or to Helm's.
- **`use_theme { id, slot? }`**: wear it. `slot` is `"light"`, `"dark"` or `"both"` (the default: each scheme it has).

Built-in themes and a template's own theme are read-only. To change one, copy it: `get_theme`, edit the colours, then `create_theme` with a new name.

"Make me a theme and switch to it" is two calls: `create_theme`, then `use_theme` with the `id` it returns.

## A palette

One scheme's colours. Each is `#rrggbb` (or `#rrggbbaa`).

| Field | What it colours |
|---|---|
| `background` | the window |
| `raised` | raised things: a chip, a selected row |
| `text`, `muted`, `faint` | body text, quieter text, the faintest text |
| `accent` | the accent: buttons, links, the focus ring |
| `danger`, `warning`, `success` | the tones |
| `syntax` | 12 code colours, in order: comment, keyword, string, number, type, function, property, variable, punctuation, tag, attribute, invalid |
| `shell`, `card` | optional: the sidebar and title bar, and a card (the window's colour where absent) |
| `terminal`, `ansi` | optional: the terminal's background and its 16 colours (black, red, green, yellow, blue, magenta, cyan, white, then the bright ones) |

A minimal dark palette:

```json
{
  "background": "#14181f", "raised": "#232a35",
  "text": "#d8dee9", "muted": "#a3acb9", "faint": "#7c8594",
  "accent": "#7aa2f7", "danger": "#f7768e", "warning": "#e0af68", "success": "#9ece6a",
  "syntax": ["#5c6773", "#c792ea", "#c3e88d", "#f78c6c", "#ffcb6b", "#82aaff",
             "#d8dee9", "#d8dee9", "#a3acb9", "#f7768e", "#ffcb6b", "#f7768e"]
}
```

So `create_theme { "name": "Harbor", "dark": { …that… } }` makes a dark-only theme. Give `light` too for both.

## Legibility

The window keeps every theme readable. Text needs 4.5:1 against every surface, and the faintest text 3:1. Fills need 3:1 on the window, and each tone's words 4.5:1. Code colours need 4.5:1, with comments and punctuation at 3:1. An ink that's too faint is moved toward black or white until it reads. Your colours are kept as you wrote them; `adjusted` (`{ scheme, role, from, to, min }`) says what the window wears instead. If you'd rather choose, change those colours and save again.

## Where it's kept

This device's: `theme-library.json` (your themes) and `theme-choice.json` (what each scheme wears) in Helm's data folder. Another of your devices has its own. A template's own theme is its `theme.luau` (docs/templates.md, Colours and themes).
