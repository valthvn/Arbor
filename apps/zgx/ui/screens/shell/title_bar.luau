-- The main window's title bar: the design system's (ds.TitleBar: the window's buttons, the sidebar's toggle, back and forward, at Zeron's places), over the window

local ds = require("@ds")
local route = require("@app/screens/shell/route")
local fit = require("@app/screens/shell/fit")
local boundary = require("@app/screens/shell/boundary")
local locale = require("@ds/locale")
local theme_art = require("@ds/theme_art")

-- Shared with the page, which keeps clear of them.
local actions_width = ui.shared("shell.titlebar_actions_w", 0)

export type Props = {
	collapsed: State<boolean>,
	files: State<boolean>,
	art: () -> boolean,
	caption_over_art: boolean?,
	panel_on_home: boolean?,
}

local function corner_card(size: number): Node
	local s = size / 24
	local stroke = 1.75
	local function raw(v: number): any
		return ui.raw(v, "the glyph's own geometry, scaled from its 24-unit source")
	end
	return ui.div {
		w = size,
		h = size,
		shrink = 0,
		ui.div {
			absolute = true,
			left = (3 - stroke / 2) * s,
			top = (4 - stroke / 2) * s,
			w = (18 + stroke) * s,
			h = (16 + stroke) * s,
			rounded = raw((4 + stroke / 2) * s),
			border = "$zeron.glyph.stroke",
			border_color = "$zeron.bar.ink",
		},
		ui.div {
			absolute = true,
			right = 6.5 * s,
			top = 7.5 * s,
			w = 5.5 * s,
			h = 4.5 * s,
			rounded = raw(0.875 * s),
			bg = "$zeron.bar.ink",
		},
	}
end

return function(props: Props): Node
	local size = ds.island.metrics().control
	local function lanes(): any
		return boundary.load("@app/screens/chat/lanes")
	end
	local function badge(): number
		local l = lanes()
		return if l and l.badge then (l.badge :: any)() else 0
	end
	local function opened(): boolean
		return props.files:get() and fit.current:get().right
	end
	local new_bot = require("@app/screens/bots/new")
	-- What the panel shows, each one press away. The panel has them on its own line once it is open.
	local function place(id: string, icon: any): Node
		local label = ui.t(`panel.places.{id}`)
		return ui.show(function(): boolean
			local now = route.current:get()
			if id == "preview" and theme_art.on() then
				return false
			end
			-- A Bot reads and reports: it has its mission and its day beside it.
			if theme_art.on() and route.is_bot(now.session) then
				return false
			end
			return now.name == "session" and not new_bot.on() and not opened() and (id == "preview" or not route.is_lead(now.session))
		end, if id == "changes" and theme_art.on() then ds.Button {
			ds.Icon { name = icon, size = 16 },
			ui.text { label },
			id = "titlebar-changes",
			label = label,
			tone = "ghost",
			size = "sm",
			px = ui.raw(10, "a word to its edge"),
			gap = ui.raw(6, "the sign to its word"),
			text_size = "$font.size.md",
			weight = "$font.weight.medium",
			on_click = function()
				local panel: any = boundary.load("@app/screens/panel")
				if panel and panel.show_place then
					panel.show_place(id)
				end
			end,
		} else ds.IconButton {
			id = `titlebar-{id}`,
			icon = icon,
			label = label,
			tooltip_side = "bottom",
			w = if theme_art.on() then 28 else size,
			h = if theme_art.on() then 28 else size,
			tone = if theme_art.on() then "quiet" else "bar",
			lit = if id == "terminal" then require("@app/screens/shell/terminal_dock").shown else nil,
			on_click = function()
				-- A drawn theme has it under the conversation.
				if id == "terminal" and require("@app/screens/shell/terminal_dock").toggle() then
					return
				end
				local panel: any = boundary.load("@app/screens/panel")
				if panel and panel.show_place then
					panel.show_place(id)
				end
			end,
		})
	end
	local function calling(): boolean
		return require("@app/screens/chat/lead").calling()
	end
	local actions = ui.row {
		id = "titlebar-actions",
		items = "center",
		hidden = function(): boolean
			return calling()
		end,
		y = function(): number
			return if theme_art.on() then theme_art.DROP else 0
		end,
		gap = if theme_art.on() then "$space.2" else "$zeron.island.gap",
		pr = function(): any
			if not theme_art.on() then
				return 0
			end
			local now = route.current:get()
			-- Past what a Bot has beside its conversation, which goes up to the card's top.
			local beside = if now.name == "session" and route.is_bot(now.session) and not new_bot.on() and not opened() then require("@app/screens/bots/side").W else 0
			return ui.raw(math.max(0, 19 + beside - ds.TitleBar.actions_right()), "in from the card's edge")
		end,
		ui.show(
			function(): boolean
				local l = lanes()
				return route.current:get().name == "session" and l ~= nil and l.on ~= nil and (l.on :: any)() == true
			end,
			ui.div {
				relative = true,
				ds.IconButton {
					id = "titlebar-session-details",
					label = function(): string
						local l = lanes()
						local open = l and l.shown and (l.shown :: any)()
						return locale.s(if open then "shell.title_bar.hide_details" else "shell.title_bar.show_details")
					end,
					tooltip_side = "bottom",
					w = size,
					h = size,
					tone = "bar",
					lit = function(): boolean
						local l = lanes()
						return l ~= nil and l.shown ~= nil and (l.shown :: any)() == true
					end,
					on_click = function()
						local l = lanes()
						if l and l.toggle then
							(l.toggle :: any)()
						end
					end,
					corner_card(16),
				},
				ui.show(
					function(): boolean
						return badge() > 0
					end,
					ui.row {
						absolute = true,
						right = -2,
						top = -2,
						h = 13,
						min_w = 13,
						px = ui.raw(3, "production's titlebar count badge (running_pill.rs): its digits 3 in from its round ends"),
						items = "center",
						justify = "center",
						rounded = "$radius.full",
						bg = "$zeron.status.working",
						pointer_events = "none",
						ui.text {
							function(): string
								local n = badge()
								return if n > 99 then "99+" else tostring(n)
							end,
							text_size = "$font.size.xs",
							weight = "$font.weight.medium",
							color = "$background",
							tabular = true,
						},
					}
				),
			}
		),
		ui.show(new_bot.on, function(): Node
			return ds.Button { ui.text { ui.t("common.cancel"), weight = "$font.weight.medium" }, id = "bot-new-cancel", tone = "ghost", size = "sm", px = ui.raw(10, "a word to its edge"), text_size = "$font.size.md", on_click = new_bot.close }
		end),
		ui.show(function(): boolean
			local now = route.current:get()
			return theme_art.on() and not new_bot.on() and now.name == "session" and route.is_bot(now.session)
		end, function(): Node
			return ds.Button { ds.Icon { name = "plus", size = 16 }, ui.text { ui.t("theme.bot.new"), weight = "$font.weight.medium" }, id = "titlebar-new-bot", tone = "ghost", size = "sm", px = ui.raw(10, "a word to its edge"), gap = ui.raw(6, "the sign to its word"), text_size = "$font.size.md", on_click = function()
				new_bot.show()
			end }
		end),
		-- Lead's call control: full button on Lead's page, or compact icon when the sidebar is collapsed elsewhere.
		ui.show(function(): boolean
			local now = route.current:get()
			return theme_art.on() and now.name == "session" and route.is_lead(now.session)
		end, function(): Node
			return require("@app/screens/shell/call").Lead()
		end),
		ui.show(function(): boolean
			local now = route.current:get()
			local on_lead = now.name == "session" and route.is_lead(now.session)
			return theme_art.on() and not on_lead and require("@app/screens/shell/view").collapsed:get() and not require("@account/lead").on_call()
		end, function(): Node
			local call = require("@app/screens/shell/call")
			return ds.IconButton {
				id = "titlebar-lead-call",
				label = ui.t("shell.lead.call.start"),
				tooltip = `{locale.s("theme.call.start")} {locale.s("theme.lead")} {ui.shortcut_text("cmd+shift+l")}`,
				tooltip_side = "bottom",
				w = size,
				h = size,
				tone = "bar",
				on_click = function()
					require("@app/screens/chat/lead_session").open()
					call.start()
				end,
				ds.Icon { name = "phone", size = 16 },
			}
		end),
		place("changes", if theme_art.on() then "file-diff" else "plus-minus"),
		place("terminal", if theme_art.on() then "terminal" else "prompt"),
		place("preview", "global"),
		ui.show(
			function(): boolean
				local name = if props.panel_on_home == true then route.chat:get().name else route.current:get().name
				-- A drawn theme opens it from what it shows, and closes it here.
				if (name == "session" or theme_art.on()) and not opened() then
					return false
				end
				return name == "session" or name == "plugin" or (props.panel_on_home == true and name == "home")
			end,
			ds.IconButton {
				label = ui.t("shell.title_bar.panel"),
				tooltip = locale.s("shell.title_bar.panel_tooltip", { key = ui.shortcut_text("cmd+r") }),
				tooltip_side = "bottom",
				w = size,
				h = size,
				tone = "bar",
				on_click = function()
					fit.toggle_panel()
				end,
				ds.SidebarIcon { open = props.files, side = "right", size = 16, ink = "$zeron.bar.ink" },
			}
		),
	}
	return ui.div {
		id = "titlebar",
		absolute = true,
		left = 0,
		right = 0,
		top = 0,
		pointer_events = "none",
		ds.TitleBar {
			collapsed = props.collapsed,
			on_toggle = fit.toggle_sidebar,
			island = function(): boolean
				return props.collapsed:get() and props.art()
			end,
			actions = actions,
			actions_island = props.art,
			caption_over_art = props.caption_over_art,
			actions_width = actions_width,
		},
	}
end
