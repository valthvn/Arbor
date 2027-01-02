local arbor = require("./arbor")("keep-going")

arbor.service():on("continued", function(e)
	local title = e.chat
	local session = arbor.sessions()[e.chat]
	if session and session.title then
		title = session.title
	end
	arbor.toast(`Sent "continue" to {title}.`)
end)
