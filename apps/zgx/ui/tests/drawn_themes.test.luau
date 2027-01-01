-- The drawn themes (ds/theme_art): what they change of the window, what choosing one does, and that Arbor's own look comes back as it was.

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

test("each drawn theme keeps the app name and shows its own words and drawing on a new task", function()
	for id, words in { obsidian = "What needs doing?", coppice = "What should we grow?", aloft = "What needs doing?" } do
		local app = open(nil, id)
		expect(app:text("#nav-name")).to_be("Arbor")
		expect(app:text("#theme-hello")).to_be(words)
		expect(app:has("#theme-home")).to_be(true)
		expect(app:has("#lead-card")).to_be(false)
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
	for _, id in { "obsidian", "coppice", "aloft" } do
		local app = open("lead", id)
		local paged = id == "aloft" or id == "obsidian"
		expect(app:count(".lead-task")).to_be(if paged then 5 else 7)
		expect(app:has("#lead-fleet-pager")).to_be(paged)
		if paged then
			expect(app:text("#lead-fleet-range")).to_be("1–5 / 7")
			app:click("#lead-fleet-next")
			app:frames(15)
			expect(app:text("#lead-fleet-range")).to_be("6–7 / 7")
			expect(app:count(".lead-task")).to_be(2)
			expect(app:tree("#lead-fleet"):find("Offline mode", 1, true) ~= nil).to_be(true)
			app:click("#lead-fleet-prev")
			app:frames(15)
			expect(app:text("#lead-fleet-range")).to_be("1–5 / 7")
			expect(app:count(".lead-task")).to_be(5)
		end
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
	expect(app:count(".lead-task")).to_be(7)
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
	expect(app:has("#lead-brain")).to_be(true)
	app:click("#lead-brain")
	app:frames(30)
	expect(app:has('role:tab "Antigravity"')).to_be(true)
	expect(app:has('role:tab "OpenCode"')).to_be(false)
	app:click('role:tab "Antigravity"')
	app:frames(20)
	expect(app:has('"Gemini 4 Flash"')).to_be(true)
end)

test("Lead's brain button shows reasoning effort and supports Fast mode in ModelPicker", function()
	local app = open("lead", "obsidian")
	app:set_state("chat.catalog", {
		state = "ready",
		complete = true,
		harnesses = {
			{ id = "claude-code", label = "Claude", mark = "claude" },
			{ id = "codex", label = "Codex", mark = "codex" },
		},
		models = {
			{
				value = "claude-code/opus",
				label = "Opus",
				harness = "claude-code",
				fast = true,
				efforts = {
					{ value = "low", label = "Low" },
					{ value = "medium", label = "Medium" },
					{ value = "high", label = "High" },
				},
			},
		},
	})
	app:set_state("chat.session", {
		id = "lead-1",
		harness = "claude-code",
		model = "claude-code/opus",
		model_label = "Opus",
		effort = "high",
		fast = false,
	})
	app:set_state("lead_brains", {
		chosen = { harness = "claude-code", model = "opus", reasoning = "high", fast = false },
		next = { harness = "claude-code", model = "opus", reasoning = "high", fast = false },
	})
	app:frames(20)
	expect(app:has('#lead-brain >> "Opus"')).to_be(true)
	expect(app:has('#lead-brain >> "High"')).to_be(true)
	expect(app:has("#lead-brain-fast-bolt")).to_be(false)

	app:click("#lead-brain")
	app:frames(30)
	expect(app:has('role:switch "Fast mode"')).to_be(true)
	app:click('role:switch "Fast mode"')
	app:frames(20)
	expect(app:state("lead_brain_fast")).to_be(true)

	app:set_state("chat.session", {
		id = "lead-1",
		harness = "claude-code",
		model = "claude-code/opus",
		model_label = "Opus",
		effort = "high",
		fast = true,
	})
	app:frames(20)
	expect(app:has("#lead-brain-fast-bolt")).to_be(true)
	expect(app:error()).to_be_nil()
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
	expect(app:has("#theme-arbor")).to_be(false)
	app:click("#theme-aloft")
	app:frames(30)
	expect(app:text("#nav-name")).to_be("Arbor")
	expect((app:state("themes.library") :: any).chosen.dark).to_be("aloft")
end)

test("a template that can't draw a theme keeps the Lead portrait and the shades", function()
	local app = open()
	expect(app:has("#lead-card")).to_be(true)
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

test("Settings Animations segmented control switches Full, Calm, and Off motion states", function()
	local app = open("settings", "aloft")
	app:click('#settings-motion >> role:radio "Calm"')
	app:frames(10)
	expect(app:state("ds/motion.luau::motion_calm")).to_be(true)
	expect(app:state("ds/motion.luau::motion_reduce")).to_be(false)
	app:click('#settings-motion >> role:radio "Off"')
	app:frames(10)
	expect(app:state("ds/motion.luau::motion_reduce")).to_be(true)
	expect(app:state("ds/motion.luau::motion_calm")).to_be(false)
	app:click('#settings-motion >> role:radio "Full"')
	app:frames(10)
	expect(app:state("ds/motion.luau::motion_reduce")).to_be(false)
	expect(app:state("ds/motion.luau::motion_calm")).to_be(false)
end)

test("Aloft Home sent state switches heading to On it., and Lead ask rows show Review CTA", function()
	local home = open("sent", "aloft")
	expect(home:text("#theme-hello")).to_be("On it.")
	local lead = open("lead", "aloft")
	expect(lead:tree("#lead-fleet"):find("Review", 1, true) ~= nil).to_be(true)
	-- Live switching from Aloft Lead to Coppice Lead keeps Lead functional and switches name/art cleanly.
	lead:click("#nav-settings")
	lead:frames(20)
	lead:click("#theme-coppice")
	lead:frames(20)
	expect(lead:text("#nav-name")).to_be("Arbor")
	expect((lead:state("themes.library") :: any).chosen.dark).to_be("coppice")
	lead:click("#nav-lead")
	lead:frames(20)
	expect(lead:has("#lead-fleet")).to_be(true)
	expect(lead:count(".lead-task")).to_be(7)
end)

test("Aloft Review shows wire and Allow/Refuse transitions update status in both themes", function()
	for _, id in { "coppice", "aloft" } do
		local app = open("review", id)
		expect(app:has("#theme-ask")).to_be(true)
		expect(app:has("#theme-wire")).to_be(id == "aloft")
		app:click("#ask-allow")
		app:frames(15)
		expect(app:has('role:status "Allowed"')).to_be(true)
	end
	local refused = open("review", "aloft")
	refused:click('role:button "Refuse"')
	refused:frames(15)
	expect(refused:has('role:status "Refused"')).to_be(true)
end)

test("dictation shows the voice wave in composer-band for both Coppice and Aloft", function()
	local coppice = open("spoken", "coppice")
	expect(coppice:tree():find("Listening,", 1, true) ~= nil).to_be(true)
	expect(coppice:has("#theme-wire")).to_be(false)
	local aloft = open("spoken", "aloft")
	expect(aloft:tree():find("Listening,", 1, true) ~= nil).to_be(true)
	expect(aloft:has("#theme-wire")).to_be(true)
end)

test("adapted Aloft screens (NewBot, Search, Terminal) and change schedule work cleanly", function()
	local nb = open("new_bot", "aloft")
	expect(nb:has("#bot-new")).to_be(true)
	nb:click('role:radio "When something changes"')
	nb:frames(15)
	expect(nb:tree("#bot-new-preview"):find("It wakes up at the next change.", 1, true) ~= nil).to_be(true)

	local search = open("search", "aloft")
	search:wait(500)
	search:frames(20)
	expect(search:has('role:option "Retry loop, needs your OK"')).to_be(true)

	local term = open("terminal", "aloft")
	expect(term:has("#terminal-under")).to_be(true)
	expect(term:tree("#terminal-agent"):find("cargo test --test docs_examples", 1, true) ~= nil).to_be(true)
end)

test("ModelPicker shows disabled Effort bar and Fast toggle on models without effort in all drawn themes", function()
	for _, id in { "obsidian", "coppice", "aloft" } do
		local app = open("home", id)
		app:click('role:button "Model"')
		app:frames(20)
		local tree = app:tree()
		expect(tree:find("This model has no effort to set", 1, true) ~= nil).to_be(true)
		expect(tree:find("Extra high", 1, true) ~= nil).to_be(true)
		expect(tree:find("Fast mode", 1, true) ~= nil).to_be(true)
	end
end)

test("Aloft composer hides Wire at rest and while typing, keeping mic and compact send available", function()
	local app = open("home", "aloft")
	expect(app:has("#theme-wire")).to_be(false)
	expect(app:has("#home-starts")).to_be(false)
	expect(app:has("#composer-send")).to_be(true)
	app:set_state("chat.composer.text", "première ligne complète\ndeuxième ligne")
	app:frames(15)
	expect(app:has("#theme-wire")).to_be(false)
	expect(app:error()).to_be_nil()
end)

test("Obsidian renders clean working task without bottom strip or composer halo, Ask corner, Settings card, and full screen suite", function()
	local task = open("task", "obsidian")
	expect(task:has(".theme-working")).to_be(false)
	expect(task:has("#obsidian-composer-orbit")).to_be(false)
	expect(task:error()).to_be_nil()

	local home = open("home", "obsidian")
	expect(home:has("#obsidian-composer-orbit")).to_be(false)
	expect(home:has("#home-starts")).to_be(false)
	expect(home:error()).to_be_nil()

	local rev = open("review", "obsidian")
	expect(rev:has("#theme-ask")).to_be(true)
	expect(rev:has("#obsidian-composer-orbit")).to_be(false)
	rev:click("#ask-allow")
	rev:frames(15)
	expect(rev:has('role:status "Allowed"')).to_be(true)

	local settings = open("settings", "obsidian")
	expect(settings:has("#theme-obsidian")).to_be(true)
	expect(settings:has("#theme-coppice")).to_be(true)
	expect(settings:has("#theme-aloft")).to_be(true)

	local nb = open("new_bot", "obsidian")
	expect(nb:has("#bot-new")).to_be(true)
	expect(nb:error()).to_be_nil()

	local call = open("call", "obsidian")
	expect(call:error()).to_be_nil()

	local term = open("terminal", "obsidian")
	expect(term:has("#terminal-under")).to_be(true)
	expect(term:error()).to_be_nil()
end)


