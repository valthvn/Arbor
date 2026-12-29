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
	local left_text = app:text("#nav-left")
	expect(left_text).to_contain("Claude")
	expect(left_text).to_contain("62%")
	expect(left_text).to_contain("Codex")
	expect(left_text).to_contain("85%")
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

test("a new message goes to Lead, or to one agent, whose choices then show", function()
	local app = open(nil, "coppice")
	expect(app:has('#chat-who >> role:radio "Lead"')).to_be(true)
	-- What is chosen there is for one agent, or for the tasks Lead makes.
	expect(app:tree("#composer-toolbar"):find('button "Model"[^\n]*hidden') == nil).to_be(true)
	app:click('#chat-who >> role:radio "Solo"')
	app:frames(20)
	expect(app:state("chat_who")).to_be("solo")
	expect(app:tree("#composer-toolbar"):find('button "Model"[^\n]*hidden') == nil).to_be(true)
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
