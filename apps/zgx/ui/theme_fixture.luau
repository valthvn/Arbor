-- The main window as the drawn themes were agreed on: the same tasks, in the same words. `theme_page` is the page shown: home, lead, task, review, call, bot, new_bot, settings, search or terminal.

local shell = require("./shell_fixture") :: any
local sessions = require("@account/sessions")
local route = require("@app/screens/shell/route")
local bots = require("@account/bots") :: any
local nemo = require("@account/nemo") :: any

local NOW, HOUR = os.time(), 3600
-- Midnight.
local DAY = NOW - (NOW % (24 * HOUR))
local function chat(id: string, title: string, project: string, status: string?, ago: number): any
	return { id = id, title = title, project = project, device = "mac", status = status, updated = NOW - ago, created = NOW - ago - HOUR, agent = "claude", harness = "claude-code", cwd = `/work/.copies/{id}` }
end
sessions.now:set({
	state = "ready",
	here = "mac",
	devices = { { id = "mac", name = "MacBook Pro", platform = "macos", here = true } },
	projects = {
		{ id = "atlas", name = "atlas", device = "mac", path = "/work/atlas", git = true },
		{ id = "borealis", name = "borealis", device = "mac", path = "/work/borealis", git = true },
	},
	chats = {
		chat("retry", "Retry loop", "atlas", "approval", 60),
		chat("ship", "Ship 0.4", "atlas", nil, 120),
		chat("docs", "API docs", "atlas", "working", 180),
		chat("images", "Image sorting", "borealis", "working", 240),
		chat("startup", "Faster startup", "atlas", "working", 300),
		chat("offline", "Offline mode", "atlas", nil, HOUR),
		chat("settings", "Settings screen", "borealis", nil, 26 * HOUR),
	},
	archived = {},
	places = { pinned = {}, sections = {} },
	places_ready = true,
} :: any)
-- The colours the app wears in a dark window, whatever this computer's are.
ui.theme.follow_system(false)
ui.theme.current:set("theme-dark")
local api = sessions :: any
api.task_work = function(id: string): any
	return {
		after = function(_, ok: (any) -> ())
			ui.after(0, function()
				ok(if id == "ship" then { isolated = true, additions = 128, deletions = 34 } else nil)
			end)
		end,
	}
end
bots.now:set({
	state = "ready",
	routines = {
		{ id = "r1", bot_id = "watch", instruction = "Check builds and issues", when = { kind = "every", minutes = 60 }, enabled = true, next_at = DAY + 17 * HOUR },
		{ id = "r2", bot_id = "watch", instruction = "Morning report", when = { kind = "weekly", weekdays = { "mon", "tue", "wed", "thu", "fri", "sat", "sun" }, hour = 9, minute = 0 }, enabled = true },
		{ id = "r3", bot_id = "watch", instruction = "Sum up the day", when = { kind = "weekly", weekdays = { "mon", "tue", "wed", "thu", "fri" }, hour = 18, minute = 0 }, enabled = true },
	},
	bots = {
		{ id = "watch", name = "Watch", face = "veille", mission = "Keep an eye on atlas while I’m away. Tell me only what needs me.", project_id = "atlas", chat_id = "bot-watch", paused = false, unread = 2 },
		{ id = "mail", name = "Mail", face = "courrier", mission = "Sort the mail.", chat_id = "bot-mail", paused = false, unread = 0, next_at = NOW + 2 * HOUR },
	},
})
local kept = bots.memory
bots.memory = function(id: string, forget: string?): any
	if id ~= "watch" then
		return kept(id, forget)
	end
	return {
		after = function(_, ok: (any) -> ())
			ui.after(0, function()
				ok({ lines = { "0.4 comes before everything else.", "Build alerts matter, style warnings don’t.", "Keep the reports under five lines." } })
			end)
		end,
	}
end
-- What the engine would find in the conversations.
local search = require("@app/screens/shell/search") :: any
search.look = function(_query: string): any
	return {
		after = function(_, ok: (any) -> ())
			ui.after(0, function()
				ok({
					{ chat = "nemo-1", message = "l2", mine = false, text = "Approve the retry loop first. I’ll line up 0.4 right after.", at = NOW - 60 },
					{ chat = "retry", message = "t3", mine = true, text = "Do uploads retry too?", at = NOW - 900 },
				})
			end)
		end,
	}
end
ui.shared("agents.on_device", {} :: any):set({
	[""] = {
		["claude-code"] = { { id = "c", email = "a@example.test", plan = "Max", active = true, windows = { { label = "5 hours", used = 0.38, resets = DAY + 42 * HOUR } } } },
		codex = { { id = "x", email = "b@example.test", plan = "Plus", active = true, windows = { { label = "5 hours", used = 0.15, resets = DAY + 45 * HOUR } } } },
	},
})

local function user(id: string, text: string): any
	return { id = id, role = "user", text = text }
end
local function agent(id: string, blocks: { any }, more: { [string]: any }?): any
	local text = ""
	for _, b in blocks do
		text ..= (b.text or "") .. "\n\n"
	end
	local m: { [string]: any } = { id = id, role = "assistant", text = text, blocks = blocks }
	for k, v in more or {} do
		m[k] = v
	end
	return m
end
local function said(id: string, text: string): any
	return { id = id, kind = "text", text = text }
end
local function did(id: string, tools: { any }): any
	return { id = id, kind = "tools", tools = tools }
end
local function session(id: string, more: { [string]: any }): any
	local s: { [string]: any } = { id = id, state = "ready", device = "mac", project = "atlas", harness = "claude-code", model = "opus", model_label = "Opus 5.6", effort = "high", access = "supervised" }
	for k, v in more do
		s[k] = v
	end
	return s
end

ui.shared("fixture.chats", {} :: any):set({
	docs = {
		messages = {
			user("d1", "Write the API docs, with one example per route."),
			agent("d2", {
				said("a", "The server has 9 routes. I’m writing one page for each, and running every example to make sure it works."),
				did("b", { { id = "r1", kind = "read", verb = "Read", target = "routes.rs" }, { id = "r2", kind = "write", verb = "Wrote", target = "docs/search.md" } }),
				said("c", "Six pages are done: sign in, projects, tasks, files, search and webhooks. One example failed on the first run. `GET /search` needs a `limit`, and the old README never said so. The page now does."),
			}),
			user("d3", "Good catch. Keep the examples short."),
			agent("d4", {
				said("a", "Will do. Ten lines at most, and I’m trimming the two that ran longer."),
				did("b", { { id = "e1", kind = "edit", verb = "Edited", target = "docs/files.md" }, { id = "e2", kind = "exec", verb = "Ran", target = "cargo test --test docs_examples", output = "   Compiling atlas v0.4.0\n    Finished test profile in 6.2 s\nrunning 6 examples\n    ok  sign_in, projects, tasks, files, search, webhooks" } }),
				said("c", "All six still pass. Notes come next, then settings and export. I’ll tell you when the nine are ready to read."),
			}, { streaming = true, started = NOW - 40 }),
		},
		session = session("docs", { running = true }),
	},
	retry = {
		messages = {
			user("t1", "Network retries never stop. Give up after 5."),
			agent("t2", {
				said("a", "The wait was fixed and nothing ended the loop. It now grows on each try, then returns a clear error on the fifth."),
				did("b", { { id = "e1", kind = "edit", verb = "Edited", target = "client.rs", added = 41, removed = 22 }, { id = "e2", kind = "exec", verb = "Ran", target = "cargo test retry" } }),
				said("c", "The first wait is one second and it doubles each time, so a dead server costs you about 30 seconds instead of forever.\n\nAll 5 tests pass. Nothing else in the project used the old wait."),
			}),
			user("t3", "Do uploads retry too?"),
			agent("t4", { said("a", "Yes, they go through the same client, so they stop after five as well. The upload keeps its place and picks up from there.") }),
		},
		session = session("retry", {
			running = true,
			ask = { request = "p1", kind = "approval", approval = { title = "Push the branch to GitHub?", command = "git push origin retry-loop", for_task = true } },
		}),
	},
	["bot-watch"] = {
		messages = (function(): { any }
			local out: { any } = {
				{ id = "y1", role = "routine", text = "", at_seconds = DAY - 6 * HOUR },
				agent("y2", {
					said("a", "A calm day. Lead finished offline mode, two issues were closed, and nothing is waiting for you."),
					did("b", { { id = "r1", kind = "exec", verb = "Ran", target = "24 checks" }, { id = "r2", kind = "edit", verb = "Closed", target = "2 duplicate issues" } }),
				}, { at_seconds = DAY - 6 * HOUR }),
			}
			for h = 9, 14, 5 do
				table.insert(out, { id = `t{h}`, role = "routine", text = "", at_seconds = DAY + h * HOUR })
				table.insert(out, agent(`a{h}`, { said("a", if h == 9
					then "Quiet night. The build passed and nobody opened an issue."
					else "Two things since this morning. The first one blocks 0.4.\n\n- **The Windows build fails**: Since 13:42. The installer is missing a font.\n- **Search is slow on large projects**: New issue, 3 people hit it. It can wait.") }, { at_seconds = DAY + h * HOUR, marker = if h == 9 then "nothing_new" else nil }))
			end
			table.insert(out, user("q", "Is the search one easy to fix?"))
			table.insert(out, agent("r", { said("a", "Probably. It reads every file again on each key press. Keeping the results between two presses should be enough, and Lead can fit it in after 0.4.") }))
			return out
		end)(),
		session = session("bot-watch", { model_label = "Opus 5.6", effort = "high" }),
	},
	["nemo-1"] = {
		messages = {
			user("l1", "Get 0.4 out today. The docs can follow."),
			agent("l2", { said("a", "0.4 is blocked by the retry fix, so I started there. It’s ready and only needs your OK to push. The docs, image sorting and startup work are running on their own copies, so nothing collides.\n\nApprove the retry loop first. I’ll line up 0.4 right after.") }),
			user("l3", "What’s left before we can ship?"),
			agent("l4", { said("a", "Two things. Your OK on the retry loop, then a look at the changes in 0.4. After that I tag the release and post the notes.") }),
		},
		session = session("nemo-1", { project = nil }),
	},
})
nemo.open = function(): any
	return {
		after = function(_, ok: (any) -> ())
			ui.after(0, function()
				ok({ chatId = "nemo-1" })
			end)
		end,
	}
end
local fixture_brains = ui.state("nemo_brains", {} :: any)
nemo.brain = function(): any
	return {
		after = function(_, ok: (any) -> ())
			ui.after(0, function()
				ok(fixture_brains:peek())
			end)
		end,
	}
end
nemo.set_brain = function(brain: any): any
	local next_brains = { chosen = brain, next = brain }
	fixture_brains:set(next_brains)
	return {
		after = function(_, ok: (any) -> ())
			ui.after(0, function()
				ok(next_brains)
			end)
		end,
	}
end

local page = ui.state("theme_page", "home")
ui.effect(function()
	local now = page:get()
	ui.after(0, function()
		if now == "home" or now == "typed" or now == "sent" or now == "spoken" or now == "search" then
			route.new_chat()
		elseif now == "settings" then
			route.settings("main")
		else
			route.open_session(if now == "bot" or now == "new_bot" then "bot-watch" elseif now == "lead" or now == "call" then "nemo-1" elseif now == "task" or now == "terminal" then "docs" else "retry")
		end
		if now == "search" then
			ui.after(200, function()
				search.words:set("retry")
				local view = require("@app/screens/shell/view") :: any
				view.palette:set(true)
			end)
		end
		if now == "terminal" then
			require("@app/screens/shell/terminal_dock").toggle()
		end
		local text = require("@app/screens/chat/shared").text
		require("@app/screens/chat/shared").sent:set(if now == "sent" then { n = 3 } else nil)
		text:set(if now == "typed" then "Fix the login bug, write its tests, then update the changelog" else "")
		ui.shared("dictation", { phase = "idle" } :: any):set({ phase = if now == "spoken" then "listening" else "idle", target = "main" })
		if now == "new_bot" then
			ui.after(50, function()
				local form = require("@app/screens/bots/form") :: any
				require("@app/screens/bots/new").show()
				form.fields.name:set("Triage")
				form.fields.mission:set("Read each new issue. Group the duplicates and tell me which ones matter.")
				form.fields.project:set("atlas")
			end)
		end
		nemo.line:set({ phase = if now == "call" then "listening" else "off", muted = false, heard = if now == "call" then { n = 1, text = "Is 0.4 good to go?" } else nil })
		nemo.reply:set(if now == "call" then { message = "m", text = "Almost. The retry fix is ready, it only needs your OK to push. Want me to read you the change?", done = true } else nil)
	end)
end)

-- Wearing a theme, as the app does it (src/themes.rs). Its own palettes are there in the app's pictures (src/audit_shots.rs); a test has these.
local library = require("@ds/palettes").library()
if #(library:peek().list or {}) == 0 then
	local list = {}
	for _, id in { "obsidian", "coppice", "aloft" } do
		local quiet = {}
		for _ = 1, 12 do
			table.insert(quiet, "#c0c8d0")
		end
		table.insert(list, {
			id = id, name = id, kind = "dark", background = "#080a0d", raised = "#262c36", card = "#0f1217", text = "#eef1f5", muted = "#98a0ac", faint = "#737b88",
			accent = "#eef1f5", danger = "#ea8c83", warning = "#ffcf70", success = "#74c592", syntax = quiet,
		})
	end
	library:set({ state = "ready", list = list, entries = {}, chosen = {} })
end
local host = require("@app/screens/settings/host") :: any
local invoke = host.invoke
host.invoke = function(name: string, args: any)
	if name ~= "themes.wear" then
		return invoke(name, args)
	end
	local now = table.clone(library:peek())
	now.chosen = { dark = args }
	library:set(now)
	return nil
end

return shell
