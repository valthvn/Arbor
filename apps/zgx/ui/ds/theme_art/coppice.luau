-- Coppice: several stems from one stump, drawn in characters. A stem is a task; it flowers when it is the person's turn.

local parts = require("@self/parts")
local motion = require("@ds/motion")

local M = {}

M.id = "coppice"
M.name = "Coppice"
M.home_top = 0.55
M.ask_w = 96
M.gutter = 44
M.fleet_side = "left"

local function line(a: number): string
	return string.format("#c8ebcd%02x", math.floor(a * 255 + 0.5))
end

M.tokens = {
	["font.sans"] = '"Figtree"',
	["font.mono"] = '"Geist Mono"',
	["zeron.hot.bg"] = "#ff9dc2",
	["zeron.hot.ink"] = "#2a0614",
	["zeron.page.bg"] = "#0d1410",
	["zeron.page.edge"] = line(0.09),
	["zeron.composer.solid"] = "#15201a",
	["zeron.composer.tint"] = "#15201a",
	["zeron.composer.edge"] = line(0.09),
	["zeron.prose.bubble.bg"] = line(0.1),
	["zeron.selected.flat.bg"] = line(0.1),
	["zeron.rule"] = line(0.09),
	["zeron.status.input"] = "#ff9dc2",
	["zeron.status.dot.input"] = "#ff9dc2",
	["hover"] = line(0.06),
	["zeron.composer.radius"] = 16,
}

local LOGO = {
	{ 12, 22, 1.25 }, { 12, 19.3, 1.25 }, { 12, 16.6, 1.25 }, { 12, 13.9, 1.25 }, { 12, 11.2, 1.25 },
	{ 9.6, 14.2, 1.15 }, { 7.4, 12, 1.15 }, { 5.4, 9.6, 1.15 }, { 14.4, 12.4, 1.15 }, { 16.6, 10.2, 1.15 }, { 12, 8.4, 1.15 },
	{ 18.6, 7, 1.5, 1 }, { 16.4, 5.4, 1.5, 1 }, { 19.4, 3.9, 1.5, 1 }, { 21.4, 6, 1.3, 1 },
	{ 11.2, 4.6, 1.5 }, { 13.2, 3, 1.3 }, { 3.4, 6.9, 1.5 }, { 6, 6.4, 1.3 },
}

function M.Logo(size: number): Node
	return parts.Logo(LOGO, size)
end

-- A shoot, growing dot by dot while its task works; a flower when it waits for the person.
local MARK = ui.shader([[
fn spot(p:vec2<f32>,at:vec2<f32>,r:f32,s:f32)->f32 { return clamp(.5-(length(p-at)-r)*s,0.,1.); }
fn fill(input:FillInput)->vec4<f32> {
 let ink=input.params[0]; let state=input.params[1].x; let seed=input.params[1].y;
 let u=input.size.x/13.; let p=input.p/u; let s=u*input.scale; let t=input.time;
 var a=0.;
 if state>1.5 {
  for(var i=0;i<5;i++) { let g=f32(i)*1.2566-1.57; a=max(a,spot(p,vec2(6.5)+vec2(cos(g),sin(g))*3.9,1.75,s)); }
  a=max(a,spot(p,vec2(6.5),1.1,s));
 } else {
  var seat=array<vec2<f32>,8>(vec2(6.5,11.8),vec2(6.5,9.),vec2(3.4,7.2),vec2(9.6,6.2),vec2(6.5,6.2),vec2(2.2,4.2),vec2(10.8,3.2),vec2(6.5,3.2));
  let n=select((t*2.4+seed*1.7)%10.,8.,state<.5);
  for(var i=0;i<8;i++) { a=max(a,spot(p,seat[i],1.2,s)*select(.22,1.,f32(i)<n)); }
 }
 return vec4(ink.rgb,ink.a*a);
}
]], { fps = 12 })

function M.Mark(state: parts.State, size: number, seed: number?): Node
	return parts.Mark(MARK, state, size, seed)
end

-- The drawing says, for each character: how far along its stem it is (red), whether it is a leaf and how light (green), and which stem, and whether it flowers (blue). This gives it its colour and its place.
-- params: ink, hot; grown, shoots, how far shoots have come, light running up the stems; pointer and its reach.
local GROVE = ui.layer_shader([[
fn fallen(p:vec2<f32>,size:vec2<f32>,t:f32,origin:vec2<f32>,s:f32)->f32 {
 var a=0.;
 for(var i=0;i<8;i++) {
  let k=f32(i); let h=fract(sin(vec2(k*127.1+3.,k*311.7+9.))*43758.5453);
  let q=fract(h.x+t*.05);
  let at=vec2(origin.x-20.+h.y*60.+sin(t+k)*12.-q*40.,origin.y+q*(size.y-origin.y));
  a=max(a,clamp(.5-(length(p-at)-1.3)*s,0.,1.)*sin(q*3.14)*.8);
 }
 return a;
}
fn layer(input:LayerInput)->vec4<f32> {
 let ink=input.params[0]; let hot=input.params[1]; let how=input.params[2]; let at=input.params[3];
 let t=input.time; let p=input.p; let up=1.-p.y/input.size.y;
 var sway=sin(t*.8+p.y*.012)*(1.5+up*6.)+sin(t*2.1+floor(p.y/9.)*1.7+floor(p.x/11.)*2.3)*.7*up;
 var q=vec2(p.x-floor(sway*input.scale+.5)/input.scale,p.y);
 var near=0.;
 if at.z>0. {
  let away=p-at.xy; let d=length(away);
  if d<at.z { near=1.-d/at.z; q.y-=floor(away.y/max(d,1.)*near*12.*input.scale+.5)/input.scale; }
 }
 let c=zgx_sample(q);
 var out=vec4(0.);
 if c.a>.004 {
  let u=c.r*1.1; let leaf=c.g; let b=c.b*31.; let flowers=b>15.5; let k=floor(select(b,b-16.,flowers)+.5);
  let shoot=k>2.5 && how.y>=0.;
  let grown=select(how.x,clamp(how.y-(k-3.),0.,1.)*how.z,shoot);
  if u<=grown {
   var a=select(.62,.3+(leaf-.25)/.75*.6,leaf>.2);
   let wave=(t*.32+k*.27)%1.5;
   if how.w>.5 && (shoot || how.y<0.) && !flowers { a=min(1.,a+exp(-pow((u-wave)/.07,2.))*.9); }
   if grown-u<.05 && grown<1. { a=1.; }
   if leaf>.2 { a=max(a,min(1.,near*2.)); }
   out=vec4(select(ink.rgb,hot.rgb,flowers && leaf>.2),a*c.a);
  }
 }
 if at.w>0. {
  let f=fallen(p,input.size,t,vec2(at.w,input.size.y*.14),input.scale);
  out=vec4(mix(out.rgb,hot.rgb,step(.001,f)*max(f,step(out.a,f))),max(out.a,f));
 }
 return out;
}
]], { fps = parts.FPS })

type Told = { s: number, every: number, leaves: number, bend: number, flowers: boolean }

-- One stem, from the stump to its top, in characters.
local function stem(c: any, k: number, bx: number, by: number, tx: number, ty: number, o: Told)
	local s = o.s
	local mx, my = bx + (tx - bx) * o.bend, by - (by - ty) * 0.62
	local n = math.ceil(math.sqrt((tx - bx) ^ 2 + (ty - by) ^ 2) * 1.1 / s)
	local e = 0
	local function chance(): number
		e += 1
		return parts.hash((e * 7 + k * 131) % 8900, 40 + k)
	end
	local text = { size = s * 1.5, font = "Geist Mono", align = "center", baseline = "middle", color = "" }
	local which = (k + if o.flowers then 16 else 0) / 31
	local function put(x: number, y: number, ch: string, u: number, light: number?)
		text.color = parts.told(math.min(1, u / 1.1), if light then 0.25 + 0.75 * light else 0, which)
		c:text(ch, x, y, text)
	end
	local function slant(dx: number, dy: number): string
		local q = math.abs(dx) / (math.abs(dy) + 0.01)
		return if q < 0.32 then "|" elseif q > 2.6 then "-" elseif dx * dy < 0 then "/" else "\\"
	end
	local LEAF = { "&", "%", "*", "o", "+", ".", "*", "&" }
	local function leaves(x: number, y: number, m: number, r: number, u: number)
		for _ = 1, m do
			local a, d = chance() * 6.283, math.sqrt(chance()) * r
			put(x + math.cos(a) * d * 1.25, y + math.sin(a) * d * 0.85, LEAF[math.floor(chance() * 8) + 1], u + d / r * 0.06, chance())
		end
	end
	for i = 0, n do
		local u = i / n
		local v = 1 - u
		local x = v * v * bx + 2 * v * u * mx + u * u * tx + math.sin(u * 9 + k * 2) * s * 0.35
		local y = v * v * by + 2 * v * u * my + u * u * ty
		local dx, dy = 2 * v * (mx - bx) + 2 * u * (tx - mx), 2 * v * (my - by) + 2 * u * (ty - my)
		local ch = slant(dx, dy)
		put(x, y, ch, u)
		if u < 0.5 then
			put(x + s * 0.62, y, ch, u)
		end
		if u < 0.3 then
			put(x - s * 0.62, y, ch, u)
		end
		if u < 0.16 then
			put(x + s * 1.2, y, ch, u)
		end
		if u > 0.36 and u < 0.95 and i % o.every == 0 then
			local side = if (i // o.every) % 2 == 1 then 1 else -1
			local a = math.atan2(dy, dx) + side * (0.65 + chance() * 0.4)
			local m = 2 + math.floor(chance() * 4 * (1.15 - u) * 1.6)
			local tipx, tipy = x, y
			for j = 1, m do
				tipx += math.cos(a - side * j * 0.05) * s
				tipy += math.sin(a - side * j * 0.05) * s
				put(tipx, tipy, slant(math.cos(a), math.sin(a)), u + j * 0.02)
			end
			leaves(tipx, tipy, math.floor(o.leaves * (0.6 + chance() * 0.6) + 0.5), s * 1.7, u + m * 0.02)
		end
	end
	leaves(tx, ty, math.floor(o.leaves * 3.2 + 0.5), s * 2.9, 1)
end

-- Grows from the stump the first time it shows.
local function growing(): State<number>
	local grown = ui.use_state(if motion.reduced_now() then 1.12 else 0)
	if grown:peek() == 0 then
		anime.animate(grown, { value = 1.12, duration = 2600, ease = "out(3)" })
	end
	return grown
end

-- Drawn at whole steps of size, so that a window being resized doesn't draw it again at every point.
local STEP = 24

-- Where the stems of a new chat end: the three that stand, then a shoot for each task being written.
local TIPS = { { -0.17, 0.2 }, { 0.03, 0.07 }, { 0.2, 0.16 }, { -0.32, 0.36 }, { 0.35, 0.34 }, { -0.09, 0.32 }, { 0.12, 0.4 } }

M.Home = ui.component(function(props: any): Node
	local grown = growing()
	local shoots = ui.use_state(0)
	ui.effect(function()
		local n = math.min(#TIPS - 3, props.jobs())
		if motion.reduced_now() then
			shoots:set(n)
		else
			anime.animate(shoots, { value = n, duration = 700, ease = "out(3)" })
		end
	end)
	local function grove(id: string, first: number, last: number): Node
		return parts.Moving {
			id = id,
			layer = true,
			shader = GROVE,
			w_full = true,
			h_full = true,
			params = function(): { any }
				local at = props.pointer()
				return {
					ui.theme.get("text.primary"),
					ui.theme.get("zeron.hot.bg"),
					{ grown:get(), shoots:get(), 0.8, 0 },
					{ if at then at.x else 0, if at then at.y else 0, if at then 60 else 0, 0 },
				}
			end,
			M.Drawn(function(c: any, w: number, h: number)
				local small = w < 520
				local s = if small then 8 else 9.5
				local bx = w / 2
				for i = first, last do
					local tip = TIPS[i]
					stem(c, i - 1, bx + (i - 3) * s * 0.9, h - 2, bx + tip[1] * math.min(w, 1000), h * (tip[2] + if small then 0.24 else 0) + 14, {
						s = s,
						every = if small then 5 else 4,
						leaves = 17,
						bend = 0.12,
						flowers = i > 3,
					})
				end
			end),
		}
	end
	return ui.div {
		w_full = true,
		h = function(): any
			return if props.top() > 0 then props.top() else "100%"
		end,
		relative = true,
		grove("theme-home", 1, 3),
		-- The shoots, one for each task being written, over the stems that stand.
		ui.show(function(): boolean
			return shoots:get() > 0
		end, function(): Node
			return ui.div { absolute = true, left = 0, top = 0, right = 0, bottom = 0, grove("theme-shoots", 4, #TIPS) }
		end),
		if props.silent then nil else ui.text {
			ui.t("theme.coppice.hello"),
			id = "theme-hello",
			absolute = true,
			left = ui.raw(32, "the page's inset"),
			top = ui.raw(44, "under the window's own line"),
			w = 200,
			wrap = true,
			text_size = ui.raw(32, "the page's one large line"),
			line_height = 40,
			weight = "$font.weight.semibold",
			letter_spacing = -0.8,
			color = "$text.primary",
		},
	}
end)

-- A canvas over the whole box, drawn at whole steps of its size and stretched between them by nothing: what it gains is at its edge.
function M.Drawn(draw: (c: any, w: number, h: number) -> ()): Node
	local size = ui.use_state(nil :: { w: number, h: number }?)
	return ui.div {
		absolute = true,
		left = 0,
		right = 0,
		top = 0,
		bottom = 0,
		on_resize = function(now: { w: number, h: number })
			local was = size:peek()
			local w, h = math.floor(now.w / STEP) * STEP, math.floor(now.h)
			if w > 0 and h > 0 and (was == nil or was.w ~= w or math.abs(was.h - h) >= 2) then
				size:set({ w = w, h = h })
			end
		end,
		ui.show(function(): boolean
			return size:get() ~= nil
		end, ui.canvas {
			absolute = true,
			top = 0,
			left = 0,
			w = function(): number
				local s = size:get()
				return if s then s.w else 0
			end,
			h = function(): number
				local s = size:get()
				return if s then s.h else 0
			end,
			draw = function(c: any, w: number, h: number)
				if w > 0 and h > 0 then
					draw(c, w, h)
				end
			end,
		}),
	}
end

-- Lead's tasks: a stem each, to the height of its name.
M.Fleet = ui.component(function(props: { tasks: () -> { any } }): Node
	local tasks = props.tasks
	local grown = growing()
	local function hot(): boolean
		for _, task in tasks() do
			if task.state == "ask" then
				return true
			end
		end
		return false
	end
	local box = ui.ref()
	return ui.div {
		ref = box,
		w_full = true,
		h_full = true,
		parts.Moving {
			id = "theme-fleet",
			layer = true,
			shader = GROVE,
			w_full = true,
			h_full = true,
			params = function(): { any }
				return {
					ui.theme.get("text.primary"),
					ui.theme.get("zeron.hot.bg"),
					{ grown:get(), -1, 0, 1 },
					{ 0, 0, 0, if hot() then (box.width or 0) * 0.46 else 0 },
				}
			end,
			M.Drawn(function(c: any, w: number, h: number)
				local list = tasks()
				for i, task in list do
					local s = if w < 380 then 8 else 9
					stem(c, i - 1, w * 0.24 + (i - 3) * s * 0.9, h * 0.99, w * 0.46, h * M.fleet_at(i, #list), {
						s = s,
						every = 4,
						leaves = if task.state == "done" then 4 else 9,
						bend = 0.04,
						flowers = task.state == "ask",
					})
				end
			end),
		},
	}
end)

-- How far down the drawing the i-th of n tasks stands.
function M.fleet_at(i: number, n: number): number
	return if n <= 1 then 0.2 else 0.1 + (i - 1) * 0.74 / math.max(4, n - 1)
end

function M.fleet_label(i: number, n: number, w: number, h: number): { left: number, top: number, w: number }
	return { left = w * 0.6, top = h * M.fleet_at(i, n) - 23, w = w * 0.4 - 8 }
end

-- A flower for the question asked, opening and closing a little.
-- params: ink, hot; its largest reach, from the centre.
local BLOOM = ui.layer_shader([[
fn layer(input:LayerInput)->vec4<f32> {
 let at=vec2(input.size.x*.5,input.size.y*.47); let d=input.p-at;
 let open=.92+sin(input.time*1.8)*.08;
 let head=zgx_sample(at+d/open);
 let r=length(d);
 if head.a>.01 && head.r>.02 { return vec4(input.params[1].rgb,head.a*(.45+.55*head.g)); }
 let own=input.color;
 return vec4(input.params[0].rgb,own.a*.6*step(own.r,.02));
}
]], { fps = parts.FPS })

function M.Ask(): Node
	return parts.Moving {
		layer = true,
		shader = BLOOM,
		w = 96,
		h = 84,
		shrink = 0,
		params = function(): { any }
			return { ui.theme.get("text.primary"), ui.theme.get("zeron.hot.bg"), parts.ZERO, parts.ZERO }
		end,
		ui.canvas {
			w_full = true,
			h_full = true,
			draw = function(c: any, w: number, h: number)
				local text = { size = 10, font = "Geist Mono", align = "center", baseline = "middle", color = "" }
				local x0, y0, reach = w / 2, h * 0.47, h * 0.42
				text.color = parts.told(0, 0, 0)
				local y = y0 + 6
				while y < h do
					c:text("|", x0 + math.sin(y * 0.1) * 1.5, y, text)
					y += 8
				end
				for i = 0, 229 do
					local a, q = i * 2.39996, math.sqrt(i / 230)
					if q <= 0.5 + 0.5 * math.abs(math.cos(a * 2.5)) then
						text.color = parts.told(1, 1 - q, 0)
						c:text(if q < 0.3 then "o" elseif q < 0.7 then "*" else "+", x0 + math.cos(a) * q * reach, y0 + math.sin(a) * q * reach * 0.94, text)
					end
				end
			end,
		},
	}
end

function M.Call(talking: () -> number): Node
	return ui.div {
		w_full = true,
		h_full = true,
		M.Home {
			jobs = function(): number
				return if talking() > 0 then 2 else 0
			end,
			pointer = function(): any
				return nil
			end,
			top = function(): number
				return 0
			end,
			silent = true,
		},
	}
end

-- The branch along a conversation, a length of it for each message: it comes and goes at the same place, so that they join. It ends in a bud while the task works.
-- params: ink, hot; working.
local VINE = ui.shader([[
fn along(y:f32,h:f32,t:f32)->f32 {
 // Whole turns, so that it leaves a message the way it comes into the next.
 let n=max(1.,round(h/300.)); let s=sin(6.2831853*n*y/h);
 return 14.+s*min(1.,h/220.)*(4.6+sin(t*.8+y*.01)*1.1);
}
fn fill(input:FillInput)->vec4<f32> {
 let ink=input.params[0]; let hot=input.params[1]; let work=input.params[2].x;
 let t=input.time; let h=input.size.y; let end=h-work*14.;
 let rows=max(1.,round(h/9.8)); let pitch=h/rows;
 let at=(floor(input.p.y/pitch)+.5)*pitch;
 let x=along(at,h,t); let lean=clamp((along(at+4.,h,t)-along(at-4.,h,t))/8.,-.5,.5);
 let d=vec2(input.p.x-x-(input.p.y-at)*lean,input.p.y-at);
 let bar=clamp(.5-(length(vec2(d.x,max(abs(d.y)-pitch*.36,0.)))-.55)*input.scale,0.,1.);
 let wave=(t*130.)%(h+260.);
 var out=vec4(ink.rgb,bar*(.5+work*exp(-pow((at-wave)/34.,2.))*.5)*step(at,end));
 if work>.5 {
  let endx=along(end,h,t);
  for(var i=0;i<9;i++) {
   let g=f32(i)*2.4+t*.4; let r=sqrt(f32(i)/9.)*(6.+sin(t*2.)*1.6);
   let b=clamp(.5-(length(input.p-vec2(endx+cos(g)*r,end+sin(g)*r*.8))-1.2)*input.scale,0.,1.);
   if b>0. { out=vec4(hot.rgb,max(b*.95,out.a)); }
  }
 }
 return out;
}
]], { fps = parts.FPS })

function M.Along(working: () -> boolean): Node
	return ui.show(working, function(): Node
		return parts.Moving {
			class = "theme-along",
			shader = VINE,
			w = 48,
			h_full = true,
			params = { "$text.primary", "$zeron.hot.bg", { 1, 0, 0, 0 }, parts.ZERO },
		}
	end, function(): Node
		return ui.div {
			class = "theme-along",
			w = 48,
			h_full = true,
			pointer_events = "none",
			aria_hidden = true,
			bg_shader = VINE,
			shader_params = parts.inked { "$text.primary", "$zeron.hot.bg", parts.ZERO, parts.ZERO },
		}
	end)
end

-- Leaves at the end of a twig, beside a step.
function M.Knot(seed: number): Node
	return ui.canvas {
		w = 44,
		h = 24,
		pointer_events = "none",
		draw = function(c: any, _w: number, h: number)
			local text = { size = 13, font = "Geist Mono", align = "center", baseline = "middle", color = "$text.primary" }
			local y = h / 2
			c:text("-", 8, y, text)
			c:text("-", 15, y - 1, text)
			for i = 0, 10 do
				local a, d = parts.hash(i + seed * 13, 71) * 6.283, math.sqrt(parts.hash(i + seed * 13, 72)) * 8
				text.size = 11
				text.color = if parts.hash(i, 73) > 0.4 then "$text.primary" else "$text.secondary"
				c:text(({ "*", "&", "%", "o", "+" })[i % 5 + 1], 27 + math.cos(a) * d, y - 1 + math.sin(a) * d * 0.8, text)
			end
		end,
	}
end

function M.Preview(): Node
	return ui.div {
		w_full = true,
		h_full = true,
		parts.Moving {
			layer = true,
			shader = GROVE,
			w_full = true,
			h_full = true,
			params = function(): { any }
				return { "#e4efe4", "#ff9dc2", { 1.12, 2, 1.12, 0 }, parts.ZERO }
			end,
			M.Drawn(function(c: any, w: number, h: number)
				for i, tip in { { -0.2, 0.3 }, { 0.02, 0.12 }, { 0.22, 0.26 }, { -0.36, 0.52 }, { 0.38, 0.48 } } do
					stem(c, i - 1, w / 2 + (i - 3) * 3.6, h, w / 2 + tip[1] * math.min(w, 220), h * tip[2] + 4, { s = 4.4, every = 5, leaves = 7, bend = 0.12, flowers = i > 3 })
				end
			end),
		},
	}
end

return M
