-- Lead, in a drawn theme: who takes a new message, the tasks Lead has in hand drawn beside the conversation, and a call with them.

local ds = require("@ds")
local api = require("@account/nemo")
local control = require("@ds/control")
local locale = require("@ds/locale")
local theme_art = require("@ds/theme_art")
local prefs = require("@app/screens/settings/prefs")
local route = require("@app/screens/shell/route")
local tasks = require("@app/screens/shell/tasks")

local M = {}

local MOST = 5
local BESIDE, OVER = 460, 206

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
				label = ui.t("theme.who.label"),
				options = {
					{ value = "lead", label = ui.t("theme.lead") },
					{ value = "solo", label = ui.t("theme.solo") },
				} :: any,
			},
		}
	end)
end

-- How many tasks these words sound like: what the drawing answers with as they are written. Lead alone decides.
function M.parts(text: string): number
	local flat = string.lower(string.gsub(text, "%s+", " "))
	for _, word in { " and then ", ", then ", " then ", ", and ", " and ", "; ", ". ", ", " } do
		flat = string.gsub(flat, string.gsub(word, "%p", "%%%0"), "\n")
	end
	local n = 0
	for part in string.gmatch(flat, "[^\n]+") do
		if #(string.match(part, "^%s*(.-)%s*$") or "") > 3 then
			n += 1
		end
	end
	return math.min(4, n)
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
		gap = "$zeron.space.hair",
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
		pb = "$space.6",
		pointer_events = "auto",
		ui.div {
			w_full = true,
			grow = 1,
			min_h = 0,
			theme_art.Switch(function(art): Node
				return art.Call(function(): number
					return if api.mood() == "speaking" then 1 else 0
				end)
			end, nil, { w_full = true, h_full = true }),
		},
		ui.row {
			gap = "$space.2",
			items = "center",
			ui.text { heard, literal = true, max_w = 560, wrap = true, lines = 2, align = "center", text_size = "$font.size.md", color = "$text.secondary" },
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
			mt = "$space.2",
			max_w = 620,
			wrap = true,
			lines = 4,
			align = "center",
			text_size = "$font.size.xl",
			line_height = "$font.line.xl",
			weight = "$font.weight.medium",
			color = "$text.primary",
		},
		ui.row {
			mt = "$space.5",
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
				on_click = function()
					call.mute(not api.line:peek().muted)
				end,
			},
			ds.Button {
				ui.t("theme.call.write"),
				id = "lead-call-write",
				tone = "secondary",
				on_click = function()
					writes:set(true)
				end,
			},
			ds.Button { ui.t("theme.call.end"), id = "lead-call-end", tone = "primary", on_click = call.hang_up },
		},
	}
end

function M.width(): number
	return prefs.conversation_width:get() + 24
end

return M
