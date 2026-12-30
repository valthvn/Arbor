local material = require("@self/material")
local theme_art = require("@self/theme_art")

export type Kind = "menu" | "island"

local function frosted(): boolean
	return material.see_through()
end

local M = {}

function M.style(props: { [any]: any }, kind: Kind?): { [any]: any }
	if kind == "island" then
		props.rounded = props.rounded or "$zeron.island.radius"
		props.bg = function()
			return if frosted() then "$zeron.island.tint" else "$zeron.menu.solid"
		end
		props.backdrop_blur = function()
			return if frosted() then "$zeron.island.blur" else 0
		end
		props.shadow = "$zeron.island.shadow"
		props.border = 1
		props.border_color = "$border.subtle"
		return props
	end
	local drawn = theme_art.on()
	props.rounded = props.rounded or (if drawn then ui.raw(14, "a drawn menu's corner") else "$radius.lg")
	props.bg = function()
		return if material.menus_see_through() then "$zeron.menu.tint" else "$zeron.menu.solid"
	end
	props.backdrop_blur = function()
		return if material.menus_see_through() then "$zeron.menu.blur" else 0
	end
	props.border = 1
	props.border_color = if drawn then "$zeron.edge.strong" else "$border"
	props.shadow = "$zeron.menu.shadow"
	return props
end

export type Props = Merge<ContainerProps, { kind: Kind?, [number]: Child }>

function M.Panel(props: Props): Node
	local kind = props.kind
	local p: Props = table.clone(props)
	p.kind = nil
	M.style(p, kind)
	return ui.column(p)
end

return M
