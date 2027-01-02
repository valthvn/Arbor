local arbor = require("./arbor")("account-rotate")

local service = arbor.service()

service:on("rotating", function(e)
	if e.status == "waiting" then
		arbor.toast(`Claude Code is at {e.remaining}% ({e.window}). Switching to {e.to} when its chats finish.`)
	end
end)

service:on("rotated", function(e)
	arbor.toast(`Claude Code switched to {e.to}.`)
end)

service:on("stuck", function(e)
	arbor.toast(`Claude Code is at {e.remaining}% ({e.window}), and no other saved account has more left.`)
end)
