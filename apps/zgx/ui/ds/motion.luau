local prefers = require("@self/prefers")

local M = {}

M.reduce = ui.persist("motion_reduce", false)
function M.reduced(): boolean
	return M.reduce:get() or prefers.reduced_motion:get()
end
function M.reduced_now(): boolean
	return M.reduce:peek() or prefers.reduced_motion:peek()
end
M.FADE = 120
-- The one table of durations: a touch 150 (HOVER_MS), what comes 180 (BASE), what leaves 120, what moves 280 (PANEL_MS).
M.OUT = 120
-- One content in place of another in the same spot: the old goes first, so the two together last no longer than one entrance.
M.SWAP_OUT, M.SWAP_IN = 60, 120

function M.ms(ms: number): number
	return if M.reduced_now() then 0 else ms
end

local function landed(target: any, opts: { from: any?, to: any? }): any
	if opts.from == nil or opts.to == nil then
		return target
	end
	local function now(): any
		if type(target) == "function" then
			return target()
		elseif type(target) == "userdata" or type(target) == "table" then
			local ok, getter = pcall(function()
				return (target :: any).get
			end)
			if ok and type(getter) == "function" then
				return (target :: any):get()
			end
		end
		return target
	end
	if type(target) == "boolean" then
		return if target then opts.to else opts.from
	end
	return ui.computed(function(): any
		local v = now()
		if type(v) == "boolean" then
			return if v then opts.to else opts.from
		end
		return v
	end)
end

function M.tween(target: any, opts: TweenOptions): any
	return if M.reduced_now() then landed(target, opts :: any) else ui.tween(target, opts)
end

function M.spring(target: any, opts: SpringOptions): any
	return if M.reduced_now() then landed(target, opts :: any) else ui.spring(target, opts)
end

local MOVES = {
	x = true, y = true, translateX = true, translateY = true, translate_x = true, translate_y = true,
	scale = true, scaleX = true, scaleY = true, rotate = true, w = true, h = true, width = true,
	height = true, value = true, left = true, top = true, right = true, bottom = true,
}

function M.params<P>(params: P): P
	if not M.reduced_now() then
		return params
	end
	local out = table.clone(params :: any)
	local moves = false
	for k in params :: any do
		if MOVES[k] then
			moves = true
		end
	end
	out.duration = if moves then 0 else math.min((params :: any).duration or M.FADE, M.FADE)
	out.delay = 0
	return out :: P
end

function M.transition(spec: { [string]: any }?): { [string]: any }?
	if not spec or not M.reduced_now() then
		return spec
	end
	local out: { [string]: any } = {}
	for k, v in spec do
		if not MOVES[k] then
			out[k] = v
		end
	end
	out.duration = math.min(spec.duration or M.FADE, M.FADE)
	out.delay = nil
	return out
end

function M.layout(spec: { [string]: any }?): { [string]: any }?
	return if M.reduced_now() then nil else spec
end

M.EASE = "cubicBezier(.25,.1,.25,1)"
M.BASE = 180

M.PANEL_MS = 280
M.PANEL_EASE = "cubicBezier(.22, 1, .36, 1)"
function M.panel(to: number): TableParams
	return { value = to, duration = M.ms(M.PANEL_MS), ease = M.PANEL_EASE }
end

function M.column(_from: number, to: number): TableParams
	return { value = to, duration = M.ms(M.PANEL_MS), ease = M.PANEL_EASE }
end

M.sidebar = { duration = M.PANEL_MS, ease = M.PANEL_EASE } :: TweenOptions

M.FADE_FLOOR = 0.3
M.FADE_MS = 150
function M.content(on: boolean, at_once: boolean?, from_floor: boolean?): ElementParams
	local opacity = if on then 1 else M.FADE_FLOOR
	if at_once or M.reduced_now() then
		return { opacity = opacity, duration = 0 } :: any
	end
	local fade: { [string]: any } = { to = opacity, duration = M.FADE_MS, ease = M.EASE }
	if from_floor then
		fade.from = M.FADE_FLOOR
	end
	local params: { [string]: any } = { opacity = fade }
	if on then
		params.x = { from = M.SWEEP, to = 0, duration = M.PANEL_MS, ease = "linear" }
	end
	return params :: any
end
M.SWEEP = 0.01

M.NUDGE, M.BOUNCE_MS, M.BOUNCE_OUT = 5, 220, 0.32
M.SMOOTHSTEP = "cubicBezier(.3333,0,.6667,1)"
function M.bounce(toward: number): TableParams?
	if M.reduced_now() then
		return nil
	end
	return {
		value = {
			{ to = toward * M.NUDGE, duration = M.BOUNCE_MS * M.BOUNCE_OUT, ease = M.SMOOTHSTEP },
			{ to = 0, duration = M.BOUNCE_MS * (1 - M.BOUNCE_OUT), ease = M.SMOOTHSTEP },
		},
	} :: any
end

M.SNAPPY = { open = M.PANEL_MS, close = M.PANEL_MS, zoom = M.PANEL_MS, ease = M.PANEL_EASE }

M.HOVER_MS, M.HOVER_EASE = 150, "cubicBezier(.4,0,.2,1)"
function M.hover(): TweenOptions
	return { duration = M.ms(M.HOVER_MS), ease = M.HOVER_EASE }
end


-- The dark behind a dialog, over the whole window (`M.Veil`, once, at the app's root) and as deep as the dialog that
-- stands there: it comes and goes with it. The toolkit's own would drop at once, so its color is clear in the themes.
local veils: { [any]: boolean } = {}
local veils_rev = ui.state("dialog_veils", 0)
function M.veiled(phase: State<number>, on: boolean)
	if (veils[phase] == true) ~= on then
		veils[phase] = if on then true else nil
		veils_rev:set(veils_rev:peek() + 1)
	end
end
function M.Veil(): Node
	return ui.div {
		absolute = true,
		left = 0,
		right = 0,
		top = 0,
		bottom = 0,
		pointer_events = "none",
		aria_hidden = true,
		bg = "$zeron.dialog.dark",
		opacity = function(): number
			veils_rev:get()
			local deepest = 0
			for phase in veils do
				deepest = math.max(deepest, (phase :: State<number>):get())
			end
			return deepest
		end,
	}
end

-- What floats (a menu, a list, a card opened on a press) comes in a step from its anchor and fades out in place.
-- It holds on screen until it has faded: `open` says at once what the person did.
M.STEP = 4
function M.floating(props: { [any]: any }): { [any]: any }
	local open = props.open
	if open == nil or type(open) == "function" then
		return props
	end
	local phase = ui.use_state(if open:peek() then 1 else 0)
	local shown = ui.use_state(open:peek() == true)
	local moving: any = nil
	ui.effect(function()
		local want = open:get() == true
		if moving then
			moving:cancel()
			moving = nil
		end
		if M.reduced_now() then
			phase:set(if want then 1 else 0)
			shown:set(want)
		elseif want then
			shown:set(true)
			moving = anime.animate(phase, { value = 1, duration = M.BASE, ease = M.PANEL_EASE })
		elseif shown:peek() then
			moving = anime.animate(phase, {
				value = 0,
				duration = M.OUT,
				ease = M.PANEL_EASE,
				onComplete = function()
					shown:set(false)
				end,
			})
		end
	end)
	ui.on_cleanup(function()
		if moving then
			moving:cancel()
		end
	end)
	-- What it holds is made again each time it opens, and kept as it closes. The app's own `build` does as much only
	-- for a dialog, or when `open` is a state.
	local build = props.build
	if build and not props.trigger and props.anchor then
		props.build = nil
		local opened, was = 0, false
		table.insert(props, ui.presence(function(): number
			local now = shown:get()
			if now and not was then
				opened += 1
			end
			was = now
			return opened
		end, function(n: number): Node
			return if n == 0 then ui.div {} else build()
		end, { w_full = true }))
	end
	if build and not props.anchor and not props.trigger then
		ui.effect(function()
			M.veiled(phase, shown:get())
		end)
		ui.on_cleanup(function()
			M.veiled(phase, false)
		end)
	end
	-- A submenu follows the pointer from row to row: it leaves at once, for the next to take its place.
	if not props.trigger then
		local closed = props.on_close
		props.open = function(): boolean
			return shown:get()
		end
		props.on_close = function()
			open:set(false)
			if closed then
				closed()
			end
		end
	end
	local side = if type(props.placement) == "table" then props.placement.side else "bottom"
	local from = if side == "top" then M.STEP elseif side == "bottom" or side == nil then -M.STEP else 0
	props.opacity = function(): number
		return phase:get()
	end
	if from ~= 0 then
		props.y = function(): number
			return if open:get() then (1 - phase:get()) * from else 0
		end
	end
	return props
end

-- A knob, a thumb, a chevron: the one spring.
M.KNOB = { stiffness = 420, damping = 34 }
M.TAB_SPRING = { stiffness = M.KNOB.stiffness, damping = M.KNOB.damping } :: SpringOptions
function M.tab_ease(): AnimeEase
	return anime.createSpring { stiffness = M.TAB_SPRING.stiffness, damping = M.TAB_SPRING.damping }
end
M.TAB_LIFT = 1.03
M.TAB_LIFT_TWEEN = { duration = M.HOVER_MS, ease = M.PANEL_EASE } :: TweenOptions
M.TAB_SLIDE_SPRING = { stiffness = 600, damping = 49 } :: SpringOptions
function M.tab_slide(): { [string]: any }?
	return M.layout { spring = anime.createSpring(M.TAB_SLIDE_SPRING) }
end
M.TAB_EDGE, M.TAB_EDGE_SPEED = 32, 700

return M
