local function node(app: any, kind: string, label: string): string?
	for line in app:tree():gmatch("[^\n]+") do
		if line:find(` {kind} "{label}"`, 1, true) then
			return line:match("@(%d+)")
		end
	end
	return nil
end

local function settle(app: any)
	app:frames(30)
end

local function same(app: any, kind: string, label: string, was: string?)
	expect(`{label} @{node(app, kind, label)}`).to_be(`{label} @{was}`)
end

test("a search keeps the rows it still finds", function()
	local app = mount("demo_fixture.luau")
	app:resize(1000, 760)
	app:set_state("test_demo", "plugins")
	settle(app)
	local linear = node(app, "text", "Linear")
	expect(linear).never.to_be_nil()
	app:type('role:textbox "Search"', "i")
	settle(app)
	same(app, "text", "Linear", linear)
end)
