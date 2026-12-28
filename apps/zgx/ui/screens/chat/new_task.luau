-- What a new task starts with: the person's last picks, kept (screens/chat/composer), and what it may do, which the settings say too.

local M = {}

M.defaults = ui.persist("chat_new_defaults", {
	model = nil :: string?,
	effort = nil :: string?,
	fast = false,
	options = nil :: { [string]: string }?,
	access = "full" :: string?,
	plan = false,
	checkout = "worktree" :: string?,
	device = nil :: string?,
	project = nil :: string?,
	branch = nil :: string?,
})

-- Counts each time the settings choose, for a new task being written to take it.
M.said = ui.state("chat_new_access_said", 0)

function M.access(): string
	return M.defaults:get().access or "full"
end

function M.set_access(mode: string)
	local d = table.clone(M.defaults:peek()) :: any
	d.access = mode
	M.defaults:set(d)
	M.said:set(M.said:peek() + 1)
end

return M
