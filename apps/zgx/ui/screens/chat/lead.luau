-- Lead, in a drawn theme: the tasks Lead has in hand drawn beside the conversation, and a call with them.

local ds = require("@ds")
local api = require("@account/nemo")
local bots = require("@account/bots")
local control = require("@ds/control")
local locale = require("@ds/locale")
local Status = require("@ds/status")
local theme_art = require("@ds/theme_art")
local prefs = require("@app/screens/settings/prefs")
local route = require("@app/screens/shell/route")
local tasks = require("@app/screens/shell/tasks")

local M = {}

local ALOFT_PAGE = 5
local COPPICE_MIN, COPPICE_MAX, COPPICE_ROW = 5, 14, 68
local BESIDE, OVER, OVER_PAGED, PAGER_H = 461, 264, 290, 28

local function on_lead(): boolean
	local now = route.current:get()
	return now.name == "session" and route.is_nemo(now.session)
end

local all_tasks = ui.computed(function(): { tasks.Task }
	return tasks.fleet()
end)

local function capacity_for(art: any, h: number): number
	if art and art.fleet_side == "top" then
		return ALOFT_PAGE
	end
	if h <= 0 then
		return 8
	end
	return math.clamp(math.floor((h - 56) / COPPICE_ROW), COPPICE_MIN, COPPICE_MAX)
end

-- The room the tasks take of the page: at its left, or over it. None where the conversation would be left too narrow.
export type Room = { left: number, top: number }
function M.room(w: number, h: number): Room
	local art = theme_art.current()
	local total = #all_tasks:get()
	if not art or not on_lead() or M.calling() or total == 0 then
		return { left = 0, top = 0 }
	end
	if art.fleet_side == "left" then
		return { left = if w >= 860 then math.min(BESIDE, math.floor(w * 0.44)) else 0, top = 0 }
	end
	local top_h = if total > ALOFT_PAGE then OVER_PAGED else OVER
	return { left = 0, top = if h >= 520 and w >= 560 then top_h else 0 }
end

function M.says(): string
	local all = tasks.running()
	return locale.s("theme.runs", { n = #all, p = tasks.projects_of(all) })
end

local function name_tag(art: any, id: string, size: State<{ w: number, h: number }>, visible: () -> { tasks.Task }): Node
	local function at(): (tasks.Task?, number, number)
		local list = visible()
		for i, task in list do
			if task.id == id then
				return task, i, #list
			end
		end
		return nil, 1, 1
	end
	local first = at()
	local state = if first then first.state else "work"
	local top_fleet = art.fleet_side == "top"
	local function place(): any
		local _, i, n = at()
		local s = size:get()
		return art.fleet_label(i, n, s.w, s.h)
	end
	local function open()
		route.open_session(id)
	end
	local function detail_of(task: tasks.Task?): string
		if not task then
			return ""
		end
		if task.detail ~= "" then
			return task.detail
		end
		return if task.state == "done" then Status.KINDS.done.long else ""
	end
	local inner = ui.column {
		grow = 1,
		min_w = 0,
		gap = ui.raw(3, "its name to what it does"),
		ui.row {
			w_full = true,
			gap = "$space.2",
			items = "center",
			if not top_fleet then art.Mark(state, 13, #id) else nil,
			ds.FadeText {
				function(): string
					local task = at()
					return if task then task.title else ""
				end,
				grow = 1,
				min_w = 0,
				text_size = "$font.size.md",
				weight = "$font.weight.medium",
				color = "$text.primary",
			},
		},
		ui.text {
			function(): string
				return detail_of(at())
			end,
			literal = true,
			w_full = true,
			truncate = true,
			text_size = "$font.size.sm",
			line_height = "$font.line.sm",
			color = if state == "ask" and not top_fleet then "$zeron.hot.bg" else "$text.secondary",
		},
	}
	return ui.row {
		class = "lead-task",
		role = "button",
		label = function(): string
			local task = at()
			return if task then `{task.title}, {detail_of(task)}` else ""
		end,
		focusable = true,
		focus = control.ring,
		absolute = true,
		left = function(): number
			return place().left
		end,
		top = function(): number
			return place().top
		end,
		w = function(): number
			return place().w
		end,
		px = "$zeron.space.snug",
		py = "$zeron.space.tight",
		gap = if top_fleet then "$space.3" else "$space.2",
		items = "center",
		rounded = "$radius.lg",
		cursor = "pointer",
		hover = { bg = "$hover" },
		on_click = open,
		on_key = function(e: any): boolean?
			if (e.key == "Enter" or e.key == " ") and not (e.cmd or e.ctrl or e.alt) then
				open()
				return true
			end
			return nil
		end,
		if top_fleet then art.Mark(state, 13, #id) else nil,
		inner,
		if top_fleet and state == "ask"
			then ui.text {
				ui.t("theme.review"),
				shrink = 0,
				text_size = "$font.size.md",
				weight = "$font.weight.medium",
				color = "$zeron.hot.bg",
			}
			else nil,
	}
end

local function pager_button(id: string, icon: string, label: string, enabled: () -> boolean, run: () -> ()): Node
	local function fire()
		if enabled() then
			run()
		end
	end
	return ui.div {
		id = id,
		role = "button",
		label = label,
		focusable = true,
		focus = control.ring,
		w = 24,
		h = 22,
		items = "center",
		justify = "center",
		rounded = "$radius.md",
		cursor = function(): string
			return if enabled() then "pointer" else "default"
		end,
		opacity = function(): number
			return if enabled() then 0.85 else 0.28
		end,
		color = "$text.secondary",
		hover = { bg = "$hover", color = "$text.primary" },
		on_click = fire,
		on_key = function(e: any): boolean?
			if (e.key == "Enter" or e.key == " ") and not (e.cmd or e.ctrl or e.alt) then
				fire()
				return true
			end
			return nil
		end,
		ds.Icon { name = icon :: any, size = 12 },
	}
end

-- The tasks in hand, drawn, each with its name on the drawing.
local Fleet = ui.component(function(): Node
	local outer = ui.use_state({ w = 0, h = 0 })
	local stage = ui.use_state({ w = 0, h = 0 })
	local page = ui.use_state(1)
	local wheel_acc = 0
	local last_turn = 0

	local function paging(): ({ tasks.Task }, number, number, number, number, number)
		local art = theme_art.current()
		local all = all_tasks:get()
		local total = #all
		local cap = capacity_for(art, outer:get().h)
		local pages = math.max(1, math.ceil(total / cap))
		local cur = math.clamp(page:get(), 1, pages)
		local first = (cur - 1) * cap + 1
		local last = math.min(total, first + cap - 1)
		local slice = if total == 0 then {} else table.move(all, first, last, 1, {})
		return slice, cur, pages, first, last, total
	end

	local visible = ui.computed(function(): { tasks.Task }
		local slice = paging()
		return slice
	end)

	local keys = ui.computed(function(): { string }
		local out: { string } = {}
		for _, task in visible:get() do
			-- A task that changes hands has another sign.
			table.insert(out, `{task.state}:{task.id}`)
		end
		return out
	end)

	local function step(delta: number)
		local _, cur, pages = paging()
		local target = math.clamp(cur + delta, 1, pages)
		if target ~= cur then
			page:set(target)
		end
	end

	return ui.div {
		id = "lead-fleet",
		role = "group",
		label = ui.t("theme.fleet"),
		w_full = true,
		h_full = true,
		relative = true,
		on_resize = function(now: { w: number, h: number })
			outer:set(now)
		end,
		on_wheel = function(e: any): boolean
			local _, _, pages = paging()
			if pages <= 1 then
				return false
			end
			local dy = e.dy or 0
			if dy == 0 then
				return true
			end
			local t = ui.now()
			if t - last_turn < 160 then
				return true
			end
			wheel_acc += dy
			if wheel_acc >= 36 then
				wheel_acc = 0
				last_turn = t
				step(1)
			elseif wheel_acc <= -36 then
				wheel_acc = 0
				last_turn = t
				step(-1)
			end
			return true
		end,
		theme_art.Switch(function(art): Node
			return ui.div {
				w_full = true,
				h_full = true,
				relative = true,
				ui.div {
					absolute = true,
					left = 0,
					top = 0,
					right = 0,
					bottom = function(): number
						local _, _, pages = paging()
						return if pages > 1 then PAGER_H else 0
					end,
					on_resize = function(now: { w: number, h: number })
						stage:set(now)
					end,
					ui.div {
						absolute = true,
						left = 0,
						top = 0,
						right = 0,
						bottom = 0,
						art.Fleet {
							tasks = function(): { any }
								return visible:get()
							end,
						},
					},
					ui.each(keys, function(key: string): Node
						return name_tag(art, string.match(key, "^[^:]+:(.*)$") or key, stage, function(): { tasks.Task }
							return visible:get()
						end)
					end, {
						key = function(key: string): string
							return key
						end,
						absolute = true,
						left = 0,
						top = 0,
						right = 0,
						bottom = 0,
					}),
				},
				ui.show(function(): boolean
					local _, _, pages = paging()
					return pages > 1
				end, function(): Node
					return ui.row {
						id = "lead-fleet-pager",
						absolute = true,
						right = ui.raw(12, "aligned with the task names"),
						bottom = ui.raw(4, "under the tasks"),
						h = PAGER_H - 4,
						items = "center",
						gap = "$space.1",
						pager_button("lead-fleet-prev", "alt-arrow-left", "Previous tasks", function(): boolean
							local _, cur = paging()
							return cur > 1
						end, function()
							step(-1)
						end),
						ui.text {
							function(): string
								local _, _, _, first, last, total = paging()
								return if first == last then `{first} / {total}` else `{first}–{last} / {total}`
							end,
							id = "lead-fleet-range",
							literal = true,
							tabular = true,
							font = "$font.mono",
							text_size = "$font.size.xs",
							color = "$text.secondary",
							px = "$space.1",
						},
						pager_button("lead-fleet-next", "alt-arrow-right", "Next tasks", function(): boolean
							local _, cur, pages = paging()
							return cur < pages
						end, function()
							step(1)
						end),
					}
				end),
			}
		end, nil, { w_full = true, h_full = true }),
	}
end)

function M.Fleet(): Node
	return Fleet {}
end

-- During a call the page is the drawing and what is said, unless the person would rather write.
local writes = ui.state("lead_call_writes", false)
ui.effect(function()
	if not api.on_call() and writes:peek() then
		writes:set(false)
	end
end)

function M.calling(): boolean
	return theme_art.on() and on_lead() and api.on_call() and not writes:get()
end

-- How long the call has lasted, said beside Lead's name.
local since = ui.state("lead_call_since", 0)
local clock = ui.state("lead_call_clock", 0)
local ticking: (() -> ())? = nil
ui.effect(function()
	local on = theme_art.on() and api.on_call()
	if on and not ticking then
		since:set(os.time())
		clock:set(os.time())
		ticking = ui.every(1000, function()
			clock:set(os.time())
		end)
	elseif not on and ticking then
		ticking()
		ticking = nil
	end
end)

function M.call_time(): string
	local s = math.max(0, clock:get() - since:get())
	return locale.s("theme.call.on", { time = `{s // 60}:{string.format("%02d", s % 60)}` })
end

function M.Call(): Node
	local call = require("@app/screens/shell/call")
	local function heard(): string
		local h = api.line:get().heard
		return if h and h.text ~= "" then `“{h.text}”` else ""
	end
	local function said(): string
		local r = api.reply:get()
		if r and r.text ~= "" then
			return r.text
		end
		local mood = api.mood()
		return locale.s(if api.line:get().muted then "shell.nemo.muted" elseif mood == "thinking" then "shell.nemo.thinking" else "shell.nemo.listening")
	end
	local function voice_level(): number
		local mood = api.mood()
		return if api.line:get().muted then 0.1 elseif mood == "speaking" then 1 elseif mood == "thinking" then 0.65 else 0.85
	end
	return ui.column {
		id = "lead-call",
		w_full = true,
		h_full = true,
		items = "center",
		pb = ui.raw(36, "under its buttons"),
		pointer_events = "auto",
		ui.div {
			w_full = true,
			grow = 1,
			min_h = 0,
			theme_art.Switch(function(art): Node
				return art.Call(function(): number
					return if api.mood() == "speaking" then 1 elseif api.line:get().muted then 0.2 else 0.85
				end, api.mood)
			end, nil, { w_full = true, h_full = true }),
		},
		-- Coppice places full-width voice grass above the transcript; Aloft places its 320px voice wire below.
		theme_art.Switch(function(art): Node
			if not art.Voice or art.Wire ~= nil then
				return ui.div {}
			end
			return (art.Voice :: any)(voice_level, 34)
		end, nil, { w_full = true, shrink = 0 }),
		ui.row {
			mt = function(): any
				local art = theme_art.current()
				return ui.raw(if art and art.Wire ~= nil then 10 else 28, "the drawing to the words")
			end,
			h = 20,
			gap = "$space.2",
			items = "center",
			ui.text { heard, literal = true, max_w = 560, wrap = true, lines = 2, align = "center", text_size = "$font.size.lg", line_height = 20, color = "$text.secondary" },
			-- While it can still be taken back.
			ui.show(function(): boolean
				local phase = call.phase:get()
				return phase == "heard" or phase == "sent" or phase == "finalizing"
			end, ds.Button { ui.t("common.cancel"), id = "lead-call-cancel", tone = "ghost", size = "sm", on_click = call.cancel }),
		},
		ui.text {
			said,
			id = "lead-call-said",
			literal = true,
			live = "polite",
			mt = ui.raw(10, "what was heard to what is said"),
			max_w = 520,
			wrap = true,
			lines = 4,
			align = "center",
			text_size = ui.raw(24, "what Lead says, the call's one large line"),
			line_height = 32,
			letter_spacing = -0.36,
			weight = "$font.weight.medium",
			color = "$text.primary",
		},
		theme_art.Switch(function(art): Node
			if not art.Voice or art.Wire == nil then
				return ui.div {}
			end
			return ui.div {
				mt = ui.raw(24, "what is said to the voice line"),
				(art.Voice :: any)(voice_level, 26, 320),
			}
		end, nil, { shrink = 0 }),
		ui.row {
			mt = function(): any
				local art = theme_art.current()
				return ui.raw(if art and art.Wire ~= nil then 24 else 34, "what is said to the buttons")
			end,
			gap = "$space.2",
			ds.Button {
				ds.Icon { name = "microphone", size = 16 },
				ui.text {
					function(): string
						return locale.s(if api.line:get().muted then "theme.call.unmute" else "theme.call.mute")
					end,
				},
				id = "lead-call-mute",
				tone = "secondary",
				size = "sm",
				px = ui.raw(9, "a word to its edge"),
				gap = ui.raw(6, "the sign to its word"),
				text_size = "$font.size.md",
				on_click = function()
					call.mute(not api.line:peek().muted)
				end,
			},
			ds.Button {
				ui.text { ui.t("theme.call.write"), weight = "$font.weight.medium" },
				id = "lead-call-write",
				tone = "secondary",
				size = "sm",
				px = ui.raw(9, "a word to its edge"),
				text_size = "$font.size.md",
				on_click = function()
					writes:set(true)
				end,
			},
			ds.Button { ui.text { ui.t("theme.call.end"), weight = "$font.weight.medium" }, id = "lead-call-end", tone = "primary", size = "sm", px = ui.raw(11, "a word to its edge"), text_size = "$font.size.md", on_click = call.hang_up },
		},
	}
end

-- What a Bot found, handed to Lead: said to them in the person's name, as if written there.
local handed = ui.persist("bot_findings_handed", {} :: { string })
local MOST_HANDED = 200

function M.hand(session: string?): any?
	local bot = if theme_art.on() then bots.by_chat(session) else nil
	if not bot then
		return nil
	end
	local function key(f: any): string
		return `{bot.id}|{f.title}`
	end
	local function mark(id: string, on: boolean)
		local list = table.clone(handed:peek())
		local at = table.find(list, id)
		if on and not at then
			table.insert(list, id)
			if #list > MOST_HANDED then
				table.remove(list, 1)
			end
		elseif not on and at then
			table.remove(list, at)
		end
		handed:set(list)
	end
	return {
		given = function(f: any): boolean
			return table.find(handed:get(), key(f)) ~= nil
		end,
		give = function(f: any)
			local id = key(f)
			mark(id, true)
			local function failed(e: any)
				mark(id, false)
				ds.toast.show { title = locale.s("theme.bot.not_given"), body = if type(e) == "table" and e.message then tostring(e.message) else nil, tone = "danger" }
			end
			local store = require("@app/screens/chat/store")
			api.open(false):after(function(chat: any)
				local about = if f.about ~= "" then `\n\n{f.about}` else ""
				store.send({ session = chat.chatId, text = locale.s("theme.bot.hand_over", { name = bot.name, title = f.title }) .. about, attachments = {}, message_id = store.new_id() } :: any):after(function() end, failed)
			end, failed)
		end,
	}
end

function M.width(): number
	return prefs.column()
end

return M
