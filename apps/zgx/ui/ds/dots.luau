-- Shade drawn in dots, the way Nemo is: a 4x4 pattern of dots, thicker toward one side. It lies beside words, never behind them.

local M = {}

-- `from`: where the shade is thickest, across and down (0 to 1), and `most` how thick (0 to 1). `reach`: how far it goes, in the box's widths and heights.
export type Props = { from: { number }, reach: { number }, most: number?, pitch: number?, ink: string?, [string]: any }

local SHADE = ui.shader([[
fn dots_step(c:vec2<f32>)->f32 {
 var steps=array<f32,16>(0.,8.,2.,10.,12.,4.,14.,6.,3.,11.,1.,9.,15.,7.,13.,5.);
 return (steps[u32(c.y)%4u*4u+u32(c.x)%4u]+.5)/16.;
}
fn fill(input:FillInput)->vec4<f32> {
 let ink=input.params[0]; let place=input.params[1]; let pitch=input.params[2].x;
 let cell=floor(input.p/pitch);
 let away=abs((cell+.5)*pitch/input.size-place.xy)/place.zw;
 let shade=input.params[2].y*(1.-length(away));
 let near=length(input.p-(cell+.5)*pitch)-pitch*.28;
 return vec4(ink.rgb,ink.a*select(0.,clamp(.5-near*input.scale,0.,1.),shade>dots_step(cell)));
}
]])

-- Three crests, one over the other, thinning out downward.
local WAVE = ui.shader([[
fn dots_step(c:vec2<f32>)->f32 {
 var steps=array<f32,16>(0.,8.,2.,10.,12.,4.,14.,6.,3.,11.,1.,9.,15.,7.,13.,5.);
 return (steps[u32(c.y)%4u*4u+u32(c.x)%4u]+.7)/16.;
}
fn crest(shade:f32,at:vec2<f32>,rise:f32,often:f32,shift:f32,base:f32)->f32 {
 let deep=at.y-(base+rise*sin(at.x*often+shift)+.03*sin(at.x*31.+shift));
 return select(shade,max(.06,.62-deep*2.6),deep>0.);
}
fn fill(input:FillInput)->vec4<f32> {
 let ink=input.params[0];
 let cell=floor(input.p/5.);
 let at=cell*5./input.size;
 let far=crest(0.,at,.09,9.,0.,.32);
 let mid=crest(far,at,.07,14.,2.,.52);
 let shade=crest(mid,at,.06,20.,4.,.74);
 let near=length(input.p-(cell+.5)*5.)-1.5;
 return vec4(ink.rgb,ink.a*select(0.,clamp(.5-near*input.scale,0.,1.),shade>dots_step(cell)));
}
]])

local LINE = ui.shader([[
fn fill(input:FillInput)->vec4<f32> {
 let ink=input.params[0];
 let along=select(input.p.x,input.p.y,input.size.y>input.size.x);
 let across=select(input.p.y,input.p.x,input.size.y>input.size.x);
 let near=length(vec2((fract(along/6.)-.5)*6.,across-2.))-1.;
 return vec4(ink.rgb,ink.a*clamp(.5-near*input.scale,0.,1.));
}
]])

function M.Dots(props: Props): Node
	local box: { [string]: any } = { pointer_events = "none", aria_hidden = true }
	for k, v in props do
		if k ~= "from" and k ~= "reach" and k ~= "pitch" and k ~= "most" and k ~= "ink" then
			box[k] = v
		end
	end
	box.bg_shader = SHADE
	box.shader_params = {
		props.ink or "$text.primary",
		{ props.from[1], props.from[2], props.reach[1], props.reach[2] },
		{ props.pitch or 4, props.most or 1, 0, 0 },
		{ 0, 0, 0, 0 },
	}
	return ui.div(box)
end

-- A swell drawn in dots, filling its box from the crests down.
function M.Wave(props: { [string]: any }): Node
	local box: { [string]: any } = { pointer_events = "none", aria_hidden = true }
	for k, v in props do
		if k ~= "ink" then
			box[k] = v
		end
	end
	box.bg_shader = WAVE
	box.shader_params = { props.ink or "$text.primary", { 0, 0, 0, 0 }, { 0, 0, 0, 0 }, { 0, 0, 0, 0 } }
	return ui.div(box)
end

-- How much of something there is, on a line of dots: `value` (0 to 1) of them full, the others faint.
function M.Gauge(props: { value: () -> number, ink: string | () -> string, w: number, label: any }): Node
	local n = math.floor(props.w / 6)
	local function line(ink: string): Node
		return ui.div {
			absolute = true,
			left = 0,
			top = 0,
			w = n * 6,
			h = 4,
			bg_shader = LINE,
			shader_params = { ink, { 0, 0, 0, 0 }, { 0, 0, 0, 0 }, { 0, 0, 0, 0 } },
		}
	end
	return ui.div {
		role = "status",
		label = props.label,
		relative = true,
		shrink = 0,
		w = n * 6,
		h = 4,
		ui.div { absolute = true, left = 0, top = 0, opacity = 0.25, w = n * 6, h = 4, line("$text.primary") },
		ui.div {
			absolute = true,
			left = 0,
			top = 0,
			h = 4,
			overflow = "hidden",
			-- A little of something is still a dot.
			w = function(): number
				local v = math.clamp(props.value(), 0, 1)
				return if v <= 0 then 0 else math.max(1, math.floor(v * n + 0.5)) * 6
			end,
			ui.presence(function(): string
				local ink = props.ink
				return if type(ink) == "function" then ink() else ink :: string
			end, line, { w = n * 6, h = 4 }),
		},
	}
end

-- A line of dots, where one thing ends and the next begins. `standing`: from top to bottom.
function M.Rule(props: { [string]: any }?): Node
	local standing = props ~= nil and props.standing == true
	local box: { [string]: any } = if standing then { w = 4, h_full = true, shrink = 0 } else { w_full = true, h = 4, shrink = 0 }
	for k, v in props or {} do
		box[k] = v
	end
	box.standing = nil
	box.pointer_events = "none"
	box.aria_hidden = true
	box.bg_shader = LINE
	box.shader_params = { "$zeron.rule", { 0, 0, 0, 0 }, { 0, 0, 0, 0 }, { 0, 0, 0, 0 } }
	return ui.div(box)
end

-- The same line along an edge of what holds it, which must be `relative`: it takes no room there.
function M.Edge(side: "top" | "bottom"): Node
	return M.Rule { absolute = true, left = 0, right = 0, [side] = 0 }
end

return M
