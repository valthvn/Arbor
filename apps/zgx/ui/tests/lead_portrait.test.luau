-- Lead's face says what they are doing, to the eye and to a screen reader.

local MOODS = {
	{ "idle", "Lead", "Ask me anything." },
	{ "listening", "Lead, listening", "Listening" },
	{ "thinking", "Lead, thinking", "Thinking" },
	{ "speaking", "Lead, speaking", "Speaking" },
}

local function open(): any
	local app = mount("shell_fixture.luau")
	app:resize(1200, 800)
	app:frames(20)
	app:click("#lead-card")
	app:frames(40)
	return app
end

test("each thing Lead does has a name, on the card, and in the centre once the sidebar is away", function()
	local app = open()
	for _, it in MOODS do
		if it[1] ~= "idle" then
			app:command(`fixture.lead_{it[1]}`)
			app:frames(20)
		end
		expect(app:has(`#lead-card >> role:img "{it[2]}"`)).to_be(true)
		expect(app:has(`#lead-card >> "{it[3]}"`)).to_be(true)
	end
	expect(app:has(`#lead-welcome >> role:img "{MOODS[#MOODS][2]}"`)).to_be(false)
	app:command("shell.toggle_sidebar")
	app:frames(40)
	expect(app:has(`#lead-welcome >> role:img "{MOODS[#MOODS][2]}"`)).to_be(true)
	expect(app:error()).to_be_nil()
end)

test("outside a call, Lead thinks while an answer is on its way", function()
	local app = open()
	app:command("fixture.lead_busy")
	app:frames(20)
	expect(app:has('#lead-card >> "Thinking"')).to_be(true)
end)
