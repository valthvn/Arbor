--!strict

local prefs = require("@app/screens/settings/prefs")

local theme_art = require("@ds/theme_art")

local M = {}

M.GAP = 8
M.FOOTER = 32
M.REST = 81
M.TITLE_H = 38
M.LIFT = 48
function M.hero_offset(): number
	return M.TITLE_H / 2 - M.LIFT
end
M.SIDES = function(): any
	return ui.raw(if theme_art.on() then 24 else 20, "the composer's room from the page's edges")
end

function M.head(): number
	return (ui.theme.get("zeron.files.head") :: number?) or 40
end

-- How far a docked box stands from the page's foot: more where the page is a card.
function M.foot(): number
	return if theme_art.on() then 16 else M.GAP
end
function M.page_pad(): any
	return ui.raw(M.FOOTER + M.foot(), "the docked composer's footer line and its gap to the foot")
end

function M.room(height: () -> number, target: (() -> number)?): { foot: () -> number, foot_target: (() -> number)? }
	return {
		foot = function(): number
			return height() - M.FOOTER
		end,
		foot_target = if target
			then function(): number
				return target() - M.FOOTER
			end
			else nil,
	}
end

export type DockProps = { height: State<number>, composer: Node, id: string? }

function M.Dock(props: DockProps): Node
	return ui.overlay {
		absolute = true,
		left = 0,
		right = 0,
		top = 0,
		bottom = 0,
		pointer_events = "none",
		ui.row {
			absolute = true,
			pointer_events = "none",
			left = 0,
			right = 0,
			bottom = M.foot,
			px = M.SIDES,
			justify = "center",
			ui.div {
				id = props.id,
				w_full = true,
				pointer_events = "auto",
				max_w = function(): number
					return prefs.column()
				end,
				on_resize = function(size: { w: number, h: number })
					if math.abs(props.height:peek() - size.h) >= 0.5 then
						props.height:set(size.h)
					end
				end,
				props.composer,
			},
		},
	}
end

return M
