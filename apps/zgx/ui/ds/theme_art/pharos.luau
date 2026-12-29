-- Pharos: a lighthouse in characters over a sea of dots. A task is a boat; the light turns to the ones that wait for the person.

local parts = require("@self/parts")
local motion = require("@ds/motion")

local M = {}

M.id = "pharos"
M.name = "Pharos"
M.home_top = 0.59 + 7 / 851
M.ask_w = 210
M.gutter = 0
M.fleet_side = "top"

local function line(a: number): string
	return string.format("#aac3ff%02x", math.floor(a * 255 + 0.5))
end

M.tokens = {
	["zeron.drawn"] = 1,
	["backdrop"] = "#080c149e",
	["font.sans"] = '"Hanken Grotesk"',
	["font.mono"] = '"Geist Mono"',
	["zeron.hot.bg"] = "#ffcf70",
	["zeron.hot.ink"] = "#1d1200",
	["zeron.page.bg"] = "#0a1020",
	["zeron.page.edge"] = line(0.1),
	["zeron.edge.strong"] = line(0.18),
	["zeron.composer.solid"] = "#121a2d",
	["zeron.composer.tint"] = "#121a2d",
	["zeron.composer.edge"] = line(0.1),
	["zeron.composer.radius"] = 16,
	["zeron.prose.bubble.bg"] = line(0.12),
	["zeron.prose.bubble.radius"] = 12,
	["zeron.prose.code.inline"] = 12,
	["zeron.prose.code_wash"] = line(0.1),
	["zeron.selected.flat.bg"] = line(0.12),
	["zeron.rule"] = line(0.1),
	["zeron.status.input"] = "#ffcf70",
	["zeron.status.dot.input"] = "#ffcf70",
	["hover"] = line(0.07),
	["zeron.composer.shadow"] = "0 24 60 -28 #000000",
	["zeron.composer.rest"] = "0 24 60 -28 #000000",
	["zeron.tone.success.wash"] = "#50be781c",
	["zeron.tone.danger.wash"] = "#eb645a1f",
}

local LOGO = {
	{ 6, 5, 1.7, 1 }, { 6, 8.6, 1.25 }, { 6, 11.8, 1.25 }, { 6, 15, 1.25 }, { 6, 18.2, 1.25 }, { 3.2, 21.4, 1.25 }, { 6, 21.4, 1.25 }, { 8.8, 21.4, 1.25 },
	{ 9.6, 5, 1.35, 1 }, { 13.2, 6.3, 1.25, 1 }, { 13.2, 3.6, 1.25, 1 }, { 16.8, 7.7, 1.15, 1 }, { 16.8, 2.3, 1.15, 1 }, { 20.4, 9.1, 1.05, 1 }, { 20.4, 0.9, 1.05, 1 },
}

function M.Logo(size: number): Node
	return parts.Logo(LOGO, size)
end

-- A light and the dots about it: they turn while the task works, and all shine when it waits.
local MARK = ui.shader([[
fn fill(input:FillInput)->vec4<f32> {
 let ink=input.params[0]; let state=input.params[1].x; let seed=input.params[1].y;
 let w=input.size.x; let p=input.p-input.size*.5; let t=input.time;
 let own=select(select(.35+.65*pow(max(0.,sin(t*2.2+seed)),3.),.5,state<.5),1.,state>1.5);
 var a=clamp(.5-(length(p)-w*.17)*input.scale,0.,1.)*own;
 if state>.5 {
  for(var i=0;i<8;i++) {
   let g=f32(i)/8.*6.2831853+select(t*.7+seed,0.,state>1.5);
   let shine=select((.5+.5*sin(g+t))*.8,.75,state>1.5);
   a=max(a,clamp(.5-(length(p-vec2(cos(g),sin(g))*w*.4)-w*.065)*input.scale,0.,1.)*own*shine);
  }
 }
 return vec4(ink.rgb,ink.a*a);
}
]], { fps = 12 })

function M.Mark(state: parts.State, size: number, seed: number?): Node
	return parts.Mark(MARK, state, size, seed)
end

-- The coast: the sea in dots, the tower, its rock and the stars in characters, and the light going round.
-- params: ink; hot; where the tower stands, the sea's edge, the tower's top, how wide a character; the way the light looks (-10: round and round), how fast, whether there are stars, beacon rings (Call).
local COAST = ui.shader([[
fn ph_hash(p:vec2<f32>)->f32 { return fract(sin(dot(p,vec2(127.1,311.7)))*43758.5453); }
// Five by seven, for: . : - = + * # % @ | ^
fn ph_glyph(n:i32,c:vec2<i32>)->f32 {
 if c.x<0 || c.x>4 || c.y<0 || c.y>6 { return 0.; }
 let x=c.x; let y=c.y; var on=false;
 switch n {
  case 0: { on=y>=5 && x>=2 && x<=2; }
  case 1: { on=x==2 && (y==2 || y==5); }
  case 2: { on=y==3; }
  case 3: { on=y==2 || y==4; }
  case 4: { on=(y==3) || (x==2 && y>=1 && y<=5); }
  case 5: { on=(x==2 && y>=1 && y<=5) || (abs(x-2)==abs(y-3) && abs(x-2)<=2 && abs(y-3)<=2); }
  case 6: { on=x==1 || x==3 || y==2 || y==4; }
  case 7: { on=(x+y==5) || (x<=1 && y<=1) || (x>=3 && y>=5); }
  case 8: { on=(y==0 && x>0 && x<4) || (y==6 && x>0) || (x==0 && y>0 && y<6) || (x==4 && y>0 && y<5) || (x>=2 && y>=2 && y<=4); }
  case 9: { on=x==2; }
  case 10: { on=(y==0 && x==2) || (y==1 && (x==1 || x==3)); }
  default: { on=false; }
 }
 return select(0.,1.,on);
}
fn ph_char(n:i32,p:vec2<f32>,at:vec2<f32>,cw:f32)->f32 {
 let u=cw*.17; let q=(p-at)/u+vec2(2.5,3.5);
 return ph_glyph(n,vec2<i32>(floor(q)));
}
fn fill(input:FillInput)->vec4<f32> {
 let ink=input.params[0]; let hot=input.params[1]; let place=input.params[2]; let light=input.params[3];
 let w=input.size.x; let h=input.size.y; let p=input.p; let t=input.time;
 let lx=place.x*w; let hy=place.y*h; let top=place.z*h; let cw=place.w; let ch=cw*1.55; let tall=hy-top; let ly=top+ch*1.5;
 let A=select(light.x,2.6+t*light.y,light.x<-5.);
 let dir=vec2(cos(A),sin(A)*.16+select(.12,0.,light.x<-5.)); let ul=max(length(dir),.01);
 let stands=lx>=0.;
 var out=vec4(0.);
 // The sea: rows of dots, closer far away, lit where the light falls.
 if p.y>hy-8. {
  let deep=max(5.,round((h-hy)/select(10.5,9.,w<520.))); let gap=select(9.5,7.,w<520.);
  let near_row=pow(clamp((p.y-hy)/(h-hy),0.,1.),.8)*deep-.6;
  for(var i=-1;i<=2;i++) {
   let r=floor(near_row)+f32(i); if r<0. || r>=deep { continue; }
   let q=(r+.6)/deep; let y0=hy+(h-hy)*pow(q,1.25); let off=(r%2.)*.5;
   let x=(round(p.x/gap-off)+off)*gap;
   let wv=sin(x*.021/(.5+q)+t*.9+r*.7)*.5+sin(x*.009-t*.5+r*1.3)*.5;
   let y=y0-wv*(1.5+q*5.);
   var d=atan2(((y-hy)/(h-hy)-.12)*.9,(x-lx)/w*2.)-A; d=abs(d-6.2831853*round(d/6.2831853));
   let lit=select(0.,exp(-pow(d/(.13+q*.05),2.))*exp(-abs(x-lx)/w*.9),stands);
   let a=min(1.,.1+(wv+1.)*.13+q*.08+lit*.85)*clamp(.5-(length(p-vec2(x,y))-(.7+(wv+1.)*.35+q*.5+lit*.8))*input.scale,0.,1.);
   if a>out.a { out=vec4(select(ink.rgb,hot.rgb,lit>.28),a); }
  }
 }
 if !stands { return out; }
 // Optional beacon rings around the lantern (Call mode).
 if light.w>.05 {
  let dist=length(p-vec2(lx,ly));
  for(var ri=0;ri<3;ri++) {
   let ph=fract(t*.42+f32(ri)/3.);
   let rr=22.+ph*min(w,h)*.38;
   let ring=clamp(.5-(abs(dist-rr)-.75)*input.scale,0.,1.)*(1.-ph)*light.w*.55;
   if ring>out.a { out=vec4(hot.rgb,ring); }
  }
 }
 // The light itself, thinning as it goes.
 if p.y<hy-2. {
  let row=floor(p.y/ch); let shift=(row%2.)*cw*.5; let at=vec2((floor((p.x-shift)/(cw*1.5))+.5)*cw*1.5+shift,(row+.5)*ch);
  let e=at-vec2(lx,ly); let al=dot(e,dir)/ul; let reach=w*(.25+.75*abs(dir.x)); let wide=cw*.8+al*.085; let pr=abs(e.x*dir.y-e.y*dir.x)/ul;
  if al>cw*2. && al<reach && pr<wide {
   let I=(1.-pr/wide)*(1.-al/reach)*(.25+.75*abs(dir.x));
   let a=min(.85,I*1.15)*ph_char(select(select(select(0,1,I>.15),2,I>.32),3,I>.55),p,at,cw);
   if I>.05 && a>0. { out=vec4(hot.rgb,a); }
  }
  if light.z>.5 {
   let k=floor(p/46.); let e2=vec2(ph_hash(k),ph_hash(k+vec2(7.,3.)));
   let s=(k+.15+e2*.7)*46.;
   if e2.x>.35 && abs(s.x-lx)>cw*8. {
    let a=(.12+.3*max(0.,sin(t*(.4+e2.y)+k.x*3.+k.y)))*ph_char(select(0,4,e2.y>.86),p,s,cw);
    if a>out.a { out=vec4(ink.rgb,a); }
   }
  }
 }
 // The tower, a cylinder shaded in characters, and the rock under it.
 let rows=round(tall/ch); let r=round((p.y-top)/ch); let i=round((p.x-lx)/cw); let at=vec2(lx+i*cw,top+r*ch);
 if r>=0. && r<=rows {
  let q=r/rows; let head=q<.17;
  var half=select(1.9+(q-.17)*3.,select(select(select(3.2,2.,q<.13),1.6,q<.055),.6,r<.5),head);
  let n=round(half*select(1.,1.25,tall>220.));
  if abs(i)<=n {
   let u=i/(n+.6); let lamp=q>.055 && q<.13; let band=!head && u32(floor((q-.17)*6.))%2u==1u;
   let shade=max(.08,sqrt(max(0.,1.-u*u))*.55-u*.45*select(-1.,1.,dir.x<0.)*.7+.12)*select(1.,.5,band);
   var g=clamp(i32(round(shade*9.))-1,0,8);
   if head { g=select(3,9,r<.5); }
   if lamp { g=select(6,8,i==0.); }
   let a=ph_char(g,p,at,cw)*select(min(1.,.3+shade*.8),.75+.25*max(max(0.,sin(A)),abs(dir.x)),lamp);
   return vec4(select(ink.rgb,hot.rgb,lamp),a);
  }
 }
 let rr=round((p.y-hy)/(ch*.8)); let ledge=round(6.+tall/40.)+rr*2.;
 if rr>=0. && rr<max(2.,ceil(tall/120.)) && abs(i)<=ledge {
  let k=ph_hash(vec2(i+90.,rr*3.+5.));
  if abs(i)<=ledge*(.75+k*.25) {
   let kind=i32(floor(k*5.));
   let g=select(select(select(select(7,6,kind==3),10,kind==2),1,kind==1),0,kind==0);
   return vec4(ink.rgb,(.25+k*.4)*ph_char(g,p,vec2(lx+i*cw,hy+rr*ch*.8),cw));
  }
 }
 return out;
}
]], { fps = parts.FPS })

type CoastProps = {
	-- Across, the sea's edge and the tower's top, in the box's widths and heights, and a character's width in points.
	at: { number },
	aim: (() -> number)?,
	speed: (() -> number)?,
	stars: boolean?,
	rings: (() -> number)?,
	ink: string?,
	hot: string?,
	id: string?,
}

local function Coast(props: CoastProps): Node
	return parts.Moving {
		id = props.id,
		shader = COAST,
		w_full = true,
		h_full = true,
		params = function(): { any }
			return {
				props.ink or "$text.primary",
				props.hot or "$zeron.hot.bg",
				props.at,
				{
					if props.aim then props.aim() else -10,
					if props.speed then props.speed() else 0.72,
					if props.stars then 1 else 0,
					if props.rings then props.rings() else 0,
				},
			}
		end,
	}
end

local BOAT = { "  |\\   ", "  |_\\  ", "\\_____/" }

-- A boat, on the water it covers. `size`: a character's width.
local function Boat(size: number, hot: boolean, more: { [string]: any }): Node
	local w, h = size * 8, size * 4.6
	local box: { [any]: any } = {
		w = w,
		h = h,
		absolute = true,
		bg = "$zeron.page.bg",
		pointer_events = "none",
		ui.canvas {
			w_full = true,
			h_full = true,
			draw = function(c: any)
				local text = { size = size * 1.62, font = "Geist Mono", align = "center", baseline = "middle", color = if hot then "$zeron.hot.bg" else "$text.primary" }
				for r, row in BOAT do
					for i = 1, #row do
						local ch = string.sub(row, i, i)
						if ch ~= " " then
							c:text(ch, w / 2 + (i - 4) * size, h / 2 + (r - 2) * size * 1.35, text)
						end
					end
				end
			end,
		},
	}
	for k, v in more do
		box[k] = v
	end
	return ui.div(box)
end

M.Home = ui.component(function(props: any): Node
	local size = ui.use_state({ w = 0, h = 0 })
	local boats: { Node } = {}
	for i = 1, 4 do
		table.insert(boats, ui.show(function(): boolean
			return props.jobs() >= i
		end, function(): Node
			-- They set out as they are written, away from the tower.
			local out = ui.use_state(0)
			anime.animate(out, { value = 1, duration = 1400, ease = "out(3)" })
			return Boat(8, true, {
				left = function(): number
					local w = size:get().w
					return w * 0.8 - out:get() * w * (i * 0.17 - 0.06) - 32
				end,
				top = function(): number
					-- On the open water under the box to write in.
					return math.min(size:get().h - 60, props.top() + 190 + (i % 2) * 42)
				end,
			})
		end))
	end
	return ui.div {
		id = "theme-home",
		w_full = true,
		h_full = true,
		relative = true,
		on_resize = function(now: { w: number, h: number })
			size:set(now)
		end,
		Coast {
			at = { 0.86, 0.5, 0.1, 8 },
			stars = true,
			speed = function(): number
				return if props.jobs() > 0 then 1.35 else 0.72
			end,
		},
		-- Keep the sea clear around the composer and the suggestions under it (matching the mockup's quiet well).
		ui.row {
			absolute = true,
			left = 0,
			right = 0,
			top = function(): number
				return ui.raw(math.max(0, props.top() - 8), "padded clear zone around composer and suggestions")
			end,
			justify = "center",
			pointer_events = "none",
			ui.div {
				w = ui.raw(676, "660 composer + 8px clear margin on each side"),
				h = ui.raw(252, "composer + 3 suggestion lines with quiet sea margin"),
				rounded = "$radius.xl",
				bg = "$zeron.page.bg",
			},
		},
		ui.div { absolute = true, left = 0, top = 0, right = 0, bottom = 0, table.unpack(boats) },
		ui.row {
			absolute = true,
			left = 0,
			right = 0,
			top = function(): number
				return ui.raw(math.max(0, props.top() - 66), "over the box to write in")
			end,
			justify = "center",
			ui.text {
				ui.t("theme.pharos.hello"),
				id = "theme-hello",
				px = "$space.4",
				py = "$space.1",
				bg = "$zeron.page.bg",
				rounded = "$radius.lg",
				text_size = ui.raw(32, "the page's one large line"),
				line_height = 40,
				weight = "$font.weight.semibold",
				letter_spacing = -0.8,
				color = "$text.primary",
			},
		},
	}
end)

local AT_SEA = { { 0.28, 0.42 }, { 0.44, 0.62 }, { 0.6, 0.4 }, { 0.76, 0.64 }, { 0.92, 0.44 } }
local FLEET_X, FLEET_Y, NAMES_H = 0.09, 0.5, 56

local function berth(i: number, n: number): { number }
	local x = if n >= 5 then AT_SEA[i][1] else 0.28 + (i - 0.5) * 0.72 / n
	return { x, AT_SEA[i][2] }
end

M.Fleet = ui.component(function(props: { tasks: () -> { any } }): Node
	local tasks = props.tasks
	local size = ui.use_state({ w = 0, h = 0 })
	-- The light goes from one boat that waits to the next.
	local turn = ui.use_state(0)
	ui.every(4500, function()
		turn:set(turn:peek() + 1)
	end)
	local function sea(): (number, number)
		local h = size:get().h - NAMES_H
		return h * FLEET_Y, h
	end
	local aim = ui.use_state(2.6)
	local wanted = ui.computed(function(): number?
		local list, waits = tasks(), {} :: { number }
		for i, task in list do
			if task.state == "ask" then
				table.insert(waits, i)
			end
		end
		if #waits == 0 then
			return nil
		end
		local at = berth(waits[turn:get() % #waits + 1], #list)
		return math.atan2((at[2] - 0.12) * 0.9, (at[1] - FLEET_X) * 2)
	end)
	ui.effect(function()
		local to = wanted:get()
		if to then
			anime.animate(aim, { value = to, duration = 900, ease = "inOut(3)" })
		end
	end)
	local places = ui.computed(function(): { string }
		local out: { string } = {}
		for i, task in tasks() do
			table.insert(out, `{i}:{#tasks()}:{task.state}`)
		end
		return out
	end)
	return ui.div {
		id = "theme-fleet",
		w_full = true,
		h_full = true,
		relative = true,
		overflow = "hidden",
		on_resize = function(now: { w: number, h: number })
			size:set(now)
		end,
		ui.div {
			absolute = true,
			left = 0,
			right = 0,
			top = 0,
			bottom = NAMES_H,
			Coast {
				at = { FLEET_X, FLEET_Y, 0.06, 7 },
				stars = true,
				aim = function(): number
					return if wanted:get() then aim:get() else -10
				end,
				speed = function(): number
					return 0.45
				end,
			},
		},
		ui.each(places, function(key: string): Node
			local i, n, state = string.match(key, "^(%d+):(%d+):(%a+)$")
			local at = berth(tonumber(i) :: number, tonumber(n) :: number)
			return Boat(6.5, state == "ask", {
				left = function(): number
					return size:get().w * at[1] - 26
				end,
				top = function(): number
					local edge, h = sea()
					return edge + (h - edge) * at[2] - 26
				end,
			})
		end, {
			key = function(key: string): string
				return key
			end,
			absolute = true,
			left = 0,
			top = 0,
			right = 0,
			bottom = 0,
			pointer_events = "none",
		}),
	}
end)

function M.fleet_label(i: number, n: number, w: number, h: number): { left: number, top: number, w: number }
	local wide = math.min(200, w * 0.72 / math.max(n, 4))
	return { left = math.min(w - wide - 4, w * berth(i, n)[1] - wide / 2), top = h - NAMES_H, w = wide }
end

function M.Working(): Node
	return ui.div {
		w_full = true,
		h = 112,
		relative = true,
		overflow = "hidden",
		Coast { at = { 0.94, 0.62, 0.04, 5.5 } },
		Boat(5, false, { left = "58%", top = 72 }),
	}
end

-- Port scene on approval cards: reacts to answer ("allow" sails out; "refuse" stays quiet and dims).
M.Ask = ui.component(function(props: { answer: (() -> string?)? }?): Node
	local sail = ui.use_state(0)
	local answered = function(): string?
		return if props and props.answer then props.answer() else nil
	end
	ui.effect(function()
		local ans = answered()
		local target = if ans == "allow" then 1 else 0
		if motion.reduced_now() then
			sail:set(target)
		else
			anime.animate(sail, { value = target, duration = 1200, ease = "out(3)" })
		end
	end)
	return ui.div {
		w = M.ask_w,
		h = 92,
		shrink = 0,
		relative = true,
		overflow = "hidden",
		Coast {
			at = { 0.84, 0.66, 0.14, 4.6 },
			aim = function(): number
				local ans = answered()
				if ans == "allow" then
					return -10
				elseif ans == "refuse" then
					return 1.35
				end
				return 2.72
			end,
			speed = function(): number
				return 0.95
			end,
		},
		Boat(4.4, true, {
			left = function(): number
				return ui.raw(M.ask_w * (0.42 - sail:get() * 0.55), "boat moored at port or sailing out on allow")
			end,
			top = 62,
			opacity = function(): number
				local ans = answered()
				if ans == "refuse" then
					return 0.45
				end
				return 1 - sail:get() * 0.7
			end,
			bg = "$zeron.composer.solid",
		}),
	}
end)

function M.Call(talking: () -> number): Node
	return Coast {
		at = { 0.5, 0.56, 0.1, 8 },
		stars = true,
		rings = function(): number
			return if talking() > 0.3 then 1 else 0.35
		end,
		speed = function(): number
			return if talking() > 0.9 then 1.4 else 0.72
		end,
	}
end

-- Horizontal sea-signal voice wave (320 x h) that rises with loudness.
local VOICE = ui.shader([[
fn fill(input:FillInput)->vec4<f32> {
 let ink=input.params[0]; let hot=input.params[1]; let loud=input.params[2].x;
 let w=input.size.x; let h=input.size.y; let p=input.p; let t=input.time;
 let cols=max(12.,floor(w/7.)); let pitch=w/cols;
 let ci=floor(p.x/pitch); let cx=(ci+.5)*pitch;
 let u=(cx/w-.5)*2.; let env=max(0.,1.-u*u*1.15);
 let wave=abs(sin(ci*.55+t*4.2)*cos(ci*.23-t*2.1));
 let amp=(.14+loud*.86)*env*(.25+.75*wave)*(h*.46);
 let dy=abs(p.y-h*.5);
 let rows=max(1.,floor(amp/4.));
 let ry=floor(dy/4.)*4.+2.;
 if dy>amp+2. { return vec4(0.); }
 let a=clamp(.5-(length(vec2(p.x-cx,dy-ry))-1.1)*input.scale,0.,1.);
 let top=dy>amp-3.5 && loud>.25;
 return vec4(select(ink.rgb,hot.rgb,top),a*select(.55,.95,top));
}
]], { fps = parts.FPS })

function M.Voice(loud: () -> number, h: number): Node
	return parts.Moving {
		shader = VOICE,
		w_full = true,
		h = h,
		params = function(): { any }
			return { "$text.primary", "$zeron.hot.bg", { loud(), 0, 0, 0 }, parts.ZERO }
		end,
	}
end

-- A bot's 24-hour watch log along the horizon: looked (dots), found (amber flare), coming (open circles).
M.Day = ui.component(function(props: { hours: () -> { string? }, tall: boolean? }): Node
	return ui.div {
		w_full = true,
		h = if props.tall then 84 else 68,
		relative = true,
		parts.Drawn(function(c: any, w: number, h: number)
			local hours = props.hours()
			local ink = string.sub(ui.theme.get("text.primary") :: string, 1, 7)
			local hot = string.sub(ui.theme.get("zeron.hot.bg") :: string, 1, 7)
			local base_y = h * 0.62
			local function at(i: number): number
				return 12 + (i / 23) * (w - 24)
			end
			local text = { size = 11, font = "Geist Mono", align = "center", baseline = "middle", color = ink }
			-- Horizon wave
			local x = 8
			while x < w - 8 do
				local wy = base_y + math.sin(x * 0.045) * 3
				text.color = string.format("%s%02x", ink, 72)
				c:text(".", x, wy, text)
				x += 6
			end
			for i = 0, 23 do
				local st = hours[i + 1]
				local cx = at(i)
				local cy = base_y + math.sin(cx * 0.045) * 3
				if st == "found" then
					text.color = hot
					c:text("@", cx, cy - 12, text)
					text.color = string.format("%s%02x", hot, 180)
					c:text("|", cx, cy - 4, text)
					c:text("*", cx - 5, cy - 12, text)
					c:text("*", cx + 5, cy - 12, text)
				elseif st == "looked" then
					text.color = string.format("%s%02x", ink, 200)
					c:text("*", cx, cy - 4, text)
				elseif st == "coming" then
					text.color = string.format("%s%02x", ink, 110)
					c:text("o", cx, cy, text)
				end
			end
		end),
	}
end)

-- New bot preview: solo lighthouse over the sea, lighting up as the bot is described.
M.Seed = ui.component(function(props: { full: () -> number }): Node
	return ui.div {
		w_full = true,
		h = 200,
		relative = true,
		overflow = "hidden",
		Coast {
			at = { 0.5, 0.7, 0.1, 5 },
			stars = true,
			rings = function(): number
				return props.full() * 0.8
			end,
			speed = function(): number
				return 0.45 + props.full() * 0.55
			end,
		},
	}
end)

-- Bot sign in dots (compass/beacon diamond).
function M.Bot(size: number, seed: number?): Node
	local dots = {}
	local s = 24 / 7
	for y = 0, 6 do
		for x = 0, 6 do
			local d = math.abs(x - 3) + math.abs(y - 3)
			if d <= 3 then
				table.insert(dots, {
					(x + 0.5) * s,
					(y + 0.5) * s,
					(0.28 + 0.13 * math.sin(#dots * 2.1 + (seed or 0) * 3)) * s,
					if d == 0 then 1 else 0,
				})
			end
		end
	end
	return parts.Logo(dots, size)
end

function M.Preview(): Node
	return Coast { at = { 0.78, 0.62, 0.1, 3.6 }, stars = true, ink = "#e9eefb", hot = "#ffcf70" }
end

return M
