local arbor = require("./arbor")("settings-demo")

local show = arbor.setting("show")
local words = arbor.setting("words")
local tone = arbor.setting("tone")

arbor.on_setting(function(id: string, value: any, _was: any)
	arbor.toast(`Greeter: {id} is now {tostring(value)}`)
end)

local function check_words()
	local said = words:peek() or ""
	if string.match(said, "^%s*$") then
		arbor.set_status("words", { badge = "Empty", tone = "warning", text = "Say something, or it greets with nothing." })
	else
		arbor.set_status("words", nil)
	end
end
check_words()
arbor.on_setting(function(id: string)
	if id == "words" then
		check_words()
	end
end)

arbor.place {
	at = "#titlebar-actions",
	after = function(): Node
		return ui.text {
			id = "greeter",
			function(): string
				if not show:get() then
					return ""
				end
				local said = words:get() or ""
				return if tone:get() == "excited" then `{said}!` else said
			end,
			text_size = "$font.size.sm",
			color = "$text.secondary",
		}
	end,
}
