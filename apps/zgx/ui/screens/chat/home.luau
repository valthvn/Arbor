-- A new chat: the page under the composer as it floats a little over the page's middle (screens/chat/composer).

local shared = require("@app/screens/chat/shared")
local EmptyState = require("@ds/empty_state")
local route = require("@app/screens/shell/route")
local boundary = require("@app/screens/shell/boundary")

local control = require("@ds/control")
local locale = require("@ds/locale")
local prefs = require("@app/screens/settings/prefs")
local theme_art = require("@ds/theme_art")
local Lead = require("@app/screens/chat/lead")

-- The card's own edge, in from the page's top (screens/shell/page).
local CARD = 9

-- A drawn theme's drawing, down to the box to write in.
local function drawing(): Node
	local at = ui.use_state(nil :: { x: number, y: number }?)
	return ui.div {
		id = "home-drawing",
		absolute = true,
		left = 0,
		right = 0,
		top = ui.raw(CARD, "inside the card"),
		bottom = 0,
		on_pointer_move = function(e: any)
			at:set({ x = e.local_x or 0, y = e.local_y or 0 })
		end,
		on_hover = function(inside: boolean)
			if not inside then
				at:set(nil)
			end
		end,
		theme_art.Switch(function(art): Node
			return art.Home {
				sent = function(): boolean
					return shared.sent:get() ~= nil
				end,
				jobs = function(): number
					local sent = shared.sent:get()
					if sent then
						return sent.n
					end
					local text = shared.text:get()
					if string.find(text, "%S") == nil then
						return 0
					end
					return if Lead.takes() then math.max(1, Lead.parts(text)) else 1
				end,
				top = function(): number
					return shared.hero_top:get() - CARD
				end,
				pointer = function(): any
					return at:get()
				end,
			}
		end, nil, { w_full = true, h_full = true }),
	}
end

-- Where to start from, under the box while nothing is written.
local function starts(): Node
	local rows: { Node } = {}
	for _, id in { "split", "issues", "next" } do
		local function use()
			shared.text:set(locale.s(`theme.start.{id}`))
			shared.focus:add(1)
		end
		table.insert(rows, ui.row {
			id = `home-start-{id}`,
			role = "button",
			focusable = true,
			focus = control.ring,
			max_w = "100%",
			h = 28,
			px = ui.raw(12, "level with the words in the box"),
			items = "center",
			rounded = "$radius.md",
			cursor = "pointer",
			hover = { bg = "$hover" },
			on_click = use,
			on_key = function(e: any): boolean?
				if e.key == "Enter" or e.key == " " then
					use()
					return true
				end
				return nil
			end,
			ui.text { ui.t(`theme.start.{id}`), truncate = true, text_size = "$font.size.md", color = "$text.secondary" },
		})
	end
	return ui.row {
		absolute = true,
		left = 0,
		right = 0,
		top = function(): number
			return ui.raw(shared.hero_top:get() + shared.dock_h:get() + 13, "under the box")
		end,
		px = require("@app/screens/chat/dock").SIDES,
		justify = "center",
		ui.column {
			id = "home-starts",
			w_full = true,
			max_w = function(): number
				return prefs.column()
			end,
			gap = "$space.1",
			items = "start",
			table.unpack(rows),
		},
	}
end

local function first_project(): Node
	return EmptyState {
		icon = "folder-with-files",
		title = ui.t("chat.home.title") :: any,
		body = ui.t("chat.home.body") :: any,
		action = {
			label = ui.t("chat.home.action") :: any,
			icon = "plus",
			on_click = function()
				local add: any = boundary.load("@app/screens/shell/add_project")
				if add then
					add.open()
				end
			end,
		},
	}
end

local function Home(): Node
	local zone = shared.drop_zone("home")
	return ui.column {
		id = "chat-home",
		hook = "chat.home",
		w_full = true,
		h_full = true,
		min_h = 0,
		items = "center",
		justify = "center",
		on_file_hover = zone.on_file_hover,
		on_file_drop = zone.on_file_drop,
		drop_when = zone.drop_when,
		on_drag_over = zone.on_drag_over,
		on_drag_leave = zone.on_drag_leave,
		on_hover = zone.on_hover,
		on_drop = zone.on_drop,
		relative = true,
		ui.show(function(): boolean
			return theme_art.on() and not route.needs_project:get()
		end, drawing),
		ui.show(function(): boolean
			return theme_art.on() and not route.needs_project:get() and shared.hero_top:get() > 0 and shared.sent:get() == nil and string.find(shared.text:get(), "%S") == nil and #shared.cargo:get() == 0
		end, starts),
		ui.show(function(): boolean
			return not route.needs_project:get()
		end, ui.slot("chat.home", { w_full = true, items = "center", gap = "$space.3", mb = "$space.8" })),
		ui.show(function(): boolean
			return route.needs_project:get()
		end, ui.div { mt = ui.raw(-38, "half the title strip up: centred on the window, as the eye reads it"), first_project() }),
	}
end

return Home
