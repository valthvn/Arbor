-- Lead, in a drawn theme: who takes a new message, the tasks Lead has in hand drawn beside the conversation, and a call with them.

local ds = require("@ds")
local api = require("@account/nemo")
local bots = require("@account/bots")
local control = require("@ds/control")
local locale = require("@ds/locale")
local theme_art = require("@ds/theme_art")
local prefs = require("@app/screens/settings/prefs")
local route = require("@app/screens/shell/route")
local tasks = require("@app/screens/shell/tasks")

local M = {}

local MOST = 5
local BESIDE, OVER = 461, 206

-- A new message goes to Lead, who splits it, or to one agent alone.
M.who = ui.persist("chat_who", "lead")

function M.takes(): boolean
	return theme_art.on() and M.who:get() ~= "solo"
end

function M.Who(): Node
	return theme_art.Switch(function(): Node
		return ui.div {
			id = "chat-who",
			pr = "$space.1",
			pointer_events = "auto",
			ds.Segmented {
				value = M.who,
				sunk = true,
				label = ui.t("theme.who.label"),
				options = {
					{ value = "lead", label = ui.t("theme.lead") },
					{ value = "solo", label = ui.t("theme.solo") },
				} :: any,
			},
		}
	end)
end

-- The tasks these words sound like, in the person's own words: what is listed and drawn as they write. Lead alone decides.
local MARKS = { " and then ", ", then ", " then ", ", and ", " and ", "; ", ". ", ", ", " et puis ", ", puis ", " puis ", " et " }
function M.list(text: string): { string }
	local flat = string.gsub(text, "%s+", " ")
	local low = string.lower(flat)
	local out: { string } = {}
	local at, from = 1, 1
	local function take(to: number)
		local part = string.match(string.sub(flat, from, to), "^%s*(.-)[%s%.,;]*$") or ""
		if #part > 3 and #out < 4 then
			table.insert(out, string.upper(string.sub(part, 1, 1)) .. string.sub(part, 2))
		end
	end
	while at <= #low do
		local met: string? = nil
		for _, mark in MARKS do
			if string.sub(low, at, at + #mark - 1) == mark and (met == nil or #mark > #met) then
				met = mark
			end
		end
		if met then
			take(at - 1)
			at += #met
			from = at
		else
			at += 1
		end
	end
	take(#flat)
	return out
end

function M.parts(text: string): number
	return #M.list(text)
end

local function on_lead(): boolean
	local now = route.current:get()
	return now.name == "session" and route.is_nemo(now.session)
end

local listed = ui.computed(function(): { tasks.Task }
	local all = tasks.running()
	return if #all > MOST then table.move(all, 1, MOST, 1, {}) else all
end)

-- The room the tasks take of the page: at its left, or over it. None where the conversation would be left too narrow.
export type Room = { left: number, top: number }
function M.room(w: number, h: number): Room
	local art = theme_art.current()
	if not art or not on_lead() or M.calling() or #listed:get() == 0 then
		return { left = 0, top = 0 }
	end
	if art.fleet_side == "left" then
		return { left = if w >= 860 then math.min(BESIDE, math.floor(w * 0.44)) else 0, top = 0 }
	end
	return { left = 0, top = if h >= 520 and w >= 560 then OVER else 0 }
end

-- What was chosen under the box, for the tasks Lead makes of the message. Lead reads it; the conversation doesn't show it (src/chat.rs `PICKS_HEADER`).
function M.with_picks(text: string, picks: { project: string?, model: string?, effort: string?, access: string? }): string
	local lines: { string } = {}
	if picks.project then
		table.insert(lines, `- Project: {picks.project}`)
	end
	if picks.model then
		table.insert(lines, `- Model: {picks.model}{if picks.effort then `, effort {picks.effort}` else ""}`)
	end
	if picks.access then
		table.insert(lines, `- Access: {picks.access}`)
	end
	return if #lines == 0 then text else `{text}\n\nFor the tasks this needs, unless I said otherwise:\n{table.concat(lines, "\n")}`
end

function M.says(): string
	local all = tasks.running()
	return locale.s("theme.runs", { n = #all, p = tasks.projects_of(all) })
end

local function name_tag(art: any, id: string, size: State<{ w: number, h: number }>): Node
	local function at(): (tasks.Task?, number, number)
		local list = listed:get()
		for i, task in list do
			if task.id == id then
				return task, i, #list
			end
		end
		return nil, 1, 1
	end
	local first = at()
	local state = if first then first.state else "work"
	local function place(): any
		local _, i, n = at()
		local s = size:get()
		return art.fleet_label(i, n, s.w, s.h)
	end
	local function open()
		route.open_session(id)
	end
	return ui.column {
		class = "lead-task",
		role = "button",
		label = function(): string
			local task = at()
			return if task then `{task.title}, {task.detail}` else ""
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
		gap = ui.raw(3, "its name to what it does"),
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
		ui.row {
			w_full = true,
			gap = "$space.2",
			items = "center",
			art.Mark(state, 13, #id),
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
				local task = at()
				return if task then task.detail else ""
			end,
			literal = true,
			w_full = true,
			truncate = true,
			text_size = "$font.size.sm",
			line_height = "$font.line.sm",
			color = if state == "ask" then "$zeron.hot.bg" else "$text.secondary",
		},
	}
end

-- The tasks in hand, drawn, each with its name on the drawing.
function M.Fleet(): Node
	local size = ui.use_state({ w = 0, h = 0 })
	local keys = ui.computed(function(): { string }
		local out: { string } = {}
		for _, task in listed:get() do
			-- A task that changes hands has another sign.
			table.insert(out, `{task.state}:{task.id}`)
		end
		return out
	end)
	return ui.div {
		id = "lead-fleet",
		role = "group",
		label = ui.t("theme.fleet"),
		w_full = true,
		h_full = true,
		relative = true,
		on_resize = function(now: { w: number, h: number })
			size:set(now)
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
					bottom = 0,
					art.Fleet {
						tasks = function(): { any }
							return listed:get()
						end,
					},
				},
				ui.each(keys, function(key: string): Node
					return name_tag(art, string.match(key, "^[^:]+:(.*)$") or key, size)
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
			}
		end, nil, { w_full = true, h_full = true }),
	}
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
				end)
			end, nil, { w_full = true, h_full = true }),
		},
		theme_art.Switch(function(art): Node
			if not art.Voice then
				return ui.div {}
			end
			return (art.Voice :: any)(function(): number
				local mood = api.mood()
				return if api.line:get().muted then 0.1 elseif mood == "speaking" then 1 elseif mood == "thinking" then 0.35 else 0.85
			end, 34)
		end, nil, { w_full = true, shrink = 0 }),
		ui.row {
			mt = ui.raw(28, "the grass to the words"),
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
		ui.row {
			mt = ui.raw(34, "what is said to the buttons"),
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
