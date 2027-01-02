ui.theme.strict("warn")
local ds = require("@ds")
ds.setup()

local EXAMPLES: { [string]: string } = {
	plugins = "@demos/example_plugins",
}
local which = ui.state("test_demo", "plugins")

return ui.presence(which, function(name: string): Node
	return (require :: any)(EXAMPLES[name]).demo()
end, { w_full = true, h_full = true })
