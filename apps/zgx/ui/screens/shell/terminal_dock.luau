-- The terminal under a task's conversation, in a drawn theme: the commands its agent runs, and a shell of the person's own in the same folder (screens/panel/terminal).

local ds = require("@ds")
local control = require("@ds/control")
local locale = require("@ds/locale")
local motion = require("@ds/motion")
local theme_art = require("@ds/theme_art")
local route = require("@app/screens/shell/route")
local sessions = require("@account/sessions")
local store = require("@app/screens/chat/store")
local boundary = require("@app/screens/shell/boundary")

local M = {}

local opened = ui.persist("shell_terminal_under", false)
local tall = ui.persist("shell_terminal_under_h", 300)
local tab = ui.state("shell_terminal_under_tab", "agent")

local HEAD, LEAST, ROOM = 44, 140, 300
local MOST_COMMANDS, MOST_LINES = 40, 24

local function session(): string?
	local now = route.current:get()
	if not theme_art.on() or now.name ~= "session" or route.is_nemo(now.session) or route.is_bot(now.session) then
		return nil
	end
	return now.session
end

-- How much of the page it takes, of `h`.
function M.height(h: number): number
	if not opened:get() or session() == nil or h < 420 then
		return 0
	end
	return math.clamp(tall:get(), LEAST, math.max(LEAST, h - ROOM))
end

function M.shown(): boolean
	return opened:get() and session() ~= nil
end

-- True when this theme has it, and it was opened or closed.
function M.toggle(): boolean
	if session() == nil then
		return false
	end
	opened:set(not opened:peek())
	return true
end

type Command = { id: string, words: string, output: string?, failed: boolean, live: boolean }

local function add(out: { Command }, tools: { any }?)
	for _, t in tools or {} do
		if t.kind == "exec" then
			local words = t.copy_command or t.call or t.target or ""
			if words ~= "" then
				table.insert(out, { id = t.id, words = words, output = t.output, failed = t.failed == true, live = t.live == true })
			end
		end
	end
end

local function in_blocks(out: { Command }, blocks: { any }?)
	for _, b in blocks or {} do
		add(out, b.tools)
		in_blocks(out, b.blocks)
	end
end

local commands = ui.computed(function(): { Command }
	local out: { Command } = {}
	if not M.shown() or tab:get() ~= "agent" then
		return out
	end
	for _, m in store.messages:get() :: { any } do
		add(out, m.tools)
		in_blocks(out, m.blocks)
	end
	return if #out > MOST_COMMANDS then table.move(out, #out - MOST_COMMANDS + 1, #out, 1, {}) else out
end)

local function chat_of(id: string): any
	for _, list in { sessions.now:get().chats, sessions.now:get().archived or {} } do
		for _, c in list do
			if c.id == id then
				return c
			end
		end
	end
	return nil
end

local function project_of(id: string): any
	local c = chat_of(id)
	for _, p in sessions.projects:get() do
		if c and p.id == c.project then
			return p
		end
	end
	return nil
end

-- Which folder it is in: the project's own, or the task's copy of it.
local function place(): string
	local id = session()
	local p, c = if id then project_of(id) else nil, if id then chat_of(id) else nil
	if not p then
		return ""
	end
	local copy = c and c.cwd and p.path and c.cwd ~= p.path
	return locale.s(if copy then "theme.terminal.copy" else "theme.terminal.own", { project = p.name })
end

-- What a command said, asked once when the conversation holds only its beginning.
local said = ui.state("shell_terminal_said", {} :: { [string]: string })
local asked: { [string]: boolean } = {}
local function ask(c: Command)
	local chat = session()
	if c.live or asked[c.id] or c.output ~= nil or not chat then
		return
	end
	asked[c.id] = true
	ui.call("chat.tool_output", { chat = chat, id = c.id }):after(function(answer: any)
		local text = if type(answer) == "table" then answer.text or answer.output else answer
		if type(text) == "string" then
			said:set_key({ c.id }, text)
		end
	end, function() end)
end

local function last_lines(text: string): (string, number)
	local lines = string.split((string.gsub(text, "%s+$", "")), "\n")
	local over = #lines - MOST_LINES
	if over <= 0 then
		return table.concat(lines, "\n"), 0
	end
	return table.concat(lines, "\n", over + 1), over
end

local function line(words: string | () -> string, ink: string): Node
	return ui.text { words :: any, literal = true, w_full = true, wrap = true, font = "$font.mono", text_size = "$font.size.md", line_height = 21, color = ink }
end

-- What a command said, its lines that say all is well in their own ink.
local function inked(text: string, failed: boolean): Node
	local spans: { any } = {}
	local ink, held = "", ""
	local function put()
		if held ~= "" then
			table.insert(spans, ui.span { held, literal = true, color = ink })
			held = ""
		end
	end
	local lines = string.split(text, "\n")
	for i, l in lines do
		local well = string.find(l, "^%s*ok%f[%s]") ~= nil or string.find(l, "%.%.%. ok%s*$") ~= nil or string.find(l, "test result: ok", 1, true) ~= nil
		local own = if well then "$zeron.diff.added" elseif failed then "$danger" else "$text.secondary"
		if own ~= ink then
			put()
			ink = own
		end
		held ..= l .. (if i < #lines then "\n" else "")
	end
	put()
	return ui.rich { w_full = true, wrap = true, font = "$font.mono", text_size = "$font.size.md", line_height = 21, table.unpack(spans) }
end

-- The project's name, before each command.
local function prompt(): string
	local p = project_of(session() or "")
	return if p then `{p.name} $` else "$"
end

local Agent = ui.component(function(_props: {}): Node
	local list, offset = ui.ref(), ui.use_state(0)
	-- It follows what is run, as a terminal does.
	ui.effect(function()
		local all = commands:get()
		local _ = said:get()
		for _, c in all do
			ask(c)
		end
		ui.after(30, function()
			offset:set(1e7)
		end)
	end)
	return ui.scroll {
		id = "terminal-agent",
		role = "tabpanel",
		label = ui.t("theme.terminal.agent"),
		ref = list,
		offset = offset,
		w_full = true,
		grow = 1,
		min_h = 0,
		ui.column {
			w_full = true,
			px = ui.raw(20, "the drawn themes' inset"),
			pt = "$space.1",
			pb = "$space.4",
			ui.show(function(): boolean
				return #commands:get() == 0
			end, ui.text { ui.t("theme.terminal.nothing"), text_size = "$font.size.md", color = "$text.secondary" }),
			ui.each(commands, function(_c: Command, _i: number, now: State<Command>): Node
				local function output(): string
					return now:get().output or said:get()[now:get().id] or ""
				end
				return ui.column {
					class = "terminal-command",
					w_full = true,
					ui.row {
						w_full = true,
						gap = ui.raw(8, "the prompt to the command"),
						items = "start",
						ui.text { prompt, literal = true, shrink = 0, font = "$font.mono", text_size = "$font.size.md", line_height = 21, color = "$text.primary" },
						line(function(): string
							return now:get().words
						end, "$text.primary"),
					},
					ui.show(function(): boolean
						return output() ~= ""
					end, function(): Node
						return ui.column {
							w_full = true,
							ui.show(function(): boolean
								local _, over = last_lines(output())
								return over > 0
							end, function(): Node return line(function(): string
								local _, over = last_lines(output())
								return locale.s("theme.terminal.above", { n = over })
							end, "$text.tertiary") end),
							ui.presence(function(): string
								return (if now:get().failed then "!" else " ") .. (last_lines(output()))
							end, function(what: string): Node
								return inked(string.sub(what, 2), string.sub(what, 1, 1) == "!")
							end, { w_full = true }),
						}
					end),
				}
			end, {
				key = function(c: Command): string
					return c.id
				end,
				w_full = true,
			}),
		},
	}
end)

-- The person's own: one for each task, apart from those of the panel beside.
local function shell(id: string): Node
	local state: any = boundary.load("@app/screens/panel/state")
	local terminal: any = boundary.load("@app/screens/panel/terminal")
	if not state or not terminal then
		return ds.EmptyState { icon = "terminal", size = "sm", fill = true, title = ui.t("panel.broken.terminals.title") :: any, body = ui.t("panel.broken.terminals.body") :: any }
	end
	local key = `under:{id}`
	local own: string? = nil
	for _, t in state.of(key).tabs do
		if t.kind == "terminal" then
			own = t.id
		end
	end
	local tab_id = own or state.open(key, "terminal")
	return ui.column {
		w_full = true,
		grow = 1,
		min_h = 0,
		px = "$space.3",
		pb = "$space.2",
		terminal.Terminal { key = key, tab = tab_id, project = project_of(id), session = chat_of(id) or id },
	}
end

local function tab_button(id: string, words: Message, sign: Node): Node
	local function on(): boolean
		return tab:get() == id
	end
	local function choose()
		tab:set(id)
	end
	return ui.row {
		id = `terminal-tab-{id}`,
		role = "tab",
		selected = on,
		label = words,
		focusable = true,
		focus = control.ring,
		h = 28,
		px = "$space.3",
		gap = "$space.2",
		items = "center",
		rounded = "$radius.md",
		cursor = "pointer",
		bg = function(): string
			return if on() then "$zeron.selected.flat.bg" else "#00000000"
		end,
		color = function(): string
			return if on() then "$text.primary" else "$text.secondary"
		end,
		hover = { bg = "$hover" },
		on_click = choose,
		on_key = function(e: any): boolean?
			if e.key == "Enter" or e.key == " " then
				choose()
				return true
			elseif e.key == "ArrowLeft" or e.key == "ArrowRight" then
				tab:set(if id == "agent" then "shell" else "agent")
				return true
			end
			return nil
		end,
		sign,
		ui.text { words, text_size = "$font.size.md", weight = "$font.weight.medium" },
	}
end

function M.Dock(props: { room: () -> number }): Node
	local from_y, from_h, held = 0, 0, false
	return ui.column {
		id = "terminal-under",
		role = "group",
		label = ui.t("theme.terminal.title"),
		absolute = true,
		left = 0,
		right = 0,
		bottom = 0,
		h = function(): number
			return M.height(props.room())
		end,
		bg = "$background",
		pointer_events = "auto",
		ui.div { w_full = true, h = 1, shrink = 0, bg = "$zeron.page.edge" },
		ui.row {
			w_full = true,
			h = HEAD,
			shrink = 0,
			pl = "$space.3",
			pr = ui.raw(10, "the page's own buttons, in from its edge"),
			gap = "$space.1",
			items = "center",
			ui.row {
				role = "tablist",
				label = ui.t("theme.terminal.title"),
				gap = "$space.1",
				tab_button("agent", ui.t("theme.terminal.agent"), theme_art.Switch(function(art): Node
					return ui.presence(function(): string
						local c = chat_of(session() or "")
						return theme_art.state_of(if c then c.status else nil)
					end, function(state: string): Node
						return art.Mark(state :: any, 13)
					end)
				end)),
				tab_button("shell", ui.t("theme.terminal.shell"), ds.Icon { name = "terminal", size = 14 }),
			},
			ui.text { place, literal = true, ml = ui.raw(10, "the tabs to where it is"), grow = 1, min_w = 0, truncate = true, text_size = "$font.size.sm", color = "$text.secondary" },
			ds.IconButton {
				id = "terminal-under-close",
				icon = "close",
				label = ui.t("theme.terminal.close"),
				size = "sm",
				tone = "quiet",
				on_click = function()
					opened:set(false)
				end,
			},
		},
		ui.presence(function(): string?
			local id = session()
			return if id then `{tab:get()}:{id}` else nil
		end, function(key: string): Node
			local which, id = string.match(key, "^(.-):(.*)$")
			return ui.column { w_full = true, h_full = true, min_h = 0, if which == "agent" then Agent {} else shell(id or "") }
		end, { w_full = true, grow = 1, min_h = 0 }),
		ui.div {
			absolute = true,
			left = 0,
			right = 0,
			top = -3,
			h = 7,
			cursor = "row_resize",
			on_press = function(e: any)
				held, from_y, from_h = true, e.y, M.height(props.room())
			end,
			on_pointer_move = function(e: any)
				if held then
					tall:set(math.clamp(from_h + from_y - e.y, LEAST, math.max(LEAST, props.room() - ROOM)))
				end
			end,
			on_release = function()
				held = false
			end,
		},
	}
end

return M
