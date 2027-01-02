local motion = require("@self/motion")
local Icon = require("@self/icon")
local prefers = require("@self/prefers")
local locale = require("@self/locale")

local M = {}

export type Kind = "working" | "connecting" | "waiting" | "input" | "approval" | "plan" | "done" | "failed" | "limited" | "woke"

type KindInfo = { glyph: Icon.Name?, label: string, long: string, pulse: boolean? }
local NAMES: { [Kind]: { string } } = {
	working = { "ds.status.working", "ds.status.working" },
	connecting = { "ds.status.connecting", "ds.status.connecting" },
	waiting = { "ds.status.waiting", "ds.status.waiting" },
	input = { "ds.status.input", "ds.status.input_long" },
	approval = { "ds.status.approval", "ds.status.approval_long" },
	plan = { "ds.status.plan", "ds.status.plan_long" },
	done = { "ds.status.done", "ds.status.done_long" },
	failed = { "ds.status.failed", "ds.status.failed" },
	limited = { "ds.status.limited", "ds.status.limited" },
	woke = { "ds.status.woke", "ds.status.woke_long" },
}
local function kind(name: Kind, glyph: Icon.Name?, pulse: boolean?): KindInfo
	local names = NAMES[name]
	return setmetatable({ glyph = glyph, pulse = pulse }, {
		__index = function(_, field: string): string?
			if field == "label" then
				return locale.s(names[1])
			elseif field == "long" then
				return locale.s(names[2])
			end
			return nil
		end,
	}) :: any
end
local KINDS: { [Kind]: KindInfo } = {
	working = kind("working", "status-working", true),
	connecting = kind("connecting", "status-working", true),
	waiting = kind("waiting", "status-working", true),
	input = kind("input", "status-input"),
	approval = kind("approval", "status-approval"),
	plan = kind("plan"),
	done = kind("done", "status-done"),
	failed = kind("failed", "status-failed"),
	limited = kind("limited", "status-failed"),
	woke = kind("woke", "status-woke"),
}
M.KINDS = KINDS

local function hue(kind: Kind): string
	return if kind == "waiting" then "working" else kind
end

local elapsed = locale.elapsed
M.elapsed = elapsed
local ago = locale.ago_short
M.ago = ago

local clock = ui.state("ds_status_clock", os.time())
local due = ui.state("ds_status_clock_due", math.huge)
ui.effect(function()
	local at = due:get()
	if at == math.huge then
		return
	end
	ui.after(math.max(1, at - os.time()) * 1000, function()
		ui.batch(function()
			due:set(math.huge)
			clock:set(os.time())
		end)
	end)
end)
local function next_step(age: number): number
	local span = if age < 3600 then 60 elseif age < 86400 then 3600 elseif age < 7 * 86400 then 86400 else 7 * 86400
	return span - age % span
end
local GRID = 30
function M.since(t: number): number
	local now = math.max(clock:get(), os.time())
	local age = math.max(0, now - t)
	local at = math.ceil((now + next_step(age)) / GRID) * GRID
	if at < due:peek() then
		ui.after(0, function()
			if at < due:peek() then
				due:set(at)
			end
		end)
	end
	return age
end

local SPINNER = ui.shader([[
// A clean circular loading spinner: subtle full track with a smooth rounded 270-degree arc.
fn fill(input:FillInput)->vec4<f32> {
 let ink=input.params[0];
 let s=min(input.size.x,input.size.y);
 let d=input.p-input.size*.5;
 let half_w=max(.55,s*.048);
 let r=s*.39-half_w*.25;
 let turn=input.time*6.2831853;
 let c=cos(turn); let sn=sin(turn);
 let q=vec2(d.x*c+d.y*sn,d.y*c-d.x*sn);
 let rim=abs(length(q)-r)-half_w;
 let track=clamp(.5-rim*input.scale,0.,1.)*.2;
 let ang=atan2(q.y,q.x);
 let in_arc=ang>-1.5707963;
 let cap1=length(q-vec2(0.,-r))-half_w;
 let cap2=length(q-vec2(-r,0.))-half_w;
 let arc_d=select(min(cap1,cap2),rim,in_arc);
 let arc=clamp(.5-arc_d*input.scale,0.,1.);
 return vec4(ink.rgb,ink.a*max(track,arc));
}
]])

local SPIN_MS, FPS = 1000, 30

function M.in_phase(anim: any, period: number)
	anim.currentTime = ui.now() % period
end

local function looping(props: ContainerProps, start: (el: Element) -> Animation, period: number): Node
	local playing = false
	props.on_visible = function(visible: boolean, el: Element)
		if visible then
			if not playing and not motion.reduced_now() then
				playing = true
				M.in_phase(start(el), period)
			end
		elseif playing then
			playing = false
			anime.utils.remove(el)
		end
	end
	return ui.div(props)
end

local function wheel(ink: string, size: number): Node
	local period = if motion.calm:peek() then SPIN_MS / motion.CALM else SPIN_MS
	return looping({
		w = size,
		h = size,
		shrink = 0,
		bg_shader = SPINNER,
		shader_params = { ink, { 0, 0, 0, 0 }, { 0, 0, 0, 0 }, { 0, 0, 0, 0 } },
	}, function(el)
		return anime.animate(el, {
			shaderTime = { 0, 1 },
			duration = period,
			loop = true,
			ease = "linear",
			frameRate = FPS,
		})
	end, period)
end

local RING = ui.shader([[
// Three quarters of a circle, its gap going round.
fn fill(input:FillInput)->vec4<f32> {
 let ink=input.params[0];
 let d=input.p-input.size*.5;
 let turn=input.time*6.2831853;
 let q=vec2(d.x*cos(turn)+d.y*sin(turn),d.y*cos(turn)-d.x*sin(turn));
 let r=min(input.size.x,input.size.y)*.5-.75;
 let rim=abs(length(q)-r)-.75;
 let gap=(abs(q.y)-q.x)*.70710678;
 return vec4(ink.rgb,ink.a*clamp(.5-rim*input.scale,0.,1.)*clamp(.5+gap*input.scale,0.,1.));
}
]])
local ROUND = 1800

-- Where a task stands, by shape alone, so that no colour has to be learnt: full when it's the person's turn, an open ring while it works, hollow at rest, crossed when it failed.
export type Shape = "full" | "ring" | "rest" | "crossed"
function M.shape(kind: Kind?): Shape
	if kind == nil then
		return "rest"
	elseif kind == "working" or kind == "connecting" or kind == "waiting" then
		return "ring"
	end
	return if kind == "failed" then "crossed" else "full"
end

function M.Mark(props: { shape: Shape, size: number?, label: (string | () -> string)? }): Node
	local size = props.size or 9
	local box: ContainerProps = { w = size, h = size, shrink = 0, label = props.label }
	if props.shape == "ring" then
		box.bg_shader = RING
		box.shader_params = { "$text.primary", { 0, 0, 0, 0 }, { 0, 0, 0, 0 }, { 0, 0, 0, 0 } }
		return looping(box, function(el)
			return anime.animate(el, { shaderTime = { 0, 1 }, duration = ROUND, loop = true, ease = "linear", frameRate = FPS })
		end, ROUND)
	elseif props.shape == "crossed" then
		box.items = "center"
		box.justify = "center"
		box.color = "$text.primary"
		table.insert(box :: any, Icon { name = "close", size = size + 5 })
		return ui.div(box)
	end
	box.rounded = "$radius.full"
	if props.shape == "full" then
		box.bg = "$text.primary"
	else
		box.border = "$arbor.list.ring"
		box.border_color = "$text.secondary"
	end
	return ui.div(box)
end

function M.Spinner(props: { size: number?, ink: string? }): Node
	return wheel(props.ink or "$text.secondary", props.size or 14)
end

local function glyph(kind: Kind, size: number): Node?
	local k = KINDS[kind]
	if kind == "working" or kind == "waiting" then
		return wheel("$text.secondary", size)
	elseif kind == "connecting" then
		return wheel("$arbor.status.connecting", size)
	end
	return if k.glyph then Icon { name = k.glyph, size = size } else nil
end

function M.StatusIcon(props: { kind: Kind | () -> Kind, size: number? }): Node
	local size = props.size or 16
	local given = props.kind
	if type(given) ~= "function" then
		local kind = given :: Kind
		return ui.div { shrink = 0, color = `$arbor.status.{hue(kind)}`, glyph(kind, size) }
	end
	local kind = given :: () -> Kind
	local function drawn(): string
		local k = hue(kind())
		return if k == "working" or k == "connecting" then k else "glyph"
	end
	return ui.div {
		shrink = 0,
		color = function(): string
			return `$arbor.status.{hue(kind())}`
		end,
		ui.switch(drawn, {
			working = wheel("$text.secondary", size),
			connecting = wheel("$arbor.status.connecting", size),
			glyph = ui.show(function(): boolean
				return KINDS[kind()].glyph ~= nil
			end, Icon {
				name = function(): Icon.Name
					return KINDS[kind()].glyph or "status-done"
				end,
				size = size,
			}),
		}),
	}
end

M.Status = ui.component(function(props: { kind: Kind, label: string?, since: number? }): Node
	local k = KINDS[props.kind]
	local now = ui.use_state(os.time())
	if props.since and props.kind == "working" then
		ui.every(1000, function()
			now:set(os.time())
		end)
	end
	return ui.row {
		gap = "$space.1",
		items = "center",
		color = `$arbor.status.{hue(props.kind)}`,
		text_size = "$font.size.sm",
		weight = "$font.weight.medium",
		glyph(props.kind, 16),
		ui.text { props.label or locale.t(NAMES[props.kind][1]), literal = true },
		if props.since and props.kind == "working"
			then ui.text {
				function(): string
					return elapsed(now:get() - (props.since :: number))
				end,
			}
			else nil,
	}
end)

function M.StatusDot(props: { kind: Kind, size: number? }): Node
	local k = KINDS[props.kind]
	local size = props.size or 9
	local dot: ContainerProps = {
		w = size,
		h = size,
		shrink = 0,
		rounded = "$radius.full",
		bg = `$arbor.status.dot.{hue(props.kind)}`,
		tooltip = k.long,
		label = k.long,
	}
	if not k.pulse then
		return ui.div(dot)
	end
	return looping(dot, function(el)
		return anime.animate(el, {
			opacity = { 1, 0.5 },
			duration = 200,
			ease = "steps(6)",
			loop = true,
			alternate = true,
			loopDelay = 800,
			frameRate = FPS,
		})
	end, 2 * (200 + 800))
end

function M.StatusTag(props: { kind: Kind }): Node
	local k = KINDS[props.kind]
	return ui.row {
		gap = "$space.1",
		items = "center",
		color = `$arbor.status.{hue(props.kind)}`,
		M.StatusDot { kind = props.kind, size = 6 },
		ui.text { locale.t(NAMES[props.kind][2]), text_size = "$font.size.xs" },
	}
end

return M
