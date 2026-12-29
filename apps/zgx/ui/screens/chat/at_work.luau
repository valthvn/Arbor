-- Over the box to write in, in a drawn theme: what the task is doing and for how long, or what a Bot watches and when it looks next.

local ds = require("@ds")
local locale = require("@ds/locale")
local theme_art = require("@ds/theme_art")
local bots = require("@account/bots")
local sessions = require("@account/sessions")
local store = require("@app/screens/chat/store")
local route = require("@app/screens/shell/route")
local Working = require("@ds/working")

local M = {}

-- Its line and the gap under it.
M.H = 30

local reply = ui.computed(function(): any
	local list = store.messages:get() :: { any }
	local last = list[#list]
	if last == nil then
		return nil
	end
	local waits = last.waiting ~= nil and last.waiting ~= "failed"
	if last.streaming ~= true and not waits then
		return nil
	end
	-- The last thing an agent began and hasn't ended.
	local doing: string? = nil
	local function look(blocks: { any }?)
		for _, b in blocks or {} do
			for _, t in b.tools or {} do
				doing = if t.live and t.verb then `{t.verb} {t.target or ""}` else nil
			end
			look(b.blocks)
			if b.kind == "text" and b.text and b.text ~= "" then
				doing = nil
			end
		end
	end
	look(last.blocks)
	return { id = last.id, started = last.started, doing = doing, sending = waits }
end)

local function kind(): string?
	local now = route.current:get()
	if not theme_art.on() or now.name ~= "session" then
		return nil
	end
	local s = store.session:get()
	-- It waits for the person: the box says so itself.
	if s and s.id == now.session and s.ask then
		return nil
	end
	local r = reply:get()
	if r then
		return `work:{r.id}`
	end
	local bot = bots.by_chat(now.session)
	return if bot and not bot.paused then `bot:{bot.id}` else nil
end

function M.room(): number
	return if kind() ~= nil then M.H else 0
end

local function bot_line(id: string): Node
	local function about(): string
		local bot = bots.by_id(id)
		for _, p in sessions.projects:get() do
			if bot and p.id == bot.project_id then
				return locale.s("theme.bot.watching", { project = p.name })
			end
		end
		return locale.s("theme.bot.waiting")
	end
	return ui.row {
		id = "bot-watching",
		role = "status",
		w_full = true,
		h = 20,
		px = ui.raw(20, "the drawn themes' inset"),
		gap = "$space.3",
		items = "center",
		ui.text { about, literal = true, grow = 1, min_w = 0, truncate = true, text_size = "$font.size.md", color = "$text.primary" },
		ui.text {
			function(): string
				local bot = bots.by_id(id)
				local at = if bot then bots.next_at(bot) else nil
				if not at then
					return ""
				end
				local format = require("@app/screens/bots/format")
				local when = format.next_time(at)
				-- The hour alone, today.
				return locale.s(if when == format.time_of_day(at) then "theme.bot.next_check_at" else "theme.bot.next_check", { when = when })
			end,
			literal = true,
			shrink = 0,
			text_size = "$font.size.sm",
			color = "$text.secondary",
		},
	}
end

function M.Line(): Node
	return ui.presence(kind, function(key: string): Node
		local what, id = string.match(key, "^(.-):(.*)$")
		if what == "bot" then
			return bot_line(id or "")
		end
		return Working {
			since = function(): number
				local r = reply:get()
				return if r and r.started then r.started else ui.now() / 1000
			end,
			seed = #(id or ""),
			sending = function(): boolean
				local r = reply:get()
				return r ~= nil and r.sending
			end,
			doing = function(): string?
				local r = reply:get()
				return if r then r.doing else nil
			end,
		}
	end, { absolute = true, left = 0, right = 0, top = -M.H, h = 20, pointer_events = "none", enter = { opacity = { 0, 1 }, duration = 200 }, exit = { opacity = 0, duration = 120 } })
end

return M
