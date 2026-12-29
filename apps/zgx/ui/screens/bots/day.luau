-- A Bot's day, hour by hour: when it looked and what came of it, from its conversation, and what is still to come, from its Routines.

local bots = require("@account/bots")

local M = {}

export type Hour = "looked" | "found" | "coming"

local DAYS = { "sun", "mon", "tue", "wed", "thu", "fri", "sat" }

-- The hours of a day like any other at which `when` runs, `day` being the day's short name.
function M.of_when(when: bots.When, day: string?, from: number?): { [number]: boolean }
	local out: { [number]: boolean } = {}
	if when.kind == "weekly" then
		if day == nil or table.find(when.weekdays or {}, day) then
			out[when.hour] = true
		end
		return out
	end
	local every = math.max(5, when.minutes)
	local at = from or 0
	while at < 24 * 60 do
		out[at // 60] = true
		at += every
	end
	return out
end

-- Its messages of today: a Routine's, then what was answered.
function M.today(bot_id: string, messages: { any }, now: number): { Hour? }
	local d = os.date("*t", now) :: any
	local hours: { Hour? } = table.create(24, "" :: any)
	local asked: number? = nil
	for _, m in messages do
		local at = m.at_seconds
		local on = if at then os.date("*t", math.floor(at)) :: any else nil
		local today = on ~= nil and on.yday == d.yday and on.year == d.year
		if m.role == "routine" then
			asked = if today then on.hour else nil
			if asked and hours[asked + 1] ~= "found" then
				hours[asked + 1] = "looked"
			end
		elseif m.role == "user" then
			asked = nil
		elseif m.role == "assistant" and asked and not m.streaming and m.marker ~= "nothing_new" and string.sub(m.text or "", -13) ~= "(nothing new)" then
			hours[asked + 1] = "found"
			asked = nil
		end
	end
	for _, routine in bots.routines_of(bot_id) do
		if routine.enabled then
			local when = routine.when
			local next_at = routine.next_at
			local from = nil
			if when.kind == "every" and next_at then
				local n = os.date("*t", math.floor(next_at)) :: any
				from = if n.yday == d.yday then n.hour * 60 + n.min else 24 * 60
			end
			for hour in M.of_when(when, DAYS[d.wday], from) do
				local ahead = if when.kind == "weekly" then hour > d.hour or (hour == d.hour and (when.minute or 0) > d.min) else hour >= d.hour
				if ahead and hours[hour + 1] == "" then
					hours[hour + 1] = "coming"
				end
			end
		end
	end
	return hours
end

return M
