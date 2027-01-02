local arbor = require("./arbor")("account-pin")

local service = arbor.service()

service:on("pinned", function(e)
	arbor.toast(`A new Claude Code chat is running on {e.to}.`)
end)

service:on("lost", function(e)
	arbor.toast(`A saved account was removed; its chats run on the active account now.`)
end)
