local M = {}

M.W = 48
M.H = 32

export type Props = { themes: () -> { string }, class: string?, w: number?, h: number? }

local function half(props: Props, i: number): Node
	local function bar(color: string, width: string): Node
		return ui.div { w = width, h = 3, shrink = 0, rounded = "$radius.sm", bg = color }
	end
	local dots: { Node } = {}
	for _, color in { "$accent", "$arbor.syntax.keyword", "$arbor.syntax.string", "$arbor.syntax.function" } do
		table.insert(dots, ui.div { w = 4, h = 4, shrink = 0, rounded = "$radius.sm", bg = color })
	end
	return ui.show(
		function(): boolean
			return #props.themes() >= i
		end,
		ui.column {
			theme = function(): string
				return props.themes()[i] or "arbor-dark"
			end,
			w = function(): number
				return ((props.w or M.W) - 2) / math.max(#props.themes(), 1)
			end,
			shrink = 0,
			h_full = true,
			bg = "$arbor.window",
			class = if props.class then `{props.class}-half` else nil,
			ui.div { w_full = true, h = 6, shrink = 0, bg = "$popover.bg" },
			ui.column {
				p = "$arbor.space.hair",
				gap = "$arbor.space.hair",
				pt = "$space.1",
				bar("$text.primary", "70%"),
				bar("$text.secondary", "45%"),
				ui.row { gap = "$arbor.space.hair", pt = "$arbor.space.hair", table.unpack(dots) },
			},
		}
	)
end

function M.Swatch(props: Props): Node
	return ui.row {
		w = props.w or M.W,
		h = props.h or M.H,
		shrink = 0,
		rounded = "$radius.md",
		overflow = "hidden",
		border = 1,
		border_color = "$arbor.settings.edge",
		aria_hidden = true,
		class = props.class,
		half(props, 1),
		half(props, 2),
	}
end

return M
