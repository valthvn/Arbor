-- Obsidian: OLED monochrome black & white with volumetric 3D micro-point sculptures (Möbius ribbon, octahedron diamond, settled ring, faceted cube) and a 360° perimeter composer beam while working.

local parts = require("@self/parts")
local locale = require("@ds/locale")
local motion = require("@ds/motion")

local M = {}

M.id = "obsidian"
M.name = "Obsidian"
M.home_top = 0.66
M.ask_w = 96
M.gutter = 0
M.fleet_side = "top"

local function line(a: number): string
	return string.format("#ffffff%02x", math.floor(a * 255 + 0.5))
end

M.tokens = {
	["zeron.drawn"] = 1,
	["backdrop"] = "#000000a8",
	["font.sans"] = '"Schibsted Grotesk"',
	["font.mono"] = '"Geist Mono"',
	["zeron.hot.bg"] = "#ffffff",
	["zeron.hot.ink"] = "#000000",
	["zeron.hot.hover"] = "#e4e4e7",
	["zeron.hot.active"] = "#d4d4d8",
	["zeron.page.bg"] = "#080809",
	["zeron.page.edge"] = line(0.085),
	["zeron.edge.strong"] = line(0.18),
	["zeron.composer.solid"] = "#101012",
	["zeron.composer.tint"] = "#101012",
	["zeron.composer.focus"] = "#121215",
	["zeron.composer.edge"] = line(0.11),
	["zeron.composer.radius"] = 16,
	["popover.bg"] = "#121215",
	["zeron.menu.solid"] = "#121215",
	["zeron.switch.track"] = line(0.16),
	["zeron.switch.knob"] = "#8b8b92",
	["zeron.secondary.bg"] = line(0.085),
	["zeron.secondary.hover"] = line(0.13),
	["zeron.secondary.active"] = line(0.17),
	["zeron.prose.bubble.bg"] = line(0.09),
	["zeron.prose.bubble.radius"] = 12,
	["zeron.prose.code.inline"] = 12,
	["zeron.prose.code_wash"] = line(0.09),
	["zeron.selected.flat.bg"] = line(0.095),
	["zeron.rule"] = line(0.085),
	["zeron.status.input"] = "#ffffff",
	["zeron.status.dot.input"] = "#ffffff",
	["hover"] = line(0.055),
	["zeron.composer.shadow"] = "0 24 60 -28 #000000",
	["zeron.composer.rest"] = "0 24 60 -28 #000000",
	["zeron.tone.success.wash"] = "#ffffff12",
	["zeron.tone.danger.wash"] = "#e0908a1f",
}

local HEX_BYTE: { [number]: string } = {}
for b = 0, 255 do
	HEX_BYTE[b] = string.format("%02x", b)
end

-- =========================================================================
-- 3D MICRO-POINT GEOMETRIES (exact volumetric Z-depth attenuation math)
-- =========================================================================
type Pt3 = {
	x: number,
	y: number,
	z: number,
	u: number?,
	edge: number?,
	vertex: number?,
	center: boolean?,
	order: number?,
}

local function build_mobius(u_count: number, v_count: number, major_r: number, half_w: number): { Pt3 }
	local pts: { Pt3 } = {}
	local tau = math.pi * 2
	for i = 0, u_count - 1 do
		local u = (i / u_count) * tau
		local half_u = u * 0.5
		local cu, su = math.cos(u), math.sin(u)
		local chu, shu = math.cos(half_u), math.sin(half_u)
		for j = 0, v_count - 1 do
			local v = (if v_count == 1 then 0 else (j / (v_count - 1)) * 2 - 1) * half_w
			local r = major_r + v * chu
			table.insert(pts, {
				x = r * cu,
				y = r * su,
				z = v * shu,
				u = u,
				edge = math.abs(v) / math.max(0.001, half_w),
			})
		end
	end
	return pts
end

local function build_octahedron(steps: number): { Pt3 }
	local V = {
		{ 0, -1, 0 },
		{ 0, 1, 0 },
		{ 0.82, 0, 0 },
		{ -0.82, 0, 0 },
		{ 0, 0, 0.82 },
		{ 0, 0, -0.82 },
	}
	local E = {
		{ 1, 3 }, { 1, 4 }, { 1, 5 }, { 1, 6 },
		{ 2, 3 }, { 2, 4 }, { 2, 5 }, { 2, 6 },
		{ 3, 5 }, { 5, 4 }, { 4, 6 }, { 6, 3 },
	}
	local pts: { Pt3 } = {}
	for _, e in E do
		local a, b = V[e[1]], V[e[2]]
		for s = 0, steps do
			local f = s / steps
			table.insert(pts, {
				x = a[1] + (b[1] - a[1]) * f,
				y = a[2] + (b[2] - a[2]) * f,
				z = a[3] + (b[3] - a[3]) * f,
				vertex = if s == 0 or s == steps then 1 else 0,
			})
		end
	end
	return pts
end

local function build_settled_ring(n: number): { Pt3 }
	local pts: { Pt3 } = {}
	local tau = math.pi * 2
	for i = 0, n - 1 do
		local a = (i / n) * tau
		table.insert(pts, { x = math.cos(a) * 0.78, y = math.sin(a) * 0.78, z = 0 })
	end
	table.insert(pts, { x = 0, y = 0, z = 0, center = true })
	return pts
end

local function build_cube(steps: number): { Pt3 }
	local s = 0.62
	local V = {
		{ -s, -s, -s }, { s, -s, -s }, { s, s, -s }, { -s, s, -s },
		{ -s, -s, s }, { s, -s, s }, { s, s, s }, { -s, s, s },
	}
	local E = {
		{ 1, 2 }, { 2, 3 }, { 3, 4 }, { 4, 1 },
		{ 5, 6 }, { 6, 7 }, { 7, 8 }, { 8, 5 },
		{ 1, 5 }, { 2, 6 }, { 3, 7 }, { 4, 8 },
	}
	local pts: { Pt3 } = {}
	for ei, e in E do
		local a, b = V[e[1]], V[e[2]]
		local ord = (ei - 1) / #E
		for i = 0, steps - 1 do
			local f = i / steps
			table.insert(pts, {
				x = a[1] + (b[1] - a[1]) * f,
				y = a[2] + (b[2] - a[2]) * f,
				z = a[3] + (b[3] - a[3]) * f,
				order = ord,
			})
		end
	end
	return pts
end

local MOBIUS_SM = build_mobius(26, 3, 0.66, 0.25)
local MOBIUS_MD = build_mobius(44, 5, 0.66, 0.27)
local MOBIUS_HERO = build_mobius(92, 8, 0.68, 0.27)
local OCTA_SM = build_octahedron(4)
local OCTA_MD = build_octahedron(7)
local DONE_SM = build_settled_ring(18)
local CUBE_SM = build_cube(4)
local CUBE_LG = build_cube(10)

type CloudOpts = {
	ink: string?,
	min_a: number?,
	max_a: number?,
	gamma: number?,
	flow_wave: boolean?,
	flow_phase: number?,
	ripple_amp: number?,
	ripple_freq: number?,
	ripple_phase: number?,
	pointer: { x: number, y: number }?,
	cutoff: number?,
	fade: number?,
	disperse: number?,
}

local function draw_cloud(c: any, cx: number, cy: number, scale: number, pts: { Pt3 }, rx: number, ry: number, rz: number, dot_base: number, opts: CloudOpts?)
	local o = opts or ({} :: CloudOpts)
	local ink = o.ink or "#ffffff"
	local min_a = o.min_a or 0.08
	local max_a = o.max_a or 0.90
	local gamma = o.gamma or 1.45
	local flow_wave = o.flow_wave == true
	local flow_phase = o.flow_phase or 0
	local rip_amp = o.ripple_amp or 0
	local rip_freq = o.ripple_freq or 3
	local rip_phase = o.ripple_phase or 0
	local ptr = o.pointer
	local cutoff = o.cutoff
	local fade = o.fade or 1
	local disp = o.disperse or 0
	if fade <= 0.005 then
		return
	end

	local crx, srx = math.cos(rx), math.sin(rx)
	local cry, sry = math.cos(ry), math.sin(ry)
	local crz, srz = math.cos(rz), math.sin(rz)
	local fov = 3.2
	local sin = math.sin
	local floor = math.floor
	local sqrt = math.sqrt
	local min = math.min
	local max = math.max

	-- Render in 2 passes (back hemisphere then front hemisphere) for crisp 3D depth without sort allocations.
	for pass = 0, 1 do
		for i = 1, #pts do
			local p = pts[i]
			if cutoff ~= nil and p.order ~= nil and p.order > cutoff then
				continue
			end
			local px, py, pz = p.x, p.y, p.z
			if rip_amp > 0.0001 and p.u ~= nil then
				local rw = 1 + sin(p.u * rip_freq - rip_phase) * rip_amp
				px *= rw
				py *= rw
				pz *= rw
			end
			local x1 = px * cry + pz * sry
			local z1 = -px * sry + pz * cry
			local y2 = py * crx - z1 * srx
			local z2 = py * srx + z1 * crx
			if (pass == 0 and z2 >= 0) or (pass == 1 and z2 < 0) then
				continue
			end
			local x3 = x1 * crz - y2 * srz
			local y3 = x1 * srz + y2 * crz
			local persp = fov / (fov - z2)
			local sx = cx + x3 * scale * persp
			local sy = cy + y3 * scale * persp
			if disp > 0.001 then
				local h1 = parts.hash(i, 7) - 0.5
				local h2 = parts.hash(i, 19)
				sx += h1 * disp * 44
				sy += disp * (24 + h2 * 34)
			end
			local ptr_boost = 0
			if ptr ~= nil then
				local dx, dy = sx - ptr.x, sy - ptr.y
				local d2 = dx * dx + dy * dy
				if d2 < 8464 then
					local dist = sqrt(d2)
					local k = 1 - dist / 92
					sx += (dx / (dist + 1)) * k * 8
					sy += (dy / (dist + 1)) * k * 8
					ptr_boost = k * 0.45
				end
			end
			local depth = max(0, min(1, (z2 + 1.05) / 2.1))
			local alpha = min_a + (depth ^ gamma) * max_a
			if p.edge ~= nil then
				alpha *= (0.78 + p.edge * 0.28)
			end
			if p.vertex == 1 then
				alpha = min(1, alpha + 0.18)
			end
			if flow_wave and p.u ~= nil then
				local fl = 0.5 + 0.5 * sin(p.u * 2 - flow_phase)
				alpha *= (0.45 + fl * 0.65)
			end
			alpha = min(0.98, alpha + ptr_boost) * fade
			if alpha >= 0.03 then
				local r = dot_base * (0.68 + depth * 0.48) * (if p.center then 1.35 else 1)
				local byte = floor(alpha * 255 + 0.5)
				if byte > 255 then
					byte = 255
				end
				c:circle(sx, sy, r, ink .. HEX_BYTE[byte])
			end
		end
	end
end

local function theme_ink(): string
	return string.sub((ui.theme.get("text.primary") :: string?) or "#ffffff", 1, 7)
end

-- =========================================================================
-- LOGO & STATUS MARKS (Möbius 3D / Octahedron 3D / Settled Ring)
-- =========================================================================
function M.Logo(size: number): Node
	return ui.canvas {
		w = size,
		h = size,
		shrink = 0,
		pointer_events = "none",
		aria_hidden = true,
		draw = function(c: any, w: number, h: number)
			if w <= 0 or h <= 0 then
				return
			end
			draw_cloud(c, w * 0.5, h * 0.5, w * 0.42, MOBIUS_SM, 0.74, 0.42, 0.28, math.max(0.55, w * 0.034), {
				ink = theme_ink(),
				min_a = 0.12,
				max_a = 0.92,
				flow_wave = true,
				flow_phase = 1.4,
			})
		end,
	}
end

local MarkView = ui.component(function(props: { state: parts.State, size: number, seed: number }): Node
	local st = props.state
	local sz = props.size
	local phase = props.seed
	local now = ui.use_state(6.4)
	if st == "work" or st == "ask" then
		ui.every(66, function()
			if ui.window.active:peek() ~= false and not motion.reduced_now() then
				now:set(now:peek() + 0.066 * (if motion.calm:peek() then motion.CALM else 1))
			end
		end)
	end
	return ui.canvas {
		w = sz,
		h = sz,
		shrink = 0,
		pointer_events = "none",
		aria_hidden = true,
		draw = function(c: any, w: number, h: number)
			if w <= 0 or h <= 0 then
				return
			end
			local t = now:get()
			local cx, cy = w * 0.5, h * 0.5
			local ink = theme_ink()
			local dot = math.max(0.52, w * 0.035)
			if st == "work" then
				draw_cloud(
					c,
					cx,
					cy,
					w * 0.42,
					MOBIUS_SM,
					0.72 + math.sin(t * 0.55 + phase) * 0.14,
					t * 0.9 + phase,
					0.28,
					dot,
					{ ink = ink, min_a = 0.08, max_a = 0.95, flow_wave = true, flow_phase = t * 2.4 + phase }
				)
			elseif st == "ask" then
				local breath = if motion.reduced_now() then 1 else 1 + math.sin(t * 2.6 + phase) * 0.06
				draw_cloud(c, cx, cy, w * 0.39 * breath, OCTA_SM, 0.32, t * 0.65 + phase, 0.08, dot * 1.08, {
					ink = ink,
					min_a = 0.24,
					max_a = 0.98,
					gamma = 1.15,
				})
			else
				-- Done: 100% still settled isometric ring + center point
				draw_cloud(c, cx, cy, w * 0.38, DONE_SM, 1.05, 0.25, 0, dot, {
					ink = ink,
					min_a = 0.22,
					max_a = 0.48,
					gamma = 1.1,
				})
			end
		end,
	}
end)

function M.Mark(state: parts.State, size: number, seed: number?): Node
	return MarkView { state = state, size = size, seed = seed or 0 }
end

-- =========================================================================
-- HOME: 3D MÖBIUS HERO SCULPTURE
-- =========================================================================
local HomeHero = ui.component(function(props: { jobs: () -> number, sent: (() -> boolean)?, pointer: (() -> { x: number, y: number }?)? }): Node
	local now = ui.use_state(6.4)
	local rot_y = 6.4 * 0.28
	local flow = 6.4 * 1.4
	local boost_cur = 0
	ui.every(42, function()
		if ui.window.active:peek() ~= false and not motion.reduced_now() then
			local dt = 0.042 * (if motion.calm:peek() then motion.CALM else 1)
			local on_way = props.sent ~= nil and props.sent()
			local typing = props.jobs() > 0
			local target = if on_way then 1.0 elseif typing then 0.55 else 0
			boost_cur += (target - boost_cur) * 0.16
			rot_y += dt * (0.28 + boost_cur * 0.22)
			flow += dt * (1.4 + boost_cur * 1.4)
			now:set(now:peek() + dt)
		end
	end)
	return ui.canvas {
		w_full = true,
		h_full = true,
		pointer_events = "none",
		aria_hidden = true,
		draw = function(c: any, w: number, h: number)
			if w <= 0 or h <= 0 then
				return
			end
			local t = now:get()
			local s = math.min(w * 0.27, h * 0.41)
			local ptr = if props.pointer and not motion.reduced_now() then props.pointer() else nil
			draw_cloud(
				c,
				w * 0.5,
				h * 0.51,
				s,
				MOBIUS_HERO,
				0.74 + math.sin(t * 0.32) * 0.16,
				rot_y,
				0.24 + math.cos(t * 0.21) * 0.08,
				1.15,
				{
					ink = theme_ink(),
					min_a = 0.06,
					max_a = 0.92,
					gamma = 1.45,
					flow_wave = true,
					flow_phase = flow,
					ripple_amp = 0.025 + boost_cur * 0.055,
					ripple_freq = 3,
					ripple_phase = t * 1.3,
					pointer = ptr,
				}
			)
		end,
	}
end)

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
			bottom = 68,
			HomeHero { jobs = props.jobs, sent = props.sent, pointer = props.pointer },
		},
		ui.text {
			function(): string
				return locale.s(if on_the_way() then "theme.on_it" else "theme.obsidian.hello")
			end,
			id = "theme-hello",
			absolute = true,
			left = 0,
			right = 0,
			bottom = 24,
			align = "center",
			text_size = ui.raw(32, "the page's one large line"),
			line_height = 40,
			weight = "$font.weight.semibold",
			letter_spacing = -0.8,
			color = "$text.primary",
		},
	}
end

-- =========================================================================
-- WORKING STRIP + 360° ORBITING COMPOSER BORDER SHADER
-- =========================================================================
local WorkingView = ui.component(function(): Node
	local now = ui.use_state(6.4)
	ui.every(42, function()
		if ui.window.active:peek() ~= false and not motion.reduced_now() then
			now:set(now:peek() + 0.042 * (if motion.calm:peek() then motion.CALM else 1))
		end
	end)
	return ui.row {
		w_full = true,
		justify = "center",
		ui.canvas {
			w = 180,
			h = 68,
			pointer_events = "none",
			aria_hidden = true,
			draw = function(c: any, w: number, h: number)
				if w <= 0 or h <= 0 then
					return
				end
				local t = now:get()
				draw_cloud(c, w * 0.5, h * 0.5, 24, MOBIUS_MD, 0.72 + math.sin(t * 0.5) * 0.14, t * 0.75, 0.24, 0.9, {
					ink = theme_ink(),
					min_a = 0.08,
					max_a = 0.94,
					flow_wave = true,
					flow_phase = t * 2.2,
				})
			end,
		},
	}
end)

function M.Working(): Node
	return WorkingView {}
end

local ORBIT_RING = ui.shader([[
fn fill(input:FillInput)->vec4<f32> {
 let ink=input.params[0];
 let rad=input.params[1].x;
 let reduced=input.params[1].y;
 let half=input.size*.5;
 let r=clamp(rad,0.,min(half.x,half.y));
 let bx=max(0.,half.x-r);
 let by=max(0.,half.y-r);
 let dp=input.p-half;
 let q=abs(dp)-vec2(bx,by);
 let d=length(max(q,vec2(0.)))+min(max(q.x,q.y),0.)-r;
 let core=smoothstep(1.6,0.35,abs(d+0.85));
 let inward=smoothstep(0.2,-0.6,d)*exp(-max(0.,-d-0.85)*.30);
 if core<.001 && inward<.005 { return vec4(0.); }
 if reduced>.5 {
  return vec4(ink.rgb,core*.22+inward*.05);
 }
 let arc=1.5707963*r;
 let top_len=2.*bx;
 let side_len=2.*by;
 let perim=2.*(top_len+side_len)+4.*arc;
 let ax=abs(dp.x);
 let ay=abs(dp.y);
 var s=0.;
 if ax>bx && ay>by {
  if dp.x>=0. && dp.y<0. {
   s=top_len+r*atan2(dp.x-bx,-(dp.y+by));
  } else if dp.x>=0. && dp.y>=0. {
   s=top_len+arc+side_len+r*atan2(dp.y-by,dp.x-bx);
  } else if dp.x<0. && dp.y>=0. {
   s=2.*top_len+2.*arc+side_len+r*atan2(-(dp.x+bx),dp.y-by);
  } else {
   s=2.*top_len+3.*arc+2.*side_len+r*atan2(-(dp.y+by),-(dp.x+bx));
  }
 } else if half.y-ay<=half.x-ax {
  let cx=clamp(dp.x,-bx,bx);
  if dp.y<0. {
   s=cx+bx;
  } else {
   s=top_len+2.*arc+side_len+(bx-cx);
  }
 } else {
  let cy=clamp(dp.y,-by,by);
  if dp.x>=0. {
   s=top_len+arc+(cy+by);
  } else {
   s=2.*top_len+3.*arc+side_len+(by-cy);
  }
 }
 let head=fract(input.time*.32)*perim;
 var diff=head-s;
 diff=diff-perim*floor(diff/perim);
 let tail_len=clamp(perim*.24,140.,380.);
 let tail=clamp(1.-diff/tail_len,0.,1.);
 let lead=smoothstep(0.,14.,diff);
 let beam=pow(tail,2.0)*lead;
 let alpha=min(1.,(core*.95+inward*.28)*beam);
 return vec4(ink.rgb,alpha);
}
]], { fps = 60 })

M.ComposerRing = ui.component(function(props: { running: () -> boolean, radius: number }): Node
	return ui.show(props.running, function(): Node
		return parts.Moving {
			id = "obsidian-composer-orbit",
			shader = ORBIT_RING,
			always_seen = true,
			fps = 60,
			absolute = true,
			left = 0,
			right = 0,
			top = 0,
			bottom = 0,
			pointer_events = "none",
			aria_hidden = true,
			params = function(): { any }
				return {
					"$text.primary",
					{ props.radius, if motion.reduced() then 1 else 0, 0, 0 },
					parts.ZERO,
					parts.ZERO,
				}
			end,
		}
	end)
end)

-- =========================================================================
-- LEAD FLEET (BANDEAU HAUT: 3D MÖBIUS HUB + CUBIC BEZIER DOTTED STRANDS)
-- =========================================================================
local NAMES = 300

M.Fleet = ui.component(function(props: { tasks: () -> { any } }): Node
	local tasks = props.tasks
	local now = ui.use_state(6.4)
	ui.every(42, function()
		if ui.window.active:peek() ~= false and not motion.reduced_now() then
			local any_live = false
			for _, task in tasks() do
				if task.state == "work" or task.state == "ask" then
					any_live = true
					break
				end
			end
			if any_live then
				now:set(now:peek() + 0.042 * (if motion.calm:peek() then motion.CALM else 1))
			end
		end
	end)
	return ui.canvas {
		id = "theme-fleet",
		aria_hidden = true,
		pointer_events = "none",
		w_full = true,
		h_full = true,
		draw = function(c: any, w: number, h: number)
			if w <= 0 or h <= 0 then
				return
			end
			local list = tasks()
			local n = #list
			local t = now:get()
			local ink = theme_ink()
			local ox = math.min(130, w * 0.16)
			local oy = h * 0.49
			local hub_r = math.min(62, w * 0.085, h * 0.25)

			-- Lead 3D Möbius hub
			draw_cloud(c, ox, oy, hub_r, MOBIUS_MD, 0.74, t * 0.32, 0.22, 1.0, {
				ink = ink,
				min_a = 0.08,
				max_a = 0.92,
				flow_wave = true,
				flow_phase = t * 1.3,
			})

			if n == 0 then
				return
			end
			local sx = ox + hub_r * 0.96
			local end_x = math.max(sx + 24, w - NAMES - 16)
			local cp1x = sx + (end_x - sx) * 0.45
			local cp2x = sx + (end_x - sx) * 0.55
			local sin = math.sin
			local pi = math.pi
			local floor = math.floor
			local steps = 28

			for idx = 1, n do
				local st = list[idx].state
				local is_work = st == "work"
				local is_ask = st == "ask"
				local is_done = st == "done"
				local ty = (idx - 0.5) * h / n
				for j = 0, steps do
					local base_u = j / steps
					local u = if is_done then base_u else (base_u + t * (if is_work then 0.26 else 0.09)) % 1
					local inv = 1 - u
					local inv2 = inv * inv
					local u2 = u * u
					local px = inv2 * inv * sx + 3 * inv2 * u * cp1x + 3 * inv * u2 * cp2x + u2 * u * end_x
					local py = inv2 * inv * oy + 3 * inv2 * u * oy + 3 * inv * u2 * ty + u2 * u * ty
					local a = if is_done
						then 0.14
						elseif is_ask then 0.48 + 0.38 * sin(t * 2.5 + u * 4)
						else 0.16 + 0.68 * sin(u * pi)
					local byte = math.clamp(floor(a * 255 + 0.5), 0, 255)
					local rad = if is_ask then 1.35 elseif is_work then 1.2 else 0.85
					c:circle(px, py, rad, ink .. HEX_BYTE[byte])
				end
			end
		end,
	}
end)

function M.fleet_label(i: number, n: number, w: number, h: number): { left: number, top: number, w: number }
	return { left = w - NAMES - 8, top = (i - 0.5) * h / n - 23, w = NAMES - 4 }
end

-- =========================================================================
-- REVIEW ASK CORNER: 3D OCTAHEDRON DIAMOND (reacts to hover & allow/refuse)
-- =========================================================================
M.Ask = ui.component(function(props: { answer: (() -> string?)?, pointer: (() -> { x: number, y: number }?)? }?): Node
	local now = ui.use_state(6.4)
	local done = ui.use_state(0)
	local gone = ui.use_state(0)
	local rot_y = 6.4 * 0.6
	local scale_cur = 1.0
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
			anime.animate(done, { value = td, duration = 700, ease = "out(3)" })
			anime.animate(gone, { value = tg, duration = 700, ease = "out(3)" })
		end
	end)
	ui.every(42, function()
		if ui.window.active:peek() ~= false and not motion.reduced_now() then
			local dt = 0.042 * (if motion.calm:peek() then motion.CALM else 1)
			local ptr = if props and props.pointer then props.pointer() else nil
			local target_s = if ptr ~= nil then 1.12 else 1.0
			scale_cur += (target_s - scale_cur) * 0.18
			rot_y += dt * (if ptr ~= nil then 1.25 else 0.6)
			now:set(now:peek() + dt)
		end
	end)
	return ui.canvas {
		w = 96,
		h = 84,
		shrink = 0,
		pointer_events = "none",
		aria_hidden = true,
		draw = function(c: any, w: number, h: number)
			if w <= 0 or h <= 0 then
				return
			end
			local _ = now:get()
			local d = done:get()
			local g = gone:get()
			local ptr = if props and props.pointer and not motion.reduced_now() then props.pointer() else nil
			local ink = theme_ink()
			if d < 0.98 and g < 0.98 then
				draw_cloud(c, w * 0.5, h * 0.5, 25 * scale_cur, OCTA_MD, 0.35, rot_y, 0.1, 1.05, {
					ink = ink,
					min_a = 0.24,
					max_a = 0.98,
					gamma = 1.1,
					pointer = ptr,
					fade = (1 - d) * (1 - g),
					disperse = g,
				})
			end
			if d > 0.02 then
				draw_cloud(c, w * 0.5, h * 0.5, 25, DONE_SM, 1.05, 0.25, 0, 1.05, {
					ink = ink,
					min_a = 0.35,
					max_a = 0.95,
					gamma = 1.1,
					fade = d,
				})
			end
		end,
	}
end)

-- =========================================================================
-- CALL: ACOUSTIC 3D MÖBIUS (100% STILL IN SILENCE, ALIVE ON VOICE/THINKING)
-- =========================================================================
local CallView = ui.component(function(props: { talking: () -> number, mood: (() -> string)? }): Node
	local now = ui.use_state(6.4)
	local rot_y = 0.4
	local rx_phase = 0
	local flow_phase = 0
	local rip_phase = 0
	local amp_cur = 0
	local function active_level(): (boolean, boolean, number)
		local m = if props.mood then props.mood() else ""
		local talk = math.clamp(props.talking(), 0, 1)
		if m == "thinking" then
			return true, true, 0.48
		elseif m == "speaking" or talk > 0.02 then
			return true, false, math.max(0.55, talk)
		elseif m == "hearing" then
			return true, false, math.max(0.45, talk)
		end
		return false, false, 0
	end
	ui.every(42, function()
		if ui.window.active:peek() ~= false and not motion.reduced_now() then
			local dt = 0.042 * (if motion.calm:peek() then motion.CALM else 1)
			local live, thinking, level = active_level()
			if live then
				rot_y += dt * (if thinking then 1.15 else 0.45)
				rx_phase += dt * 1.4
				flow_phase += dt * 3.5
				rip_phase += dt * (if thinking then 4.0 else 6.5)
				amp_cur += (level - amp_cur) * 0.22
				now:set(now:peek() + dt)
			elseif amp_cur > 0.004 then
				amp_cur *= 0.72
				if amp_cur <= 0.004 then
					amp_cur = 0
				end
				now:set(now:peek() + dt * 0.001)
			end
		end
	end)
	return ui.canvas {
		w_full = true,
		h_full = true,
		pointer_events = "none",
		aria_hidden = true,
		draw = function(c: any, w: number, h: number)
			if w <= 0 or h <= 0 then
				return
			end
			local _ = now:get()
			local live = active_level()
			local s = math.min(w * 0.34, h * 0.38)
			local rx = 0.72 + math.sin(rx_phase) * 0.14
			draw_cloud(c, w * 0.5, h * 0.5, s, MOBIUS_HERO, rx, rot_y, 0.2, 1.12, {
				ink = theme_ink(),
				min_a = if live then 0.10 else 0.08,
				max_a = if live then 0.96 else 0.62,
				gamma = 1.4,
				flow_wave = live,
				flow_phase = flow_phase,
				ripple_amp = 0.14 * amp_cur,
				ripple_freq = 5,
				ripple_phase = rip_phase,
			})
		end,
	}
end)

function M.Call(talking: () -> number, mood: (() -> string)?): Node
	return CallView { talking = talking, mood = mood }
end

-- =========================================================================
-- VOICE WAVE (MONOCHROME DOTS — STRICTLY STILL IN SILENCE)
-- =========================================================================
local VOICE_SHADER = ui.shader([[
fn fill(input:FillInput)->vec4<f32> {
 let ink=input.params[0];
 let loud=clamp(input.params[1].x,0.,1.);
 let t=input.time; let w=input.size.x; let h=input.size.y;
 let step=8.; let n=max(2.,floor(w/step)); let x0=(w-(n-1.)*step)*.5;
 let i=clamp(round((input.p.x-x0)/step),0.,n-1.);
 let u=i/max(n-1.,1.);
 let env=sin(3.14159265*u);
 let wave=loud*(sin(u*26.+t*7.5)*.55+sin(u*14.-t*9.5)*.45)*env;
 let mag=abs(wave);
 let cx=x0+i*step;
 let cy=h*.5+wave*h*.34;
 let rad=1.0+mag*.95;
 let d=length(input.p-vec2(cx,cy));
 let a=clamp(.5-(d-rad)*input.scale,0.,1.)*(.18+mag*.82);
 return vec4(ink.rgb,a);
}
]], { fps = parts.FPS })

function M.Voice(loud: () -> number, h: number, w: number?): Node
	return parts.Moving {
		shader = VOICE_SHADER,
		always_seen = true,
		w = w,
		w_full = if w == nil then true else nil,
		h = h,
		shrink = 0,
		runs = function(): boolean
			return loud() > 0.001
		end,
		params = function(): { any }
			return { "$text.primary", { math.clamp(loud(), 0, 1), 0, 0, 0 }, parts.ZERO, parts.ZERO }
		end,
	}
end

-- =========================================================================
-- BOT 24H TIMELINE (M.Day), NEWBOT SEED CUBE (M.Seed), BOT ICON (M.Bot)
-- =========================================================================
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
			local ink = theme_ink()
			local looked = ink .. HEX_BYTE[150]
			local muted = string.sub((ui.theme.get("text.secondary") :: string?) or "#8b8b92", 1, 7)
			local faint = line(0.14)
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
						c:circle(cx, cy, 3.1, ink)
					elseif st == "looked" then
						c:circle(cx, cy, 2.5, looked)
					elseif st == "coming" then
						c:stroke(ui.path():arc(cx, cy, 2.5, 0, 360), muted, 1)
					else
						c:circle(cx, cy, 1.0, faint)
					end
				end
			end
		end),
	}
end)

M.Seed = ui.component(function(props: { full: () -> number }): Node
	local now = ui.use_state(6.4)
	ui.every(42, function()
		if ui.window.active:peek() ~= false and not motion.reduced_now() then
			now:set(now:peek() + 0.042 * (if motion.calm:peek() then motion.CALM else 1))
		end
	end)
	return ui.div {
		w_full = true,
		h = 200,
		relative = true,
		overflow = "hidden",
		ui.canvas {
			w_full = true,
			h_full = true,
			pointer_events = "none",
			aria_hidden = true,
			draw = function(c: any, w: number, h: number)
				if w <= 0 or h <= 0 then
					return
				end
				local t = now:get()
				local f = math.clamp(props.full(), 0, 1)
				local cut = 0.16 + f * 0.84
				draw_cloud(c, w * 0.5, h * 0.5, 58 * (0.76 + f * 0.24), CUBE_LG, 0.54, t * 0.38 + 0.5, 0.22, 1.05, {
					ink = theme_ink(),
					min_a = 0.10,
					max_a = 0.94,
					gamma = 1.35,
					cutoff = cut,
				})
			end,
		},
	}
end)

function M.Bot(size: number, seed: number?): Node
	local rot_y = 0.6 + (seed or 0) * 0.25
	return ui.canvas {
		w = size,
		h = size,
		shrink = 0,
		pointer_events = "none",
		aria_hidden = true,
		draw = function(c: any, w: number, h: number)
			if w <= 0 or h <= 0 then
				return
			end
			draw_cloud(c, w * 0.5, h * 0.5, w * 0.4, CUBE_SM, 0.58, rot_y, 0.2, math.max(0.5, w * 0.033), {
				ink = theme_ink(),
				min_a = 0.16,
				max_a = 0.78,
				gamma = 1.3,
			})
		end,
	}
end

-- =========================================================================
-- SETTINGS PREVIEW & MODEL PICKER EFFORT ART
-- =========================================================================
local PreviewView = ui.component(function(): Node
	local now = ui.use_state(6.4)
	ui.every(50, function()
		if ui.window.active:peek() ~= false and not motion.reduced_now() then
			now:set(now:peek() + 0.05 * (if motion.calm:peek() then motion.CALM else 1))
		end
	end)
	return ui.canvas {
		w_full = true,
		h_full = true,
		pointer_events = "none",
		aria_hidden = true,
		draw = function(c: any, w: number, h: number)
			if w <= 0 or h <= 0 then
				return
			end
			local t = now:get()
			draw_cloud(c, w * 0.5, h * 0.5, math.min(w * 0.26, h * 0.42), MOBIUS_MD, 0.74, t * 0.42, 0.26, 0.9, {
				ink = "#ffffff",
				min_a = 0.08,
				max_a = 0.94,
				flow_wave = true,
				flow_phase = t * 1.6,
			})
		end,
	}
end)

function M.Preview(): Node
	return PreviewView {}
end

M.Effort = ui.component(function(props: { count: () -> number, active: () -> number }): Node
	local now = ui.use_state(2.0)
	ui.every(50, function()
		if ui.window.active:peek() ~= false and not motion.reduced_now() then
			now:set(now:peek() + 0.05 * (if motion.calm:peek() then motion.CALM else 1))
		end
	end)
	return ui.canvas {
		w_full = true,
		h = ui.raw(29, "effort 3D micro-point canvas height"),
		aria_hidden = true,
		pointer_events = "none",
		draw = function(c: any, w: number, h: number)
			if w <= 0 or h <= 0 then
				return
			end
			local t = now:get()
			local n = math.max(1, props.count())
			local active = props.active()
			local ink = theme_ink()
			local cy = h * 0.55
			for i = 0, n - 1 do
				local cx = (i + 0.5) * w / n
				local on = i == active
				local frac = if n > 1 then i / (n - 1) else 0.5
				local tier = math.floor(frac * 4 + 0.5)
				local spd = if on then (0.8 + tier * 0.45) else 0.18
				local base_a = if active < 0 then 0.24 elseif on then 0.95 elseif i < active then 0.56 else 0.30
				local spin = if on then t * spd else 1.2 + i * 0.5
				if tier == 0 then
					draw_cloud(c, cx, cy, 7.5, DONE_SM, 0.9, spin, 0, 0.6, { ink = ink, min_a = base_a * 0.4, max_a = base_a })
				elseif tier == 1 then
					draw_cloud(c, cx, cy, 8.0, CUBE_SM, 0.55, spin + 0.4, 0.2, 0.6, { ink = ink, min_a = base_a * 0.35, max_a = base_a })
				elseif tier == 2 then
					draw_cloud(c, cx, cy, 8.5, OCTA_SM, 0.35, spin, 0.1, 0.64, { ink = ink, min_a = base_a * 0.35, max_a = base_a })
				elseif tier == 3 then
					draw_cloud(c, cx, cy, 9.5, MOBIUS_SM, 0.72, spin, 0.24, 0.6, {
						ink = ink,
						min_a = base_a * 0.25,
						max_a = base_a,
						flow_wave = on,
						flow_phase = t * 2.2,
					})
				else
					draw_cloud(c, cx, cy, 10.5, MOBIUS_MD, 0.74 + math.sin(t * 0.9) * 0.15, spin, 0.3, 0.56, {
						ink = ink,
						min_a = base_a * 0.25,
						max_a = base_a,
						flow_wave = on,
						flow_phase = t * 3.2,
					})
				end
			end
		end,
	}
end)

return M
