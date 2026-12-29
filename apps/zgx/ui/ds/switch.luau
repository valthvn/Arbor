export type Props = {
	value: State<boolean>,
	label: Label?,
	on_change: ((on: boolean) -> ())?,
}

local motion = require("@self/motion")

local theme_art = require("@self/theme_art")

return function(props: Props): Node
	local value = props.value
	local drawn = theme_art.on()
	local W, H, KNOB, INSET = 40, 24, 18, 3
	if drawn then
		W, H, KNOB, INSET = 30, 18, 14, 2
	end
	local function flip()
		value:toggle()
		if props.on_change then
			props.on_change(value:peek())
		end
	end
	return ui.div {
		role = "switch",
		checked = value,
		label = props.label,
		focusable = true,
		cursor = "pointer",
		focus = { outline = 1, outline_offset = 1, outline_color = "$focus.ring" },
		on_click = flip,
		on_key = function(e)
			if e.key == " " or e.key == "Enter" then
				flip()
				return true
			end
			return false
		end,
		w = W,
		h = H,
		shrink = 0,
		relative = true,
		rounded = "$radius.full",
		bg = ui.tween(value, { from = "$zeron.switch.track", to = if drawn then "$text.primary" else "$zeron.switch.on", duration = 180 }),
		ui.div {
			id = "switch-knob",
			absolute = true,
			left = INSET,
			top = INSET,
			w = KNOB,
			h = KNOB,
			rounded = "$radius.full",
			-- On, in the ink meant for the accent: a white knob is lost on a white track.
			bg = ui.tween(value, { from = "$zeron.switch.knob", to = "$accent.text", duration = 180 }),
			shadow = if drawn then nil else "$zeron.switch.knob_lift",
			x = motion.spring(value, { from = 0, to = W - KNOB - INSET * 2, stiffness = 420, damping = 30 }),
		},
	}
end
