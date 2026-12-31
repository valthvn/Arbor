-- Coppice: several stems from one stump, drawn in characters. A stem is a task; it flowers when it is the person's turn.

local parts = require("@self/parts")
local locale = require("@ds/locale")
local motion = require("@ds/motion")

local M = {}

M.id = "coppice"
M.name = "Coppice"
-- Of the page, which ends at its card's edge.
M.home_top = 472 / 851
M.ask_w = 96
M.gutter = 52
M.fleet_side = "left"

local function line(a: number): string
	return string.format("#c8ebcd%02x", math.floor(a * 255 + 0.5))
end

M.tokens = {
	["zeron.drawn"] = 1,
	["backdrop"] = "#080d0a9e",
	["font.sans"] = '"Figtree"',
	["font.mono"] = '"Geist Mono"',
	["zeron.hot.bg"] = "#ff9dc2",
	["zeron.hot.ink"] = "#2a0614",
	["zeron.hot.hover"] = "#e38eae",
	["zeron.hot.active"] = "#cc819d",
	["zeron.page.bg"] = "#0d1410",
	["zeron.page.edge"] = line(0.09),
	["zeron.edge.strong"] = line(0.18),
	["zeron.composer.solid"] = "#15201a",
	["zeron.composer.tint"] = "#15201a",
	["zeron.composer.focus"] = "#15201a",
	["zeron.composer.edge"] = line(0.09),
	["popover.bg"] = "#15201a",
	["zeron.menu.solid"] = "#15201a",
	["zeron.switch.track"] = line(0.18),
	["zeron.switch.knob"] = "#94a698",
	["zeron.secondary.bg"] = line(0.1),
	["zeron.secondary.hover"] = line(0.14),
	["zeron.secondary.active"] = line(0.18),
	["zeron.prose.bubble.bg"] = line(0.1),
	["zeron.selected.flat.bg"] = line(0.1),
	["zeron.rule"] = line(0.09),
	["zeron.status.input"] = "#ff9dc2",
	["zeron.status.dot.input"] = "#ff9dc2",
	["hover"] = line(0.06),
	["zeron.composer.radius"] = 16,
	["zeron.prose.bubble.radius"] = 12,
	["zeron.prose.code.inline"] = 12,
	["zeron.prose.code_wash"] = line(0.1),
	["zeron.composer.shadow"] = "0 24 60 -28 #000000",
	["zeron.composer.rest"] = "0 24 60 -28 #000000",
	["zeron.tone.success.wash"] = "#50be781c",
	["zeron.tone.danger.wash"] = "#eb645a1f",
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
  for(var i=0;i<5;i++) { let g=f32(i)*1.2566-1.57+sin(t*1.4+seed)*.2; a=max(a,spot(p,vec2(6.5)+vec2(cos(g),sin(g))*3.9,1.75,s)); }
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
	return parts.Mark(MARK, state, size, seed, true)
end

-- The drawing says, for each character: how far along its stem it is (red), whether it is a leaf and how light (green), and which stem, and whether it flowers (blue). This gives it its colour and its place.
-- params: ink, hot; how much has grown and is lit; pointer and its reach.
local function grove_shader(grown: string, light: string, falls: string, sway: string?): any
	local source = string.gsub([[
fn fallen(p:vec2<f32>,size:vec2<f32>,t:f32,origin:vec2<f32>,s:f32)->f32 {
 var a=0.;
 for(var i=0;i<8;i++) {
  let k=f32(i); let h=fract(sin(vec2(k*127.1+3.,k*311.7+9.))*43758.5453);
  let q=fract(h.x+t*.05);
  let at=vec2(origin.x-20.+h.y*60.+sin(t+k)*12.-q*40.,origin.y+q*(size.y-origin.y));
  let d=p-at;
  for(var j=0;j<3;j++) { let g=f32(j)*1.0472+1.5708; let w=vec2(cos(g),sin(g)); let x=clamp(dot(d,w),-2.3,2.3); a=max(a,clamp(.5-(length(d-w*x)-.45)*s,0.,1.)*sin(q*3.14)*.8); }
 }
 return a;
}
fn layer(input:LayerInput)->vec4<f32> {
 let ink=input.params[0]; let hot=input.params[1]; let how=input.params[2]; let at=input.params[3];
 let t=input.time; let p=input.p; let up=1.-p.y/input.size.y;
 var sway=(sin(t*.8+p.y*.012)*(1.5+up*6.)+sin(t*2.1+floor(p.y/9.)*1.7+floor(p.x/11.)*2.3)*.7*up)*SWAY;
 var q=vec2(p.x-floor(sway*input.scale+.5)/input.scale,p.y);
 var near=0.;
 if at.z>0. {
  let away=p-at.xy; let d=length(away);
  if d<at.z {
   near=1.-d/at.z;
   let fall=near*near*(3.-2.*near);
   q.y-=away.y/sqrt(d*d+144.)*fall*12.;
  }
 }
 let c=zgx_sample(q);
 var out=vec4(0.);
 if c.a>.004 {
  let u=c.r*1.1; let leaf=c.g; let b=c.b*31.; let flowers=b>15.5; let k=floor(select(b,b-16.,flowers)+.5);
   let grown=GROWN; let light=LIGHT;
  if grown>.01 && u<=grown {
   var a=select(.62,.3+(leaf-.25)/.75*.6,leaf>.2);
   let wave=(t*.32+k*.27)%1.5;
   if light>0. { a=min(1.,a+exp(-pow((u-wave)/.07,2.))*.9*light); }
   if grown-u<.05 && grown<1. { a=1.; }
   if leaf>.2 { a=max(a,min(1.,near*2.)); }
   out=vec4(select(ink.rgb,hot.rgb,flowers && leaf>.2),a*c.a);
  }
 }
 let falls=FALLS;
 if falls.x>0. {
  let f=fallen(p,input.size,t,falls,input.scale);
  out=vec4(mix(out.rgb,hot.rgb,step(.001,f)*max(f,step(out.a,f))),max(out.a,f));
 }
 return out;
}
]], "%u%u%u%u%u?", { GROWN = grown, LIGHT = light, FALLS = falls, SWAY = sway or "1." })
	return ui.layer_shader(source, { fps = parts.FPS })
end
-- how: grown, -, -, light running up the stems. The last of `at`: where petals fall from.
local GROVE = grove_shader("how.x", "select(how.w,0.,flowers)", "vec2(at.w,input.size.y*how.z)")
-- Still grove for completed stems: no sway, no traveling light wave, no falling petals.
local GROVE_STILL = grove_shader("how.x", "0.", "vec2(0.)", "0.")
-- how: how far each of the four shoots has come. The last of `at`: the light in them, once they are on their way.
local SHOOTS = grove_shader("how[u32(clamp(k-3.,0.,3.))]", "at.w", "select(vec2(0.),vec2(input.size.x*.5-.32*min(input.size.x,1000.),input.size.y*.36+14.),at.w>0. && how.x>.8)")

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

-- Fast at first, then ever slower: how all that grows here grows, and draws back.
local GROWTH, RETREAT, SLOWER = 3700, 1400, "out(5)"

-- Grows from the stump the first time it shows.
local function growing(): State<number>
	local grown = ui.use_state(if motion.reduced_now() then 1.12 else 0)
	if grown:peek() == 0 then
		anime.animate(grown, { value = 1.12, duration = GROWTH, ease = SLOWER })
	end
	return grown
end

-- Where the stems of a new chat end: the three that stand, then a shoot for each task being written.
local TIPS = { { -0.17, 0.2 }, { 0.03, 0.07 }, { 0.2, 0.16 }, { -0.32, 0.36 }, { 0.35, 0.34 }, { -0.09, 0.32 }, { 0.12, 0.4 } }
-- How far a shoot comes while its task is only written.
local WRITTEN = 0.62

M.Home = ui.component(function(props: any): Node
	local grown = growing()
	local shoots: { State<number> } = {}
	local wanted: { number } = {}
	for i = 1, #TIPS - 3 do
		shoots[i], wanted[i] = ui.use_state(0), 0
	end
	local function on_the_way(): boolean
		return props.silent == true or (props.sent ~= nil and props.sent())
	end
	ui.effect(function()
		local n, far = props.jobs(), if on_the_way() then 1.12 else WRITTEN
		for i, shoot in shoots do
			local want = if i <= n then far else 0
			if want ~= wanted[i] then
				wanted[i] = want
				if motion.reduced_now() then
					shoot:set(want)
				else
					anime.animate(shoot, { value = want, duration = if want > 0 then GROWTH else RETREAT, ease = SLOWER })
				end
			end
		end
	end)
	local function light(): number
		return if props.talking then math.clamp(props.talking(), 0, 1) elseif on_the_way() then 1 else 0
	end
	local function grove(id: string, first: number, last: number): Node
		local shoot = first > 3
		return parts.Moving {
			id = id,
			layer = true,
			shader = if shoot then SHOOTS else GROVE,
			w_full = true,
			h_full = true,
			params = function(): { any }
				local at = props.pointer()
				return {
					ui.theme.get("text.primary"),
					ui.theme.get("zeron.hot.bg"),
					if shoot
						then { shoots[1]:get(), shoots[2]:get(), shoots[3]:get(), shoots[4]:get() }
						else { grown:get(), 0, 0, if props.talking then light() else 0 },
					{ if at then at.x else 0, if at then at.y else 0, if at then 60 else 0, if shoot then light() else 0 },
				}
			end,
			parts.Drawn(function(c: any, w: number, h: number)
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
			for _, shoot in shoots do
				if shoot:get() > 0.01 then
					return true
				end
			end
			return false
		end, function(): Node
			return ui.div { absolute = true, left = 0, top = 0, right = 0, bottom = 0, grove("theme-shoots", 4, #TIPS) }
		end),
		if props.silent then nil else ui.text {
			function(): string
				return locale.s(if on_the_way() then "theme.on_it" else "theme.coppice.hello")
			end,
			id = "theme-hello",
			absolute = true,
			left = ui.raw(32, "the page's inset"),
			top = ui.raw(24, "the page's inset"),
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

-- Lead's tasks: a stem each, to the height of its name. Completed stems stand still; working and asking stems stay alive.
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
	local function active(): boolean
		for _, task in tasks() do
			if task.state == "work" or task.state == "ask" then
				return true
			end
		end
		return false
	end
	local box = ui.ref()
	local function draw_group(want_done: boolean): (c: any, w: number, h: number) -> ()
		return function(c: any, w: number, h: number)
			local list = tasks()
			local n = #list
			for i, task in list do
				local is_done = task.state == "done"
				if is_done == want_done then
					local s = if w < 380 then 8 else 9
					local spread = math.min(s * 0.9, (s * 4.0) / math.max(4, n - 1))
					local bx = w * 0.24 + (i - (n + 1) * 0.5) * spread
					stem(c, (i - 1) % 16, bx, h * 0.99, w * 0.46, h * M.fleet_at(i, n), {
						s = s,
						every = 4,
						leaves = if is_done then 4 else 9,
						bend = 0.04,
						flowers = task.state == "ask",
					})
				end
			end
		end
	end
	return ui.div {
		ref = box,
		w_full = true,
		h_full = true,
		relative = true,
		parts.Moving {
			id = "theme-fleet-done",
			layer = true,
			shader = GROVE_STILL,
			always_seen = true,
			absolute = true,
			left = 0,
			top = 0,
			right = 0,
			bottom = 0,
			runs = function(): boolean
				return false
			end,
			params = function(): { any }
				return {
					ui.theme.get("text.primary"),
					ui.theme.get("zeron.hot.bg"),
					{ grown:get(), 0, 0, 0 },
					parts.ZERO,
				}
			end,
			parts.Drawn(draw_group(true)),
		},
		parts.Moving {
			id = "theme-fleet",
			layer = true,
			shader = GROVE,
			always_seen = true,
			absolute = true,
			left = 0,
			top = 0,
			right = 0,
			bottom = 0,
			runs = active,
			params = function(): { any }
				return {
					ui.theme.get("text.primary"),
					ui.theme.get("zeron.hot.bg"),
					{ grown:get(), 0, 0.1, 1 },
					{ 0, 0, 0, if hot() then (box.width or 0) * 0.46 else 0 },
				}
			end,
			parts.Drawn(draw_group(false)),
		},
	}
end)

-- How far down the drawing the i-th of n tasks stands.
function M.fleet_at(i: number, n: number): number
	if n <= 1 then
		return 0.2
	elseif n <= 5 then
		return 0.1 + (i - 1) * 0.74 / math.max(4, n - 1)
	end
	return 0.07 + (i - 1) * 0.82 / (n - 1)
end

function M.fleet_label(i: number, n: number, w: number, h: number): { left: number, top: number, w: number }
	return { left = w * 0.6, top = h * M.fleet_at(i, n) - 23, w = w * 0.4 - 8 }
end

-- A flower for the question asked: half open while it waits, all open once allowed, shut when refused.
M.Ask = ui.component(function(props: { answer: (() -> string?)? }): Node
	local still = motion.reduced_now()
	local open = ui.use_state(if still then 0.56 else 0)
	local now = ui.use_state(6.4)
	local function answer(): string?
		return if props.answer then props.answer() else nil
	end
	ui.effect(function()
		local said = answer()
		local want = if said == "allow" then 1 elseif said == "refuse" then 0.16 else 0.56
		if motion.reduced_now() then
			open:set(want)
		else
			anime.animate(open, { value = want, duration = 2400, ease = "out(5)" })
		end
	end)
	ui.every(40, function()
		if ui.window.active:peek() ~= false and not motion.reduced_now() then
			now:set(now:peek() + 0.04 * (if motion.calm:peek() then motion.CALM else 1))
		end
	end)
	return ui.canvas {
		w = 104,
		h = 92,
		shrink = 0,
		aria_hidden = true,
		pointer_events = "none",
		draw = function(c: any, w: number, h: number)
			local t, said = now:get(), answer()
			local o = open:get() + (if said == nil then math.sin(t * 1.8) * 0.05 else 0)
			local ink, hot = ui.theme.get("text.primary") :: string, ui.theme.get("zeron.hot.bg") :: string
			local text = { size = 10, font = "Geist Mono", align = "center", baseline = "middle", color = "" }
			local x0, y0, reach = w / 2, h * 0.47, math.min(w, h) * 0.5 * o
			local function put(ch: string, x: number, y: number, color: string, light: number)
				text.color = string.format("%s%02x", string.sub(color, 1, 7), math.clamp(math.floor(light * 255 + 0.5), 0, 255))
				c:text(ch, x, y, text)
			end
			local y = y0 + 4
			while y < h do
				put("|", x0 + math.sin(y * 0.1) * 1.5, y, ink, 0.6)
				y += 8
			end
			for i = 0, 229 do
				local a, q = i * 2.39996, math.sqrt(i / 230)
				if q <= 0.5 + 0.5 * math.abs(math.cos(a * 2.5 + t * 0.12)) then
					put(
						if q < 0.3 then "o" elseif q < 0.7 then "*" else "+",
						x0 + math.cos(a) * q * reach,
						y0 + math.sin(a) * q * reach * 0.94,
						if said == nil or q < 0.3 then hot else ink,
						if said == "refuse" then 0.5 else 0.5 + 0.5 * (1 - q)
					)
				end
			end
		end,
	}
end)

-- Grass that grows with the voice: the taller, the louder. Its tips flower when it is loud.
-- params: ink, hot; how loud it is, from 0 to 1.
local GRASS = ui.shader([[
fn fill(input:FillInput)->vec4<f32> {
 let ink=input.params[0]; let hot=input.params[1]; let loud=input.params[2].x; let t=input.time;
 let n=floor(input.size.x/6.4); let m=floor(input.size.y/7.);
 let mine=floor(input.p.x/6.4); let j=floor((input.size.y-input.p.y)/7.); var out=vec4(0.);
 // A blade leans over its neighbours as it grows.
 for(var b=-1;b<=1;b++) {
 let i=mine+f32(b); if i<0. || i>=n { continue; }
 let u=i/n*2.-1.;
 let v=abs(sin(t*3.3+i*.31)*cos(t*1.7-i*.17))*(1.-u*u*.8)*loud;
 let k=1.+round(v*(m-1.));
 if j>=k { continue; }
 let top=j>=k-1.;
 let at=vec2((i+.5)*6.4+sin(t*2.+i*.4)*j*.7,input.size.y-3.5-j*7.);
 let d=input.p-at; var a=0.;
 if top && k>1.5 {
  for(var q=0;q<3;q++) { let g=f32(q)*1.0472; let w=vec2(cos(g),sin(g)); let x=clamp(dot(d,w),-2.1,2.1); a=max(a,clamp(.5-(length(d-w*x)-.4)*input.scale,0.,1.)); }
 } else if top { a=clamp(.5-(length(d-vec2(0.,1.5))-.75)*input.scale,0.,1.); }
 else { a=clamp(.5-(length(vec2(d.x,max(abs(d.y)-2.4,0.)))-.5)*input.scale,0.,1.); }
 let lit=select(ink.rgb,hot.rgb,top && v>.6);
 let c=vec4(lit,a*min(1.,.4+v*.6)); if c.a>out.a { out=c; }
 }
 return out;
}
]], { fps = parts.FPS })

function M.Voice(loud: () -> number, h: number): Node
	return parts.Moving {
		shader = GRASS,
		always_seen = true,
		w_full = true,
		h = h,
		shrink = 0,
		runs = function(): boolean
			return loud() > 0.001
		end,
		params = function(): { any }
			return { "$text.primary", "$zeron.hot.bg", { math.clamp(loud(), 0, 1), 0, 0, 0 }, parts.ZERO }
		end,
	}
end

-- A branch that stirs. The drawing says how light each character is (green), and whether it is in the theme's colour (red).
local STIR = ui.layer_shader([[
fn layer(input:LayerInput)->vec4<f32> {
 let dy=floor((sin(input.time*.8+input.p.x*.02)*1.2)*input.scale+.5)/input.scale;
 let c=zgx_sample(vec2(input.p.x,input.p.y-dy));
 return vec4(select(input.params[0].rgb,input.params[1].rgb,c.r>.5),c.a*c.g);
}
]], { fps = parts.FPS })

local HOURS = 24

-- A bot's day on a branch: a leaf for each hour it looked, a flower where it found something, a bud for each still to come.
M.Day = ui.component(function(props: { hours: () -> { string? }, tall: boolean? }): Node
	return parts.Moving {
		layer = true,
		shader = STIR,
		w_full = true,
		h = if props.tall then 60 else 76,
		params = function(): { any }
			return { ui.theme.get("text.primary"), ui.theme.get("zeron.hot.bg"), parts.ZERO, parts.ZERO }
		end,
		parts.Drawn(function(c: any, w: number, h: number)
			local hours = props.hours()
			local text = { size = 11, font = "Geist Mono", align = "center", baseline = "middle", color = "" }
			local function put(ch: string, x: number, y: number, light: number, hot: boolean?)
				text.color = parts.told(if hot then 1 else 0, light, 0)
				c:text(ch, x, y, text)
			end
			local function at(i: number): number
				return 11 + i * (w - 22) / (HOURS - 1)
			end
			local function branch(x: number): number
				return h * (if props.tall then 0.72 else 0.62) + math.sin(x * 0.03) * (if props.tall then 4 else 5)
			end
			local reach, few = -1, 0
			for i = 0, HOURS - 1 do
				local is = hours[i + 1]
				if is and is ~= "" then
					few += 1
				end
				if is == "looked" or is == "found" then
					reach = i
				end
			end
			local now = at(reach) + 6
			local x = 4
			while x < w - 4 do
				local grown = (props.tall and few > 0) or x < now
				local alpha = if props.tall and few == 0 then 0.3 elseif grown then 0.65 else 0.25
				put(if not grown then "." elseif math.cos(x * 0.03) > 0.4 then "~" else "-", x, branch(x), alpha)
				x += 6.2
			end
			for i = 0, HOURS - 1 do
				local is = hours[i + 1]
				local cx, cy = at(i), branch(at(i))
				if is == "coming" and not props.tall then
					put("o", cx, cy, 0.5)
				elseif is == "looked" or is == "found" then
					-- One hour alone flowers: it is the whole day.
					local hot = is == "found" or (props.tall == true and few <= 2)
					local up = if props.tall or hot or i % 2 == 1 then -1 else 1
					local tall = if hot then (if props.tall then 17 else 20) elseif props.tall then 9 + i % 2 * 5 else 9
					local d = 6
					while d < tall do
						put("|", cx, cy + up * d, 0.6)
						d += 7
					end
					local n, r0 = if hot then 24 else 6, if hot then 10.5 else 5.4
					for j = 0, n - 1 do
						local a, r = j * 2.4 + i, math.sqrt(j / n) * r0
						put(({ "*", "o", "+", "&", "%" })[j % 5 + 1], cx + math.cos(a) * r, cy + up * (tall + 5) + math.sin(a) * r * 0.85, if hot then 0.95 - j / n * 0.35 else 0.45 + parts.hash(j + i * 9, 81) * 0.5, hot)
					end
				end
			end
		end),
	}
end)

-- A new bot: one stem that grows as it is described. `full`: how far, from 0 to 1.
M.Seed = ui.component(function(props: { full: () -> number }): Node
	local box = ui.ref()
	local grown = ui.use_state(if motion.reduced_now() then 0.3 + 0.82 * props.full() else 0)
	ui.effect(function()
		local to = 0.3 + 0.82 * props.full()
		if motion.reduced_now() then
			grown:set(to)
		else
			anime.animate(grown, { value = to, duration = GROWTH, ease = SLOWER })
		end
	end)
	return parts.Moving {
		layer = true,
		shader = GROVE,
		w_full = true,
		h = 200,
		ref = box,
		params = function(): { any }
			return { ui.theme.get("text.primary"), ui.theme.get("zeron.hot.bg"), { grown:get(), 0, 0.3, 0 }, { 0, 0, 0, if grown:get() > 0.8 then (box.width or 0) / 2 else 0 } }
		end,
		parts.Drawn(function(c: any, w: number, h: number)
			stem(c, 0, w / 2, h - 1, w / 2, h * 0.3, { s = 7, every = 5, leaves = 9, bend = 0.04, flowers = true })
		end),
	}
end)

-- The sign of a bot: a hedge clipped round, in dots, its own by their sizes.
function M.Bot(size: number, seed: number?): Node
	local dots = {}
	local s = 24 / 7
	for y = 0, 6 do
		for x = 0, 6 do
			if (x - 3) ^ 2 + (y - 3) ^ 2 <= 10.5 then
				-- Large and small by turns, never two alike side by side.
				table.insert(dots, { (x + 0.5) * s, (y + 0.5) * s, (0.29 + 0.135 * math.sin(#dots * 2.4 + (seed or 0) * 3)) * s })
			end
		end
	end
	return parts.Logo(dots, size)
end

function M.Call(talking: () -> number): Node
	return ui.div {
		w_full = true,
		h_full = true,
		M.Home {
			jobs = function(): number
				return #TIPS - 3
			end,
			pointer = function(): any
				return nil
			end,
			top = function(): number
				return 0
			end,
			talking = talking,
			silent = true,
		},
	}
end

-- The branch along a conversation, a length of it for each message, that goes on from the one before. It ends in a bud while the task works.
-- params: ink, hot; working, how far down the conversation it begins.
local VINE = ui.shader([[
fn along(y:f32,t:f32,work:f32)->f32 { return 14.+sin(y*.021+1.)*5.+sin(t*.8+y*.01)*1.2*work; }
fn fill(input:FillInput)->vec4<f32> {
 let ink=input.params[0]; let hot=input.params[1]; let work=input.params[2].x; let start=input.params[2].y; let upto=input.params[2].z-start;
 let t=input.time; let h=input.size.y; let end=h-work*8.;
 let rows=max(1.,round(h/9.8)); let pitch=h/rows; let here=floor(input.p.y/pitch);
 var bar=0.;
 // A character a row, longer than the row: upright, or leaning once the branch turns.
 for(var i=-1;i<=1;i++) {
  let at=(here+f32(i)+.5)*pitch;
  let slope=(sin((at+start+4.)*.021+1.)*5.-sin((at+start-4.)*.021+1.)*5.)/8.;
  let lean=select(0.,sign(slope)*.36,abs(slope)>.05);
  let d=vec2(input.p.x-along(at+start,t,work)-(input.p.y-at)*lean,input.p.y-at);
  bar=max(bar,clamp(.5-(length(vec2(d.x,max(abs(d.y)-7.,0.)))-.5)*input.scale,0.,1.));
 }
 let at=(here+.5)*pitch;
 let wave=(t*130.)%(h+260.);
 var out=vec4(ink.rgb,bar*(.5+work*exp(-pow((at-wave)/34.,2.))*.5)*step(at,min(end,upto)));
 if work>.5 && upto>0. {
  let foot=min(end,upto); let endx=along(foot+start,t,work);
  for(var i=0;i<9;i++) {
   let g=f32(i)*2.4+t*.4; let r=sqrt(f32(i)/9.)*(6.+sin(t*2.)*1.6);
   let d=input.p-vec2(endx+cos(g)*r,foot+sin(g)*r*.8); var b=0.;
   // * o + by turns.
   if i%3==1 { b=clamp(.5-(abs(length(d)-2.2)-.5)*input.scale,0.,1.); }
   else { for(var j=0;j<3;j++) { if i%3==2 && j==2 { break; } let e=f32(j)*select(1.0472,1.5708,i%3==2)+select(1.5708,0.,i%3==2); let u=vec2(cos(e),sin(e)); let x=clamp(dot(d,u),-2.5,2.5); b=max(b,clamp(.5-(length(d-u*x)-.45)*input.scale,0.,1.)); } }
   if b>0. { out=vec4(hot.rgb,max(b*.95,out.a)); }
  }
 }
 return out;
}
]], { fps = parts.FPS })

function M.Along(working: () -> boolean, from: () -> number, upto: () -> number): Node
	-- One clock for every message, so that their branches join.
	return parts.Moving {
		class = "theme-along",
		shader = VINE,
		w = 48,
		h_full = true,
		phase = (ui.now() / 1000) % 600,
		runs = working,
		params = function(): { any }
			return { "$text.primary", "$zeron.hot.bg", { if working() then 1 else 0, from(), upto(), 0 }, parts.ZERO }
		end,
	}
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
			text.color = string.format("%s%02x", string.sub(ui.theme.get("text.primary") :: string, 1, 7), 178)
			c:text("-", 8, y, text)
			c:text("-", 15, y - 1, text)
			for i = 0, 10 do
				local a, d = parts.hash(i + seed * 13, 71) * 6.283, math.sqrt(parts.hash(i + seed * 13, 72)) * 8
				text.color = string.format("%s%02x", string.sub(ui.theme.get("text.primary") :: string, 1, 7), math.floor((0.4 + parts.hash(i, 73) * 0.6) * 255))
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
				return { "#e4efe4", "#ff9dc2", { 1.12, 0, 0, 0 }, parts.ZERO }
			end,
			parts.Drawn(function(c: any, w: number, h: number)
				for i = 1, 3 do
					local tip = TIPS[i]
					stem(c, i - 1, w / 2 + (i - 3) * 4.5, h - 2, w / 2 + tip[1] * w, h * (tip[2] + 0.24) + 14, { s = 5, every = 5, leaves = 17, bend = 0.12, flowers = false })
				end
			end),
		},
	}
end

-- One effort higher, one stem taller; the chosen level blooms.
M.Effort = ui.component(function(props: { count: () -> number, active: () -> number }): Node
	local now = ui.use_state(6.4)
	ui.every(50, function()
		if ui.window.active:peek() ~= false and not motion.reduced_now() then
			now:set(now:peek() + 0.05 * (if motion.calm:peek() then motion.CALM else 1))
		end
	end)
	local blooms = { "*", "o", "+", "&" }
	return ui.canvas {
		w_full = true,
		h = ui.raw(29, "effort stems canvas height"),
		aria_hidden = true,
		pointer_events = "none",
		draw = function(c: any, w: number, h: number)
			local t = now:get()
			local n = math.max(1, props.count())
			local active = props.active()
			local ink = string.sub(ui.theme.get("text.primary") :: string, 1, 7)
			local hot = string.sub(ui.theme.get("zeron.hot.bg") :: string, 1, 7)
			local text = { size = 8.5, font = "Geist Mono", align = "center", baseline = "middle", color = "" }
			local function put(ch: string, x: number, y: number, col: string, a: number)
				text.color = string.format("%s%02x", col, math.clamp(math.floor(a * 255 + 0.5), 0, 255))
				c:text(ch, x, y, text)
			end
			local base = h - 3
			local gx = 5
			while gx < w do
				put(if math.cos(gx * 0.05) > 0.3 then "~" else "-", gx, base + math.sin(gx * 0.05), ink, 0.3)
				gx += 5.2
			end
			for i = 0, n - 1 do
				local frac = if n > 1 then i / (n - 1) else 0.5
				local v = if active < 0 then 0 elseif i == active then 1 elseif i < active then 0.82 else 0.34
				local x0 = (i + 0.5) * w / n
				local L = (5 + frac * 14.4) * (if active < 0 then v else 1)
				local function sway(d: number): number
					return math.sin(t * 0.9 + i) * d * 0.035
				end
				local a = if active < 0 then v else math.min(0.9, v + 0.08)
				local d = 4
				while d < L do
					local sx = x0 + sway(d)
					put("|", sx, base - d, ink, a)
					if d > 6 and math.floor((d - 4) / 4.5) % 2 == 1 then
						put("\\", sx - 4, base - d, ink, a * 0.7)
						put("/", sx + 4, base - d, ink, a * 0.7)
					end
					d += 4.5
				end
				local ty = base - L - 1
				local tx = x0 + sway(L)
				if i ~= active then
					if active >= 0 then
						put("o", tx, ty, ink, a)
					end
				else
					local petals = 7 + math.floor(frac * 8)
					local radius = 3.4 + frac * 2.0
					for j = 0, petals - 1 do
						local q = j * 2.4 + t * 0.12
						local r = math.sqrt(j / petals) * radius * v
						put(blooms[(j % 4) + 1], tx + math.cos(q) * r, ty + math.sin(q) * r * 0.85, hot, 0.95 - j / 40)
					end
				end
			end
		end,
	}
end)

return M
