export type Props = {
	value: State<boolean>,
	label: Label?,
	disabled: (boolean | () -> boolean)?,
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
	local function off(): boolean
		if type(props.disabled) == "function" then
			return (props.disabled :: () -> boolean)()
		end
		return props.disabled == true
	end
	local function flip()
		if off() then
			return
		end
		value:toggle()
		if props.on_change then
			props.on_change(value:peek())
		end
	end
	return ui.div {
		role = "switch",
		checked = value,
		disabled = off,
		label = props.label,
		focusable = true,
		cursor = function(): string
			return if off() then "default" else "pointer"
		end,
		opacity = function(): number
			return if off() then 0.5 else 1
		end,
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
		bg = ui.tween(value, { from = "$arbor.switch.track", to = if drawn then "$text.primary" else "$arbor.switch.on", duration = 180 }),
		ui.div {
			id = "switch-knob",
			absolute = true,
			left = INSET,
			top = INSET,
			w = KNOB,
			h = KNOB,
			rounded = "$radius.full",
			-- On, in the ink meant for the accent: a white knob is lost on a white track.
			bg = ui.tween(value, { from = "$arbor.switch.knob", to = "$accent.text", duration = 180 }),
			shadow = if drawn then nil else "$arbor.switch.knob_lift",
			x = motion.spring(value, { from = 0, to = W - KNOB - INSET * 2, stiffness = 420, damping = 30 }),
		},
	}
end
