local ds = require("@ds")
local agents = require("@account/agents")
local provider_cards = require("@app/screens/settings/provider_cards")
local state = require("./state")
local Onboarding = ds.Onboarding

export type Props = { step: number?, count: number?, on_back: () -> (), on_continue: () -> () }

local function now(): agents.Now
	return agents.now:get() :: agents.Now
end

local function shown(): { agents.Agent }
	local out = {}
	for _, a in now().list do
		if a.mark then
			table.insert(out, a)
		end
	end
	return agents.vouched_first(out)
end

local function installed(): { agents.Agent }
	local out = {}
	for _, a in shown() do
		if a.installed then
			table.insert(out, a)
		end
	end
	return out
end

local function kind(): string
	local s = now().state
	if s == "looking" or s == "unavailable" then
		return s
	end
	return if #installed() == 0 then "install" else "found"
end

local function checked(): boolean
	local k = kind()
	return k == "install" or k == "unavailable"
end

local function cards(): Node
	return ui.column {
		w_full = true,
		gap = "$space.4",
		ui.each(ui.computed(installed), function(_a: agents.Agent, _i: number, row: State<agents.Agent>): Node
			return provider_cards.card(row, { settings = false })
		end, { key = provider_cards.by_id }),
	}
end

-- What Lead can run on and isn't here, beside the agents that are.
local function offered(): { agents.Agent }
	local out = {}
	local some = #installed() > 0
	for _, a in shown() do
		if not some or (not a.installed and not agents.experimental(a.id)) then
			table.insert(out, a)
		end
	end
	return out
end

local function install(): Node
	return ds.Settings.Group {
		ui.column {
			w_full = true,
			provider_cards.install_rows(offered, ds.Settings.Rule),
		},
	}
end

local function body(k: string): Node
	local waiting = provider_cards.status_body(k, function()
		return ui.t("onboarding.providers.this_mac"):get()
	end)
	if waiting then
		return waiting
	elseif k == "install" then
		return install()
	end
	-- Without one of them Lead has nothing to think with: they are asked for before the rest.
	local function brainless(): boolean
		for _, a in installed() do
			if not agents.experimental(a.id) then
				return false
			end
		end
		return true
	end
	return ui.column {
		w_full = true,
		gap = "$space.4",
		ui.show(function(): boolean
			return #offered() > 0 and brainless()
		end, install),
		cards(),
		ui.show(function(): boolean
			return #offered() > 0 and not brainless()
		end, install),
	}
end

return function(props: Props): Node
	state.once_a_visit("agents", agents.load)
	return Onboarding.ScrollStep {
		place = "providers",
		step = props.step,
		count = props.count,
		back = Onboarding.Back { on_click = props.on_back },
		aside = ui.show(checked, Onboarding.Quiet { label = ui.t("onboarding.skip_for_now") :: any, on_click = props.on_continue }),
		continue = {
			label = ui.t("common.continue") :: any,
			disabled = function()
				return kind() == "looking" or checked()
			end,
			on_click = props.on_continue,
		},
		form = {
			measure = Onboarding.LIST_MEASURE,
			title = function()
				local k = kind()
				return if k == "install" then ui.t("onboarding.providers.title_install"):get() else ui.t("onboarding.providers.title"):get()
			end :: any,
			body = function()
				local k = kind()
				if k == "looking" then
					return ui.t("onboarding.providers.looking"):get()
				elseif k == "unavailable" then
					return ui.t("onboarding.providers.unavailable"):get()
				elseif k == "install" then
					return ui.t("onboarding.providers.none"):get()
				end
				return ui.t("onboarding.providers.found", { n = #installed() }):get()
			end,
		},
		ui.presence(kind, body, { w_full = true, enter = { opacity = { 0, 1 }, duration = 140 }, exit = { opacity = 0, duration = 80 }, mode = "wait" }),
	}
end
