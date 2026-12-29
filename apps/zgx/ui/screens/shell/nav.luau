-- The left column of a drawn theme: a new task, Lead, then the tasks by whose turn it is, and the Bots. What a row's menu, its drag and the column's width do is the sidebar's (screens/shell/sidebar).

local ds = require("@ds")
local bots = require("@account/bots")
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

return ui.component(function(props: Props): Node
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
				ui.row {
					w_full = true,
					shrink = 0,
					gap = "$space.1",
					items = "center",
					ui.div {
						grow = 1,
						min_w = 0,
						row {
							id = "nav-lead",
							lead = theme_art.Switch(function(art): Node
								return art.Logo(16)
							end),
							words = function(): string
								return locale.s("theme.lead")
							end,
							note = function(): string
								if nemo.on_call() then
									local mood = nemo.mood()
									if nemo.line:get().muted and mood ~= "speaking" and mood ~= "thinking" then
										return locale.s("shell.nemo.muted")
									end
									return locale.s(if mood == "idle" then "shell.nemo.listening" else `shell.nemo.{mood}`)
								end
								if #nemo.asks:get() > 0 then
									return locale.s("theme.asks_you")
								end
								local n = #tasks.running()
								return if n > 0 then locale.s("theme.tasks", { n = n }) else ""
							end,
							note_ink = function(): string
								if nemo.on_call() then
									return "$accent"
								end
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
					},
					ui.show(function(): boolean
						return nemo.on_call()
					end, function(): Node
						local call = require("@app/screens/shell/call")
						return ui.row {
							shrink = 0,
							gap = ui.raw(2, "mute beside hang up"),
							items = "center",
							ds.IconButton {
								id = "nav-lead-mute",
								w = 24,
								h = 24,
								label = function(): string
									return locale.s(if nemo.line:get().muted then "theme.call.unmute" else "theme.call.mute")
								end,
								tooltip = function(): string
									return `{locale.s(if nemo.line:get().muted then "theme.call.unmute" else "theme.call.mute")} {ui.shortcut_text("cmd+shift+m")}`
								end,
								lit = function(): boolean
									return nemo.line:get().muted
								end,
								on_click = function()
									call.mute(not nemo.line:peek().muted)
								end,
								ds.Icon {
									name = function(): ds.IconName
										return if nemo.line:get().muted then "microphone-off" else "microphone"
									end,
									size = 14,
								},
							},
							ds.IconButton {
								id = "nav-lead-hang-up",
								w = 24,
								h = 24,
								tone = "danger",
								label = ui.t("theme.call.end"),
								tooltip = `{locale.s("theme.call.end")} {ui.shortcut_text("cmd+shift+l")}`,
								on_click = call.hang_up,
								ds.Icon { name = "end-call", size = 14 },
							},
						}
					end, function(): Node
						local call = require("@app/screens/shell/call")
						return ds.IconButton {
							id = "nav-lead-call",
							w = 26,
							h = 26,
							label = ui.t("shell.nemo.call.start"),
							tooltip = `{locale.s("theme.call.start")} {locale.s("theme.lead")} {ui.shortcut_text("cmd+shift+l")}`,
							on_click = function()
								require("@app/screens/chat/nemo").open()
								call.start()
							end,
							ds.Icon { name = "phone", size = 15 },
						}
					end),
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
