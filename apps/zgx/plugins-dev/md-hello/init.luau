local arbor = require("./arbor")("md-hello")

arbor.place {
	at = ".md-code.lang-hello",
	replace = function(): Node
		local code = arbor.need("code")
		return ui.column {
			class = "md-hello",
			w_full = true,
			gap = "$space.1",
			p = "$space.4",
			rounded = "$radius.xl",
			bg = "$arbor.secondary.bg",
			border = 1,
			border_color = "$accent",
			ui.text { "Hello", text_size = "$font.size.xs", color = "$accent" },
			ui.text { code.source, literal = true, wrap = true, color = "$text.primary" },
		}
	end,
}
