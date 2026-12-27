-- How hard a model thinks, one dot a level, full up to the one that stands: the row takes Left and Right, Home and End.

local control = require("@self/control")
local locale = require("@self/locale")
local Tooltip = require("@self/tooltip")

export type Level = { value: string, label: string }
export type Props = {
	value: State<string?>,
	levels: () -> { Level },
	on_change: (value: string) -> (),
}

-- Where `value` stands among the levels, 0 when it isn't one.
local function place(list: { Level }, value: string?): number
	for i, l in list do
		if l.value == value then
			return i
		end
	end
	return 0
end

local BARS = { 6, 10, 14 }

local M = {}

-- The same in three bars, for the button the row opens from.
function M.Bars(props: { value: () -> string?, levels: () -> { Level } }): Node
	local lit = ui.computed(function(): number
		local list = props.levels()
		return if #list == 0 then 0 else math.ceil(place(list, props.value()) / #list * #BARS)
	end)
	local bars: { Node } = {}
	for i, h in BARS do
		table.insert(
			bars,
			ui.div {
				w = 4,
				h = h,
				shrink = 0,
				rounded = "$radius.full",
				bg = "$text.primary",
				opacity = function(): number
					return if lit:get() >= i then 1 else 0.28
				end,
			}
		)
	end
	return ui.row { shrink = 0, items = "end", gap = "$zeron.space.hair", aria_hidden = true, table.unpack(bars) }
end

M.Row = ui.component(function(props: Props): Node
	local levels = ui.computed(props.levels)
	local dots = ui.computed(function(): { { at: number, level: Level } }
		local out = {}
		for i, l in levels:get() do
			out[i] = { at = i, level = l }
		end
		return out
	end)
	local at = ui.computed(function(): number
		return place(levels:get(), props.value:get())
	end)
	local function step(to: (at: number, n: number) -> number)
		local list = levels:peek()
		local l = list[math.clamp(to(math.max(1, at:peek()), #list), 1, #list)]
		if l and l.value ~= props.value:peek() then
			props.on_change(l.value)
		end
	end
	return ui.div {
		role = "group",
		label = locale.t("ds.model_picker.reasoning"),
		focusable = true,
		focus = control.ring,
		shrink = 0,
		self = "center",
		rounded = "$radius.md",
		on_key = function(e: any): boolean
			if e.key == "ArrowLeft" or e.key == "ArrowDown" then
				step(function(now)
					return now - 1
				end)
			elseif e.key == "ArrowRight" or e.key == "ArrowUp" then
				step(function(now)
					return now + 1
				end)
			elseif e.key == "Home" then
				step(function()
					return 1
				end)
			elseif e.key == "End" then
				step(function(_, n)
					return n
				end)
			else
				return false
			end
			return true
		end,
		ui.each(dots, function(dot: { at: number, level: Level }): Node
			local l, i = dot.level, dot.at
			return ui.button {
				label = l.label,
				role = "radio",
				checked = function(): boolean
					return props.value:get() == l.value
				end,
				focusable = false,
				w = 18,
				h = 26,
				p = 0,
				items = "center",
				justify = "center",
				bg = "#00000000",
				hover = {},
				active = {},
				tooltip = Tooltip { l.label },
				on_click = function()
					props.on_change(l.value)
				end,
				ui.div {
					w = 8,
					h = 8,
					rounded = "$radius.full",
					bg = "$text.primary",
					opacity = function(): number
						return if at:get() >= i then 1 else 0.28
					end,
				},
			}
		end, {
			key = function(dot: { at: number, level: Level }): string
				return `{dot.at}/{dot.level.value}/{dot.level.label}`
			end,
			direction = "row",
		}),
	}
end)

return M
