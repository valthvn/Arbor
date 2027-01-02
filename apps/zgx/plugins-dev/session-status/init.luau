local arbor = require("./arbor")("session-status")

local WORDS: { [string]: string } = {
	working = "Working",
	input = "Waiting for you",
	approval = "Needs your approval",
	failed = "Stopped",
	done = "Done",
}

arbor.place {
	at = "#page-title",
	after = function(): Node
		local id = arbor.need("session").id
		return ui.text {
			id = "session-status",
			function(): string
				return WORDS[arbor.context_of("session", id).status or ""] or ""
			end,
			text_size = "$font.size.sm",
			color = "$text.secondary",
			tabular = true,
		}
	end,
}
