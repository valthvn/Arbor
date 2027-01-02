-- The page's own line at the top of the window: which project, then which task or page, over a line of dots. The tabs take its place once there are two (screens/shell/session_tabs).

local ds = require("@ds")
local locale = require("@ds/locale")
local motion = require("@ds/motion")
local route = require("@app/screens/shell/route")
local sessions = require("@account/sessions")

local theme_art = require("@ds/theme_art")

local M = {}

-- What stands before the bar, and after it.
local function words(): (string, string)
	local now = route.current:get()
	if require("@app/screens/bots/new").on() then
		return "", locale.s("theme.bot.new")
	end
	if now.name == "settings" then
		local settings: any = require("@app/screens/shell/settings")
		if now.page == settings.MAIN then
			return "", settings.heading_of(now.page)
		end
		return locale.s("settings.shell.heading"), settings.heading_of(now.page or "general")
	end
	if now.name == "plugin" then
		for _, p in (ui.shared("plugins.pages", {} :: { any }):get() or {}) :: { any } do
			if p.plugin == now.plugin and p.id == now.page then
				return "", p.title or ""
			end
		end
		return "", locale.s("shell.page.plugin")
	end
	if route.is_lead(now.session) then
		return "", locale.s("theme.lead")
	end
	if route.is_bot(now.session) then
		local bot = require("@account/bots").by_chat(now.session)
		return "bots", if bot then bot.name else "Bot"
	end
	if now.name ~= "session" then
		return "", locale.s("ds.sidebar.new_chat")
	end
	local all = sessions.now:get()
	for _, list in { all.chats, all.archived or {} } do
		for _, c in list do
			if c.id == now.session then
				for _, p in sessions.projects:get() do
					if p.id == c.project then
						return p.name, c.title
					end
				end
				return "", c.title
			end
		end
	end
	return "", ""
end

-- A Bot, the project it is on, and when it looks next.
function M.about_bot(chat: string?): string
	local bots = require("@account/bots")
	local bot = bots.by_chat(chat)
	if not bot then
		return ""
	end
	local on = nil
	for _, p in sessions.projects:get() do
		if p.id == bot.project_id then
			on = p.name
		end
	end
	local says = if on then locale.s("theme.bot.on", { project = on }) else locale.s("theme.bot.a_bot")
	return if bot.paused then `{says}, {locale.s("bots.state.paused")}` else says
end

export type Props = { left: () -> number, right: () -> number, h: () -> number, shown: () -> boolean }

function M.Header(props: Props): Node
	local function place(): string
		return (words())
	end
	local function title(): string
		local _, t = words()
		return t
	end
	local function in_session(): boolean
		return route.current:get().name == "session"
	end
	local function name(): Node
		return ds.FadeText { title, id = "page-name", min_w = 0, text_size = function(): any
			return if theme_art.on() then "$font.size.lg" else "$arbor.list.text"
		end, weight = if theme_art.on() then "$font.weight.medium" else "$font.weight.semibold", color = "$text.primary" }
	end
	-- A drawn theme says the page first, then where it belongs, or what Lead has in hand.
	local function after(): string
		if not theme_art.on() then
			return ""
		end
		local now = route.current:get()
		if require("@app/screens/bots/new").on() then
			return ""
		end
		if now.name == "session" and route.is_lead(now.session) and require("@app/screens/chat/lead").calling() then
			return require("@app/screens/chat/lead").call_time()
		end
		if now.name == "session" and route.is_lead(now.session) then
			return require("@app/screens/chat/lead").says()
		end
		if now.name == "session" and route.is_bot(now.session) then
			return M.about_bot(now.session)
		end
		return if now.name == "home" then "" else place()
	end
	-- It glides with the left column as that folds.
	local left = motion.tween(ui.computed(props.left), motion.sidebar)
	return ui.row {
		id = "session-header",
		provide = {
			session = ui.computed(function(): string?
				local now = route.current:get()
				return if now.name == "session" then now.session else nil
			end),
		},
		absolute = true,
		left = left,
		right = props.right,
		top = function(): number
			return if theme_art.on() then ui.raw(theme_art.DROP, "on the card's own line") else 0
		end,
		h = props.h,
		gap = function(): any
			return if theme_art.on() then "$space.2" else "$space.3"
		end,
		items = "center",
		pointer_events = "none",
		hidden = function(): boolean
			return not props.shown()
		end,
		ui.show(function(): boolean
			return place() ~= "" and not theme_art.on()
		end, ui.row {
			shrink = 0,
			max_w = "50%",
			gap = "$space.3",
			items = "center",
			ds.FadeText { place, id = "page-project", font = "$font.mono", text_size = "$font.size.sm", color = "$text.secondary" },
			ui.text { "/", literal = true, shrink = 0, text_size = "$arbor.list.text", color = "$text.tertiary", aria_hidden = true },
		}),
		-- A task's title has the name plugins place by; another page's hasn't, having no task to give them.
		ui.show(in_session, function(): Node
			return ui.row {
				id = "page-title",
				min_w = 0,
				shrink = 1,
				items = "center",
				ui.presence(function(): string?
					local bot = require("@account/bots").by_chat(route.current:get().session)
					return if bot and theme_art.on() and not require("@app/screens/bots/new").on() then bot.id else nil
				end, function(id: string): Node
					return theme_art.Switch(function(art): Node
						return if art.Bot then ui.div { mr = ui.raw(10, "its sign to its name"), (art.Bot :: any)(20, theme_art.seed(id)) } else ui.div {}
					end)
				end),
				name(),
			}
		end, ui.show(function(): boolean
			-- A new task's page says so itself.
			return not theme_art.on() or route.current:get().name ~= "home"
		end, name)),
		ui.show(function(): boolean
			return after() ~= ""
		end, ds.FadeText { after, id = "page-about", min_w = 0, text_size = "$font.size.sm", color = "$text.secondary" }),
	}
end

return M
