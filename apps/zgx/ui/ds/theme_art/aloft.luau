-- Aloft: a swallow drawn in lines of dots. It leads, and each task is a flock that follows; what turns red is the person's turn.

local parts = require("@self/parts")
local locale = require("@ds/locale")
local motion = require("@ds/motion")

local M = {}

M.id = "aloft"
M.name = "Aloft"
M.home_top = 0.65
M.ask_w = 96
M.gutter = 0
M.fleet_side = "top"

local function line(a: number): string
	return string.format("#d6e2f5%02x", math.floor(a * 255 + 0.5))
end

M.tokens = {
	["zeron.drawn"] = 1,
	["backdrop"] = "#0a0c109e",
	["font.sans"] = '"Schibsted Grotesk"',
	["font.mono"] = '"Geist Mono"',
	["zeron.hot.bg"] = "#ff5f45",
	["zeron.hot.ink"] = "#1a0703",
	["zeron.hot.hover"] = "#e35741",
	["zeron.hot.active"] = "#cc503d",
	["zeron.page.bg"] = "#0f1217",
	["zeron.page.edge"] = line(0.085),
	["zeron.edge.strong"] = line(0.17),
	["zeron.composer.solid"] = "#161a21",
	["zeron.composer.tint"] = "#161a21",
	["zeron.composer.focus"] = "#181c24",
	["zeron.composer.edge"] = line(0.085),
	["zeron.composer.radius"] = 16,
	["popover.bg"] = "#161a21",
	["zeron.menu.solid"] = "#161a21",
	["zeron.switch.track"] = line(0.17),
	["zeron.switch.knob"] = "#98a0ac",
	["zeron.secondary.bg"] = line(0.1),
	["zeron.secondary.hover"] = line(0.14),
	["zeron.secondary.active"] = line(0.18),
	["zeron.prose.bubble.bg"] = line(0.1),
	["zeron.prose.bubble.radius"] = 12,
	["zeron.prose.code.inline"] = 12,
	["zeron.prose.code_wash"] = line(0.1),
	["zeron.selected.flat.bg"] = line(0.1),
	["zeron.rule"] = line(0.085),
	["zeron.status.input"] = "#ff5f45",
	["zeron.status.dot.input"] = "#ff5f45",
	["hover"] = line(0.06),
	["zeron.composer.shadow"] = "0 24 60 -28 #000000",
	["zeron.composer.rest"] = "0 24 60 -28 #000000",
	["zeron.tone.success.wash"] = "#50be781c",
	["zeron.tone.danger.wash"] = "#eb645a1f",
}

local LOGO = {
	{ 12, 17.2, 1.55, 1 }, { 14.2, 14.4, 1.42, 1 }, { 16.3, 11.9, 1.29, 1 }, { 18.4, 9.6, 1.16, 1 }, { 20.6, 7.5, 1.03, 1 },
	{ 9.8, 14.4, 1.42 }, { 7.7, 11.9, 1.29 }, { 5.6, 9.6, 1.16 }, { 3.4, 7.5, 1.03 },
	{ 14.3, 18.5, 1.06 }, { 9.7, 18.5, 1.06 }, { 16.7, 16.2, 0.92 }, { 7.3, 16.2, 0.92 }, { 19.1, 14.1, 0.78 }, { 4.9, 14.1, 0.78 }, { 12, 21.2, 1.2 },
}

function M.Logo(size: number): Node
	return parts.Logo(LOGO, size)
end

-- Five dots by five: a question, a tick, or a wave going by.
local MARK = ui.shader([[
fn fill(input:FillInput)->vec4<f32> {
 let ink=input.params[0]; let state=input.params[1].x; let seed=input.params[1].y;
 let u=input.size.x/5.; let c=clamp(floor(input.p/u),vec2(0.),vec2(4.));
 let near=clamp(.5-(length(input.p-(c+.5)*u)-u*.4)*input.scale,0.,1.);
 var ask=array<u32,5>(12u,18u,4u,0u,4u); var done=array<u32,5>(0u,1u,2u,20u,8u);
 var a=0.; let row=u32(c.y); let bit=4u-u32(c.x);
 if state>1.5 { a=f32((ask[row]>>bit)&1u); }
 else if state<.5 { a=f32((done[row]>>bit)&1u); }
 else { a=max(.1,1.-abs(c.y-(2.+1.7*sin(input.time*3.6-c.x*.95+seed)))*.85); }
 return vec4(ink.rgb,ink.a*a*near);
}
]], { fps = 12 })

function M.Mark(state: parts.State, size: number, seed: number?): Node
	return parts.Mark(MARK, state, size, seed)
end

export type Pose = { yaw: number, roll: number, tilt: number, pitch: number, turn: number, rows: number }

-- How far the body is round, along it.
local BODY = { { 0, 0.002 }, { 0.05, 0.016 }, { 0.13, 0.044 }, { 0.4, 0.074 }, { 0.62, 0.06 }, { 1, 0.017 } }
local function girth(z: number): number
	local k = 1
	while k < 5 and z > BODY[k + 1][1] do
		k += 1
	end
	local a, b = BODY[k], BODY[k + 1]
	local q = math.clamp((z - a[1]) / (b[1] - a[1]), 0, 1)
	return a[2] + (b[2] - a[2]) * q * q * (3 - 2 * q)
end

local function placed(pose: Pose): (f: number, s: number, h: number) -> (number, number, number)
	local cr, sr, cy, sy = math.cos(pose.roll), math.sin(pose.roll), math.cos(pose.yaw), math.sin(pose.yaw)
	local ct, st, ca, sa = math.cos(pose.tilt), math.sin(pose.tilt), math.cos(pose.turn), math.sin(pose.turn)
	return function(f: number, s: number, h: number): (number, number, number)
		local h1, s1 = h * cr - s * sr, s * cr + h * sr
		local x, z = f * cy + s1 * sy, s1 * cy - f * sy
		local y, d = h1 * ct + z * st + x * pose.pitch, z * ct - h1 * st
		local p = 1 / (1 + d * 0.2)
		return (x * ca - y * sa) * p, -(y * ca + x * sa) * p, -d * 0.8
	end
end

-- The bird at rest on its wings. For each dot: how light it is (red), whether it is in the theme's colour (green), and how far out along a wing (blue), which says how far it beats.
local function bird(c: any, n: number, ox: number, oy: number, size: number, dot: number, pose: Pose)
	local at = placed(pose)
	local cr, sr, ct, st, cy = math.cos(pose.roll), math.sin(pose.roll), math.cos(pose.tilt), math.sin(pose.tilt), math.cos(pose.yaw)
	local function put(f: number, s: number, h: number, lit: number, red: boolean, out: number)
		local x, y, z = at(f, s, h)
		if lit <= 0.05 then
			return
		end
		local near = (z + 1) / 2
		local light = math.min(1, (if red then 0.42 else 0.16) + near * 0.9) * math.min(1, lit)
		local r = dot * (0.55 + math.max(0, near) * 0.8)
		c:rect(ox + x * size - r / 2, oy + y * size - r / 2, r, r, parts.told(light, if red then 1 else 0, out))
	end
	local nw, nb = math.floor(n * 0.66), math.floor(n * 0.22)
	local rows = pose.rows
	local along = math.max(1, nw // 2 // rows)
	for i = 0, nw - 1 do
		local side = if i % 2 == 1 then 1 else -1
		local j = i // 2
		local r = j % rows
		local u, v = math.min(0.995, (j // rows + (r % 2) * 0.5) / along), r / (rows - 1)
		local lead = 0.14 + 0.5 * u - 0.22 * u * u - 0.78 * u ^ 2.6
		local chord = 0.33 * (1 - u) ^ 0.62 * (1 + 0.12 * math.sin(math.pi * u))
		local slope = 0.13 - 0.34 * u
		put(
			lead - v * chord,
			side * (0.035 + u * (1 - 0.05 * u)),
			0.035 + 0.13 * u - 0.17 * u * u + math.sin(math.pi * v) * 0.022 * (1 - u),
			math.max(0.25, 0.62 + 0.38 * (1 - v) - side * slope * 0.5) * (0.55 + 0.45 * math.min(1, chord / 0.2)),
			v < 0.3 and u > 0.03 and u < 0.72 - v * 0.9,
			u
		)
	end
	for j = 0, nb - 1 do
		local a, z = (j % 18) / 18 * math.pi * 2, (j // 18 + (j % 2) * 0.5) / math.ceil(nb / 18)
		local rad = girth(z)
		local nx, nh = math.cos(a), math.sin(a)
		local n1, n2 = nh * cr - nx * sr, nx * cr + nh * sr
		put(0.45 - z * 0.84, nx * rad, nh * rad * 0.88, if n1 * st - n2 * cy * ct < -0.15 then 0 else 0.5 + 0.5 * math.max(0, nh), false, 0)
	end
	for j = 0, n - nw - nb - 1 do
		local w, q = (j % 14) / 13 * 2 - 1, (j // 14) / math.ceil((n - nw - nb) / 14)
		put(-0.35 - q * (0.15 + 0.27 * math.abs(w) ^ 1.7), w * (0.016 + q * 0.125), -0.01 * q, 0.85 - q * 0.3, false, 0)
	end
end

local function rgb_of(hex: string): (number, number, number)
	local h = string.gsub(hex, "^#", "")
	if #h == 3 or #h == 4 then
		h = string.gsub(h, "%x", "%0%0")
	end
	local r = tonumber(string.sub(h, 1, 2), 16)
	local g = tonumber(string.sub(h, 3, 4), 16)
	local b = tonumber(string.sub(h, 5, 6), 16)
	if r and g and b then
		return r / 255, g / 255, b / 255
	end
	return 1, 0.37, 0.27
end

-- Beats the wings, banks the bird, and smoothly parts dots near the pointer (or vibrates gently while speaking on a call) without redrawing them.
-- params: ink, (hot.rgb, hover radius R > 0 or -talk_intensity < 0); (mid.x, mid.y, size, far*len); (wing_angle, fast, ptr.x, ptr.y).
local FLIGHT = ui.layer_shader([[
fn beat(out:f32,t:f32,fast:f32,live:f32)->f32 {
 let strong=mix(.35+.65*max(0.,sin(t*.42)),1.,live);
 return sin(t*fast*1.6-out*1.25)*strong*pow(out,1.35);
}
fn layer(input:LayerInput)->vec4<f32> {
 let ink=input.params[0]; let hot=input.params[1]; let mid=input.params[2].xy; let size=input.params[2].z; let far=input.params[2].w;
 let wing=vec2(cos(input.params[3].x),sin(input.params[3].x)); let fast=input.params[3].y; let ptr=input.params[3].zw; let R=hot.a;
 let t=input.time;
 let live=max(0.,-R);
 let poise=clamp(far*6.+live,0.,1.);
 var p=input.p;
 var hole=1.;
 if R>.5 {
  let away=p-ptr;
  let dist=length(away);
  if dist<R {
   let u=1.-dist/R;
   let near=u*u;
   // Bounded radial push (dr/dd >= 0.22 everywhere, 0 -> 0): dots curve outward without ring smearing.
   p-=away*(near*.78);
   hole=mix(1.,smoothstep(R*.10,R*.34,dist),min(1.,R/80.));
  }
 } else if live>.001 {
  // Active call shimmer/vibration when Lead is thinking (K7-Call data-talk).
  let pulse=.42+.58*max(0.,sin(t*7.3)*sin(t*2.9+1.)+.45);
  let q=pulse*.022*live*size;
  let hc=floor(p.x*.28)*1.7+floor(p.y*.28)*2.3;
  p+=vec2(sin(hc+t*18.),cos(hc*1.3+t*16.))*q;
 }
 // The whole bird turns a little about its body; stays poised when idle on a call.
 let turn=(sin(t*.31)*.055+sin(t*.19)*.03)*poise; let bank=1.+sin(t*.27+1.)*.035*poise;
 var d=p-mid;
 d=vec2(d.x*cos(turn)+d.y*sin(turn),(d.y*cos(turn)-d.x*sin(turn))*bank);
 // How far out along the wings this is, seen across the way they beat.
 let axis=vec2(-wing.y,wing.x);
 var q=d;
 for(var i=0;i<3;i++) {
  let out=clamp((abs(dot(q,axis))/size-.05)/.8,0.,1.);
  q=d-wing*beat(out,t,fast,live)*far*size;
 }
 var c=zgx_sample(mid+q);
 if c.a<.01 { return vec4(0.); }
 let shimmer=mix(1.,.93+.07*sin(t*2.+c.b*9.),poise)+live*.12*sin(t*6.5+c.b*12.);
 return vec4(mix(ink.rgb,hot.rgb,step(.5,c.g)),min(1.,c.a*c.r*shimmer)*hole);
}
]], { fps = parts.FPS })

type FlightProps = { n: number, dot: number, pose: Pose, place: (w: number, h: number) -> (number, number, number), beats: () -> (number, number), ink: string?, hot: string?, pointer: (() -> { x: number, y: number }?)?, talk: (() -> number)?, always_seen: boolean? }

local Flight = ui.component(function(props: FlightProps): Node
	local size = ui.use_state({ w = 0, h = 0 })
	local init_far, _ = props.beats()
	local far = ui.use_state(init_far)
	local beating: any = nil
	ui.effect(function()
		local target, _ = props.beats()
		if motion.reduced_now() then
			far:set(target)
		else
			if beating then
				beating:cancel()
			end
			beating = anime.animate(far, { value = target, duration = 420, ease = "out(3)" })
		end
	end)
	local init_talk = if props.talk then props.talk() else 0
	local talk_amp = ui.use_state(init_talk)
	local talking_tween: any = nil
	if props.talk then
		local talk_fn = props.talk
		ui.effect(function()
			local target = if motion.reduced_now() then 0 else talk_fn()
			if motion.reduced_now() then
				if talking_tween then
					talking_tween:cancel()
					talking_tween = nil
				end
				talk_amp:set(0)
			else
				if talking_tween then
					talking_tween:cancel()
				end
				talking_tween = anime.animate(talk_amp, { value = target, duration = if target > 0 then 260 else 380, ease = "out(3)" })
			end
		end)
	end
	local reach = ui.use_state(0)
	local last_ptr = ui.use_state({ x = -1000, y = -1000 })
	local hovering: any = nil
	local was_target = 0
	if props.pointer then
		local pointer = props.pointer
		ui.effect(function()
			local p = pointer()
			if p ~= nil then
				last_ptr:set(p)
			end
			local target = if p ~= nil and not motion.reduced_now() then 1 else 0
			if motion.reduced_now() then
				if hovering then
					hovering:cancel()
					hovering = nil
				end
				was_target = 0
				reach:set(0)
			elseif target ~= was_target then
				was_target = target
				if hovering then
					hovering:cancel()
				end
				hovering = anime.animate(reach, { value = target, duration = if target > 0 then 220 else 360, ease = "out(3)" })
			end
		end)
	end
	ui.on_cleanup(function()
		if beating then
			beating:cancel()
		end
		if talking_tween then
			talking_tween:cancel()
		end
		if hovering then
			hovering:cancel()
		end
	end)
	-- Beat perpendicular to the wings' projected span, oriented toward the bird's back (+h),
	-- so `axis = (-wing.y, wing.x)` in FLIGHT aligns with the actual wingtip span for every pose.
	local at = placed(props.pose)
	local x0, y0 = at(0, 0, 0)
	local x1, y1 = at(0, 0, 1)
	local xs, ys = at(0, 1, 0)
	local len = math.max(0.001, math.sqrt((x1 - x0) ^ 2 + (y1 - y0) ^ 2))
	local span_len = math.max(0.001, math.sqrt((xs - x0) ^ 2 + (ys - y0) ^ 2))
	local px, py = -(ys - y0) / span_len, (xs - x0) / span_len
	if px * (x1 - x0) + py * (y1 - y0) < 0 then
		px, py = -px, -py
	end
	local wing_angle = math.atan2(py, px)
	return parts.Moving {
		layer = true,
		shader = FLIGHT,
		always_seen = props.always_seen,
		w_full = true,
		h_full = true,
		relative = true,
		on_resize = function(now: { w: number, h: number })
			local w, h = math.floor(now.w), math.floor(now.h)
			local was = size:peek()
			if math.abs(was.w - w) >= 2 or math.abs(was.h - h) >= 2 then
				size:set({ w = w, h = h })
			end
		end,
		params = function(): { any }
			local s = size:get()
			local x, y, r = props.place(s.w, s.h)
			local _, fast = props.beats()
			local hr, hg, hb = rgb_of((props.hot or ui.theme.get("zeron.hot.bg")) :: string)
			local ptr = last_ptr:get()
			local ta = talk_amp:get()
			local r_or_talk = if ta > 0.001 then -ta else reach:get() * 110
			return {
				props.ink or ui.theme.get("text.primary"),
				{ hr, hg, hb, r_or_talk },
				{ x, y, math.max(1, r), far:get() * len },
				{ wing_angle, fast, ptr.x, ptr.y },
			}
		end,
		ui.canvas {
			w_full = true,
			h_full = true,
			draw = function(c: any)
				local s = size:get()
				if s.w > 0 and s.h > 0 then
					local x, y, r = props.place(s.w, s.h)
					bird(c, props.n, x, y, r, props.dot, props.pose)
				end
			end,
		},
	}
end)

local GLIDING: Pose = { yaw = 0.35, roll = -0.45, tilt = 0.7, pitch = 0.2, turn = 0.92, rows = 13 }
local LEADING: Pose = { yaw = 0.5, roll = -0.3, tilt = 0.8, pitch = 0.26, turn = 0.1, rows = 10 }

-- A flock: dots that stay where they are in a stream, which is what moves.
local FLOCK = ui.shader([[
fn h2(c:vec2<f32>)->vec3<f32> {
 let a=vec3(dot(c,vec2(127.1,311.7)),dot(c,vec2(269.5,183.3)),dot(c,vec2(419.2,371.9)));
 return fract(sin(a)*43758.5453);
}
fn fill(input:FillInput)->vec4<f32> {
 let ink=input.params[0]; let hot=input.params[1];
 let t=input.time; let w=input.size.x; let h=input.size.y;
 let S=h*.43; let wide=w*.43;
 let step=5.2; let drift=t*9.;
 let col=floor((input.p.x+drift)/step);
 var best=vec4(0.);
 for(var i=-2;i<=2;i++) {
  for(var r=0;r<9;r++) {
   let k=vec2(col+f32(i),f32(r)); let e=h2(k);
   let x=(k.x+e.x)*step-drift;
   let u=(x-w*.5)/wide; if abs(u)>1. { continue; }
   let v=e.y+e.z-1.;
   let f=u*2.3-t*.62; let th=.3+.26*sin(u*2.1+t*.43); let tw=f*1.15+sin(t*.31)*1.4;
   let y=h*.5+S*(sin(f)*.32+sin(f*2.1-t*.3)*.09+cos(tw)*v*th*1.4);
   let z=(sin(tw)*v*th*2.4+cos(f)*.4+1.)*.5;
   let d=abs(input.p-vec2(x,y)); let s=.85*(.55+max(z,0.)*.8);
   let near=clamp(.5-(max(d.x,d.y)-s)*input.scale,0.,1.);
   let red=u>.8+e.x*.16;
   let a=near*min(1.,select(.16,.42,red)+z*.9)*smoothstep(1.,.93,abs(u));
   if a>best.a { best=vec4(select(ink.rgb,hot.rgb,red),a); }
  }
 }
 return best;
}
]], { fps = parts.FPS })

function M.Home(props: any): Node
	local function on_the_way(): boolean
		return props.sent ~= nil and props.sent()
	end
	return ui.div {
		id = "theme-home",
		w_full = true,
		h = function(): any
			return if props.top() > 0 then props.top() else "100%"
		end,
		relative = true,
		ui.div {
			absolute = true,
			left = 0,
			right = 0,
			top = 0,
			bottom = 62,
			ui.show(on_the_way, function(): Node
				return ui.row {
					w_full = true,
					h_full = true,
					items = "center",
					justify = "center",
					parts.Moving {
						shader = FLOCK,
						w_full = true,
						max_w = 720,
						h = 240,
						params = { "$text.primary", "$zeron.hot.bg", parts.ZERO, parts.ZERO },
					},
				}
			end, function(): Node
				return Flight {
					n = 3600,
					dot = 1.9,
					pose = GLIDING,
					pointer = props.pointer,
					place = function(w: number, h: number): (number, number, number)
						return w / 2, h * 0.49, math.min(h * 0.42, w * 0.4)
					end,
					beats = function(): (number, number)
						-- Keep beat frequency constant so typing never phase-jumps sin(t * fast * 1.6);
						-- Flight smoothly tweens wing amplitude instead.
						return if props.jobs() > 0 then 0.28 else 0.2, 1.65
					end,
				}
			end),
		},
		ui.text {
			function(): string
				return locale.s(if on_the_way() then "theme.on_it" else "theme.aloft.hello")
			end,
			id = "theme-hello",
			absolute = true,
			left = 0,
			right = 0,
			bottom = 22,
			align = "center",
			text_size = ui.raw(32, "the page's one large line"),
			line_height = 40,
			weight = "$font.weight.semibold",
			letter_spacing = -0.8,
			color = "$text.primary",
		},
	}
end

function M.Working(): Node
	return ui.row {
		w_full = true,
		justify = "center",
		parts.Moving {
			shader = FLOCK,
			w_full = true,
			max_w = 480,
			h = 124,
			params = { "$text.primary", "$zeron.hot.bg", parts.ZERO, parts.ZERO },
		},
	}
end

-- From the bird to each task, a stream of dots drawn directly with K4-Lead's exact parametric strand() motion.
local STRAND_N = 320
local STRAND_DOTS: { { { number } } } = {}
for k = 0, 7 do
	local row: { { number } } = {}
	for i = 0, STRAND_N - 1 do
		local a = parts.hash(i, k + 11)
		local b = parts.hash(i, k + 31)
		local d = parts.hash(i, k + 51)
		row[i + 1] = { a, b, d, b + d - 1, 0.34 + b * 0.4 }
	end
	STRAND_DOTS[k + 1] = row
end

local HEX_BYTE: { [number]: string } = {}
for b = 0, 255 do
	HEX_BYTE[b] = string.format("%02x", b)
end

local NAMES = 300
local function bird_size(w: number, h: number): number
	return math.min(128, w * 0.19, h * 0.37)
end

M.Fleet = ui.component(function(props: { tasks: () -> { any } }): Node
	local tasks = props.tasks
	local size = ui.use_state({ w = 0, h = 0 })
	local ptr = ui.use_state(nil :: { x: number, y: number }?)
	local now = ui.use_state(6.4)
	ui.every(40, function()
		if ui.window.active:peek() ~= false and not motion.reduced_now() then
			local any_live = false
			for _, task in tasks() do
				if task.state == "work" or task.state == "ask" then
					any_live = true
					break
				end
			end
			if any_live then
				now:set(now:peek() + 0.04 * (if motion.calm:peek() then motion.CALM else 1))
			end
		end
	end)
	return ui.div {
		w_full = true,
		h_full = true,
		relative = true,
		on_resize = function(sz: { w: number, h: number })
			size:set(sz)
		end,
		on_pointer_move = function(ev: any)
			ptr:set({ x = ev.local_x, y = ev.local_y })
		end,
		on_hover = function(inside: boolean)
			if not inside then
				ptr:set(nil)
			end
		end,
		ui.div {
			absolute = true,
			left = 12,
			top = 0,
			bottom = 0,
			w = function(): number
				local s = size:get()
				if s.w > 0 and s.h > 0 then
					return bird_size(s.w - 24, s.h) * 2.0
				end
				-- Keep non-zero bounds on initial mount so Flight's visibility observer fires immediately.
				return bird_size(900, 264) * 2.0
			end,
			Flight {
				n = 1500,
				dot = 1.75,
				pose = LEADING,
				always_seen = true,
				pointer = function(): { x: number, y: number }?
					local p = ptr:get()
					return if p then { x = p.x - 12, y = p.y } else nil
				end,
				place = function(w: number, h: number): (number, number, number)
					local S = w / 2.0
					return S * 0.95, h * 0.5, S
				end,
				beats = function(): (number, number)
					-- Keep beat frequency constant so task state changes never phase-jump sin(t * fast * 1.6).
					for _, task in tasks() do
						if task.state == "work" then
							return 0.28, 1.65
						end
					end
					return 0.22, 1.65
				end,
			},
		},
		ui.canvas {
			id = "theme-fleet",
			aria_hidden = true,
			pointer_events = "none",
			absolute = true,
			left = 12,
			top = 0,
			bottom = 0,
			right = NAMES + 12,
			draw = function(c: any, w: number, h: number)
				if w <= 0 or h <= 0 then
					return
				end
				local list = tasks()
				local n = #list
				if n == 0 then
					return
				end
				local t = now:get()
				local s = size:peek()
				local full_w = if s.w > 0 then math.max(0, s.w - 24) else w + NAMES
				local r = bird_size(full_w, h)
				local x0, y0 = r * 1.45, h * 0.5
				local x1 = w - 4
				if x1 <= x0 + 8 then
					return
				end
				local span = x1 - x0
				local sp0 = if h < 250 then 6 elseif h < 300 then 10 else 14
				local ink = string.sub(ui.theme.get("text.primary") :: string, 1, 7)
				local hot = string.sub(ui.theme.get("zeron.hot.bg") :: string, 1, 7)
				local pi = math.pi
				local sin = math.sin
				local min = math.min
				local max = math.max
				local floor = math.floor
				for idx = 1, n do
					local k = idx - 1
					local st = list[idx].state
					local is_work = st == "work"
					local is_ask = st == "ask"
					local is_live = is_work or is_ask
					local ts = if is_live then t else 6.4
					local wave_t = if is_work then 1.5 elseif is_ask then 1.1 else 0.85
					local wave_amp = if is_work then 6 elseif is_ask then 5.5 else 3.5
					local fade = if is_live then 1 else 0.58
					local pulse_red = if is_ask then 0.82 + 0.18 * sin(t * 3.2 + k) else 1
					local y1 = (k + 0.5) * h / n
					local dy = y1 - y0
					local dots = STRAND_DOTS[(k % 8) + 1]
					for i = 1, STRAND_N do
						local p = dots[i]
						local a, d, spread_off, base_z = p[1], p[3], p[4], p[5]
						local spd = if is_work then 0.05 + d * 0.05 elseif is_ask then 0.016 + d * 0.016 else 0
						local u = (a + ts * spd) % 1
						local q = (u - 0.04) / 0.8
						if q < 0 then
							q = 0
						elseif q > 1 then
							q = 1
						end
						local sm = q * q * (3 - 2 * q)
						local u_sp = u * 1.02
						if u_sp > 1 then
							u_sp = 1
						end
						local sp = sin(pi * u_sp) * sp0 + 2.2
						local x = x0 + span * u
						local y = y0 + dy * sm + spread_off * sp + sin(u * 9 - ts * wave_t + k * 2) * wave_amp * sin(pi * u)
						local red = is_ask and u > 0.7 + d * 0.14
						local z = base_z + (if red then 0.3 else 0)
						local lit = min(1, u * 9)
						local al = min(1, (if red then 0.42 else 0.16) + z * 0.9) * lit * fade * (if red then pulse_red else 1)
						if al >= 0.05 then
							local ds = 1.75 * (0.55 + max(0, z) * 0.8)
							local byte = floor(al * 255 + 0.5)
							if byte > 255 then
								byte = 255
							end
							c:rect(x - ds * 0.5, y - ds * 0.5, ds, ds, (if red then hot else ink) .. HEX_BYTE[byte])
						end
					end
				end
			end,
		},
	}
end)

function M.fleet_label(i: number, n: number, w: number, h: number): { left: number, top: number, w: number }
	return { left = w - NAMES - 8, top = (i - 0.5) * h / n - 23, w = NAMES - 4 }
end

-- A question mark made of dots, which breathe and smoothly part near the pointer (K6-Review); morphs into a white dotted checkmark on allow, disperses downward on refuse.
local ASK = ui.shader([[
fn seg(p:vec2<f32>,a:vec2<f32>,b:vec2<f32>)->f32 {
 let ab=b-a; let h=clamp(dot(p-a,ab)/dot(ab,ab),0.,1.); return length(p-a-ab*h);
}
fn stroke_ask(p:vec2<f32>)->f32 {
 // An arc open at its left, its tail down to the middle, and the point under it.
 let c=p-vec2(0.,-.31); let a=atan2(c.y,c.x);
 var d=1e3;
 if !(a>.88 && a<2.98) { d=abs(length(c)-.42); }
 let e0=vec2(cos(.88),sin(.88))*.42+vec2(0.,-.31); let e1=vec2(0.,.31);
 var q=e0; for(var i=1;i<=8;i++) { let u=f32(i)/8.; let m=vec2(0.,.12); let b=mix(mix(e0,m,u),mix(m,e1,u),u); d=min(d,seg(p,q,b)); q=b; }
 return min(d-.135,length(p-vec2(0.,.75))-.155);
}
fn stroke_done(p:vec2<f32>)->f32 {
 // Exact K6-Review checkmark: moveTo(18,50) -> lineTo(39,71) -> lineTo(79,26) in 96x96.
 let a=vec2(-.625,.0417); let b=vec2(-.1875,.4792); let c=vec2(.6458,-.4583);
 return min(seg(p,a,b),seg(p,b,c))-.135;
}
fn fill(input:FillInput)->vec4<f32> {
 let ink=input.params[0]; let hot=input.params[1]; let done=input.params[2].x; let gone=input.params[2].y;
 let ptr=input.params[3].xy; let R=input.params[3].z;
 let S=input.size.y*.45; let t=input.time; let cell=3.;
 var p=input.p;
 var hole=1.;
 if R>.5 {
  let away=p-ptr;
  let dist=length(away);
  if dist<R {
   let u=1.-dist/R;
   let near=u*u;
   p-=away*(near*.75);
   hole=mix(1.,smoothstep(R*.08,R*.32,dist),min(1.,R/70.));
  }
 }
 let c=floor(p/cell); var out=vec4(0.);
 let mid=input.size*.5;
 for(var i=0;i<4;i++) {
  let k=c+vec2(f32(i%2),f32(i/2))-.5; let at=(k+.5)*cell;
  let e=fract(sin(dot(k,vec2(127.1,311.7)))*43758.5453);
  let e2=fract(sin(dot(k,vec2(269.5,183.3)))*43758.5453);
  let breath=vec2(sin(t*1.6+e*6.),cos(t*1.3+e*9.))*.55;
  // Ask glyph fades out and disperses while transitioning to done or gone.
  let ask_shift=at-vec2((e2-.5)*gone*46.,gone*(28.+e*36.));
  let in_ask=stroke_ask((ask_shift-mid)/S)<=0.;
  if in_ask && done<.98 && gone<.98 {
   let blast=vec2(e2-.5,e-.5)*sin(done*3.1416)*16.;
   let d=abs(p-at-breath-blast);
   let a=clamp(.5-(max(d.x,d.y)-.75-e*.5)*input.scale,0.,1.)*(.58+.42*e)*(1.-done)*(1.-gone)*hole;
   if a>out.a { out=vec4(hot.rgb,a); }
  }
  // Done checkmark converges in crisp foreground white.
  if done>.02 && stroke_done((at-mid)/S)<=0. {
   let blast=vec2(e2-.5,e-.5)*sin(done*3.1416)*16.;
   let d=abs(p-at-breath-blast);
   let a=clamp(.5-(max(d.x,d.y)-.75-e*.5)*input.scale,0.,1.)*(.58+.42*e)*done*hole;
   if a>out.a { out=vec4(ink.rgb,a); }
  }
 }
 return out;
}
]], { fps = parts.FPS })

M.Ask = ui.component(function(props: { answer: (() -> string?)?, pointer: (() -> { x: number, y: number }?)? }?): Node
	local done = ui.use_state(0)
	local gone = ui.use_state(0)
	local reach = ui.use_state(0)
	local last_ptr = ui.use_state({ x = -1000, y = -1000 })
	local hovering: any = nil
	local was_target = 0
	local function answered(): string?
		return if props and props.answer then props.answer() else nil
	end
	ui.effect(function()
		local ans = answered()
		local td = if ans == "allow" then 1 else 0
		local tg = if ans == "refuse" then 1 else 0
		if motion.reduced_now() then
			done:set(td)
			gone:set(tg)
		else
			anime.animate(done, { value = td, duration = 900, ease = "out(3)" })
			anime.animate(gone, { value = tg, duration = 900, ease = "out(3)" })
		end
	end)
	if props and props.pointer then
		local pointer = props.pointer
		ui.effect(function()
			local p = pointer()
			if p ~= nil then
				last_ptr:set(p)
			end
			local target = if p ~= nil and not motion.reduced_now() then 1 else 0
			if motion.reduced_now() then
				if hovering then
					hovering:cancel()
					hovering = nil
				end
				was_target = 0
				reach:set(0)
			elseif target ~= was_target then
				was_target = target
				if hovering then
					hovering:cancel()
				end
				hovering = anime.animate(reach, { value = target, duration = if target > 0 then 220 else 360, ease = "out(3)" })
			end
		end)
	end
	ui.on_cleanup(function()
		if hovering then
			hovering:cancel()
		end
	end)
	return parts.Moving {
		shader = ASK,
		always_seen = true,
		w = 96,
		h = 84,
		shrink = 0,
		params = function(): { any }
			local ptr = last_ptr:get()
			return { "$text.primary", "$zeron.hot.bg", { done:get(), gone:get(), 0, 0 }, { ptr.x, ptr.y, reach:get() * 80, 0 } }
		end,
	}
end)

-- A line of dots in the box to write in: a ripple where a word lands, a light going along while a task works, all in the theme's colour for a question, symmetric two-sided wave while listening/speaking.
-- params: ink, hot; which (0 at rest, 1 at work, 2 asked, 3 listening), how fresh the last key is (or voice loudness when which=3), how far along it fell.
local WIRE = ui.shader([[
fn fill(input:FillInput)->vec4<f32> {
 let ink=input.params[0]; let hot=input.params[1]; let which=input.params[2].x; let fresh=input.params[2].y; let at=input.params[2].z;
 let t=input.time; let w=input.size.x; let h=input.size.y; let n=floor(w/7.); let x0=(w-(n-1.)*7.)*.5;
 let i=clamp(round((input.p.x-x0)/7.),0.,n-1.); let u=i/max(n-1.,1.);
 var e=0.; var red=false;
 if which>2.5 {
  let gain=clamp(fresh,0.,1.);
  e=max(0.,sin(u*40.+t*6.)*.5+sin(u*23.-t*9.)*.5)*sin(3.1416*u)*(.65+.35*sin(t*5.))*gain;
  red=e>.5;
 }
 else if which>1.5 { e=.35+.3*sin(t*2.4); red=true; }
 else if which>.5 { e=max(0.,1.-abs(u-(t*.28)%1.2+.1)*9.); }
 else if fresh>0. {
  let away=abs(u-at); let q=away-(1.-fresh)*.7;
  e=max(0.,1.-abs(q)*11.)*fresh; red=away<.03; if red { e=max(e,fresh); }
 }
 let cx=x0+i*7.; let rad=1.+e*.9;
 let y1=h*.5-select(e*h*.3,0.,which>1.5 && which<2.5);
 var d=length(input.p-vec2(cx,y1));
 if which>2.5 && e>.1 {
  d=min(d,length(input.p-vec2(cx,h*.5+e*h*.3)));
 }
 let a=clamp(.5-(d-rad)*input.scale,0.,1.)*(.2+.8*e);
 return vec4(select(ink.rgb,hot.rgb,red),a);
}
]], { fps = parts.FPS })

local function next_utf8_end(s: string, i: number): number
	local b = string.byte(s, i)
	if not b then
		return i
	elseif b < 128 then
		return i
	elseif b < 224 then
		return math.min(#s, i + 1)
	elseif b < 240 then
		return math.min(#s, i + 2)
	end
	return math.min(#s, i + 3)
end

local function measure_caret_x(c: any, text: string, caret: number?, max_w: number, fs: number, font: string): number
	if max_w <= 0 or #text == 0 then
		return 0
	end
	local limit = if caret ~= nil and caret >= 0 then math.min(caret, #text) else #text
	local before = if limit < #text then string.sub(text, 1, limit) else text
	local para = string.match(before, "([^\n]*)$") or ""
	if #para == 0 then
		return 0
	end
	local opts = { font = font, size = fs }
	local full_w = c:measure_text(para, opts)
	if full_w <= max_w then
		return full_w
	end
	-- Exact word-wrap + character-wrap for long unbroken tokens using the real cosmic-text metrics.
	local cur = ""
	local cur_w = 0
	local pos = 1
	local len = #para
	while pos <= len do
		local s1, e1 = string.find(para, "^%s+", pos)
		if s1 and e1 then
			local tok = string.sub(para, s1, e1)
			local next_str = cur .. tok
			local nw = c:measure_text(next_str, opts)
			if nw <= max_w then
				cur = next_str
				cur_w = nw
			else
				cur = ""
				cur_w = 0
			end
			pos = e1 + 1
		else
			local s2, e2 = string.find(para, "^%S+", pos)
			if not s2 or not e2 then
				break
			end
			local tok = string.sub(para, s2, e2)
			local cand = cur .. tok
			local cw = c:measure_text(cand, opts)
			if cw <= max_w then
				cur = cand
				cur_w = cw
			else
				local tw = if cur == "" then cw else c:measure_text(tok, opts)
				if cur ~= "" and tw <= max_w then
					cur = tok
					cur_w = tw
				else
					-- Long word without spaces: break character-by-character just like cosmic-text.
					if cur ~= "" then
						cur = ""
						cur_w = 0
					end
					local ci = 1
					local tlen = #tok
					while ci <= tlen do
						local ce = next_utf8_end(tok, ci)
						local ch = string.sub(tok, ci, ce)
						local next_c = cur .. ch
						local ncw = c:measure_text(next_c, opts)
						if cur ~= "" and ncw > max_w then
							cur = ch
							cur_w = c:measure_text(ch, opts)
						else
							cur = next_c
							cur_w = ncw
						end
						ci = ce + 1
					end
				end
			end
			pos = e2 + 1
		end
	end
	return cur_w
end

M.Wire = ui.component(function(props: { state: () -> "rest" | "work" | "ask" | "voice", text: () -> string, loud: (() -> number)?, caret: (() -> number?)?, font_size: (() -> number)?, wrap_w: (() -> number)? }): Node
	local fresh = ui.use_state(0)
	local now = ui.use_state(6.4)
	local was: string? = nil
	local falling: any = nil
	local function voice_gain(): number
		return if props.loud then math.clamp(props.loud(), 0, 1) else 0
	end
	-- Cache exact caret x-fraction so measure_text only runs when text, caret, or wrap width changes.
	local cache_text, cache_caret, cache_w, cache_fs, cache_u = "", -1, -1, -1, 0.02
	ui.effect(function()
		local txt = props.text()
		if was ~= nil and txt ~= was and #txt > 0 and not motion.reduced_now() then
			if falling then
				falling:cancel()
			end
			fresh:set(1)
			falling = anime.animate(fresh, { value = 0, duration = 1400, ease = "linear" })
		end
		was = txt
	end)
	ui.every(33, function()
		if ui.window.active:peek() == false or motion.reduced_now() then
			return
		end
		local st = props.state()
		local live = st == "work" or st == "ask" or (st == "voice" and voice_gain() > 0.001)
		if live then
			now:set(now:peek() + 0.033 * (if motion.calm:peek() then motion.CALM else 1))
		end
	end)
	ui.on_cleanup(function()
		if falling then
			falling:cancel()
			falling = nil
		end
	end)
	return ui.canvas {
		id = "theme-wire",
		aria_hidden = true,
		pointer_events = "none",
		w_full = true,
		h = 14,
		draw = function(c: any, w: number, h: number)
			if w <= 0 or h <= 0 then
				return
			end
			local st = props.state()
			local txt = props.text()
			local f = if st == "voice" then voice_gain() else fresh:get()
			local t = now:get()
			local at = cache_u
			if st == "rest" and f > 0 then
				local fs = if props.font_size then props.font_size() else 15
				local caret = if props.caret then props.caret() else nil
				local ww = if props.wrap_w then props.wrap_w() else 0
				local max_w = if ww > 40 then ww else w
				local ck = if caret ~= nil then caret else -2
				if txt ~= cache_text or ck ~= cache_caret or math.abs(max_w - cache_w) >= 1 or fs ~= cache_fs then
					local font = string.gsub(ui.theme.get("font.sans") :: string, '"', "")
					local x_px = measure_caret_x(c, txt, caret, max_w, fs, font)
					cache_u = math.clamp(x_px / math.max(1, w), 0.02, 0.96)
					cache_text, cache_caret, cache_w, cache_fs = txt, ck, max_w, fs
				end
				at = cache_u
			end
			local n = math.floor(w / 7)
			if n < 2 then
				return
			end
			local x0 = (w - (n - 1) * 7) * 0.5
			local ink = string.sub(ui.theme.get("text.primary") :: string, 1, 7)
			local hot = string.sub(ui.theme.get("zeron.hot.bg") :: string, 1, 7)
			local sin = math.sin
			local abs = math.abs
			local max = math.max
			local floor = math.floor
			local pi = math.pi
			for i = 0, n - 1 do
				local u = i / (n - 1)
				local e = 0
				local red = false
				if st == "voice" then
					local gain = math.clamp(f, 0, 1)
					e = max(0, sin(u * 40 + t * 6) * 0.5 + sin(u * 23 - t * 9) * 0.5) * sin(pi * u) * (0.65 + 0.35 * sin(t * 5)) * gain
					red = e > 0.5
				elseif st == "ask" then
					e = 0.35 + 0.3 * sin(t * 2.4)
					red = true
				elseif st == "work" then
					e = max(0, 1 - abs(u - ((t * 0.28) % 1.2) + 0.1) * 9)
				elseif f > 0 then
					local away = abs(u - at)
					local q = away - (1 - f) * 0.7
					e = max(0, 1 - abs(q) * 11) * f
					red = away < 0.03
					if red then
						e = max(e, f)
					end
				end
				local cx = x0 + i * 7
				local rad = 1 + e * 0.9
				local cy = h * 0.5 - (if st == "ask" then 0 else e * h * 0.3)
				local alpha = math.clamp(0.2 + 0.8 * e, 0, 1)
				local byte = floor(alpha * 255 + 0.5)
				local col = (if red then hot else ink) .. HEX_BYTE[byte]
				c:circle(cx, cy, rad, col)
				if st == "voice" and e > 0.1 then
					c:circle(cx, h * 0.5 + e * h * 0.3, rad, col)
				end
			end
		end,
	}
end)

function M.Call(talking: () -> number, mood: (() -> string)?): Node
	local function thinking(): boolean
		return mood ~= nil and mood() == "thinking"
	end
	return Flight {
		n = 4400,
		dot = 2,
		pose = GLIDING,
		always_seen = true,
		place = function(w: number, h: number): (number, number, number)
			return w / 2, h * 0.52, math.min(h * 0.42, w * 0.4)
		end,
		beats = function(): (number, number)
			if mood == nil then
				return 0.2, 1.65
			end
			-- Keep beat frequency constant so mood transitions never phase-jump; tween amplitude smoothly instead.
			return if thinking() then 0.34 else 0, 2.4
		end,
		talk = function(): number
			return if thinking() then 1 else 0
		end,
	}
end

-- Dotted voice waveform in Aloft's style (symmetric two-sided dots, responds to loudness, peaks turn vermilion).
function M.Voice(loud: () -> number, h: number, w: number?): Node
	return parts.Moving {
		shader = WIRE,
		always_seen = true,
		w = w,
		w_full = if w == nil then true else nil,
		h = h,
		shrink = 0,
		runs = function(): boolean
			return loud() > 0.001
		end,
		params = function(): { any }
			return { "$text.primary", "$zeron.hot.bg", { 3, math.clamp(loud(), 0, 1), 0.5, 0 }, parts.ZERO }
		end,
	}
end

-- A bot's 24-hour x N-routine dot matrix (exact K8-Bot.html geometry):
-- checked (#eef1f5 r=3.1), found (#ff5f45 r=3.1), coming (hollow #98a0ac r=2.6 stroke 1), inactive (rgba(214,226,245,.17) r=1).
M.Day = ui.component(function(props: { hours: () -> { string? }, rows: (() -> { { string? } })?, tall: boolean? }): Node
	local function matrix(): { { string? } }
		if props.rows then
			local r = props.rows()
			if #r > 0 then
				return r
			end
		end
		return { props.hours() }
	end
	return ui.div {
		w_full = true,
		h = function(): number
			if props.tall then
				return 48
			end
			return math.max(1, #matrix()) * 16
		end,
		relative = true,
		parts.Drawn(function(c: any, w: number, h: number)
			local rows = matrix()
			local n_rows = math.max(1, #rows)
			local ink = string.sub(ui.theme.get("text.primary") :: string, 1, 7)
			local hot = string.sub(ui.theme.get("zeron.hot.bg") :: string, 1, 7)
			local muted = string.sub(ui.theme.get("text.secondary") :: string, 1, 7)
			local faint = line(0.17)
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
						c:circle(cx, cy, 3.1, hot)
					elseif st == "looked" then
						c:circle(cx, cy, 3.1, ink)
					elseif st == "coming" then
						c:stroke(ui.path():arc(cx, cy, 2.6, 0, 360), muted, 1)
					else
						c:circle(cx, cy, 1.0, faint)
					end
				end
			end
		end),
	}
end)

-- New bot preview: swallow hovering and speeding up its wing beats as the bot is described.
M.Seed = ui.component(function(props: { full: () -> number }): Node
	return ui.div {
		w_full = true,
		h = 200,
		relative = true,
		overflow = "hidden",
		Flight {
			n = 1600,
			dot = 1.5,
			pose = GLIDING,
			place = function(w: number, h: number): (number, number, number)
				return w / 2, h * 0.5, math.min(h * 0.4, w * 0.35)
			end,
			beats = function(): (number, number)
				local f = props.full()
				return 0.14 + f * 0.16, 1.65
			end,
		},
	}
end)

-- Bot sign in dots: all-foreground 7x7 circular dot-disk (matching K2-Home & K8-Bot; vermilion is reserved for user's turn).
function M.Bot(size: number, seed: number?): Node
	local dots = {}
	local s = 24 / 7
	for y = 0, 6 do
		for x = 0, 6 do
			if (x - 3) ^ 2 + (y - 3) ^ 2 <= 10.5 then
				table.insert(dots, {
					(x + 0.5) * s,
					(y + 0.5) * s,
					(0.29 + 0.135 * math.sin(#dots * 2.4 + (seed or 0) * 3)) * s,
				})
			end
		end
	end
	return parts.Logo(dots, size)
end

function M.Preview(): Node
	return Flight {
		n = 1300,
		dot = 1.2,
		pose = GLIDING,
		ink = "#eef1f5",
		hot = "#ff5f45",
		place = function(w: number, h: number): (number, number, number)
			return w / 2, h * 0.48, h * 0.39
		end,
		beats = function(): (number, number)
			return 0.2, 1.5
		end,
	}
end

-- One effort higher, one bird larger; the chosen level beats its wings in vermilion.
M.Effort = ui.component(function(props: { count: () -> number, active: () -> number }): Node
	local now = ui.use_state(2.0)
	ui.every(50, function()
		if ui.window.active:peek() ~= false and not motion.reduced_now() then
			now:set(now:peek() + 0.05 * (if motion.calm:peek() then motion.CALM else 1))
		end
	end)
	local MINI_POSE: Pose = { yaw = 0.35, roll = -0.45, tilt = 0.7, pitch = 0.2, turn = 0.92, rows = 4 }
	local cr, sr, cy, sy = math.cos(MINI_POSE.roll), math.sin(MINI_POSE.roll), math.cos(MINI_POSE.yaw), math.sin(MINI_POSE.yaw)
	local ct, st, ca, sa = math.cos(MINI_POSE.tilt), math.sin(MINI_POSE.tilt), math.cos(MINI_POSE.turn), math.sin(MINI_POSE.turn)
	local function draw_mini_bird(c: any, n: number, ox: number, oy: number, S: number, t_bird: number, beat_hz: number, v: number, on: boolean, ink: string, hot: string)
		local nw, nb = math.floor(n * 0.66), math.floor(n * 0.22)
		local pow = 0.35 + 0.65 * math.max(0, math.sin(t_bird * 0.42))
		local function flap(u: number): number
			return math.sin(t_bird * beat_hz * 1.6 - u * 1.25) * 0.22 * pow
		end
		local r = if on then 0.55 else 0.48
		local d_px = r * 2
		local function put(f: number, s: number, h_val: number, red: boolean, lit: number)
			local h1, s1 = h_val * cr - s * sr, s * cr + h_val * sr
			local x3, z3 = f * cy + s1 * sy, s1 * cy - f * sy
			local y3, dist = h1 * ct + z3 * st + x3 * MINI_POSE.pitch, z3 * ct - h1 * st
			local p = 1 / (1 + dist * 0.2)
			local px = (x3 * ca - y3 * sa) * p
			local py = -(y3 * ca + x3 * sa) * p
			local alpha = math.clamp(v * (if lit == 0 then 0.4 else 0.95), 0, 1)
			local col = if on and red then hot else ink
			c:rect(ox + px * S - r, oy + py * S - r, d_px, d_px, string.format("%s%02x", col, math.floor(alpha * 255 + 0.5)))
		end
		local along = math.max(1, nw // 2 // 4)
		for i = 0, nw - 1 do
			local side = if i % 2 == 1 then 1 else -1
			local j = i // 2
			local row_i = j % 4
			local u = math.min(0.995, (j // 4 + (row_i % 2) * 0.5) / along)
			local vf = row_i / 3
			local le = 0.14 + 0.5 * u - 0.22 * u * u - 0.78 * (u ^ 2.6)
			local ch = 0.33 * ((1 - u) ^ 0.62) * (1 + 0.12 * math.sin(math.pi * u))
			local f = le - vf * ch
			local s = side * (0.035 + u * (1 - 0.05 * u))
			local hv = 0.035 + 0.13 * u - 0.17 * u * u + flap(u) * (u ^ 1.35) + math.sin(math.pi * vf) * 0.022 * (1 - u)
			local red = vf < 0.3 and u > 0.03 and u < 0.72 - vf * 0.9
			put(f, s, hv, red, 1)
		end
		for j = 0, nb - 1 do
			local a = (j % 18) / 18 * math.pi * 2
			local z = (j // 18 + (j % 2) * 0.5) / math.ceil(nb / 18)
			local rad = girth(z)
			put(0.45 - z * 0.84, math.cos(a) * rad, math.sin(a) * rad * 0.88, false, 1)
		end
		for j = 0, n - nw - nb - 1 do
			local wv = (j % 14) / 13 * 2 - 1
			local q = (j // 14) / math.ceil((n - nw - nb) / 14)
			put(-0.35 - q * (0.15 + 0.27 * (math.abs(wv) ^ 1.7)), wv * (0.016 + q * 0.125), -0.01 * q, false, 1)
		end
	end
	return ui.canvas {
		w_full = true,
		h = ui.raw(29, "effort birds canvas height"),
		aria_hidden = true,
		pointer_events = "none",
		draw = function(c: any, w: number, h: number)
			local t = now:get()
			local n = math.max(1, props.count())
			local active = props.active()
			local ink = string.sub(ui.theme.get("text.primary") :: string, 1, 7)
			local hot = string.sub(ui.theme.get("zeron.hot.bg") :: string, 1, 7)
			local y = h * 0.52
			for i = 0, n - 1 do
				local frac = if n > 1 then i / (n - 1) else 0.5
				local on = i == active
				local v = if active < 0 then 0.2 elseif on then 1 elseif i < active then 0.62 else 0.34
				local S = 9 + frac * 6.4
				local x = (i + 0.5) * w / n
				local dots = 110 + math.floor(frac * 104)
				draw_mini_bird(c, dots, x, y, S, if on then t else 2 + i, 1.4 + frac * 2.0, v, on, ink, hot)
			end
		end,
	}
end)

return M
