-- The left column of a drawn theme: a new task, Lead, then the tasks by whose turn it is, and the Bots. What a row's menu, its drag and the column's width do is the sidebar's (screens/shell/sidebar).

local ds = require("@ds")
local bots = require("@account/bots")
local agents = require("@account/agents")
local nemo = require("@account/nemo")
local control = require("@ds/control")
local locale = require("@ds/locale")
local motion = require("@ds/motion")
local seam = require("@ds/seam")
local Status = require("@ds/status")
local ContextMenu = require("@ds/context_menu")
local theme_art = require("@ds/theme_art")
local updates = require("@app/screens/shell/updates")
local bot_format = require("@app/screens/bots/format")
local fit = require("@app/screens/shell/fit")
local route = require("@app/screens/shell/route")
local tasks = require("@app/screens/shell/tasks")
local view = require("@app/screens/shell/view")

export type Props = {
	collapsed: State<boolean>,
	limit: (() -> number)?,
	top: (number | () -> number)?,
	width: State<number>,
	order: State<{ string }>,
	menu: (id: string) -> { any }?,
	jump_hints: () -> boolean,
	tip: Node?,
	on_settings: () -> (),
	settings_open: () -> boolean,
}

local ROW, HEAD, LEAD, RADIUS, PAD = 30, 26, 16, 7, 8
-- Of the finished ones, the latest: the rest are a press away.
local DONE = 6

local function row(props: {
	id: string?,
	class: string?,
	lead: Node,
	words: string | Message | () -> string,
	note: (() -> string)?,
	note_ink: (() -> string)?,
	quiet: boolean?,
	strong: boolean?,
	selected: () -> boolean,
	on_click: () -> (),
	[string]: any,
}): Node
	local box: { [any]: any } = {
		id = props.id,
		class = props.class,
		role = "button",
		focusable = true,
		focus = control.ring,
		w_full = true,
		h = ROW,
		shrink = 0,
		px = ui.raw(10, "a row's words, in from its wash"),
		gap = ui.raw(10, "between a row's sign and its words"),
		items = "center",
		rounded = ui.raw(RADIUS, "a row's corner in the drawn themes"),
		cursor = "pointer",
		bg = function(): string
			return if props.selected() then "$zeron.selected.flat.bg" else "#00000000"
		end,
		hover = { bg = "$hover" },
		on_click = props.on_click,
		on_key = function(e: any): boolean?
			if (e.key == "Enter" or e.key == " ") and not (e.cmd or e.ctrl or e.alt) then
				props.on_click()
				return true
			end
			return nil
		end,
		ui.div { w = LEAD, h = LEAD, shrink = 0, items = "center", justify = "center", color = "$text.primary", props.lead },
		ds.FadeText {
			props.words :: any,
			literal = type(props.words) == "function",
			grow = 1,
			min_w = 0,
			text_size = "$font.size.md",
			weight = if props.strong then "$font.weight.medium" else "$font.weight.regular",
			color = if props.quiet then "$text.secondary" else "$text.primary",
		},
		if props.note
			then ui.text {
				props.note,
				literal = true,
				shrink = 0,
				max_w = 96,
				truncate = true,
				text_size = "$font.size.sm",
				color = props.note_ink or "$text.secondary",
				tabular = true,
			}
			else nil,
	}
	for _, name in { "label", "provide", "on_drag", "on_drag_end", "context_menu", "on_aux_click" } do
		box[name] = props[name]
	end
	return ui.row(box)
end

local function heading(words: Message, button: Node?): Node
	return ui.row {
		w_full = true,
		h = HEAD,
		shrink = 0,
		pl = ui.raw(10, "level with the rows"),
		pr = "$space.1",
		items = "center",
		justify = "between",
		ui.text { words, role = "heading", text_size = "$font.size.sm", color = "$text.secondary" },
		button,
	}
end

-- How long ago, then the day of the week, then the date.
local function ago(at: number): string
	local t = Status.since(at)
	if t < 60 then
		return locale.s("time.now")
	elseif t < 3600 then
		return locale.s("theme.ago.minutes", { n = t // 60 })
	elseif t < 86400 then
		return locale.s("theme.ago.hours", { n = t // 3600 })
	elseif t < 6 * 86400 then
		return locale.weekday(os.time() - t)
	end
	return locale.month_day(os.time() - t)
end

local function shown(id: string): boolean
	local now = route.current:get()
	return now.name == "session" and now.session == id
end

local seed_of = theme_art.seed

local function task_row(props: Props, id: string, of: () -> { tasks.Task }): Node
	local function now(): tasks.Task?
		for _, task in of() do
			if task.id == id then
				return task
			end
		end
		return nil
	end
	local first = now()
	local state = if first then first.state else "done"
	local splits: any = require("@app/screens/shell/split")
	return ContextMenu {
		w_full = true,
		items = function(): any
			return props.menu(id)
		end,
		row {
			class = "session-row",
			provide = { session = id },
			label = function(): string
				local task = now()
				return if task then (if task.detail ~= "" then `{task.title}, {task.detail}` else task.title) else ""
			end,
			lead = theme_art.Switch(function(art): Node
				return art.Mark(state, 15, seed_of(id))
			end),
			words = function(): string
				local task = now()
				return if task then task.title else ""
			end,
			strong = state == "ask",
			quiet = state == "done",
			note = function(): string
				if props.jump_hints() then
					local at = table.find(props.order:get(), id)
					if at and at <= 9 then
						return ui.shortcut_text(`cmd+{at}`)
					end
				end
				local task = now()
				if not task then
					return ""
				end
				return if state == "done" then ago(task.updated) else task.project or ""
			end,
			selected = function(): boolean
				return shown(id)
			end,
			on_click = function()
				route.open_session(id)
			end,
			on_drag = function(): any
				splits.dragging:set(true)
				return { session = id }
			end,
			on_drag_end = function()
				splits.dragging:set(false)
			end,
		},
	}
end

local function task_group(props: Props, name: string, of: () -> { tasks.Task }): Node
	local ids = ui.computed(function(): { string }
		local out: { string } = {}
		for _, task in of() do
			table.insert(out, task.id)
		end
		return out
	end)
	return ui.show(function(): boolean
		return #ids:get() > 0
	end, ui.column {
		id = `nav-{name}`,
		role = "group",
		label = ui.t(`theme.group.{name}`),
		w_full = true,
		shrink = 0,
		pt = ui.raw(14, "between two groups"),
		gap = ui.raw(1, "between rows"),
		heading(ui.t(`theme.group.{name}`)),
		ui.each(ids, function(id: string): Node
			return task_row(props, id, of)
		end, {
			key = function(id: string): string
				return id
			end,
			w_full = true,
			gap = 1,
		}),
	})
end

local function bot_group(): Node
	local ids = ui.computed(function(): { string }
		local out: { string } = {}
		for _, bot in bots.now:get().bots do
			table.insert(out, bot.id)
		end
		return out
	end)
	local over = ui.use_state(false)
	local none = ui.computed(function(): boolean
		return #ids:get() == 0
	end)
	return ui.column {
		id = "nav-bots",
		on_hover = function(inside: boolean)
			over:set(inside)
		end,
		role = "group",
		label = ui.t("bots.title"),
		w_full = true,
		shrink = 0,
		pt = ui.raw(14, "between two groups"),
		gap = ui.raw(1, "between rows"),
		heading(ui.t("bots.title"), ds.IconButton {
			id = "nav-new-bot",
			icon = "plus",
			label = ui.t("bots.new"),
			size = "sm",
			tone = "quiet",
			-- Under the pointer, or the focus; always, before there is a bot.
			opacity = function(): number
				return if over:get() or none:get() then 1 else 0
			end,
			focus = { opacity = 1 },
			on_click = function()
				require("@app/screens/bots/form").open()
			end,
		}),
		ui.each(ids, function(id: string): Node
			local function now(): bots.Bot?
				return bots.by_id(id)
			end
			return row {
				class = "bot-row",
				label = function(): string
					local bot = now()
					return if bot then bot_format.label(bot) else ""
				end,
				lead = ui.presence(function(): string
					local bot = now()
					return if bot then bot.face else ""
				end, function(face: string): Node
					local own = if face == "" then ui.div {} else ds.BotFace { face = face, size = 16 }
					return theme_art.Switch(function(art): Node
						return if art.Bot then (art.Bot :: any)(16, seed_of(id)) else own
					end)
				end),
				words = function(): string
					local bot = now()
					return if bot then bot.name else ""
				end,
				note = function(): string
					local bot = now()
					if not bot then
						return ""
					end
					local new = bot_format.badge(bot)
					if new then
						return locale.s("theme.new_from_bot", { n = new })
					end
					-- The hour alone, up to the same hour tomorrow.
					local at = bots.next_at(bot)
					return if not bot_format.state(bot) and at and at - os.time() < 86400 then bot_format.time_of_day(at) else bot_format.state_word(bot)
				end,
				selected = function(): boolean
					local bot = now()
					return bot ~= nil and shown(bot.chat_id)
				end,
				on_click = function()
					local bot = now()
					if bot then
						route.open_session(bot.chat_id)
					end
				end,
			}
		end, {
			key = function(id: string): string
				return id
			end,
			w_full = true,
			gap = 1,
		}),
	}
end

type NavQuota = { id: string, name: string, left: number, windows: { { label: string, used: number } } }

local NAV_QUOTA_DOTS, NAV_QUOTA_PITCH = 8, 6

local function quota_items(): { NavQuota }
	local out: { NavQuota } = {}
	local by = agents.on_device:get()[""] or {}
	for _, harness in { "claude-code", "codex" } do
		local best: number? = nil
		local best_windows: { { label: string, used: number } } = {}
		for _, account in by[harness] or {} do
			if account.active ~= false and #(account.windows or {}) > 0 then
				local used = 0
				for _, w in account.windows do
					used = math.max(used, w.used)
				end
				local rem = math.clamp(1 - used, 0, 1)
				if best == nil or rem > best then
					best = rem
					best_windows = account.windows
				end
			end
		end
		if best ~= nil then
			table.insert(out, {
				id = harness,
				name = if harness == "codex" then "Codex" else "Claude",
				left = best,
				windows = best_windows,
			})
		end
	end
	return out
end

local function quota_tooltip(): string
	local lines: { string } = {}
	for _, q in quota_items() do
		local pct = math.floor(q.left * 100 + 0.5)
		local win_parts: { string } = {}
		for _, w in q.windows do
			table.insert(win_parts, `{w.label} {math.floor((1 - w.used) * 100 + 0.5)}%`)
		end
		if #win_parts > 0 then
			table.insert(lines, `{q.name} · {pct}% ({table.concat(win_parts, ", ")})`)
		else
			table.insert(lines, `{q.name} · {pct}%`)
		end
	end
	return table.concat(lines, "\n")
end

local function mini_dot_gauge(left_fn: () -> number): Node
	return ui.canvas {
		w = ui.raw(NAV_QUOTA_DOTS * NAV_QUOTA_PITCH, "8-dot sidebar quota gauge"),
		h = ui.raw(6, "8-dot sidebar quota gauge"),
		aria_hidden = true,
		draw = function(c: any)
			local f = math.clamp(left_fn(), 0, 1)
			local full = math.clamp(math.floor(f * NAV_QUOTA_DOTS + 0.5), 0, NAV_QUOTA_DOTS)
			local ink = if f <= 0.2 then "$zeron.hot.bg" else "$text.primary"
			for i = 1, NAV_QUOTA_DOTS do
				local on = i <= full
				c:circle((i - 0.5) * NAV_QUOTA_PITCH, 3, if on then 1.8 else 1.0, if on then ink else "$text.tertiary")
			end
		end,
	}
end

return ui.component(function(props: Props): Node
	ui.effect(function()
		agents.watch_device("")
	end)
	local quotas_state = ui.computed(quota_items)
	local all_done = ui.use_state(false)
	local function done(): { tasks.Task }
		local list = tasks.groups:get().done
		if all_done:get() or #list <= DONE then
			return list
		end
		return table.move(list, 1, DONE, 1, {})
	end
	ui.effect(function()
		local now = tasks.groups:get()
		local ids: { string } = {}
		for _, list in { now.ask, now.work, done() } do
			for _, task in list do
				table.insert(ids, task.id)
			end
		end
		props.order:set(ids)
	end)

	local function room(): number
		local w = math.clamp(props.width:get(), fit.SIDEBAR_MIN, fit.SIDEBAR_MAX)
		return if props.limit then math.min(w, props.limit()) else w
	end
	local dragging = ui.use_state(false)
	local function target(): number
		return if props.collapsed:get() then 0 else room()
	end
	-- It folds and unfolds, and follows a pointer at once.
	local now_w = ui.use_state(if props.collapsed:peek() then 0 else math.clamp(props.width:peek(), fit.SIDEBAR_MIN, fit.SIDEBAR_MAX))
	local folded = props.collapsed:peek()
	local moving: any = nil
	ui.effect(function()
		local to = target()
		local folds = props.collapsed:peek() ~= folded
		folded = props.collapsed:peek()
		if moving then
			moving:cancel()
			moving = nil
		end
		if folds and not motion.reduced_now() then
			moving = anime.animate(now_w, { value = to, duration = motion.sidebar.duration, ease = motion.sidebar.ease } :: any)
		else
			now_w:set(to)
		end
	end)
	local function width(): number
		return now_w:get()
	end
	ui.effect(function()
		local w = width()
		if view.sidebar_shown:peek() ~= w then
			view.sidebar_shown:set(w)
		end
	end)
	local over = ui.use_state(false)
	local drag = seam.drag()
	local from_x, from_w = 0, 0

	local near = ui.use_state(false)
	return ui.div {
		id = "nav",
		on_hover = function(inside: boolean)
			near:set(inside)
		end,
		w = width,
		h_full = true,
		shrink = 0,
		relative = true,
		overflow = "hidden",
		hidden = function(): boolean
			return props.collapsed:get() and width() <= 0
		end,
		ui.column {
			w = room,
			h_full = true,
			px = ui.raw(PAD, "the rows' wash, in from the window's edge"),
			pb = ui.raw(PAD, "the foot, in from the window's edge"),
			ui.row {
				id = "sidebar-bar",
				mx = ui.raw(-PAD, "to the window's edge, which moves it too"),
				h = 52,
				shrink = 0,
				pl = function(): number
					return ui.raw(math.max(ds.TitleBar.start(), PAD + 10), "level with the rows, or past the window's own buttons")
				end,
				pr = ui.raw(PAD + 4, "as far in as the rows' notes"),
				gap = "$space.2",
				items = "center",
				window_drag = true,
				theme_art.Switch(function(art): Node
					return ui.row {
						gap = "$space.2",
						items = "center",
						art.Logo(20),
						ui.text { art.name, id = "nav-name", literal = true, text_size = "$font.size.lg", weight = "$font.weight.semibold", color = "$text.primary" },
					}
				end),
				ui.div { grow = 1 },
				-- What is needed less often shows when the pointer comes near.
				ui.row { relative = true, items = "center", shrink = 0, opacity = motion.tween(ui.computed(function(): number
					return if near:get() then 1 else 0
				end), { duration = 120 }), ds.IconButton {
					id = "sidebar-toggle",
					label = ui.t("ds.title_bar.toggle_sidebar"),
					tooltip = `{locale.s("ds.title_bar.toggle_sidebar")} {ui.shortcut_text("cmd+b")}`,
					on_click = fit.toggle_sidebar,
					ds.SidebarIcon {
						open = ui.computed(function(): boolean
							return not props.collapsed:get()
						end) :: any,
						size = 16,
					},
				} },
				ui.show(updates.shown, function(): Node
					return updates.Button {}
				end),
				ds.IconButton {
					icon = "search",
					label = ui.t("ds.sidebar.search"),
					tooltip = `{locale.s("ds.sidebar.search")} {ui.shortcut_text("cmd+k")}`,
					on_click = function()
						view.palette:set(true)
					end,
				},
			},
			ui.column {
				hook = "sidebar.actions",
				id = "sidebar-actions",
				w_full = true,
				shrink = 0,
				mt = ui.raw(-2, "the first row nearer the name"),
				row {
					id = "nav-new",
					lead = ds.Icon { name = "pen-new-square", size = 16 },
					words = ui.t("ds.sidebar.new_chat"),
					selected = function(): boolean
						return route.current:get().name == "home"
					end,
					on_click = function()
						route.new_chat()
					end,
				},
				row {
					id = "nav-lead",
					lead = theme_art.Switch(function(art): Node
						return art.Logo(16)
					end),
					words = function(): string
						return locale.s("theme.lead")
					end,
					note = function(): string
						if #nemo.asks:get() > 0 then
							return locale.s("theme.asks_you")
						end
						local n = #tasks.running()
						return if n > 0 then locale.s("theme.tasks", { n = n }) else ""
					end,
					note_ink = function(): string
						return if #nemo.asks:get() > 0 then "$zeron.hot.bg" else "$text.secondary"
					end,
					selected = function(): boolean
						local now = route.current:get()
						return now.name == "session" and route.is_nemo(now.session)
					end,
					on_click = function()
						require("@app/screens/chat/nemo").open()
					end,
				},
				ui.each(ui.shared("plugins.pages", {} :: { any }), function(page: any): Node
					return row {
						lead = ds.Icon { name = "widget", size = 16 },
						words = function(): string
							return page.title or ""
						end,
						selected = function(): boolean
							local now = route.current:get()
							return now.name == "plugin" and now.plugin == page.plugin and now.page == page.id
						end,
						on_click = function()
							route.plugin_page(page.plugin, page.id)
						end,
					}
				end, { w_full = true }),
			},
			ui.scroll {
				id = "sidebar",
				provide = { sessions = props.order },
				w_full = true,
				grow = 1,
				min_h = 0,
				fade = { 8, 16 },
				fade_overflow = true,
				ui.column {
					w_full = true,
					pb = "$space.3",
					task_group(props, "ask", function(): { tasks.Task }
						return tasks.groups:get().ask
					end),
					task_group(props, "work", function(): { tasks.Task }
						return tasks.groups:get().work
					end),
					task_group(props, "done", done),
					ui.show(function(): boolean
						return not all_done:get() and #tasks.groups:get().done > DONE
					end, row {
						id = "nav-all-done",
						lead = ui.div {},
						words = function(): string
							return locale.s("theme.more_done", { n = #tasks.groups:get().done - DONE })
						end,
						quiet = true,
						selected = function(): boolean
							return false
						end,
						on_click = function()
							all_done:set(true)
						end,
					}),
					bot_group(),
				},
			},
			props.tip,
			ui.column {
				w_full = true,
				shrink = 0,
				pt = "$space.2",
				gap = "$space.1",
				ui.show(function(): boolean
					return #quotas_state:get() > 0
				end, function(): Node
					return ui.column {
						id = "nav-left",
						w_full = true,
						px = "$space.2",
						py = "$space.2",
						gap = "$space.1",
						rounded = "$radius.lg",
						border = 1,
						border_color = "$zeron.page.edge",
						bg = "$zeron.composer.solid",
						cursor = "pointer",
						hover = { border_color = "$zeron.edge.strong" },
						tooltip = ds.Tooltip { quota_tooltip },
						on_click = function()
							route.settings("providers")
						end,
						ui.each(quotas_state, function(q: NavQuota): Node
							local qid = q.id
							local function now_q(): NavQuota?
								for _, item in quotas_state:get() do
									if item.id == qid then
										return item
									end
								end
								return nil
							end
							local function rem(): number
								local item = now_q()
								return if item then item.left else 0
							end
							return ui.row {
								w_full = true,
								gap = "$space.2",
								items = "center",
								ui.text {
									q.name,
									literal = true,
									grow = 1,
									min_w = 0,
									truncate = true,
									text_size = "$font.size.xs",
									color = "$text.secondary",
								},
								mini_dot_gauge(rem),
								ui.text {
									function(): string
										return `{math.floor(rem() * 100 + 0.5)}%`
									end,
									literal = true,
									tabular = true,
									shrink = 0,
									w = ui.raw(34, "tabular quota percent"),
									align = "right",
									text_size = "$font.size.xs",
									weight = "$font.weight.medium",
									color = function(): string
										return if rem() <= 0.2 then "$zeron.hot.bg" else "$text.primary"
									end,
								},
							}
						end, {
							key = function(q: NavQuota): string
								return q.id
							end,
							w_full = true,
							gap = "$space.1",
						}),
					}
				end),
				ui.button {
					id = "nav-settings",
					label = ui.t("ds.sidebar.settings"),
					w_full = true,
					h = ROW,
					px = "$space.2",
					gap = "$space.2",
					items = "center",
					justify = "start",
					rounded = "$radius.md",
					bg = function(): string
						return if props.settings_open and props.settings_open() then "$zeron.selected.flat.bg" else "#00000000"
					end,
					color = function(): string
						return if props.settings_open and props.settings_open() then "$text.primary" else "$text.secondary"
					end,
					hover = { bg = "$hover", color = "$text.primary" },
					active = { bg = "$pressed" },
					on_click = props.on_settings,
					ds.Icon { name = "sliders", size = 14 },
					ui.text { ui.t("ds.sidebar.settings"), text_size = "$font.size.sm" },
				},
			},
		},
		ui.div {
			absolute = true,
			right = 0,
			top = 0,
			bottom = 0,
			w = seam.REACH,
			cursor = "col_resize",
			label = ui.t("ds.sidebar.resize"),
			on_hover = function(inside: boolean)
				over:set(inside)
			end,
			on_press = function(e: any)
				if e.clicks == 2 then
					props.width:set(fit.SIDEBAR_DEFAULT)
					view.seam_reset:set(view.seam_reset:peek() + 1)
					return
				end
				from_x, from_w = e.x, room()
				dragging:set(true)
			end,
			on_pointer_move = function(e: any)
				if dragging:peek() then
					props.width:set(math.clamp(from_w + e.x - from_x, fit.SIDEBAR_MIN, fit.SIDEBAR_MAX))
				end
			end,
			on_release = function()
				dragging:set(false)
				drag.release()
			end,
			ui.div {
				absolute = true,
				right = 1,
				top = 0,
				bottom = 0,
				w = 2,
				bg = "$border.strong",
				opacity = seam.lit(function(): boolean
					return over:get() or dragging:get()
				end, drag),
			},
		},
	}
end)
