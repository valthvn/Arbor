-- The tasks by whose turn it is, as a drawn theme shows them (screens/shell/nav, screens/chat/lead): those that need the person, those at work, those done.

local sessions = require("@account/sessions")
local task_changes = require("@account/task_changes")
local Status = require("@ds/status")
local locale = require("@ds/locale")
local theme_art = require("@ds/theme_art")

local M = {}

export type Task = { id: string, title: string, project: string?, state: theme_art.State, detail: string, updated: number }
export type Groups = { ask: { Task }, work: { Task }, done: { Task } }

local asks = ui.shared("chat.asks", {} :: { [string]: string })
local details = ui.shared("chat.ask_details", {} :: { [string]: any })
local ASKED: { [string]: string } = { approval = "approval", question = "input" }

-- A task's own question, or one of an agent it started.
local function asked_of(c: sessions.Chat, asked: { [string]: string }): string?
	local own = ASKED[asked[c.id] or ""]
	if own then
		return own
	end
	for _, child in sessions.children(c.id) do
		if child.child_kind == "subagent" and asked[child.id] then
			return ASKED[asked[child.id]]
		end
	end
	return nil
end

-- What it asks, in a few words: the command it wants to run, or its question.
local function wants(id: string): string?
	local ask = details:get()[id]
	if not ask then
		return nil
	end
	local command = if ask.command then (string.gsub(ask.command, "%s+", " ")) else ""
	if command ~= "" then
		return locale.s("theme.wants", { command = command })
	end
	return if ask.kind == "question" and (ask.detail or "") ~= "" then ask.detail else nil
end

local function took(seconds: number): string
	return if seconds < 60
		then locale.s("theme.took.seconds", { s = math.floor(seconds) })
		elseif seconds < 3600 then locale.s("theme.ago.minutes", { n = math.floor(seconds / 60) })
		else locale.s("theme.took.hours", { h = math.floor(seconds / 3600), m = math.floor(seconds % 3600 / 60) })
end

M.groups = ui.computed(function(): Groups
	local now = sessions.now:get()
	local asked = asks:get()
	local changes = task_changes.by:get()
	local names: { [string]: string } = {}
	for _, p in now.projects do
		names[p.id] = p.name
	end
	local pinned: { [string]: number } = {}
	for i, id in now.places.pinned do
		pinned[id] = i
	end
	local out: Groups = { ask = {}, work = {}, done = {} }
	for _, c in now.chats do
		local status = asked_of(c, asked) or c.status
		local state = theme_art.state_of(status)
		local changed = changes[c.id]
		-- Finished, with changes the person hasn't kept yet: their turn.
		if state == "done" and changed then
			state = "ask"
		end
		local known = if status then Status.KINDS[status :: any] else nil
		table.insert(out[state], {
			id = c.id,
			title = if c.title ~= "" then (string.gsub(c.title, "%s+", " ")) else locale.s("shell.sidebar.session.new_session"),
			project = if c.project then names[c.project] else nil,
			state = state,
			detail = if state == "ask" and changed and (status == nil or status == "done")
				then (if changed.files
					then locale.s("theme.files_to_review", { n = changed.files })
					else locale.s("theme.to_review", { added = changed.added, removed = changed.removed }))
				elseif state == "ask" and wants(c.id) then wants(c.id) :: string
				elseif state == "work" and c.working_since then locale.s("theme.working_for", { time = took(Status.since(c.working_since)) })
				elseif state == "ask" and known then locale.s(`theme.asks.{status}`)
				elseif known then known.long
				else "",
			updated = c.updated,
		})
	end
	for _, list in out :: any do
		table.sort(list, function(a: Task, b: Task): boolean
			local x, y = pinned[a.id] or math.huge, pinned[b.id] or math.huge
			if x ~= y then
				return x < y
			end
			return if a.updated ~= b.updated then a.updated > b.updated else a.id < b.id
		end)
	end
	return out
end)

-- Those Lead has in hand now, the person's turn first.
function M.running(): { Task }
	local now = M.groups:get()
	local out = table.clone(now.ask)
	for _, task in now.work do
		table.insert(out, task)
	end
	return out
end

-- Active tasks first, then recent completed tasks, so Lead's Fleet stays visible even after tasks settle.
function M.fleet(): { Task }
	local now = M.groups:get()
	local out = table.clone(now.ask)
	for _, task in now.work do
		table.insert(out, task)
	end
	for _, task in now.done do
		table.insert(out, task)
	end
	return out
end

function M.projects_of(list: { Task }): number
	local seen, n = {}, 0
	for _, task in list do
		if task.project and not seen[task.project] then
			seen[task.project] = true
			n += 1
		end
	end
	return n
end

return M
