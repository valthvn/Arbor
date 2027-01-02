-- Shared agent-card wiring reused by onboarding and Settings → Providers.

local ds = require("@ds")
local agents = require("@account/agents")
local toast = require("@ds/toast")

local M = {}

export type CardOpts = {
	settings: boolean,
	registry_controls: boolean?,
	cant_reach: ((device: string) -> string)?,
	device_name: (() -> string)?,
	on_settings: ((id: string) -> ())?,
	on_update: ((id: string, name: string) -> ())?,
	on_terminal: ((id: string, name: string, command: string) -> ())?,
	on_reset: ((account_id: string?) -> ())?,
	on_dismiss_reset: ((account_id: string?) -> ())?,
}

function M.by_id(a: agents.Agent): string
	return a.id
end

function M.card(row: State<agents.Agent>, opts: CardOpts): Node
	local first = row:peek()
	local id = first.id
	local on = ui.use_state(first.enabled)
	local engine_said = first.enabled
	ui.effect(function()
		local said, flipped = row:get().enabled, on:get()
		if said ~= engine_said then
			engine_said = said
			if flipped ~= said then
				on:set(said)
			end
		elseif flipped ~= said then
			agents.set_enabled(id, flipped)
		end
	end)
	local props: { [string]: any } = {
		provider = {
			id = id,
			name = first.name,
			mark = first.mark,
			icon = (first :: any).icon,
			experimental = agents.experimental(id),
		},
		version = function()
			return row:get().version
		end,
		accounts = function()
			return row:get().accounts :: any
		end,
		foot = function()
			return row:get().login
		end,
		enabled = on,
		active = function()
			for _, acc in row:get().accounts do
				if acc.active then
					return acc.email
				end
			end
			return nil
		end,
		settings = opts.settings,
		on_add = function()
			agents.sign_in(id)
		end,
		groups = if first.groups
			then function()
				return (row:get().groups or {}) :: any
			end
			else nil,
		login_for = function(): string?
			return row:get().login_for
		end,
		on_add_to = function(provider: string)
			agents.sign_in_to(id, provider)
		end,
		on_add_key = function(provider: string, key: string, name: string?, base_url: string?): any
			return agents.add_key(id, provider, key, name, base_url)
		end,
		on_rename = function(acc, name: string): any
			return agents.rename(id, acc.id, name)
		end,
		key_request = function(): string?
			local agent, provider = string.match(agents.key_request:get(), "^([^:]+):(.+)$")
			return if agent == id then provider else nil
		end,
		key_request_seen = function()
			agents.key_request:set("")
		end,
		on_code = function(code: string)
			agents.complete(id, code)
		end,
		settle = function(next: string)
			local login = row:peek().login
			if next == "waiting" then
				agents.retry(row:peek())
			elseif login == "waiting" or login == "code" then
				agents.cancel(id)
			else
				agents.dismiss(id)
			end
		end,
		on_switch = function(acc)
			if acc.id then
				agents.switch(id, acc.id):after(function() end, function(err: any)
					local message = if type(err) == "table" then err.message else nil
					toast.show {
						title = ui.t("settings.providers.couldnt_switch"):get(),
						body = if message == "offline"
							then (if opts.cant_reach and opts.device_name then opts.cant_reach(opts.device_name()) else nil)
							else message,
						tone = "danger",
					}
				end)
			end
		end,
		on_remove = function(acc)
			if acc.id then
				agents.remove(id, acc.id)
			end
		end,
	}
	if opts.on_settings then
		local cb = opts.on_settings
		props.on_settings = function()
			cb(id)
		end
	end
	if opts.on_reset then
		local cb = opts.on_reset
		props.on_reset = function(acc)
			cb(acc.id)
		end
	end
	if opts.on_dismiss_reset then
		local cb = opts.on_dismiss_reset
		props.on_dismiss_reset = function(acc)
			if acc.id then
				cb(acc.id)
			end
		end
	end
	if opts.registry_controls then
		props.latest = function()
			return (row:get() :: any).latest
		end
		props.updating = function()
			return (row:get() :: any).updating == true
		end
		props.sign_in_only = (first :: any).registry == true
		props.login_note = function(): string?
			return (row:get() :: any).login_note
		end
		props.terminal = function(): boolean
			return (row:get() :: any).login_command ~= nil
		end
		props.login_page = function(): boolean
			return (row:get() :: any).login_page ~= nil
		end
		props.on_open_page = function()
			agents.open_page(id)
		end
		props.login_code = function(): string?
			return (row:get() :: any).login_code
		end
		props.signed_in = function(): boolean?
			return (row:get() :: any).signed_in
		end
		props.signed_in_as = function(): string?
			return (row:get() :: any).signed_in_as
		end
		props.can_sign_out = function(): boolean
			return (row:get() :: any).can_sign_out == true
		end
		props.signing_out = function(): boolean
			return (row:get() :: any).signing_out == true
		end
		props.on_sign_out = function()
			agents.sign_out(id)
		end
		props.login_methods = function()
			return (row:get() :: any).login_methods or {}
		end
		props.on_sign_in_with = function(method: string)
			agents.sign_in_with(id, method)
		end
		props.on_key = function(var: string, value: string)
			agents.set_key(id, var, value)
		end
		if opts.on_terminal then
			local cb = opts.on_terminal
			props.on_terminal = function()
				local command = (row:peek() :: any).login_command
				if command then
					cb(id, first.name, command)
				end
			end
		end
		if opts.on_update then
			local cb = opts.on_update
			props.on_update = function()
				cb(id, first.name)
			end
		end
	end
	return ds.ProviderCard.Card(props :: any)
end

function M.install_row(row: State<agents.Agent>): Node
	local a = row:peek()
	return ds.ProviderCard.InstallRow({
		id = a.id,
		name = a.name,
		mark = a.mark,
		icon = a.icon,
		manual = not a.can_install,
		experimental = agents.experimental(a.id),
	}, function()
		return row:get().installing
	end, function()
		agents.install(a.id)
	end)
end

function M.install_rows(list: () -> { agents.Agent }, rule: () -> Node): Node
	local computed = ui.computed(list)
	local function top(): string?
		local l = computed:get()
		return if l[1] then l[1].id else nil
	end
	return ui.each(computed, function(_a: agents.Agent, _i: number, row: State<agents.Agent>): Node
		local a = row:peek()
		return ui.column {
			w_full = true,
			ui.show(function()
				return top() ~= a.id
			end, rule),
			M.install_row(row),
		}
	end, { key = M.by_id })
end

function M.status_body(k: string, device: () -> string): Node?
	if k == "looking" then
		return ds.ProviderCard.Loading()
	elseif k == "unavailable" then
		return ds.ProviderCard.Unavailable(device, agents.load)
	end
	return nil
end

return M
