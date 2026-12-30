-- The drawn themes (ds/theme_art): what they change of the window, what choosing one does, and that Helm's own look comes back as it was.

local SCHEME = "screens/onboarding/state.luau::appearance"

local function open(page: string?, theme: string?): any
	local app = mount("theme_fixture.luau")
	app:resize(1360, 860)
	app:frames(20)
	if theme then
		local now = table.clone(app:state("themes.library") :: any)
		now.chosen = { dark = theme }
		app:set_state("themes.library", now)
	end
	if page then
		app:set_state("theme_page", page)
	end
	app:frames(40)
	return app
end

test("each drawn theme has its own name, words and drawing on a new task", function()
	for id, words in { coppice = "What should we grow?", aloft = "What needs doing?" } do
		local app = open(nil, id)
		expect(string.lower(app:text("#nav-name"))).to_be(id)
		expect(app:text("#theme-hello")).to_be(words)
		expect(app:has("#theme-home")).to_be(true)
		expect(app:has("#nemo-card")).to_be(false)
		expect(app:has("#page-shades")).to_be(true)
		expect(app:count(".corner-shade")).to_be(0)
	end
end)

test("the tasks are listed by whose turn it is, changes to look at among them", function()
	local app = open(nil, "coppice")
	expect(app:tree("#nav-ask"):find("Retry loop", 1, true) ~= nil).to_be(true)
	expect(app:tree("#nav-ask"):find("Ship 0.4", 1, true) ~= nil).to_be(true)
	expect(app:tree("#nav-work"):find("API docs", 1, true) ~= nil).to_be(true)
	expect(app:tree("#nav-done"):find("Offline mode", 1, true) ~= nil).to_be(true)
	expect(app:tree("#nav-bots"):find("Watch", 1, true) ~= nil).to_be(true)
end)

test("Lead's page draws what they have in hand, each a press from its task", function()
	for _, id in { "coppice", "aloft" } do
		local app = open("lead", id)
		expect(app:count(".lead-task")).to_be(5)
		expect(app:has("#lead-call-start")).to_be(true)
		app:click('#lead-fleet >> role:button "API docs, Working"')
		app:frames(20)
		expect(app:has("#lead-fleet")).to_be(false)
		expect(app:tree("#page-title"):find("API docs", 1, true) ~= nil).to_be(true)
	end
end)

test("a new task is always solo with no Lead/Solo split, and Lead stays always clickable and callable from the sidebar", function()
	local app = open(nil, "coppice")
	expect(app:has("#chat-who")).to_be(false)
	expect(app:tree("#composer-toolbar"):find('button "Model"[^\n]*hidden') == nil).to_be(true)
	expect(app:has("#nav-lead")).to_be(true)
	expect(app:has("#nav-lead-call")).to_be(true)
	app:click("#nav-lead")
	app:click("#nav-lead")
	app:frames(20)
	expect(app:has("#lead-fleet")).to_be(true)
	expect(app:has("#lead-call-start")).to_be(true)
	app:click("#nav-settings")
	app:frames(20)
	expect(app:has("#lead-fleet")).to_be(false)
	app:click("#nav-lead")
	app:frames(20)
	expect(app:has("#lead-fleet")).to_be(true)
	-- Returning from New task to Lead keeps Lead's Fleet visible, even after all tasks settle to done.
	app:click("#nav-new")
	app:frames(20)
	expect(app:has("#lead-fleet")).to_be(false)
	local now = table.clone(app:state("sessions") :: any)
	local settled = {}
	for i, c in now.chats do
		local copy = table.clone(c)
		copy.status = nil
		copy.working_since = nil
		settled[i] = copy
	end
	now.chats = settled
	app:set_state("sessions", now)
	app:set_state("chat.asks", {})
	app:set_state("account/task_changes.luau::task_changes", {})
	app:click("#nav-lead")
	app:frames(20)
	expect(app:has("#lead-fleet")).to_be(true)
	expect(app:count(".lead-task")).to_be(5)
end)

test("Lead's brain picker uses the modern ModelPicker and offers Antigravity", function()
	local app = open("lead", "aloft")
	app:set_state("chat.catalog", {
		state = "ready",
		complete = true,
		harnesses = {
			{ id = "claude-code", label = "Claude", mark = "claude" },
			{ id = "codex", label = "Codex", mark = "codex" },
			{ id = "antigravity", label = "Antigravity", mark = "antigravity" },
			{ id = "opencode", label = "OpenCode", mark = "opencode" },
		},
		models = {
			{ value = "claude-code/sonnet", label = "Sonnet", harness = "claude-code" },
			{ value = "codex/gpt-5", label = "GPT-5", harness = "codex" },
			{ value = "antigravity/gemini-4-flash", label = "Gemini 4 Flash", harness = "antigravity" },
			{ value = "opencode/other", label = "Other", harness = "opencode" },
		},
	})
	app:frames(20)
	expect(app:has("#nemo-brain")).to_be(true)
	app:click("#nemo-brain")
	app:frames(30)
	expect(app:has('role:button "Antigravity"')).to_be(true)
	expect(app:has('role:button "OpenCode"')).to_be(false)
	app:click('role:button "Antigravity"')
	app:frames(20)
	expect(app:has('"Gemini 4 Flash"')).to_be(true)
end)

test("a task at work shows the theme's drawing before the box to write in, or along the words", function()
	expect(open("task", "aloft"):has(".theme-working")).to_be(true)
	local app = open("task", "coppice")
	expect(app:has(".theme-working")).to_be(false)
	expect(app:has(".theme-along")).to_be(true)
end)

test("a question carries the theme's sign, and allowing it is the one thing in its colour", function()
	local app = open("review", "aloft")
	expect(app:has("#theme-ask")).to_be(true)
	expect(app:has('role:button "Allow"')).to_be(true)
	expect(app:has('role:button "Refuse"')).to_be(true)
end)

test("choosing a theme wears it at once, always in the dark, and there is no other look to go back to", function()
	local app = open("settings", "coppice")
	app:set_state(SCHEME, "light")
	app:frames(20)
	expect(app:has("#nav-name")).to_be(true)
	expect(app:has("#theme-helm")).to_be(false)
	app:click("#theme-aloft")
	app:frames(30)
	expect(string.lower(app:text("#nav-name"))).to_be("aloft")
	expect((app:state("themes.library") :: any).chosen.dark).to_be("aloft")
end)

test("a template that can't draw a theme keeps the captain and the shades", function()
	local app = open()
	expect(app:has("#nemo-card")).to_be(true)
	expect(app:has("#nav")).to_be(false)
	expect(app:has("#theme-home")).to_be(false)
	expect(app:has("#page-card")).to_be(false)
end)

test("with motion reduced a theme's drawing stands still, all there", function()
	local app = open(nil, "coppice")
	app:set_state("ds/motion.luau::motion_reduce", true)
	app:frames(20)
	expect(app:has("#theme-home")).to_be(true)
end)
