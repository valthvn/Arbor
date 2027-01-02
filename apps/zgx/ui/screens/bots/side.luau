-- Beside a Bot's conversation in a drawn theme: its mission, its day, its Routines and what it remembers.

local ds = require("@ds")
local control = require("@ds/control")
local locale = require("@ds/locale")
local theme_art = require("@ds/theme_art")
local bots = require("@account/bots")
local store = require("@app/screens/chat/store")
local Day = require("@app/screens/bots/day")
local Memory = require("@app/screens/bots/memory")
local Routines = require("@app/screens/bots/routines")
local format = require("@app/screens/bots/format")

local M = {}

M.W = 340

-- `room`: what the window's own buttons take of its line, at its right.
local function section(title: Message, button: Node?, body: Node, room: (() -> any)?): Node
	return ui.column {
		w_full = true,
		shrink = 0,
		pb = ui.raw(22, "between two of its parts"),
		ui.row {
			w_full = true,
			h = 32,
			shrink = 0,
			items = "center",
			pr = room,
			ui.text { title, role = "heading", grow = 1, text_size = "$font.size.sm", color = "$text.secondary" },
			button,
		},
		body,
	}
end

local function said(words: string | Message | () -> string): Node
	return ui.text { words :: any, literal = type(words) == "function", w_full = true, wrap = true, text_size = "$font.size.md", line_height = 20, color = "$text.primary" }
end

local function legend(kind: string, words: Message): Node
	return ui.row {
		gap = ui.raw(6, "a sign to its word"),
		items = "center",
		ui.div {
			w = 6,
			h = 6,
			rounded = "$radius.full",
			bg = if kind == "found" then "$arbor.hot.bg" elseif kind == "looked" then "$text.primary" else nil,
			border = if kind == "coming" then 1 else nil,
			border_color = if kind == "coming" then "$text.secondary" else nil,
		},
		ui.text { words, text_size = "$font.size.sm", line_height = 20, color = "$text.secondary" },
	}
end

-- A day's drawing over its hours. `said`: what it shows, in words.
function M.Hours(props: { hours: () -> { string? }, rows: (() -> { { string? } })?, said: () -> string, tall: boolean? }): Node
	return theme_art.Switch(function(art): Node
		if not art.Day then
			return said(props.said)
		end
		return ui.column {
			w_full = true,
			role = "img",
			label = props.said,
			(art.Day :: any) { hours = props.hours, rows = props.rows, tall = props.tall },
			ui.row {
				w_full = true,
				mt = "$space.1",
				justify = "between",
				aria_hidden = true,
				ui.text { "00:00", literal = true, text_size = "$font.size.sm", line_height = 20, color = "$text.secondary", tabular = true },
				ui.text { "12:00", literal = true, text_size = "$font.size.sm", line_height = 20, color = "$text.secondary", tabular = true },
				ui.text { "23:00", literal = true, text_size = "$font.size.sm", line_height = 20, color = "$text.secondary", tabular = true },
			},
		}
	end, nil, { w_full = true })
end

local function edit(bot_id: string, opts: any?)
	local bot = bots.by_id(bot_id)
	if bot then
		require("@app/screens/bots/form").edit(bot, opts)
	end
end

local function routine(bot_id: string, now: State<bots.Routine>, id: string): Node
	return ui.row {
		id = `bot-side-routine-{id}`,
		class = "bot-side-routine",
		mx = ui.raw(-10, "its wash hangs past the text's edge"),
		px = ui.raw(10, "back on the text's edge"),
		py = "$space.2",
		gap = "$space.3",
		items = "center",
		rounded = "$radius.md",
		hover = { bg = "$hover" },
		ui.column {
			grow = 1,
			min_w = 0,
			role = "button",
			focusable = true,
			focus = control.ring,
			cursor = "pointer",
			label = function(): string
				return now:get().instruction
			end,
			on_click = function()
				edit(bot_id)
			end,
			on_key = function(e: any): boolean?
				if e.key == "Enter" or e.key == " " then
					edit(bot_id)
					return true
				end
				return nil
			end,
			ui.text {
				function(): string
					return (string.gsub(now:get().instruction, "%s+", " "))
				end,
				literal = true,
				w_full = true,
				wrap = true,
				lines = 2,
				text_size = "$font.size.md",
				line_height = 20,
				weight = "$font.weight.medium",
				color = "$text.primary",
			},
			ui.text {
				function(): string
					return format.routine_when(now:get().when)
				end,
				literal = true,
				w_full = true,
				truncate = true,
				text_size = "$font.size.sm",
				line_height = 20,
				color = "$text.secondary",
			},
		},
		Routines.Switch {
			routine_id = id,
			enabled = function(): boolean
				return now:get().enabled
			end,
		},
	}
end

M.Side = ui.component(function(props: { bot: string }): Node
	local id = props.bot
	ui.effect(function()
		Memory.load(id)
	end)
	local memory_open = ui.use_state(false)
	local near = ui.use_state(false)
	local minute = ui.use_state(os.time())
	ui.every(60000, function()
		minute:set(os.time())
	end)
	local hours = ui.computed(function(): { string? }
		return Day.today(id, store.messages:get() :: any, minute:get()) :: any
	end)
	local day_rows = ui.computed(function(): { { string? } }
		return Day.today_rows(id, store.messages:get() :: any, minute:get()) :: any
	end)
	local function count(kind: string): number
		local n = 0
		for i = 1, 24 do
			if hours:get()[i] == kind then
				n += 1
			end
		end
		return n
	end
	local list = ui.computed(function(): { bots.Routine }
		return bots.routines_of(id)
	end)
	local function remembered(): { string }
		return Memory.lines(id) or {}
	end
	return ui.div {
		id = "bot-side",
		on_hover = function(inside: boolean)
			near:set(inside)
		end,
		role = "group",
		w_full = true,
		h_full = true,
		relative = true,
		ui.scroll {
			w_full = true,
			h_full = true,
			fade = { 0, 16 },
			fade_overflow = true,
			ui.column {
				w_full = true,
				pl = ui.raw(21, "past the line at its edge"),
				pr = ui.raw(20, "the drawn themes' inset"),
				pt = "$space.2",
				pb = ui.raw(20, "the drawn themes' inset"),
				section(
					ui.t("bots.panel.mission"),
					ds.IconButton {
						id = "bot-side-edit",
						ds.Icon { name = "pen", size = 16 },
						label = ui.t("bots.edit"),
						size = "sm",
						tone = "quiet",
						on_click = function()
							edit(id)
						end,
					},
					ui.text {
						function(): string
							local bot = bots.by_id(id)
							return if bot then bot.mission else ""
						end,
						literal = true,
						w_full = true,
						wrap = true,
						text_size = "$font.size.lg",
						line_height = 22,
						color = "$text.primary",
					},
					function(): any
						local buttons = ds.TitleBar.actions_right()
						return ui.raw(if buttons > 40 then buttons - 20 else 0, "clear of the window's own buttons")
					end
				),
				section(
					ui.t("theme.bot.today"),
					nil,
					ui.column {
						w_full = true,
						M.Hours {
							hours = function(): { string? }
								return hours:get()
							end,
							rows = function(): { { string? } }
								return day_rows:get()
							end,
							said = function(): string
								return locale.s("theme.bot.today_said", { looked = count("looked") + count("found"), found = count("found"), coming = count("coming") })
							end,
						},
						ui.row {
							mt = ui.raw(10, "under the hours"),
							gap = ui.raw(14, "between two signs"),
							flex_wrap = true,
							aria_hidden = true,
							legend("looked", ui.t("theme.bot.looked")),
							legend("found", ui.t("theme.bot.found")),
							legend("coming", ui.t("theme.bot.coming")),
						},
					}
				),
				section(
					ui.t("bots.panel.routines"),
					ds.IconButton {
						id = "bot-side-add-routine",
						ds.Icon { name = "plus", size = 16 },
						label = ui.t("bots.form.add_routine"),
						size = "sm",
						tone = "quiet",
						on_click = function()
							edit(id, { add_routine = true })
						end,
					},
					ui.column {
						w_full = true,
						gap = "$arbor.space.hair",
						ui.show(function(): boolean
							return #list:get() == 0
						end, ui.text { ui.t("bots.routine.none"), text_size = "$font.size.md", color = "$text.secondary" }),
						ui.each(list, function(r: bots.Routine, _at: any, now: State<bots.Routine>): Node
							return routine(id, now, r.id)
						end, {
							key = function(r: bots.Routine): string
								return r.id
							end,
							w_full = true,
							gap = 2,
						}),
					}
				),
				section(
					ui.t("theme.bot.remembers"),
					ds.IconButton {
						id = "bot-side-memory",
						-- Under the pointer, or the focus.
						opacity = function(): number
							return if near:get() then 1 else 0
						end,
						focus = { opacity = 1 },
						ds.Icon { name = "eye", size = 16 },
						label = ui.t("bots.memory.manage"),
						size = "sm",
						tone = "quiet",
						on_click = function()
							memory_open:set(true)
						end,
					},
					ui.column {
						w_full = true,
						py = ui.raw(5, "half the gap between two things it knows"),
						gap = ui.raw(10, "between two things it knows"),
						ui.show(function(): boolean
							return #remembered() == 0
						end, ui.text {
							function(): string
								return locale.s(if Memory.lines(id) == nil then "bots.memory.loading" else "bots.memory.empty")
							end,
							literal = true,
							text_size = "$font.size.md",
							color = "$text.secondary",
						}),
						ui.each(ui.computed(function(): { string }
							local all = remembered()
							return if #all > 5 then table.move(all, 1, 5, 1, {}) else all
						end), function(line: string): Node
							return ui.text { line, literal = true, w_full = true, wrap = true, text_size = "$font.size.md", line_height = 20, color = "$text.primary" }
						end, {
							key = function(line: string): string
								return line
							end,
							w_full = true,
							gap = 10,
						}),
						ui.show(function(): boolean
							return #remembered() > 5
						end, ui.text {
							function(): string
								return locale.s("bots.memory.more", { n = tostring(#remembered() - 5) })
							end,
							literal = true,
							text_size = "$font.size.sm",
							color = "$text.secondary",
						}),
					}
				),
				ui.div { w_full = true, h = 1, shrink = 0, bg = "$arbor.page.edge" },
				ui.text {
					function(): string
						local bot = bots.by_id(id)
						return locale.s(if bot and bot.only_tells then "theme.bot.only_tells" else "theme.bot.asks")
					end,
					literal = true,
					w_full = true,
					wrap = true,
					pt = ui.raw(14, "under the line"),
					text_size = "$font.size.sm",
					line_height = 18,
					color = "$text.secondary",
				},
			},
		},
		Memory.Manage(id, memory_open),
	}
end)

return M
