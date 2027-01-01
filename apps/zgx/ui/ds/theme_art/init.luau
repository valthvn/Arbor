-- What a drawn theme brings besides its colours: its sign, its type, the drawings that move, and how each task's state looks. The colours are the palette's (crates/theme), the choice Settings → Appearance's.

local palettes = require("@ds/palettes")
local parts = require("@self/parts")

local M = {}

export type State = parts.State
export type Task = { id: string, state: State }

export type HomeProps = {
	-- How many tasks what is written would make.
	jobs: () -> number,
	-- Whether a task was just sent from home.
	sent: (() -> boolean)?,
	-- Where the composer's top stands, in the page.
	top: () -> number,
	-- The pointer in the page, or nil.
	pointer: () -> { x: number, y: number }?,
}

export type Art = {
	id: string,
	name: string,
	tokens: { [string]: any },
	-- Where a new chat's composer stands: how far its top is down the page.
	home_top: number,
	-- Room at the left of a conversation for the drawing that goes along it.
	gutter: number,
	-- Lead's tasks stand beside the conversation, or over it.
	fleet_side: "left" | "top",
	Logo: (size: number) -> Node,
	Mark: (state: State, size: number, seed: number?) -> Node,
	Home: (props: HomeProps) -> Node,
	Fleet: (props: { tasks: () -> { Task } }) -> Node,
	-- Where the i-th of n names goes, over the drawing.
	fleet_label: (i: number, n: number, w: number, h: number) -> { left: number, top: number, w: number },
	-- For a question, over the corner of its card, and how wide it is.
	-- `answer`: "allow" or "refuse" once it is given. `pointer`: pointer relative to the glyph box, or nil.
	Ask: (props: { answer: (() -> string?)?, pointer: (() -> { x: number, y: number }?)? }) -> Node,
	ask_w: number,
	Call: (talking: () -> number, mood: (() -> string)?) -> Node,
	Preview: () -> Node,
	-- What follows the voice as it is heard, in dictation and in a call, `h` points tall (`w` optional).
	Voice: ((loud: () -> number, h: number, w: number?) -> Node)?,
	-- A bot's hours, from midnight: "looked", "found" something, "coming", or nil. `tall`: a day like any other, for one not made yet. `rows`: per-routine rows.
	Day: ((props: { hours: () -> { string? }, rows: (() -> { { string? } })?, tall: boolean? }) -> Node)?,
	-- A new bot as it is described, `full` from 0 to 1.
	Seed: ((props: { full: () -> number }) -> Node)?,
	-- A bot's sign. Its own face otherwise.
	Bot: ((size: number, seed: number?) -> Node)?,
	-- Over the line that says what a task is doing.
	Working: (() -> Node)?,
	-- Along the conversation.
	Along: ((working: () -> boolean, from: () -> number, upto: () -> number) -> Node)?,
	-- At the end of a step's line, on the drawing along the conversation.
	Knot: ((seed: number) -> Node)?,
	-- In the box to write in, over its buttons: what is typed and said goes by there.
	Wire: ((props: { state: () -> "rest" | "work" | "ask" | "voice", text: () -> string, loud: (() -> number)?, caret: (() -> number?)?, font_size: (() -> number)?, wrap_w: (() -> number)? }) -> Node)?,
	-- In the model picker, over the effort buttons: growing stems (Coppice), birds (Aloft), or 3D micro-point tiers (Obsidian).
	Effort: ((props: { count: () -> number, active: () -> number }) -> Node)?,
	-- Around the composer border while the agent is working (Obsidian 360° perimeter beam).
	ComposerRing: ((props: { running: () -> boolean, radius: number }) -> Node)?,
}

-- How far under the window's top line what is on the page's card stands: the card begins lower than the window.
M.DROP = 12

M.IDS = palettes.DRAWN

local made: { [string]: Art } = {}
function M.of(id: string): Art
	local art = made[id]
	if not art then
		art = (if id == "obsidian" then require("@self/obsidian") elseif id == "aloft" then require("@self/aloft") else require("@self/coppice")) :: any
		made[id] = art
	end
	return art
end

-- The drawn theme worn, or "" for Arbor's own look.
M.worn = ui.computed(function(): string
	if not palettes.draws:get() then
		return ""
	end
	local chosen = palettes.library():get().chosen or {}
	local id = chosen.dark
	return if type(id) == "string" and table.find(M.IDS, id) then id else ""
end)

-- Whether what runs can draw them: Arbor's own window can (ds/tokens).
function M.offered(): boolean
	return palettes.draws:get()
end

-- Drawn themes are dark: in a light window Arbor's own look shows.
function M.on(): boolean
	local kind = ui.theme.kind()
	return M.worn:get() ~= "" and kind ~= "light" and kind ~= "high-contrast-light"
end

function M.current(): Art?
	return if M.on() then M.of(M.worn:get()) else nil
end

function M.key(): string
	return if M.on() then M.worn:get() else ""
end

-- One thing by the theme worn, made again when it changes: `with` for a drawn theme, `own` for Arbor's look.
function M.Switch(with: (art: Art) -> Node, own: (() -> Node)?, props: { [string]: any }?): Node
	return ui.presence(M.key, function(id: string): Node
		if id == "" then
			return if own then own() else ui.div { w = 0, h = 0 }
		end
		return with(M.of(id))
	end, props)
end

-- What a drawn theme sets over its palette.
function M.tokens(): { [string]: any }?
	local id = M.worn:get()
	return if id ~= "" then M.of(id).tokens else nil
end

-- A number of its own for a task or a Bot, always the same.
function M.seed(id: string): number
	local n = 0
	for i = 1, #id do
		n = (n * 31 + string.byte(id, i)) % 97
	end
	return n / 10
end

function M.state_of(status: string?): State
	if status == "working" or status == "connecting" or status == "waiting" then
		return "work"
	elseif status == nil or status == "done" then
		return "done"
	end
	return "ask"
end

return M
