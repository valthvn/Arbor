-- A new Bot, in a drawn theme: what it should do, when it runs and what it may do, with the Bot growing beside them. What isn't asked here is in its form (screens/bots/form), where it is changed later.

local ds = require("@ds")
local bots = require("@account/bots")
local control = require("@ds/control")
local locale = require("@ds/locale")
local theme_art = require("@ds/theme_art")
local choice_rows = require("@ds/choice_rows")
local sessions = require("@account/sessions")
local route = require("@app/screens/shell/route")
local Day = require("@app/screens/bots/day")
local Side = require("@app/screens/bots/side")
local form = require("@app/screens/bots/form")
local format = require("@app/screens/bots/format")

local M = {}

M.open = ui.state("bot_new_open", false)

local when = ui.state("bot_new_when", "hour")
local may = ui.state("bot_new_may", "ask")
local start = ui.state("bot_new_start", "")

local ALL_DAYS = { "mon", "tue", "wed", "thu", "fri", "sat", "sun" }
local WHEN: { [string]: bots.When } = {
	hour = { kind = "every", minutes = 60 },
	morning = { kind = "weekly", weekdays = ALL_DAYS, hour = 9, minute = 0 },
	evening = { kind = "weekly", weekdays = ALL_DAYS, hour = 18, minute = 0 },
	change = { kind = "every", minutes = 15 },
}
local STARTS = { { id = "issues", when = "hour" }, { id = "builds", when = "change" }, { id = "deps", when = "morning" }, { id = "day", when = "evening" } }

local fields = form.fields
local function has(value: State<string>): boolean
	return string.find(value:get(), "%S") ~= nil
end

function M.show()
	form.begin()
	when:set("hour")
	may:set("ask")
	start:set("")
	local at = route.project:peek()
	if at and at.id then
		fields.project:set(at.id)
	end
	M.open:set(true)
end

function M.close()
	M.open:set(false)
end

-- Another page takes its place.
local shown_at: string? = nil
ui.effect(function()
	local now = route.current:get()
	local at = `{now.name}|{now.session or ""}|{now.page or ""}`
	if at ~= shown_at then
		shown_at = at
		if M.open:peek() then
			M.open:set(false)
		end
	end
end)

function M.on(): boolean
	return M.open:get() and theme_art.on() and route.current:get().name ~= "settings"
end

local function first_at(): number
	local w = WHEN[when:get()]
	local now = os.time()
	if w.kind == "every" then
		return now + w.minutes * 60
	end
	local d = os.date("*t", now) :: any
	local ahead = (w.hour * 60 + (w.minute or 0)) - (d.hour * 60 + d.min)
	return now - d.sec + (if ahead > 0 then ahead else ahead + 24 * 60) * 60
end

local function project_name(): string?
	for _, p in sessions.projects:get() do
		if p.id == fields.project:get() then
			return p.name
		end
	end
	return nil
end

local function block(title: Message, body: Node, more: { [string]: any }?): Node
	local box: { [any]: any } = {
		w_full = true,
		gap = "$space.2",
		ui.text { title, role = "heading", text_size = "$font.size.md", line_height = 20, weight = "$font.weight.medium", color = "$text.primary" },
		body,
	}
	for k, v in more or {} do
		box[k] = v
	end
	return ui.column(box)
end

local function pill(id: string, words: Message, on: () -> boolean, press: () -> ()): Node
	return ui.row {
		id = id,
		role = "button",
		pressed = on,
		focusable = true,
		focus = control.ring,
		h = 28,
		shrink = 0,
		px = "$space.3",
		items = "center",
		rounded = "$radius.full",
		cursor = "pointer",
		bg = function(): string
			return if on() then "$zeron.selected.flat.bg" else "#00000000"
		end,
		border = function(): number
			return if on() then 0 else 1
		end,
		border_color = "$zeron.page.edge",
		hover = { bg = "$hover" },
		on_click = press,
		on_key = function(e: any): boolean?
			if e.key == "Enter" or e.key == " " then
				press()
				return true
			end
			return nil
		end,
		ui.text {
			words,
			text_size = "$font.size.md",
			color = function(): string
				return if on() then "$text.primary" else "$text.secondary"
			end,
		},
	}
end

local function project_field(): Node
	return ui.presence(function(): string
		local ids = {}
		for _, p in sessions.projects:get() do
			table.insert(ids, p.id)
		end
		return table.concat(ids, "|")
	end, function(): Node
		local options: { any } = {}
		for _, p in sessions.projects:peek() do
			table.insert(options, { value = p.id, label = p.name })
		end
		table.insert(options, { value = "none", label = locale.s("bots.form.no_project") })
		-- A few stand side by side.
		return if #options <= 3
			then ds.Segmented { value = fields.project, label = ui.t("bots.form.project"), options = options, fill = true, boxed = true }
			else ds.Select { value = fields.project, name = ui.t("bots.form.project"), w_full = true, options = options }
	end, { w_full = true })
end

-- `under`: what comes after the questions where the page is too narrow for two columns.
local function ask(under: Node?): Node
	local starts: { Node } = { ui.text { ui.t("theme.new_bot.start"), mr = "$space.1", text_size = "$font.size.sm", color = "$text.secondary" } }
	for _, s in STARTS do
		table.insert(
			starts,
			pill(`bot-new-start-{s.id}`, ui.t(`theme.new_bot.{s.id}.title`), function(): boolean
				return start:get() == s.id
			end, function()
				ui.batch(function()
					fields.name:set(locale.s(`theme.new_bot.{s.id}.name`))
					fields.mission:set(locale.s(`theme.new_bot.{s.id}.mission`))
					when:set(s.when)
					start:set(s.id)
				end)
			end)
		)
	end
	local function row(key: string, value: string): choice_rows.Choice
		return { value = value, label = ui.t(`theme.new_bot.{key}.{value}`), about = ui.t(`theme.new_bot.{key}.{value}_about`) }
	end
	return ui.scroll {
		id = "bot-new-ask",
		grow = 1,
		min_w = 0,
		h_full = true,
		ui.column {
			w_full = true,
			items = "center",
			ui.column {
				w_full = true,
				max_w = 640,
				px = ui.raw(24, "the page's inset"),
				pt = ui.raw(16, "under the page's first line"),
				pb = "$space.6",
				gap = ui.raw(26, "between two questions"),
				block(
					ui.t("theme.new_bot.what"),
					ui.column {
						w_full = true,
						gap = ui.raw(10, "the box to where to start from"),
						ds.TextArea { value = fields.mission, name = ui.t("theme.new_bot.what"), placeholder = ui.t("theme.new_bot.what_hint"), rows = 2, max_rows = 8, size = "lg", large = true, w_full = true, autofocus = true },
						ui.row { w_full = true, flex_wrap = true, items = "center", gap = ui.raw(6, "between two starting points"), table.unpack(starts) },
					},
					{ id = "bot-new-mission" }
				),
				ui.row {
					w_full = true,
					gap = ui.raw(20, "the drawn themes' inset"),
					flex_wrap = under ~= nil,
					items = "start",
					block(ui.t("bots.form.name"), ds.TextField { value = fields.name, name = ui.t("bots.form.name"), placeholder = ui.t("theme.new_bot.name_hint"), size = "lg", w_full = true }, { id = "bot-new-name", grow = 1, basis = 0, min_w = if under then 220 else 0 }),
					block(ui.t("bots.form.project"), project_field(), { id = "bot-new-project", grow = 1, basis = 0, min_w = if under then 220 else 0 }),
				},
				block(ui.t("theme.new_bot.when"), choice_rows.Rows {
					id = "bot-new-when",
					label = ui.t("theme.new_bot.when"),
					value = function(): any
						return when:get()
					end,
					on_choose = function(value: string)
						when:set(value)
					end,
					choices = { row("runs", "hour"), row("runs", "morning"), row("runs", "evening"), row("runs", "change") },
				}),
				block(ui.t("theme.new_bot.may"), choice_rows.Rows {
					id = "bot-new-may",
					label = ui.t("theme.new_bot.may"),
					value = function(): any
						return may:get()
					end,
					on_choose = function(value: string)
						may:set(value)
					end,
					choices = { row("does", "tell"), row("does", "ask") },
				}),
				under,
			},
		},
	}
end

local function preview(beside: boolean): Node
	local function ready(): boolean
		return has(fields.name) and has(fields.mission)
	end
	local function line(): string
		local project = project_name()
		local runs = locale.s(`theme.new_bot.line.{when:get()}`)
		return if project then locale.s("theme.new_bot.on", { when = runs, project = project }) else runs
	end
	local body: { [any]: any } = {
			w_full = true,
			theme_art.Switch(function(art): Node
				return if art.Seed
					then ui.column {
						w_full = true,
						(art.Seed :: any) {
							full = function(): number
								return (if has(fields.mission) then 0.7 else 0) + (if has(fields.name) then 0.3 else 0)
							end,
						},
						ui.div { w_full = true, h = 1, bg = "$zeron.page.edge" },
					}
					else ui.div {}
			end, nil, { w_full = true }),
			ui.column {
				w_full = true,
				px = if beside then ui.raw(20, "the drawn themes' inset") else 0,
				pt = ui.raw(18, "under its drawing"),
				pb = ui.raw(20, "the drawn themes' inset"),
				gap = ui.raw(18, "between its parts"),
				ui.column {
					w_full = true,
					gap = "$zeron.space.hair",
					ui.text {
						function(): string
							return if has(fields.name) then fields.name:get() else locale.s("theme.new_bot.yours")
						end,
						literal = true,
						w_full = true,
						wrap = true,
						text_size = ui.raw(18, "the new Bot's name"),
						line_height = 26,
						weight = "$font.weight.semibold",
						color = "$text.primary",
					},
					ui.text { line, id = "bot-new-line", literal = true, w_full = true, wrap = true, text_size = "$font.size.md", color = "$text.secondary" },
				},
				ui.column {
					w_full = true,
					gap = ui.raw(6, "a title to its drawing"),
					ui.text { ui.t("theme.new_bot.day_like"), text_size = "$font.size.sm", color = "$text.secondary" },
					ui.presence(function(): string
						return when:get()
					end, function(): Node
						return Side.Hours {
							tall = true,
							hours = function(): { string? }
								local out = table.create(24, "")
								if when:get() ~= "change" then
									for hour in Day.of_when(WHEN[when:get()]) do
										out[hour + 1] = "looked"
									end
								end
								return out
							end,
							said = line,
						}
					end, { w_full = true }),
				},
				ui.column {
					w_full = true,
					gap = ui.raw(10, "what comes next, then its button"),
					ui.text {
						function(): string
							if when:get() == "change" then
								return locale.s("theme.new_bot.first_change")
							end
							return locale.s("theme.new_bot.first", { when = format.when_at(first_at()) })
						end,
						literal = true,
						w_full = true,
						wrap = true,
						text_size = "$font.size.md",
						line_height = 20,
						color = "$text.primary",
					},
					ds.Button {
						ui.text { ui.t("theme.new_bot.create"), weight = "$font.weight.semibold" },
						id = "bot-new-create",
						tone = "hot",
						size = "md",
						h = 36,
						rounded = ui.raw(10, "a wide button's corner"),
						w_full = true,
						busy = function(): boolean
							return fields.busy:get()
						end,
						disabled = function(): boolean
							return not ready() or fields.busy:get()
						end,
						on_click = function()
							form.create({ { instruction = locale.s(`theme.new_bot.routine.{when:peek()}`), when = WHEN[when:peek()], enabled = true } }, may:peek() == "tell")
						end,
					},
					ui.show(function(): boolean
						return fields.error:get() ~= "" or not ready()
					end, ui.text {
						function(): string
							return if fields.error:get() ~= "" then fields.error:get() else locale.s("theme.new_bot.needs")
						end,
						role = "status",
						literal = true,
						w_full = true,
						wrap = true,
						text_size = "$font.size.sm",
						color = function(): string
							return if fields.error:get() ~= "" then "$danger" else "$text.secondary"
						end,
					}),
				},
			},
	}
	if not beside then
		body.id = "bot-new-preview"
		return ui.column(body)
	end
	return ui.scroll { id = "bot-new-preview", role = "group", w = Side.W, shrink = 0, h_full = true, ui.column(body) }
end

local BESIDE = 760

function M.Page(): Node
	local wide = ui.state("bot_new_wide", true)
	return ui.column {
		on_resize = function(size: { w: number, h: number })
			local now = size.w >= BESIDE
			if size.w > 0 and wide:peek() ~= now then
				wide:set(now)
			end
		end,
		id = "bot-new",
		role = "group",
		label = ui.t("theme.bot.new"),
		absolute = true,
		left = 0,
		top = 0,
		right = 0,
		bottom = 0,
		bg = "$zeron.page.bg",
		pointer_events = "auto",
		on_key = function(e: any): boolean?
			if e.key == "Escape" then
				M.close()
				return true
			end
			return nil
		end,
		ui.row {
			w_full = true,
			grow = 1,
			min_h = 0,
			ui.show(function(): boolean
				return wide:get()
			end, function(): Node
				return ui.row {
					w_full = true,
					h_full = true,
					ask(),
					ui.div { w = 1, h_full = true, shrink = 0, bg = "$zeron.page.edge" },
					preview(true),
				}
			end, function(): Node
				return ask(preview(false))
			end),
		},
	}
end

return M
