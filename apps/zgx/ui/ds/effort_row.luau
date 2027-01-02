-- How hard a model thinks, one word a level: the row takes Left and Right, Home and End.

local control = require("@self/control")
local locale = require("@self/locale")
local Tooltip = require("@self/tooltip")

export type Level = { value: string, label: string }
export type Props = {
	value: State<string?>,
	levels: () -> { Level },
	on_change: (value: string) -> (),
	accessory: Node?,
}

export type DrawnProps = {
	value: State<string?>,
	levels: () -> { Level },
	fallback_levels: () -> { Level },
	on_change: (value: string) -> (),
	description: () -> string,
	header_accessory: Node?,
	art: Node?,
	width: number,
}

local M = {}

function M.step(list: { Level }, current: string?, to: (at: number, n: number) -> number): string?
	if #list == 0 then
		return nil
	end
	local at = 1
	for i, l in list do
		if l.value == current then
			at = i
		end
	end
	local next_l = list[math.clamp(to(at, #list), 1, #list)]
	if next_l and next_l.value ~= current then
		return next_l.value
	end
	return nil
end

function M.on_key(
	levels: () -> { Level },
	value: State<string?>,
	on_change: (value: string) -> (),
	enabled: (() -> boolean)?
): (e: any) -> boolean
	local function move(to: (at: number, n: number) -> number)
		local next_v = M.step(levels(), value:peek(), to)
		if next_v then
			on_change(next_v)
		end
	end
	return function(e: any): boolean
		if enabled and not enabled() then
			return false
		end
		if e.key == "ArrowLeft" or e.key == "ArrowDown" then
			move(function(at)
				return at - 1
			end)
		elseif e.key == "ArrowRight" or e.key == "ArrowUp" then
			move(function(at)
				return at + 1
			end)
		elseif e.key == "Home" then
			move(function()
				return 1
			end)
		elseif e.key == "End" then
			move(function(_, n)
				return n
			end)
		else
			return false
		end
		return true
	end
end

M.Row = ui.component(function(props: Props): Node
	local levels = ui.computed(props.levels)
	local handle_key = M.on_key(function(): { Level }
		return levels:peek()
	end, props.value, props.on_change)
	return ui.row {
		w_full = true,
		min_h = 36,
		px = "$space.2",
		gap = "$space.2",
		items = "center",
		ui.text {
			locale.t("ds.model_picker.reasoning"),
			shrink = 0,
			font = "$font.mono",
			text_size = "$font.size.xs",
			color = "$text.tertiary",
		},
		ui.div {
			role = "group",
			label = locale.t("ds.model_picker.reasoning"),
			focusable = true,
			focus = control.ring,
			grow = 1,
			min_w = 0,
			rounded = "$radius.md",
			on_key = handle_key,
			ui.each(levels, function(l: Level): Node
				local function on(): boolean
					return props.value:get() == l.value
				end
				return ui.button {
					label = l.label,
					role = "radio",
					checked = on,
					focusable = false,
					h = 26,
					px = "$space.2",
					items = "center",
					rounded = "$radius.md",
					cursor = "pointer",
					text_size = "$font.size.sm",
					bg = function(): string
						return if on() then "$arbor.menu.selected" else "#00000000"
					end,
					color = function(): string
						return if on() then "$text.primary" else "$text.secondary"
					end,
					hover = { bg = "$hover", color = "$text.primary" },
					active = { bg = "$pressed" },
					on_click = function()
						props.on_change(l.value)
					end,
					ui.text { l.label, literal = true },
				}
			end, {
				key = function(l: Level): string
					return `{l.value}/{l.label}`
				end,
				direction = "row",
				wrap = true,
				justify = "end",
				gap = "$arbor.space.hair",
			}),
		},
		props.accessory,
	}
end)

M.Drawn = ui.component(function(props: DrawnProps): Node
	local lvl = ui.computed(props.levels)
	local shown = ui.computed(props.fallback_levels)
	local function has_levels(): boolean
		return #lvl:get() > 0
	end
	local handle_key = M.on_key(function(): { Level }
		return lvl:peek()
	end, props.value, props.on_change, function(): boolean
		return #lvl:peek() > 0
	end)
	return ui.column {
		w_full = true,
		px = "$space.2",
		py = "$space.2",
		gap = "$arbor.space.hair",
		ui.row {
			w_full = true,
			h = 24,
			px = "$space.1",
			gap = "$space.2",
			items = "center",
			ui.text {
				locale.t("ds.model_picker.reasoning"),
				shrink = 0,
				text_size = "$font.size.sm",
				weight = "$font.weight.medium",
				color = "$text.primary",
			},
			ui.text {
				props.description,
				literal = true,
				grow = 1,
				min_w = 0,
				truncate = true,
				text_size = "$font.size.xs",
				color = "$text.secondary",
			},
			props.header_accessory,
		},
		ui.div {
			w_full = true,
			h = ui.raw(46, "animated effort art + level buttons"),
			relative = true,
			ui.column {
				role = "radiogroup",
				label = locale.t("ds.model_picker.reasoning"),
				focusable = has_levels,
				focus = control.ring,
				w_full = true,
				h_full = true,
				rounded = "$radius.md",
				on_key = handle_key,
				ui.each(shown, function(l: Level): Node
					local function on(): boolean
						return has_levels() and props.value:get() == l.value
					end
					return ui.button {
						label = l.label,
						tooltip = Tooltip { l.label },
						role = "radio",
						checked = on,
						disabled = function(): boolean
							return not has_levels()
						end,
						focusable = false,
						w = function(): number
							return (props.width - 16) / math.max(1, #shown:get())
						end,
						shrink = 0,
						h = ui.raw(46, "effort button height"),
						px = "$arbor.space.hair",
						pb = ui.raw(2, "level label under effort art"),
						items = "end",
						justify = "center",
						rounded = "$radius.md",
						cursor = function(): string
							return if has_levels() then "pointer" else "default"
						end,
						opacity = function(): number
							return if has_levels() then 1 else 0.5
						end,
						bg = function(): string
							return if on() then "$arbor.selected.flat.bg" else "#00000000"
						end,
						color = function(): string
							return if on() then "$text.primary" else "$text.secondary"
						end,
						hover = { bg = "$hover", color = "$text.primary" },
						active = { bg = "$pressed" },
						on_click = function()
							if not has_levels() then
								return
							end
							props.on_change(l.value)
						end,
						ui.text {
							l.label,
							literal = true,
							truncate = true,
							text_size = "$font.size.xs",
							weight = function(): string
								return if on() then "$font.weight.medium" else "$font.weight.regular"
							end,
						},
					}
				end, {
					key = function(l: Level): string
						return `{l.value}/{l.label}`
					end,
					w_full = true,
					direction = "row",
				}),
			},
			props.art,
		},
	}
end)

return setmetatable(M, {
	__call = function(_: any, props: Props): Node
		return M.Row(props)
	end,
})
