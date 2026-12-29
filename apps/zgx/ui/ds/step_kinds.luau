-- What kind of work a tool is part of, where each kind has its own line (a drawn theme's conversation).

local STEPS: { [string]: string } = { read = "read", search = "read", glob = "read", web = "read", thought = "thought", edit = "change", write = "change", todo = "plan", agent = "agent" }

return {
	of = function(kind: string): string
		return STEPS[kind] or "run"
	end,
}
