-- Search, in a drawn theme: over the page, the tasks, what was said in them, the files and where to go, found as one types; and Lead, asked with the same words. What each one does is the palette's (screens/shell/palette).

local ds = require("@ds")
local bots = require("@account/bots")
local lead = require("@account/lead")
local control = require("@ds/control")
local locale = require("@ds/locale")
local motion = require("@ds/motion")
local EditorMenu = require("@ds/editor_menu")
local theme_art = require("@ds/theme_art")
local sessions = require("@account/sessions")
local route = require("@app/screens/shell/route")
local tasks = require("@app/screens/shell/tasks")

local M = {}

export type Found = {
	id: string,
	group: "tasks" | "said" | "files" | "go" | "ask",
	title: string,
	about: string,
	note: string?,
	icon: string?,
	state: theme_art.State?,
}
export type Source = {
	-- Where to go and what to do: the palette's own rows.
	actions: () -> { any },
	files: (query: string) -> any,
	-- A row that opens a page of rows.
	page: (page: any) -> (),
}

local W, TOP, ROW, WAIT = 640, 92, 46, 140
local MOST = { tasks = 6, said = 5, files = 5, go = 5 }

local function words_of(query: string): { string }
	local out: { string } = {}
	for word in string.gmatch(string.lower(query), "%S+") do
		table.insert(out, word)
	end
	return out
end

local function holds(text: string, words: { string }): boolean
	local low = string.lower(text)
	for _, word in words do
		if not string.find(low, word, 1, true) then
			return false
		end
	end
	return true
end

-- The words, with what was typed in the theme's colour.
local function marked(text: () -> string, words: () -> { string }, style: { size: any, weight: any, ink: string }): Node
	return ui.presence(function(): string
		return `{text()}\0{words()[1] or ""}`
	end, function(): Node
		local whole, first = text(), words()[1]
		local at, last = nil, nil
		if first then
			at, last = string.find(string.lower(whole), first, 1, true)
		end
		if not at or not last or #string.lower(whole) ~= #whole then
			return ui.text { whole, literal = true, w_full = true, truncate = true, text_size = style.size, line_height = 18, weight = style.weight, color = style.ink }
		end
		return ui.rich {
			w_full = true,
			truncate = true,
			text_size = style.size,
			line_height = 18,
			weight = style.weight,
			color = style.ink,
			ui.span { string.sub(whole, 1, at - 1), literal = true },
			ui.span { string.sub(whole, at, last), literal = true, color = "$arbor.hot.bg" },
			ui.span { string.sub(whole, last + 1), literal = true },
		}
	end, { w_full = true })
end

local function name_of(chat: string): string
	if route.is_lead(chat) then
		return locale.s("theme.lead")
	end
	local bot = bots.by_chat(chat)
	if bot then
		return bot.name
	end
	for _, list in { sessions.now:get().chats, sessions.now:get().archived or {} } do
		for _, c in list do
			if c.id == chat then
				return c.title
			end
		end
	end
	return ""
end

local function when(at: number): string
	return require("@app/screens/bots/format").next_time(at)
end

M.words = ui.state("search_words", "")

-- What was said in the conversations with these words, from the engine.
function M.look(query: string): any
	return ui.call("chat.search", { query = query })
end

-- What a key does, after its sign.
local function key_line(icon: string, words: Message): Node
	return ui.row { gap = ui.raw(6, "a key to what it does"), items = "center", color = "$text.secondary", ds.Icon { name = icon :: any, size = 14 }, ui.text { words, text_size = "$font.size.sm" } }
end

local Body = ui.component(function(props: { open: State<boolean>, source: Source }): Node
	local source = props.source
	-- Empty each time it opens, unless something was put in it for that.
	local query = M.words
	ui.on_cleanup(function()
		query:set("")
	end)
	local said = ui.use_state({ query = "", list = {} :: { any } })
	local files = ui.use_state({ query = "", list = {} :: { any } })
	local opens: { [string]: () -> () } = {}
	local at = ui.use_state(1)
	local function words(): { string }
		return words_of(query:get())
	end
	-- What is read from the disk waits until the typing stops.
	local pending: (() -> ())? = nil
	ui.effect(function()
		local q = string.match(query:get(), "^%s*(.-)%s*$") or ""
		if pending then
			pending()
			pending = nil
		end
		if #q < 2 then
			said:set({ query = q, list = {} })
			files:set({ query = q, list = {} })
			return
		end
		pending = ui.after(WAIT, function()
			pending = nil
			local function still(): boolean
				return (string.match(query:peek(), "^%s*(.-)%s*$") or "") == q
			end
			M.look(q):after(function(list: any)
				if still() then
					said:set({ query = q, list = if type(list) == "table" then list else {} })
				end
			end, function() end)
			local asked = source.files(q)
			if asked then
				asked:after(function(list: any)
					if still() then
						local kept = {}
						for _, f in (if type(list) == "table" then list else {}) do
							opens[f.id] = f.run
							table.insert(kept, { id = f.id, label = f.label, hint = f.hint })
						end
						files:set({ query = q, list = kept })
					end
				end, function() end)
			end
		end)
	end)
	ui.on_cleanup(function()
		if pending then
			pending()
		end
	end)
	local function leave(run: () -> ()): () -> ()
		return function()
			props.open:set(false)
			ui.after(0, run)
		end
	end
	local function ask_lead()
		local text = string.match(query:peek(), "^%s*(.-)%s*$") or ""
		require("@app/screens/chat/lead_session").open()
		-- Written in the box, not sent: the person reads it over there.
		lead.open(false):after(function(chat: any)
			local shared = require("@app/screens/chat/shared") :: any
			ui.after(60, function()
				if route.session:peek() and route.session:peek().id == chat.chatId and shared.text:peek() == "" then
					shared.text:set(text)
					shared.focus:add(1)
				end
			end)
		end, function() end)
	end

	-- What each result does, by its id.
	local runs: { [string]: () -> () } = {}
	local results = ui.computed(function(): { Found }
		local typed = words()
		local out: { Found } = {}
		local counts: { [string]: number } = {}
		local function add(given: any)
			runs[given.id] = given.run
			given.run = nil
			local f: Found = given
			local n = (counts[f.group] or 0) + 1
			if n <= ((MOST :: any)[f.group] or 1) then
				counts[f.group] = n
				table.insert(out, f)
			end
		end
		local groups = tasks.groups:get()
		local listed: { [string]: boolean } = {}
		for _, list in { groups.ask, groups.work, groups.done } do
			for _, task in list do
				listed[task.id] = true
				if holds(`{task.title} {task.project or ""} {task.detail}`, typed) then
					add({ id = `task:{task.id}`, group = "tasks", title = task.title, about = task.detail, note = task.project, state = task.state, run = leave(function()
						route.open_session(task.id)
					end) })
				end
			end
		end
		if #typed > 0 then
			for _, c in sessions.now:get().archived or {} do
				if holds(c.title, typed) then
					add({ id = `task:{c.id}`, group = "tasks", title = c.title, about = locale.s("theme.search.archived"), state = "done", run = leave(function()
						route.open_session(c.id)
					end) })
				end
			end
			for _, m in said:get().list do
				if holds(m.text, typed) then
					local where = name_of(m.chat)
					if where ~= "" then
						add({
							id = `said:{m.chat}:{m.message}`,
							group = "said",
							title = m.text,
							about = if m.mine then locale.s("theme.search.you_in", { where = where }) else where,
							note = when(m.at),
							icon = "chat-round-line",
							run = leave(function()
								route.open_session(m.chat)
							end),
						})
					end
				end
			end
			for _, f in files:get().list do
				add({ id = f.id, group = "files", title = f.label, about = f.hint or "", icon = "document", run = leave(opens[f.id]) })
			end
			for _, a in source.actions() do
				local label = control.text(a.label) or ""
				if a.scope ~= "files" and a.session == nil and (a.run or a.page) and holds(`{label} {a.keywords or ""}`, typed) then
					add({
						id = a.id,
						group = "go",
						title = label,
						about = a.section or "",
						note = if a.shortcut then ui.shortcut_text(a.shortcut) else nil,
						icon = a.icon or "arrow-right",
						run = leave(function()
							if a.page then
								source.page(a.page)
							else
								a.run()
							end
						end),
					})
				end
			end
			add({ id = "ask", group = "ask", title = locale.s("theme.search.ask"), about = "", run = leave(ask_lead) })
		else
			for _, id in { "a-new", "a-new-in", "a-project" } do
				for _, a in source.actions() do
					if a.id == id then
						add({ id = id, group = "go", title = control.text(a.label) or "", about = "", note = if a.shortcut then ui.shortcut_text(a.shortcut) else nil, icon = a.icon, run = leave(function()
							if a.page then
								source.page(a.page)
							else
								a.run()
							end
						end) })
					end
				end
			end
		end
		return out
	end)
	ui.effect(function()
		local _ = query:get()
		at:set(1)
	end)
	ui.effect(function()
		local n = #results:get()
		if at:peek() > math.max(1, n) then
			at:set(math.max(1, n))
		end
	end)

	local list, offset = ui.ref(), ui.use_state(0)
	local rows: { [string]: Ref } = {}
	local function show(i: number)
		local f = results:peek()[i]
		local el = if f and rows[f.id] then rows[f.id]:peek() else nil
		local box = list:peek()
		if not el or not box then
			return
		end
		local top = (el.y or 0) - (box.y or 0)
		local h = box.height or 0
		if i == 1 then
			offset:set(0)
		elseif top < 0 then
			offset:set(offset:peek() + top - 8)
		elseif top + ROW > h then
			offset:set(offset:peek() + top + ROW - h + 8)
		end
	end
	local function move(by: number)
		local n = #results:peek()
		if n > 0 then
			at:set((at:peek() - 1 + by) % n + 1)
			show(at:peek())
		end
	end
	local function keys(e: any): boolean
		if e.key == "ArrowDown" or (e.ctrl and e.key == "n") then
			move(1)
			return true
		elseif e.key == "ArrowUp" or (e.ctrl and e.key == "p") then
			move(-1)
			return true
		elseif e.key == "Enter" then
			local f = results:peek()[at:peek()]
			if f and not e["repeat"] then
				runs[f.id]()
			end
			return true
		elseif e.key == "Escape" and query:peek() ~= "" then
			query:set("")
			return true
		end
		return false
	end

	local function sign(f: Found): Node
		return ui.div {
			w = 16,
			h = 16,
			shrink = 0,
			items = "center",
			justify = "center",
			color = "$text.secondary",
			if f.state
				then theme_art.Switch(function(art): Node
					return art.Mark(f.state :: any, 16, #f.id)
				end)
				elseif f.group == "ask" then theme_art.Switch(function(art): Node
					return art.Logo(16)
				end)
				else ds.Icon { name = (f.icon or "arrow-right") :: any, size = 16 },
		}
	end

	local function result(first: Found, i: () -> number, now: () -> Found): Node
		local here = ui.ref()
		rows[first.id] = here
		local function on(): boolean
			return at:get() == i()
		end
		local head = first.group
		return ui.column {
			w_full = true,
			ui.show(function(): boolean
				local before = results:get()[i() - 1]
				return head ~= "ask" and (before == nil or before.group ~= head)
			end, ui.text { ui.t(`theme.search.{head}`), role = "heading", px = "$space.3", h = 28, line_height = 28, text_size = "$font.size.sm", color = "$text.secondary" }),
			ui.row {
				ref = here,
				class = "search-row",
				role = "option",
				selected = on,
				label = function(): string
					local f = now()
					return if f.about ~= "" then `{f.title}, {f.about}` else f.title
				end,
				w_full = true,
				h = ROW,
				px = "$space.3",
				gap = "$space.3",
				items = "center",
				rounded = ui.raw(9, "a result's corner"),
				cursor = "pointer",
				bg = function(): string
					return if on() then "$arbor.selected.flat.bg" else "#00000000"
				end,
				on_pointer_move = function()
					if at:peek() ~= i() then
						at:set(i())
					end
				end,
				on_click = function()
					runs[first.id]()
				end,
				sign(first),
				ui.column {
					grow = 1,
					min_w = 0,
					if head == "ask"
						then ui.rich {
							w_full = true,
							truncate = true,
							text_size = "$font.size.md",
							line_height = 18,
							color = "$text.primary",
							ui.span { ui.t("theme.search.ask"), weight = "$font.weight.medium" },
							ui.span {
								function(): string
									return ` “{string.match(query:get(), "^%s*(.-)%s*$") or ""}”`
								end,
								literal = true,
								color = "$text.secondary",
							},
						}
						else marked(function(): string
							return now().title
						end, words, { size = "$font.size.md", weight = "$font.weight.medium", ink = "$text.primary" }),
					ui.show(function(): boolean
						return now().about ~= ""
					end, function(): Node
						return marked(function(): string
							return now().about
						end, words, { size = "$font.size.sm", weight = "$font.weight.regular", ink = "$text.secondary" })
					end),
				},
				ui.show(function(): boolean
					return (now().note or "") ~= ""
				end, ui.text {
					function(): string
						return now().note or ""
					end,
					literal = true,
					shrink = 0,
					text_size = "$font.size.sm",
					color = "$text.secondary",
					tabular = true,
				}),
				ui.div { w = 16, shrink = 0, color = "$text.secondary", opacity = function(): number
					return if on() then 1 else 0
				end, ds.Icon { name = "return", size = 16 } },
			},
		}
	end

	return ui.column {
		id = "search",
		w_full = true,
		overflow = "hidden",
		rounded = ui.raw(16, "the search box's corner"),
		bg = "$arbor.composer.solid",
		border = 1,
		border_color = "$border.strong",
		shadow = "$arbor.menu.shadow",
		on_mount = function(el)
			anime.animate(el, motion.params({ opacity = { 0, 1 }, y = { -6, 0 }, duration = 160, ease = "out(3)" }) :: any)
		end,
		ui.row {
			w_full = true,
			h = 54,
			shrink = 0,
			pl = ui.raw(20, "the drawn themes' inset"),
			pr = "$space.3",
			gap = "$space.3",
			items = "center",
			ui.div { color = "$text.secondary", ds.Icon { name = "search", size = 16 } },
			ui.input(EditorMenu.on({
				id = "search-words",
				value = query,
				label = ui.t("ds.sidebar.search"),
				placeholder = ui.t("theme.search.hint"),
				placeholder_color = "$text.secondary",
				grow = 1,
				h = 40,
				px = 0,
				border = 0,
				bg = "#00000000",
				focus = { border = 0, outline = 0 },
				text_size = ui.raw(16, "what is searched for"),
				color = "$text.primary",
				on_key = keys,
				on_mount = function(el)
					ui.after(0, function()
						el:focus()
					end)
				end,
			})),
			ui.show(function(): boolean
				return query:get() ~= ""
			end, ds.Button {
				ui.text { ui.t("theme.search.clear"), weight = "$font.weight.regular" },
				tone = "ghost",
				size = "sm",
				text_size = "$font.size.md",
				on_click = function()
					query:set("")
				end,
			}),
		},
		ui.div { w_full = true, h = 1, shrink = 0, bg = "$arbor.page.edge" },
		ui.scroll {
			ref = list,
			offset = offset,
			role = "listbox",
			label = ui.t("ds.sidebar.search"),
			w_full = true,
			max_h = function(): number
				local size = ui.window.size:get() :: any
				local h = if size and size.height and size.height > 1 then size.height else 800
				return math.min(520, math.max(180, h - 220))
			end,
			ui.column {
				w_full = true,
				px = "$space.2",
				pt = ui.raw(6, "over the first group"),
				pb = "$space.2",
				gap = "$arbor.space.hair",
				ui.show(function(): boolean
					return #words() > 0 and #results:get() == 1
				end, ui.text { ui.t("theme.search.none"), px = "$space.3", py = "$space.3", text_size = "$font.size.md", color = "$text.secondary" }),
				ui.each(results, function(f: Found, _i: number, now: State<Found>, index: any): Node
					return result(f, function(): number
						for k, r in results:get() do
							if r.id == f.id then
								return k
							end
						end
						return 0
					end, function(): Found
						return now:get()
					end)
				end, {
					key = function(f: Found): string
						return f.id
					end,
					w_full = true,
				}),
			},
		},
		ui.div { w_full = true, h = 1, shrink = 0, bg = "$arbor.page.edge" },
		ui.row {
			w_full = true,
			h = 38,
			shrink = 0,
			px = ui.raw(20, "the drawn themes' inset"),
			gap = ui.raw(20, "the drawn themes' inset"),
			items = "center",
			key_line("up-down", ui.t("theme.search.keys_move")),
			key_line("return", ui.t("theme.search.keys_open")),
			ui.text { ui.t("theme.search.keys_close"), text_size = "$font.size.sm", color = "$text.secondary" },
		},
	}
end)

function M.Search(props: { open: State<boolean>, source: Source }): Node
	return ui.modal {
		open = props.open,
		label = ui.t("ds.sidebar.search"),
		placement = { x = "center", y = "start", inset = { TOP, 0, 0, 0 } },
		w = W,
		max_w = "94%",
		p = 0,
		gap = 0,
		bg = "#00000000",
		rounded = ui.raw(16, "the search box's corner"),
		build = function(): Node
			return Body { open = props.open, source = props.source }
		end,
	}
end

return M
