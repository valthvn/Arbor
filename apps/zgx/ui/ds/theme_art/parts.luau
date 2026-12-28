-- What the drawn themes share: a drawing that moves without redrawing it, and the marks in dots.

local motion = require("@ds/motion")

local M = {}

M.FPS = 24
local MARK_FPS = 12

local ZERO = { 0, 0, 0, 0 }

-- Its colours by name, as they are in the theme worn: a drawing is made again when that changes.
function M.inked(params: { any }): { any }
	local out = {}
	for i, v in params do
		out[i] = if type(v) == "string" and string.sub(v, 1, 1) == "$" then ui.theme.get(string.sub(v, 2)) else v
	end
	return out
end

-- A box a shader draws or moves, whose clock runs only while it shows, in the window in front, and with motion allowed. `still`: the time it stands at otherwise.
export type Moving = { shader: any, params: { any } | () -> { any }, layer: boolean?, fps: number?, still: number?, phase: number?, runs: (() -> boolean)?, [any]: any }

function M.Moving(props: Moving): Node
	local prefix = if props.layer then "layer" else "shader"
	local still = props.still or 6.4
	local el: any = nil
	local playing: any = nil
	local seen = ui.use_state(false)
	local function runs(): boolean
		return seen:get() and not motion.reduced() and ui.window.active:get() ~= false and (props.runs == nil or props.runs())
	end
	local box: { [any]: any } = { pointer_events = "none", aria_hidden = true }
	for k, v in props :: any do
		if k ~= "shader" and k ~= "params" and k ~= "layer" and k ~= "fps" and k ~= "still" and k ~= "phase" and k ~= "runs" then
			box[k] = v
		end
	end
	if props.layer then
		box.layer_shader = props.shader
		box.layer_params = props.params
	else
		-- A fill's numbers are given once: what changes among them is told to the element.
		box.bg_shader = props.shader
		box.shader_params = M.inked(if type(props.params) == "function" then props.params() else props.params :: { any })
	end
	local function start()
		local from = still + (props.phase or 0)
		playing = anime.animate(el, {
			[`{prefix}Time`] = { from, from + 3600 },
			duration = 3600000,
			loop = true,
			ease = "linear",
			frameRate = props.fps or M.FPS,
		} :: any)
	end
	box.on_mount = function(mounted: any)
		el = mounted
		anime.animate(el, { [`{prefix}Time`] = still + (props.phase or 0), duration = 0 } :: any)
	end
	box.on_visible = function(visible: boolean)
		seen:set(visible)
	end
	ui.effect(function()
		local on = runs()
		if not el then
			return
		elseif on and not playing then
			start()
		elseif on then
			playing:play()
		elseif playing then
			playing:pause()
		end
	end)
	local function tell(told: { any })
		local set: { [string]: any } = {}
		for v = 3, 4 do
			for i = 1, 4 do
				set[`shaderParam{(v - 1) * 4 + i - 1}`] = told[v][i]
			end
		end
		anime.utils.set(el, set :: any)
	end
	if not props.layer and type(props.params) == "function" then
		local params = props.params :: () -> { any }
		ui.effect(function()
			local told = params()
			if el then
				tell(told)
			end
		end)
	end
	ui.on_cleanup(function()
		if playing then
			playing:cancel()
		end
	end)
	return ui.div(box)
end

-- The same numbers from the same places, always: a drawing is the same each time it is made.
function M.hash(a: number, b: number): number
	local s = math.sin(a * 127.1 + b * 311.7) * 43758.5453
	return s - math.floor(s)
end

local function byte(x: number): number
	return math.clamp(math.floor(x * 255 + 0.5), 0, 255)
end

-- What a layer shader is told about each thing drawn, in the place of its colour.
function M.told(r: number, g: number, b: number): string
	return string.format("#%02x%02x%02x", byte(r), byte(g), byte(b))
end

export type Dot = { number }

-- A theme's sign, from its dots in a square of 24: across, down, how large, and whether in its colour.
function M.Logo(dots: { Dot }, size: number): Node
	return ui.canvas {
		w = size,
		h = size,
		shrink = 0,
		pointer_events = "none",
		draw = function(c)
			local s = size / 24
			for _, d in dots do
				c:circle(d[1] * s, d[2] * s, d[3] * s, if d[4] == 1 then "$zeron.hot.bg" else "$text.primary")
			end
		end,
	}
end

export type State = "ask" | "work" | "done"

-- Where a task stands. The shader reads which in params[1].x: 0 done, 1 working, 2 waiting for the person.
function M.Mark(shader: any, state: State, size: number, seed: number?): Node
	local at = if state == "ask" then 2 elseif state == "work" then 1 else 0
	local ink = if state == "ask" then "$zeron.hot.bg" elseif state == "done" then "$text.secondary" else "$text.primary"
	local params = { ink, { at, seed or 0, 0, 0 }, ZERO, ZERO }
	if state ~= "work" then
		return ui.div { w = size, h = size, shrink = 0, pointer_events = "none", aria_hidden = true, bg_shader = shader, shader_params = params }
	end
	return M.Moving {
		shader = shader,
		w = size,
		h = size,
		shrink = 0,
		fps = MARK_FPS,
		params = params,
	}
end

M.ZERO = ZERO

return M
