-- The pages of the drawn themes beyond the conversation: a Bot and a new one, the search, the settings in the page, the terminal under a task, and what the box to write in shows.

local function open(page: string, theme: string?): any
	local app = mount("theme_fixture.luau")
	app:resize(1360, 860)
	app:frames(20)
	local now = table.clone(app:state("themes.library") :: any)
	now.chosen = { dark = theme or "coppice" }
	app:set_state("themes.library", now)
	app:set_state("theme_page", page)
	app:frames(60)
	return app
end

test("a Bot's page says its mission, its Routines and what it remembers, beside what it said", function()
	local app = open("bot")
	local side = app:tree("#bot-side")
	for _, words in { "Keep an eye on atlas", "Check builds and issues", "Every hour", "Weekdays at 18:00", "0.4 comes before everything else." } do
		expect(side:find(words, 1, true) ~= nil).to_be(true)
	end
	expect(app:has("#bot-tabs")).to_be(false)
end)

test("each thing a Bot found is listed, and given to Lead once", function()
	local app = open("bot")
	expect(app:count(".finding")).to_be(2)
	expect(app:count(".finding-give")).to_be(2)
	app:click('role:button "Give to Lead: The Windows build fails"')
	app:frames(20)
	expect(app:count(".finding-give")).to_be(1)
	expect(app:tree("#shell-conversation"):find("With Lead", 1, true) ~= nil).to_be(true)
end)

test("a new Bot needs a name and something to do, and a starting point gives both", function()
	local app = open("bot")
	app:click("#titlebar-new-bot")
	app:frames(20)
	expect(app:has("#bot-new")).to_be(true)
	expect(app:tree("#bot-new-create"):find("disabled", 1, true) ~= nil).to_be(true)
	app:click("#bot-new-start-day")
	app:frames(20)
	expect(app:tree("#bot-new-create"):find("disabled", 1, true)).to_be(nil)
	expect(app:text("#bot-new-line"):find("Every day at 18:00", 1, true) ~= nil).to_be(true)
	app:click("#bot-new-may-tell")
	app:click("#bot-new-create")
	app:frames(40)
	expect(app:has("#bot-new")).to_be(false)
	expect(app:tree("#nav-bots"):find("Evening", 1, true) ~= nil).to_be(true)
end)

test("leaving a new Bot for another page puts it away", function()
	local app = open("new_bot")
	expect(app:has("#bot-new")).to_be(true)
	app:click("#nav-new")
	app:frames(20)
	expect(app:has("#bot-new")).to_be(false)
end)

test("the search finds tasks and what was said, and offers Lead last", function()
	local app = open("search")
	app:wait(600)
	app:frames(20)
	for _, name in { "Retry loop, needs your OK", "Do uploads retry too?, You, in Retry loop", "Ask Lead" } do
		expect(app:has(`role:option "{name}"`)).to_be(true)
	end
	app:click("#search-words")
	app:frames(5)
	app:key("Enter")
	app:frames(30)
	expect(app:tree("#search"):find("hidden", 1, true) ~= nil).to_be(true)
	expect(app:tree("#page-title"):find("Retry loop", 1, true) ~= nil).to_be(true)
end)

test("the settings stand in the page, the tasks beside them, and every page of theirs is still there", function()
	local app = open("settings")
	expect(app:has("#nav")).to_be(true)
	expect(app:has("#settings-main")).to_be(true)
	for _, id in { "look", "agents", "access", "notify", "general", "appearance", "nemo", "subscriptions", "projects", "shortcuts", "advanced" } do
		expect(app:has(`#settings-nav-{id}`)).to_be(true)
	end
	app:click("#settings-nav-general")
	app:frames(20)
	expect(app:has("#settings-main")).to_be(false)
	expect(app:has("#settings-nav-notifications")).to_be(true)
end)

test("what a new task may do is chosen in the settings, and kept", function()
	local app = open("settings")
	app:click("#settings-access-choice-supervised")
	app:frames(10)
	expect(app:tree("#settings-access-choice-supervised"):find("checked", 1, true) ~= nil).to_be(true)
	expect((app:state("chat_new_defaults") :: any).access).to_be("supervised")
end)

test("the terminal opens under a task, with the commands its agent ran", function()
	local app = open("task")
	expect(app:has("#terminal-under")).to_be(false)
	app:click("#titlebar-terminal")
	app:frames(20)
	expect(app:tree("#terminal-agent"):find("cargo test --test docs_examples", 1, true) ~= nil).to_be(true)
	expect(app:tree("#terminal-agent"):find("Compiling atlas", 1, true) ~= nil).to_be(true)
	app:click("#terminal-under-close")
	app:frames(20)
	expect(app:has("#terminal-under")).to_be(false)
end)

test("what is written for Lead is listed as the tasks it would make, from two on", function()
	local app = open("typed")
	local band = app:tree("#composer-band")
	for _, words in { "Fix the login bug", "Write its tests", "Update the changelog" } do
		expect(band:find(words, 1, true) ~= nil).to_be(true)
	end
	expect(app:has("#home-starts")).to_be(false)
	expect(open("home"):has("#home-starts")).to_be(true)
end)

test("a question can be answered in words, which take the place of a yes", function()
	local app = open("review")
	expect(app:has('role:button "Allow"')).to_be(true)
	app:type("#ask-say", "Only the retry commit")
	app:frames(10)
	expect(app:has('role:button "Allow"')).to_be(false)
	expect(app:has("#ask-send")).to_be(true)
end)
