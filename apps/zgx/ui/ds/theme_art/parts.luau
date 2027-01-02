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
export type Moving = { shader: any, params: { any } | () -> { any }, layer: boolean?, fps: number?, still: number?, phase: number?, runs: (() -> boolean)?, always_seen: boolean?, [any]: any }

local Moving = ui.component(function(given: { of: Moving }): Node
	local props = given.of
	local prefix = if props.layer then "layer" else "shader"
	local still = props.still or 6.4
	local el: any = nil
	local playing: any = nil
	local mounted = ui.use_state(false)
	local seen = ui.use_state(props.always_seen == true)
	local function runs(): boolean
		return (props.always_seen == true or seen:get()) and not motion.reduced() and ui.window.active:get() ~= false and (props.runs == nil or props.runs())
	end
	local box: { [any]: any } = { pointer_events = "none", aria_hidden = true }
	for k, v in props :: any do
		if k ~= "shader" and k ~= "params" and k ~= "layer" and k ~= "fps" and k ~= "still" and k ~= "phase" and k ~= "runs" and k ~= "always_seen" then
			box[k] = v
		end
	end
	-- Both fill and layer shaders receive their initial parameters once; changing params (slots 8..15)
	-- are pushed via anime.utils.set so no ShaderDrive attaches and resets uniforms.time to 0.
	local initial = M.inked(if type(props.params) == "function" then props.params() else props.params :: { any })
	if props.layer then
		box.layer_shader = props.shader
		box.layer_params = initial
	else
		box.bg_shader = props.shader
		box.shader_params = initial
	end
	local pace = 1
	local function start()
		local from = still + (props.phase or 0)
		playing = anime.animate(el, {
			[`{prefix}Time`] = { from, from + 3600 },
			duration = 3600000 / pace,
			loop = true,
			ease = "linear",
			frameRate = props.fps or M.FPS,
		} :: any)
	end
	box.on_mount = function(node: any)
		el = node
		anime.utils.set(el, { [`{prefix}Time`] = still + (props.phase or 0) } :: any)
		mounted:set(true)
	end
	box.on_visible = function(visible: boolean)
		seen:set(visible)
	end
	ui.effect(function()
		local ready = mounted:get()
		local on = runs()
		local now = if motion.calm:get() then motion.CALM else 1
		if now ~= pace then
			pace = now
			if playing then
				playing:cancel()
				playing = nil
			end
		end
		if not ready or not el then
			return
		elseif on and not playing then
			start()
		elseif on then
			playing:play()
		elseif playing then
			playing:pause()
		end
	end)
	local last: { [string]: any } = {}
	local function tell(told: { any })
		local set: { [string]: any } = {}
		local any_set = false
		for v = 1, 4 do
			local row = told[v]
			if type(row) == "table" then
				for i = 1, 4 do
					local key = `{prefix}Param{(v - 1) * 4 + i - 1}`
					if last[key] ~= row[i] then
						last[key] = row[i]
						set[key] = row[i]
						any_set = true
					end
				end
			end
		end
		if any_set then
			anime.utils.set(el, set :: any)
		end
	end
	if type(props.params) == "function" then
		local params = props.params :: () -> { any }
		ui.effect(function()
			local told = params()
			if mounted:get() and el then
				tell(told)
			end
		end)
	end
	ui.on_cleanup(function()
		if playing then
			playing:cancel()
			playing = nil
		end
	end)
	return ui.div(box)
end)

function M.Moving(props: Moving): Node
	return Moving { of = props }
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

-- A still drawing over the whole box, for a layer shader to move: one picture, however many marks it is made of. Made again at whole steps of its width, so that a window being resized doesn't draw it at every point, and when what `draw` reads changes.
local STEP = 24
local Drawn = ui.component(function(props: { draw: (c: any, w: number, h: number) -> () }): Node
	local draw = props.draw
	local size = ui.use_state(nil :: { w: number, h: number }?)
	local shown = ui.use_state(nil :: { picture: any, w: number, h: number, turn: number }?)
	local room = ui.use_state(0)
	local turn = 0
	ui.effect(function()
		local s = size:get()
		if not s then
			return
		end
		turn += 1
		local mine = turn
		-- Should it not be made, the box stays empty: the page doesn't need it.
		local function without() end
		ui.render_canvas(function(c: any, w: number, h: number)
			draw(c, w, h)
		end, { width = s.w, height = s.h, scale = 2 }):after(function(png: string)
			if mine ~= turn then
				return
			end
			ui.decode_image(png):after(function(picture: any)
				if mine == turn then
					shown:set({ picture = picture, w = s.w, h = s.h, turn = mine })
				end
			end, without)
		end, without)
	end)
	ui.on_cleanup(function()
		turn += 1
	end)
	return ui.div {
		absolute = true,
		left = 0,
		right = 0,
		top = 0,
		bottom = 0,
		on_resize = function(now: { w: number, h: number })
			room:set(now.w)
			local was = size:peek()
			local w, h = math.floor(now.w / STEP) * STEP, math.floor(now.h)
			if now.w < STEP * 8 then
				w = math.floor(now.w)
			end
			if w > 0 and h > 0 and (was == nil or was.w ~= w or math.abs(was.h - h) >= 2) then
				size:set({ w = w, h = h })
			end
		end,
		ui.presence(function(): string?
			local s = shown:get()
			return if s then tostring(s.turn) else nil
		end, function(): Node
			local s = shown:peek() :: any
			return ui.image { src = s.picture, w = s.w, h = s.h, fit = "fill", decode = "sync", aria_hidden = true }
		end, {
			absolute = true,
			top = 0,
			left = function(): number
				local s = shown:get()
				return if s then ui.raw(math.floor((room:get() - s.w) / 2), "the steps' remainder, shared by both sides") else 0
			end,
		}),
	}
end)

function M.Drawn(draw: (c: any, w: number, h: number) -> ()): Node
	return Drawn { draw = draw }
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
				c:circle(d[1] * s, d[2] * s, d[3] * s, if d[4] == 1 then "$arbor.hot.bg" else "$text.primary")
			end
		end,
	}
end

export type State = "ask" | "work" | "done"

-- Where a task stands. The shader reads which in params[1].x: 0 done, 1 working, 2 waiting for the person.
-- `stirs`: one that waits moves too.
function M.Mark(shader: any, state: State, size: number, seed: number?, stirs: boolean?): Node
	local at = if state == "ask" then 2 elseif state == "work" then 1 else 0
	local ink = if state == "ask" then "$arbor.hot.bg" elseif state == "done" then "$text.secondary" else "$text.primary"
	local params = { ink, { at, seed or 0, 0, 0 }, ZERO, ZERO }
	if state ~= "work" and not (stirs and state == "ask") then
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

function M.alpha(rgb: string, a: number): string
	return string.format("%s%02x", rgb, math.floor(a * 255 + 0.5))
end

function M.Voice(shader: any, loud: () -> number, h: number, w: number?, params: (level: number) -> { any }): Node
	return M.Moving {
		shader = shader,
		always_seen = true,
		w = w,
		w_full = if w == nil then true else nil,
		h = h,
		shrink = 0,
		runs = function(): boolean
			return loud() > 0.001
		end,
		params = function(): { any }
			return params(math.clamp(loud(), 0, 1))
		end,
	}
end

export type DayProps = { hours: () -> { string? }, rows: (() -> { { string? } })?, tall: boolean? }
export type DayStyle = {
	palette: () -> (string, string, string, string),
	looked_r: number,
	coming_r: number,
}

local function day_matrix(props: DayProps): { { string? } }
	if props.rows then
		local r = props.rows()
		if #r > 0 then
			return r
		end
	end
	return { props.hours() }
end

function M.Day(props: DayProps, style: DayStyle): Node
	return ui.div {
		w_full = true,
		h = function(): number
			if props.tall then
				return 48
			end
			return math.max(1, #day_matrix(props)) * 16
		end,
		relative = true,
		M.Drawn(function(c: any, w: number, h: number)
			local rows = day_matrix(props)
			local n_rows = math.max(1, #rows)
			local found_ink, looked_ink, coming_ink, faint = style.palette()
			local function col_x(i: number): number
				return 6 + i * (w - 12) / 23
			end
			for r_idx = 1, n_rows do
				local row = rows[r_idx]
				local cy = if props.tall then h * 0.5 else 8 + (r_idx - 1) * 16
				local few = 0
				if props.tall then
					for i = 0, 23 do
						local st = row[i + 1]
						if st and st ~= "" then
							few += 1
						end
					end
				end
				for i = 0, 23 do
					local st = row[i + 1]
					local cx = col_x(i)
					if st == "found" or (props.tall and st == "looked" and few <= 2) then
						c:circle(cx, cy, 3.1, found_ink)
					elseif st == "looked" then
						c:circle(cx, cy, style.looked_r, looked_ink)
					elseif st == "coming" then
						c:stroke(ui.path():arc(cx, cy, style.coming_r, 0, 360), coming_ink, 1)
					else
						c:circle(cx, cy, 1.0, faint)
					end
				end
			end
		end),
	}
end

M.ZERO = ZERO

return M
