-- The first page of the settings in a drawn theme: how the app looks and moves, the accounts, what a new task may do and what may interrupt. Everything else keeps its own page (screens/shell/settings).

local ds = require("@ds")
local agents = require("@account/agents")
local control = require("@ds/control")
local locale = require("@ds/locale")
local motion = require("@ds/motion")
local prefers = require("@ds/prefers")
local choice_rows = require("@ds/choice_rows")
local appearance = require("@app/screens/settings/appearance")
local notifications = require("@app/screens/settings/notifications")
local new_task = require("@app/screens/chat/new_task")
local route = require("@app/screens/shell/route")

local M = {}

M.ID = "main"
M.PARTS = { "look", "agents", "access", "notify" }
M.ICONS = { look = "palette", agents = "widget", access = "shield-check", notify = "bell" }

-- The part its list points at, and the one it was just asked for.
M.at = ui.state("settings_main_at", "look")
local asked = ui.state("settings_main_asked", { n = 0, part = "look" })
local refs: { [string]: Ref } = {}

function M.show(part: string)
	M.at:set(part)
	asked:set({ n = asked:peek().n + 1, part = part })
	route.settings(M.ID)
end

local function part(id: string, about: Message, body: Node): Node
	local here = ui.ref()
	refs[id] = here
	return ui.column {
		ref = here,
		id = `settings-{id}`,
		w_full = true,
		pb = ui.raw(32, "between two parts"),
		ui.text { ui.t(`theme.settings.{id}`), role = "heading", text_size = ui.raw(15, "a part's title"), line_height = 22, weight = "$font.weight.semibold", color = "$text.primary" },
		ui.text { about, w_full = true, wrap = true, pt = "$arbor.space.hair", pb = ui.raw(14, "a part's words to what it holds"), text_size = "$font.size.md", line_height = 20, color = "$text.secondary" },
		body,
	}
end

local function motion_choice(): Node
	local value = ui.use_state("full")
	ui.effect(function()
		value:set(if motion.reduced() then "off" elseif motion.calm:get() then "calm" else "full")
	end)
	return ui.row {
		id = "settings-motion",
		w_full = true,
		pt = ui.raw(18, "under the themes"),
		gap = "$space.3",
		items = "center",
		ui.column {
			grow = 1,
			min_w = 0,
			ui.text { ui.t("theme.settings.motion"), text_size = "$font.size.md", line_height = 20, weight = "$font.weight.medium", color = "$text.primary" },
			ui.text {
				function(): string
					return locale.s(if prefers.reduced_motion:get() then "settings.appearance.reduce_motion.system_on" else "theme.settings.motion_about")
				end,
				literal = true,
				w_full = true,
				wrap = true,
				text_size = "$font.size.sm",
				line_height = 18,
				color = "$text.secondary",
			},
		},
		ds.Segmented {
			sunk = true,
			part_h = 28,
			value = value,
			label = ui.t("theme.settings.motion"),
			on_change = function(now: string)
				ui.batch(function()
					motion.reduce:set(now == "off")
					motion.calm:set(now == "calm")
				end)
			end,
			options = {
				{ value = "full", label = ui.t("theme.settings.motion_full") },
				{ value = "calm", label = ui.t("theme.settings.motion_calm") },
				{ value = "off", label = ui.t("theme.settings.motion_off") },
			} :: any,
		},
	}
end

local DOTS, PITCH = 30, 7
type Row = { id: string, name: string, mark: string?, plan: string?, left: number?, resets: number? }

local function rows(): { Row }
	local out: { Row } = {}
	local by = agents.on_device:get()[""] or {}
	local names: { [string]: any } = {}
	for _, a in agents.now:get().list do
		names[a.id] = a
	end
	for _, id in { "claude-code", "codex" } do
		local known = names[id]
		local accounts = by[id] or {}
		local own: any = nil
		for _, account in accounts do
			if account.active ~= false then
				own = own or account
			end
		end
		if own or known then
			local left: number?, resets: number? = nil, nil
			for _, w in (own and own.windows) or {} do
				if left == nil or 1 - w.used < left then
					left, resets = 1 - w.used, w.resets
				end
			end
			table.insert(out, { id = id, name = if id == "codex" then "Codex" else "Claude", mark = if id == "codex" then "openai" else "claude", plan = if own then own.plan or "" else nil, left = left, resets = resets })
		end
	end
	return out
end

local function gauge(left: () -> number): Node
	return ui.canvas {
		w = DOTS * PITCH,
		h = 8,
		aria_hidden = true,
		draw = function(c: any)
			local full = math.floor(left() * DOTS + 0.5)
			for i = 1, DOTS do
				c:circle((i - 0.5) * PITCH, 4, if i <= full then 2.3 else 1.0, if i <= full then "$text.primary" else "$text.secondary")
			end
		end,
	}
end

local function account_row(id: string, now: () -> Row): Node
	local function open()
		route.settings("providers")
	end
	return ui.row {
		id = `settings-agent-{id}`,
		role = "button",
		label = function(): string
			return now().name
		end,
		focusable = true,
		focus = control.ring,
		w_full = true,
		min_h = 60,
		px = "$space.4",
		py = "$space.2",
		gap = ui.raw(14, "an agent's sign to its name"),
		items = "center",
		cursor = "pointer",
		hover = { bg = "$hover" },
		on_click = open,
		on_key = function(e: any): boolean?
			if e.key == "Enter" or e.key == " " then
				open()
				return true
			end
			return nil
		end,
		ui.svg { src = `assets/icons/{now().mark}-mark.svg`, w = 22, h = 22, shrink = 0, aria_hidden = true, tint = "currentColor", color = "$text.primary" },
		ui.column {
			grow = 1,
			min_w = 0,
			ui.text {
				function(): string
					return now().name
				end,
				literal = true,
				text_size = "$font.size.md",
				line_height = 20,
				weight = "$font.weight.medium",
				color = "$text.primary",
			},
			ui.text {
				function(): string
					local plan = now().plan
					return if plan == nil then locale.s("theme.settings.signed_out") elseif plan == "" then locale.s("theme.settings.signed_in") else locale.s("theme.settings.signed_in_plan", { plan = plan })
				end,
				literal = true,
				w_full = true,
				truncate = true,
				text_size = "$font.size.sm",
				line_height = 20,
				color = "$text.secondary",
			},
		},
		ui.show(function(): boolean
			return now().left ~= nil
		end, ui.column {
			gap = ui.raw(5, "the dots to their words"),
			shrink = 0,
			gauge(function(): number
				return now().left or 0
			end),
			ui.text {
				function(): string
					local r = now()
					local pct = math.floor((r.left or 0) * 100 + 0.5)
					if not r.resets then
						return locale.s("theme.settings.left", { pct = pct })
					end
					return locale.s("theme.settings.left_until", { pct = pct, when = require("@app/screens/bots/format").next_time(r.resets) })
				end,
				literal = true,
				text_size = "$font.size.sm",
				line_height = 16,
				color = "$text.secondary",
				tabular = true,
			},
		}),
	}
end

local function accounts(): Node
	local list = ui.computed(rows)
	return ui.column {
		w_full = true,
		overflow = "hidden",
		rounded = ui.raw(12, "the page's own corner"),
		border = 1,
		border_color = "$arbor.page.edge",
		ui.each(list, function(r: Row, i: number, now: State<Row>): Node
			return ui.column {
				w_full = true,
				if i > 1 then ui.div { w_full = true, h = 1, bg = "$arbor.page.edge" } else nil,
				account_row(r.id, function(): Row
					return now:get()
				end),
			}
		end, {
			key = function(r: Row): string
				return r.id
			end,
			w_full = true,
		}),
		ui.show(function(): boolean
			return #list:get() == 0
		end, ui.row {
			w_full = true,
			px = "$space.4",
			py = "$space.3",
			items = "center",
			ui.text { ui.t("theme.settings.no_agent"), grow = 1, text_size = "$font.size.md", color = "$text.secondary" },
			ds.Button {
				ui.t("theme.settings.add_agent"),
				tone = "secondary",
				size = "sm",
				on_click = function()
					route.settings("providers")
				end,
			},
		}),
	}
end

function M.view(): Node
	agents.watch_device("")
	notifications.read()
	local column = ui.ref()
	-- Brings the part asked for to the top.
	local seen = 0
	ui.effect(function()
		local want = asked:get()
		if want.n == seen or want.n == 0 then
			return
		end
		seen = want.n
		ui.after(40, function()
			local el = refs[want.part] and refs[want.part]:peek()
			local box = column:peek()
			if el and box then
				local settings: any = require("@app/screens/shell/settings")
				settings.scroll:set(if want.part == "look" then 0 else math.max(0, (el.y or 0) - (box.y or 0)))
			end
		end)
	end)
	local function access(key: string): choice_rows.Choice
		return { value = key, label = ui.t(`ds.composer.access.{key}`), about = ui.t(`theme.settings.access_{key}`) }
	end
	return ui.column {
		ref = column,
		id = "settings-main",
		w_full = true,
		max_w = 672,
		part("look", ui.t("theme.settings.look_about"), ui.column {
			w_full = true,
			appearance.Themes(),
			motion_choice(),
		}),
		part("agents", ui.t("theme.settings.agents_about"), accounts()),
		part(
			"access",
			ui.t("theme.settings.access_about"),
			choice_rows.Rows {
				id = "settings-access-choice",
				label = ui.t("theme.settings.access"),
				value = new_task.access,
				on_choose = new_task.set_access,
				name_w = 128,
				choices = { access("read_only"), access("supervised"), access("edits"), access("auto"), access("full") },
			}
		),
		part("notify", ui.t("theme.settings.notify_about"), ui.column {
			w_full = true,
			notifications.Banners(),
			ds.Button {
				ui.t("theme.settings.sounds"),
				id = "settings-sounds",
				tone = "ghost",
				size = "sm",
				self = "start",
				mt = "$space.2",
				on_click = function()
					route.settings("notifications")
				end,
			},
		}),
	}
end

return M
