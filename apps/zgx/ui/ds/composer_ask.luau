local Icon = require("@self/icon")
local IconButton = require("@self/icon_button").IconButton
local Badge = require("@self/badge").Badge
local Button = require("@self/button")
local control = require("@self/control")
local SelectionMenu = require("@self/selection_menu")
local locale = require("@self/locale")
local theme_art = require("@self/theme_art")

local M = {}

export type Option = { value: string, label: string, detail: string? }
export type Question = {
	header: string?,
	text: string,
	options: { Option },
	multi: boolean?,
	page: number?,
	pages: number?,
}
export type QuestionProps = {
	question: Question,
	chosen: State<{ [string]: boolean }>,
	on_pick: ((value: string) -> ())?,
	on_close: (() -> ())?,
	closes_on_escape: (() -> boolean)?,
}

export type Approval = {
	-- Which kind it is, unless it brings its own title.
	what: ("command" | "edit" | "other")?,
	title: string?,
	command: string?,
	cwd: string?,
	device: string?,
	detail: string?,
	agent: string?,
	reason: string?,
	-- When nobody's answer becomes a refusal, in seconds.
	["until"]: number?,
	for_task: boolean?,
}
export type ApprovalProps = {
	approval: Approval,
	can_always: () -> boolean,
	on_approve: ((scope: "once" | "always") -> ())?,
	on_deny: (() -> ())?,
	on_say: ((text: string) -> ())?,
	-- What was just answered, while that still shows.
	answer: (() -> string?)?,
}

local function head(kind: string | () -> string, page: string?, on_close: (() -> ())?, close_hint: (() -> string)?): Node
	return ui.row {
		h = 28,
		items = "center",
		gap = "$space.2",
		ui.text {
			function(): string
				return string.upper(if type(kind) == "function" then kind() else kind)
			end,
			text_size = "$font.size.xs",
			line_height = "$font.line.xs",
			weight = "$font.weight.medium",
			letter_spacing = 0.6,
			color = "$text.tertiary",
		},
		if page then Badge { page, size = "sm", tabular = true } else nil,
		ui.div { grow = 1 },
		if on_close
			then IconButton {
				icon = "close",
				label = locale.t("ds.composer_ask.close"),
				tooltip = if close_hint then close_hint() else locale.s("ds.composer_ask.close"),
				size = "sm",
				tone = "quiet",
				mr = ui.raw(-4, "the ×'s glyph sits on the text's edge, its box past it"),
				on_click = on_close,
			}
			else nil,
	}
end

local function key(n: number): Node
	return ui.div {
		w = "$arbor.composer.option.key",
		h = "$arbor.composer.option.key",
		shrink = 0,
		items = "center",
		justify = "center",
		rounded = "$arbor.composer.option.key_radius",
		bg = "$arbor.secondary.bg",
		ui.text {
			tostring(n),
			text_size = "$font.size.xs",
			weight = "$font.weight.medium",
			tabular = true,
			color = "$text.secondary",
		},
	}
end

M.Question = ui.component(function(props: QuestionProps): Node
	local q = props.question
	local chosen = props.chosen
	local function picked(v: string): boolean
		return chosen:get()[v] == true
	end
	local rows: { Node } = {}
	for i, o in q.options do
		local function on(): boolean
			return picked(o.value)
		end
		table.insert(
			rows,
			ui.row {
				mx = ui.raw(-8, "the row's wash hangs a step past the text's edge"),
				pl = "$space.2",
				pr = "$space.2",
				py = "$arbor.space.tight",
				gap = "$arbor.space.snug",
				items = "center",
				rounded = "$arbor.composer.option.radius",
				role = if q.multi then "checkbox" else "radio",
				checked = on,
				label = o.label,
				focusable = true,
				cursor = "pointer",
				bg = "#00000000",
				border = 1,
				border_over = true,
				border_color = function()
					return if on() then "$arbor.composer.option.ring" else "#00000000"
				end,
				hover = { bg = "$hover" },
				active = { bg = "$pressed" },
				focus = control.ring,
				on_click = function()
					if props.on_pick then
						props.on_pick(o.value)
					end
				end,
				on_key = function(e)
					if e.key == " " or e.key == "Enter" then
						if props.on_pick then
							props.on_pick(o.value)
						end
						return true
					end
					return false
				end,
				if i <= 9 then key(i) else ui.div { w = "$arbor.composer.option.key", shrink = 0 },
				ui.column {
					grow = 1,
					min_w = 0,
					gap = 0,
					ui.text {
						o.label,
						literal = true,
						wrap = true,
						text_size = "$font.size.md",
						line_height = "$font.line.md",
						weight = "$font.weight.medium",
						color = "$text.primary",
					},
					if o.detail
						then ui.text {
							o.detail,
							literal = true,
							wrap = true,
							text_size = "$font.size.sm",
							line_height = "$font.line.sm",
							color = "$text.tertiary",
						}
						else nil,
				},
				ui.div {
					w = 14,
					shrink = 0,
					items = "center",
					color = "$accent",
					ui.show(on, Icon { name = "check", size = 14 }),
				},
			}
		)
	end
	local page = if q.pages and q.pages > 1 then `{q.page or 1}/{q.pages}` else nil
	return ui.column {
		w_full = true,
		px = "$space.4",
		pt = "$space.2",
		gap = "$space.1",
		head(q.header or function(): string
			return locale.s("ds.composer_ask.question")
		end, page, props.on_close, if props.closes_on_escape
			then function()
				return locale.s(if (props.closes_on_escape :: () -> boolean)() then "ds.composer_ask.close_esc" else "ds.composer_ask.close")
			end
			else nil),
		ui.column {
			pb = "$space.2",
			gap = "$arbor.space.hair",
			ui.text {
				q.text,
				literal = true,
				wrap = true,
				text_size = "$font.size.lg",
				line_height = "$font.line.lg",
				weight = "$font.weight.medium",
				color = "$text.primary",
			},
			if q.multi
				then ui.text { locale.t("ds.composer_ask.multi"), text_size = "$font.size.sm", line_height = "$font.line.sm", color = "$text.tertiary" }
				else nil,
		},
		ui.column { w_full = true, gap = "$arbor.space.hair", role = if q.multi then "group" else "radiogroup", label = q.text, table.unpack(rows) },
	}
end)

-- One thing the request says of itself: its name, then its words.
local function fact(name: Message, words: string, mono: boolean?): Node
	return ui.row {
		w_full = true,
		gap = "$space.3",
		items = "start",
		ui.text { name, w = 72, shrink = 0, text_size = "$font.size.sm", line_height = "$font.line.sm", color = "$text.tertiary" },
		ui.text {
			words,
			literal = true,
			wrap = true,
			grow = 1,
			min_w = 0,
			font = if mono then "$font.mono" else nil,
			text_size = "$font.size.sm",
			line_height = "$font.line.sm",
			color = "$text.secondary",
		},
	}
end

-- What becomes of it when nobody answers, said again as time goes.
local function deadline(at: number): Node
	local now = ui.use_state(os.time())
	ui.every(15000, function()
		now:set(os.time())
	end)
	return ui.text {
		function(): string
			return locale.s("ds.composer_ask.refused_in", { n = math.max(1, math.ceil((at - now:get()) / 60)) })
		end,
		literal = true,
		shrink = 0,
		font = "$font.mono",
		text_size = "$font.size.sm",
		line_height = "$font.line.sm",
		color = "$text.tertiary",
		tabular = true,
	}
end

local function quiet(words: Message, on_click: (() -> ())?): Node
	return Button { ui.text { words, weight = "$font.weight.medium" }, size = "sm", tone = "ghost", px = ui.raw(10, "a word to its edge"), text_size = "$font.size.md", on_click = on_click }
end
local function yes(id: string, words: Message, on_click: () -> ()): Node
	return Button { ui.text { words }, id = id, size = "md", h = 32, tone = "hot", px = ui.raw(14, "a word to its edge"), rounded = ui.raw(9, "the box's corner less the button's inset"), on_click = on_click }
end

-- The same, in a drawn theme: the question with the theme's sign, a line to answer in words, then the answers.
local DrawnApproval = ui.component(function(given: { props: ApprovalProps, art: any }): Node
	local props, art = given.props, given.art
	local a = props.approval
	local words = ui.use_state("")
	local card_w = ui.use_state(0)
	local ptr = ui.use_state(nil :: { x: number, y: number }?)
	local function text(): string
		return string.match(words:peek(), "^%s*(.-)%s*$") or ""
	end
	local function written(): boolean
		return string.find(words:get(), "%S") ~= nil
	end
	local function say()
		if props.on_say and text() ~= "" then
			props.on_say(text())
			words:set("")
		end
	end
	-- Nothing more to do here once it is answered.
	local function left_to_do(): number
		return if props.answer and props.answer() then 0 else 1
	end
	local notes: { Node } = {}
	if a.detail then
		table.insert(notes, ui.text { a.detail, literal = true, wrap = true, text_size = "$font.size.sm", line_height = "$font.line.sm", color = "$text.secondary" })
	end
	if a.reason then
		table.insert(notes, fact(locale.t("ds.composer_ask.why"), a.reason))
	end
	if a.cwd then
		table.insert(notes, fact(locale.t("ds.composer_ask.where"), if a.device then `{a.cwd} · {a.device}` else a.cwd))
	end
	return ui.column {
		w_full = true,
		role = "group",
		label = locale.t("ds.composer_ask.approval"),
		relative = true,
		on_resize = function(now: { w: number, h: number })
			card_w:set(now.w)
		end,
		on_pointer_move = function(ev: any)
			ptr:set({ x = ev.local_x, y = ev.local_y })
		end,
		on_hover = function(inside: boolean)
			if not inside then
				ptr:set(nil)
			end
		end,
		ui.div {
			id = "theme-ask",
			absolute = true,
			right = 17,
			top = 5,
			pointer_events = "none",
			art.Ask {
				answer = props.answer,
				pointer = function(): { x: number, y: number }?
					local p, w = ptr:get(), card_w:get()
					if not p or w <= 0 then
						return nil
					end
					return { x = p.x - (w - 17 - art.ask_w), y = p.y - 5 }
				end,
			},
		},
		ui.column {
			w_full = true,
			min_h = 100,
			justify = "center",
			pl = ui.raw(19, "level with the words of the box"),
			pr = ui.raw(art.ask_w + 40, "beside the theme's own sign"),
			py = "$space.3",
			gap = "$space.1",
			ui.text {
				a.title or locale.s(`ds.composer_ask.what.{a.what or "other"}`),
				literal = true,
				wrap = true,
				live = "polite",
				text_size = ui.raw(16, "the question"),
				line_height = 24,
				weight = "$font.weight.medium",
				color = "$text.primary",
			},
			if props.answer then ui.show(function(): boolean
				return (props.answer :: any)() ~= nil
			end, ui.text {
				function(): string
					return locale.s(if (props.answer :: any)() == "refuse" then "theme.ask.refused" else "theme.ask.allowed")
				end,
				role = "status",
				literal = true,
				text_size = "$font.size.md",
				line_height = 20,
				color = "$text.secondary",
			}) else nil,
			if a.command
				then ui.scroll {
					w_full = true,
					hidden = function(): boolean
						return props.answer ~= nil and props.answer() ~= nil
					end,
					max_h = 132,
					SelectionMenu { w_full = true, ui.text {
						a.command,
						literal = true,
						wrap = true,
						font = "$font.mono",
						text_size = "$font.size.sm",
						line_height = 20,
						color = "$text.secondary",
					} },
				}
				else nil,
			table.unpack(notes),
		},
		if a["until"] then ui.row { px = ui.raw(19, "level with the words of the box"), pb = "$space.2", opacity = left_to_do, deadline(a["until"]) } else nil,
		ui.div { h = 1, mx = ui.raw(19, "level with the words of the box"), bg = "$arbor.page.edge" },
		if props.on_say
			then ui.input {
				id = "ask-say",
				value = words,
				label = locale.t("theme.ask.say"),
				placeholder = locale.t("theme.ask.say"),
				w_full = true,
				h = 48,
				rounded = 0,
				px = ui.raw(19, "level with the words of the box"),
				pb = ui.raw(2, "a little over its middle, as the box to write in"),
				border = 0,
				focus = { border = 0, outline = 0 },
				bg = "#00000000",
				placeholder_color = "$text.secondary",
				text_size = ui.raw(15, "as the box to write in"),
				color = "$text.primary",
				on_key = function(e: any): boolean
					if e.key == "Enter" then
						say()
						return true
					end
					return false
				end,
			}
			else nil,
		if art.Wire
			then ui.div {
				w_full = true,
				px = ui.raw(20, "the wire's inset"),
				(art.Wire :: any) {
					state = function(): "rest" | "work" | "ask" | "voice"
						return if left_to_do() == 1 then "ask" else "rest"
					end,
					text = function(): string
						return words:get()
					end,
				},
			}
			else nil,
		ui.row {
			w_full = true,
			h = if art.Wire then 48 else 54,
			opacity = left_to_do,
			pointer_events = function(): string
				return if left_to_do() == 1 then "auto" else "none"
			end,
			px = ui.raw(7, "as the box to write in"),
			pt = if art.Wire then 0 else ui.raw(6, "as the box to write in"),
			gap = "$space.1",
			items = "center",
			quiet(locale.t("theme.ask.refuse"), props.on_deny),
			ui.div { grow = 1 },
			ui.show(function(): boolean
				return props.can_always() and not written()
			end, quiet(locale.t("theme.ask.always_task"), function()
				if props.on_approve then
					props.on_approve("always")
				end
			end)),
			-- What is written goes before a yes.
			ui.show(written, yes("ask-send", locale.t("theme.send"), say), yes("ask-allow", locale.t("ds.composer.allow"), function()
				if props.on_approve then
					props.on_approve("once")
				end
			end)),
		},
	}
end)

-- What the agent asks leave for, in place of the box to write in: what, why, where, and the answers.
local ArborApproval = ui.component(function(props: ApprovalProps): Node
	local a = props.approval
	local what = a.what or "other"
	return ui.column {
		w_full = true,
		px = "$space.4",
		pt = "$space.3",
		gap = "$space.2",
		role = "group",
		label = locale.t("ds.composer_ask.approval"),
		relative = true,
		ui.row {
			w_full = true,
			gap = "$space.2",
			justify = "between",
			items = "center",
			ui.text {
				if a.agent then locale.s("ds.composer_ask.from", { agent = a.agent }) else locale.s("ds.composer_ask.approval"),
				literal = true,
				truncate = true,
				min_w = 0,
				font = "$font.mono",
				text_size = "$font.size.sm",
				line_height = "$font.line.sm",
				color = "$text.tertiary",
			},
			if a["until"] then deadline(a["until"]) else nil,
		},
		ui.text {
			a.title or locale.s(`ds.composer_ask.what.{what}`),
			literal = true,
			wrap = true,
			live = "polite",
			text_size = "$font.size.lg",
			line_height = "$font.line.lg",
			weight = "$font.weight.bold",
			color = "$text.primary",
		},
		if a.command
			then ui.row { w_full = true, ui.scroll {
				grow = 1,
				min_w = 0,
				max_h = 176,
				px = "$space.3",
				py = "$space.2",
				rounded = "$arbor.composer.chip.radius",
				bg = "$arbor.code.wash",
				border = 1,
				border_color = "$arbor.prose.code.edge",
				SelectionMenu { w_full = true, ui.text {
					a.command,
					literal = true,
					wrap = true,
					font = "$font.mono",
					text_size = "$arbor.prose.code.size",
					line_height = "$arbor.prose.code.line",
					color = "$text.primary",
				} },
			} }
			else nil,
		if a.detail
			then ui.text { a.detail, literal = true, wrap = true, text_size = "$font.size.sm", line_height = "$font.line.sm", color = "$text.secondary" }
			else nil,
		ui.column {
			w_full = true,
			gap = "$arbor.space.hair",
			if a.reason then fact(locale.t("ds.composer_ask.why"), a.reason) else nil,
			if a.cwd then fact(locale.t("ds.composer_ask.where"), if a.device then `{a.cwd} · {a.device}` else a.cwd) else nil,
		},
		ui.row {
			w_full = true,
			pt = "$space.1",
			gap = "$space.2",
			wrap = true,
			Button {
				locale.t("ds.composer.allow"),
				size = "md",
				tone = "primary",
				on_click = function()
					if props.on_approve then
						props.on_approve("once")
					end
				end,
			},
			ui.show(props.can_always, Button {
				locale.t("ds.composer.always_allow"),
				size = "md",
				tone = "secondary",
				on_click = function()
					if props.on_approve then
						props.on_approve("always")
					end
				end,
			}),
			Button { locale.t("ds.composer.deny"), size = "md", tone = "secondary", on_click = props.on_deny },
		},
	}
end)

function M.Approval(props: ApprovalProps): Node
	return theme_art.Switch(function(art): Node
		return DrawnApproval { props = props, art = art }
	end, function(): Node
		return ArborApproval(props)
	end, { w_full = true })
end

return M
