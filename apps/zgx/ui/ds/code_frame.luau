local control = require("@self/control")
local Icon = require("@self/icon")
local locale = require("@self/locale")

export type Props = {
	class: string?,
	provide: { [string]: any }?,
	lang: string,
	copy_text: string,
	action: Node?,
	body: Node,
}

local CodeFrame = ui.component(function(props: Props): Node
	local copied = ui.use_state(false)
	local stop: (() -> ())? = nil
	local function copy()
		ui.clipboard.write(props.copy_text)
		copied:set(true)
		if stop then
			stop()
		end
		stop = ui.after(1400, function()
			copied:set(false)
		end)
	end
	return ui.column {
		class = props.class,
		provide = props.provide,
		w_full = true,
		min_w = 0,
		rounded = "$radius.xl",
		bg = "$arbor.prose.code.bg",
		border = 1,
		border_color = "$arbor.prose.code.edge",
		overflow = "hidden",
		ui.row {
			h = 34,
			pl = "$space.4",
			pr = ui.raw(5, "even with Copy's room in the 34 strip"),
			items = "center",
			gap = "$space.1",
			selectable = false,
			focus_group = "horizontal",
			ui.text {
				props.lang,
				literal = true,
				text_size = "$font.size.xs",
				color = "$text.tertiary",
				grow = 1,
				min_w = 0,
			},
			props.action,
			ui.button {
				label = locale.t("ds.markdown.copy_code"),
				h = 24,
				px = "$space.2",
				gap = "$space.1",
				items = "center",
				rounded = ui.raw(control.nest("$radius.xl", 1, 5), "concentric with the code block: its corner less its edge and inset"),
				bg = "#00000000",
				color = "$text.tertiary",
				text_size = "$font.size.xs",
				hover = { bg = "$hover", color = "$text.primary" },
				active = { bg = "$pressed" },
				focus = { border = 0 },
				on_click = copy,
				Icon {
					name = function()
						return if copied:get() then "check" else "copy"
					end,
					size = 12,
				},
				ui.text(function()
					return if copied:get() then locale.s("ds.markdown.copied") else locale.s("common.copy")
				end),
			},
		},
		props.body,
	}
end)

return CodeFrame
