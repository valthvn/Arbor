-- Lead's own conversation: opening it, the page before the first message, and the bar under its composer (Lead's brain, and starting over).

local ds = require("@ds")
local Rule = require("@ds/dots").Rule
local locale = require("@ds/locale")
local api = require("@account/lead")
local route = require("@app/screens/shell/route")
local store = require("@app/screens/chat/store")
local shared = require("@app/screens/chat/shared")
local prefs = require("@app/screens/settings/prefs")
local Memory = require("@app/screens/chat/memory")
local first_call = require("@app/screens/shell/first_call")

local theme_art = require("@ds/theme_art")

local M = {}

-- The agents that can be Lead's brain, as in the engine (arbor_proto::lead::can_be_brain).
local BRAINS = { ["claude-code"] = true, codex = true, antigravity = true }
local NAMES = { ["claude-code"] = "Claude Code", codex = "Codex", antigravity = "Antigravity" }
local AUTO = "auto"

M.brains = ui.state("lead_brains", {} :: api.Brains)
local current = ui.state("lead_chat", nil :: string?)
-- Kept per-VM (not ui.state) so a hot reload mid-request can never leave Lead permanently locked out.
local in_flight: { fresh: boolean, from: route.Current }? = nil

local function said(err: any): string
	return if type(err) == "table" and err.message then tostring(err.message) else tostring(err)
end

local function failed(err: any)
	local words = said(err)
	if string.find(words, "Claude Code", 1, true) and string.find(words, "Codex", 1, true) then
		ds.toast.show {
			key = "lead",
			tone = "warning",
			title = locale.s("chat.lead.no_brain_title"),
			body = locale.s("chat.lead.no_brain_body"),
			action = {
				label = locale.s("chat.lead.no_brain_action"),
				run = function()
					route.settings("providers")
				end,
			},
		}
		return
	end
	ds.toast.show { key = "lead", tone = "danger", title = locale.s("chat.lead.failed"), body = words }
end

function M.refresh()
	api.brain():after(function(brains: api.Brains?)
		M.brains:set(brains or {})
	end, function() end)
end

M.failed = failed

local function same_route(a: route.Current, b: route.Current): boolean
	return a.name == b.name and a.session == b.session and a.page == b.page and a.plugin == b.plugin
end

local function opened(fresh: boolean)
	local from = route.current:peek()
	if in_flight then
		if not fresh or in_flight.fresh then
			in_flight.from = from
			return
		end
	end
	local pending = { fresh = fresh, from = from }
	in_flight = pending
	api.open(fresh):after(function(chat: any)
		if in_flight == pending then
			in_flight = nil
		end
		if type(chat) ~= "table" or type(chat.chatId) ~= "string" or chat.chatId == "" then
			return
		end
		current:set(chat.chatId)
		M.refresh()
		-- The person may have gone elsewhere since.
		if same_route(route.current:peek(), pending.from) then
			route.open_session(chat.chatId)
		end
	end, function(err: any)
		if in_flight == pending then
			in_flight = nil
		end
		failed(err)
	end)
end

function M.open()
	local known = current:peek()
	if known then
		route.open_session(known)
	end
	opened(false)
end

function M.start_over()
	opened(true)
end

local function started(): boolean
	return store.messages:len() > 0
end

function M.choose(value: string, reasoning: string?, fast_mode: boolean?)
	local brain: api.Brain? = nil
	if value ~= AUTO then
		local harness, model = string.match(value, "^([^/]+)/(.*)$")
		if not harness then
			return
		end
		local chosen_reasoning = reasoning
		local supports_fast = false
		for _, m in store.catalog:peek().models :: { any } do
			if m.value == value then
				supports_fast = m.fast == true
				if chosen_reasoning == nil then
					for _, e in m.efforts or {} do
						if e.value == "low" then
							chosen_reasoning = "low"
							break
						end
					end
				end
				break
			end
		end
		local chosen_fast = fast_mode == true and supports_fast
		brain = {
			harness = harness,
			model = model,
			reasoning = chosen_reasoning,
			fast = if chosen_fast then true else nil,
		}
	end
	api.set_brain(brain):after(function(brains: api.Brains?)
		M.brains:set(brains or {})
		if started() then
			ds.toast.show {
				key = "lead",
				title = locale.s("chat.lead.brain_next"),
				action = { label = locale.s("chat.lead.fresh"), run = M.start_over },
			}
		else
			-- Nothing said yet: this conversation takes the new brain.
			opened(false)
		end
	end, failed)
end

local function value_of(brain: api.Brain?): string?
	return if brain then `{brain.harness}/{brain.model or ""}` else nil
end

local function name_of(brain: api.Brain?): string
	if not brain then
		return ""
	end
	local value = value_of(brain)
	for _, m in store.catalog:get().models :: { any } do
		if m.value == value then
			return m.label
		end
	end
	return brain.model or NAMES[brain.harness] or brain.harness
end

local EFFORT_LABELS: { [string]: string } = {
	minimal = "Minimal",
	low = "Low",
	medium = "Medium",
	high = "High",
	xhigh = "Extra high",
	max = "Max",
	ultra = "Ultra",
	persistent = "Persistent",
	ultracode = "Ultracode",
	ultrathink = "Ultrathink",
}

local function effort_label_of(model_value: string?, level: string?): string
	if not level or level == "" then
		return ""
	end
	if model_value and model_value ~= "" then
		for _, m in store.catalog:get().models :: { any } do
			if m.value == model_value then
				for _, e in m.efforts or {} do
					if e.value == level then
						return e.label or EFFORT_LABELS[level] or level
					end
				end
				break
			end
		end
	end
	return EFFORT_LABELS[level] or level
end

local function brain_harnesses(): { ds.Harness }
	local out: { ds.Harness } = {}
	for _, h in store.catalog:get().harnesses :: { any } do
		if BRAINS[h.id] then
			table.insert(out, h)
		end
	end
	return out
end

local function brain_models(): { ds.Model }
	local out: { ds.Model } = {}
	for _, m in store.catalog:get().models :: { any } do
		if BRAINS[m.harness] then
			table.insert(out, m)
		end
	end
	return out
end

-- What this conversation runs on, not what the next one will.
local function running_on(): string
	local s = store.session:get()
	if started() and s and route.is_lead(s.id) then
		return s.model_label or NAMES[s.harness or ""] or ""
	end
	return name_of(M.brains:get().next)
end

local function running_effort(): string
	local s = store.session:get()
	if started() and s and route.is_lead(s.id) then
		return effort_label_of(s.model, s.effort)
	end
	local b = M.brains:get().next
	return effort_label_of(value_of(b), if b then b.reasoning else nil)
end

local function running_fast(): boolean
	local s = store.session:get()
	if started() and s and route.is_lead(s.id) then
		return s.fast == true
	end
	local b = M.brains:get().next
	return b ~= nil and b.fast == true
end

function M.Bar(shown: () -> boolean): Node
	local model = ui.state("lead_brain_model", nil :: string?)
	local effort = ui.state("lead_brain_effort", nil :: string?)
	local fast = ui.state("lead_brain_fast", false)
	local more = ui.state("lead_more", nil :: string?)
	local accounts = shared.model_accounts()
	local synced_fast = false
	ui.effect(function()
		local brains = M.brains:get()
		local active = brains.chosen or brains.next
		local next_model = value_of(active)
		local next_effort = if active then active.reasoning else nil
		local next_fast = active ~= nil and active.fast == true
		if model:peek() ~= next_model then
			model:set(next_model)
		end
		if effort:peek() ~= next_effort then
			effort:set(next_effort)
		end
		synced_fast = next_fast
		if fast:peek() ~= next_fast then
			fast:set(next_fast)
		end
	end)
	ui.effect(function()
		local want = fast:get()
		if want ~= synced_fast then
			synced_fast = want
			local current_model = model:peek()
			if current_model and current_model ~= "" then
				M.choose(current_model, effort:peek(), want)
			end
		end
	end)
	ui.effect(function()
		if shown() then
			M.refresh()
		end
	end)
	local function brain_missing(): { ds.Harness }
		local out: { ds.Harness } = {}
		for _, h in accounts.agents.missing() do
			if BRAINS[h.id] then
				table.insert(out, h)
			end
		end
		return out
	end
	return ui.row {
		id = "lead-bar",
		w_full = true,
		items = "center",
		justify = "between",
		gap = "$space.2",
		ds.ModelPicker {
			model = model,
			effort = effort,
			fast = fast,
			harnesses = brain_harnesses,
			models = brain_models,
			loading = function(): boolean
				return store.catalog:get().complete ~= true
			end,
			model_label = function(): string?
				local name = running_on()
				return if name ~= "" then name else nil
			end,
			accounts = accounts.accounts,
			account_group = accounts.account_group,
			on_account = accounts.on_account,
			on_accounts_open = accounts.on_accounts_open,
			missing = brain_missing,
			standing = accounts.agents.standing,
			about = accounts.agents.about,
			on_more = accounts.agents.on_more,
			label = ui.t("chat.lead.brain") :: any,
			placement = { side = "top", align = "start", offset = 6 },
			on_open = M.refresh,
			on_choose = function(v: string)
				local supports_fast = false
				for _, m in store.catalog:peek().models :: { any } do
					if m.value == v then
						supports_fast = m.fast == true
						break
					end
				end
				local next_fast = if supports_fast then fast:peek() else false
				synced_fast = next_fast
				if fast:peek() ~= next_fast then
					fast:set(next_fast)
				end
				M.choose(v, nil, next_fast)
			end,
			on_effort = function(e: string)
				local current_model = model:peek()
				if current_model and current_model ~= "" then
					M.choose(current_model, e, fast:peek())
				end
			end,
			head = ui.row {
				w_full = true,
				px = "$space.3",
				py = "$space.2",
				gap = "$space.2",
				items = "center",
				justify = "between",
				ui.text { ui.t("chat.lead.brain_hint"), grow = 1, min_w = 0, text_size = "$font.size.xs", color = "$text.tertiary" },
				ui.show(function(): boolean
					return M.brains:get().chosen ~= nil
				end, ds.Button {
					ui.t("chat.lead.auto"),
					id = "lead-brain-auto",
					tone = "ghost",
					size = "xs",
					on_click = function()
						M.choose(AUTO)
					end,
				}),
			},
			trigger = function(menu: any): Node
				if theme_art.on() then
					return ds.Button {
						ui.row {
							gap = "$space.1",
							items = "center",
							ui.text {
								function(): string
									local name = running_on()
									return if name == "" then locale.s("chat.lead.brain") else name
								end,
								literal = true,
								weight = "$font.weight.medium",
							},
							ui.show(function(): boolean
								return running_effort() ~= ""
							end, function(): Node
								return ui.text {
									running_effort,
									literal = true,
									color = "$text.tertiary",
								}
							end),
							ui.show(running_fast, function(): Node
								return ui.div {
									id = "lead-brain-fast-bolt",
									shrink = 0,
									color = "$zeron.hot.bg",
									ds.Icon { name = "fast-tier-bold", size = 13 },
								}
							end),
						},
						id = "lead-brain",
						label = ui.t("chat.lead.brain"),
						tone = "ghost",
						size = "sm",
						px = ui.raw(10, "a word to its edge"),
						text_size = "$font.size.md",
						on_click = menu.toggle,
					}
				end
				return ds.Button {
					function(): string
						local name = running_on()
						if name == "" then
							return locale.s("chat.lead.brain")
						end
						local eff = running_effort()
						local shown_name = if eff ~= "" then `{name}, {string.lower(eff)}` else name
						return locale.s("chat.lead.brain_on", { model = shown_name })
					end,
					id = "lead-brain",
					tone = "ghost",
					size = "sm",
					on_click = menu.toggle,
				}
			end,
		},
		if theme_art.on() then ds.Dropdown {
			value = more,
			items = function(): { any }
				local out: { any } = { { value = "memory", label = locale.s("chat.lead.memory.button") } }
				if started() then
					table.insert(out, { value = "fresh", label = locale.s("chat.lead.fresh") })
				end
				return out
			end,
			label = ui.t("chat.lead.more") :: any,
			width = 200,
			on_choose = function(what: any)
				more:set(nil)
				if what == "memory" then
					Memory.show()
				elseif what == "fresh" then
					M.start_over()
				end
			end,
			trigger = function(menu: any): Node
				return ds.IconButton { id = "lead-more", icon = "more-horizontal", label = ui.t("chat.lead.more"), size = "sm", tone = "quiet", on_click = menu.toggle }
			end,
		} else ui.row {
			shrink = 0,
			gap = "$space.1",
			ds.Button {
				ui.t("chat.lead.memory.button"),
				id = "lead-memory-open",
				tone = "ghost",
				size = "sm",
				on_click = Memory.show,
			},
			ui.show(started, ds.Button {
				ui.t("chat.lead.fresh"),
				id = "lead-fresh",
				tone = "ghost",
				size = "sm",
				on_click = M.start_over,
			}),
		},
		Memory.Dialog(),
	}
end

local answering = ui.state("lead_answering", {} :: { [string]: boolean })
-- A reload drops in-flight answer callbacks; clear any stale lock so buttons stay clickable.
if next(answering:peek()) ~= nil then
	answering:set({})
end

function M.answer(ask: api.Ask, allow: boolean)
	if answering:peek()[ask.id] then
		return
	end
	answering:set_key(ask.id, true)
	api.answer(ask.id, allow):after(function(said: any)
		answering:set_key(ask.id, nil)
		local result = if type(said) == "table" then said.result else nil
		-- Keep met the project's own changes: nothing was merged.
		if allow and ask.what == "keep" and type(result) == "table" and result.status ~= "kept" then
			local files = table.concat(result.files or {}, ", ")
			ds.toast.show {
				tone = "warning",
				title = locale.s(`chat.outcome.{result.status}.title`, { branch = result.into or "" }),
				body = locale.s(`chat.outcome.{result.status}.body`, { files = files }),
			}
		end
	end, function(err: any)
		answering:set_key(ask.id, nil)
		ds.toast.show { tone = "danger", title = locale.s("chat.lead.ask.failed"), body = said(err) }
	end)
end

local function ask_row(ask: api.Ask): Node
	local function busy(): boolean
		return answering:get()[ask.id] == true
	end
	return ui.row {
		id = `lead-ask-{ask.what}`,
		role = "group",
		w_full = true,
		flex_wrap = true,
		gap = "$space.3",
		px = "$space.1",
		py = "$space.2",
		items = "center",
		ui.column {
			grow = 1,
			basis = 220,
			min_w = 0,
			gap = "$zeron.space.hair",
			ui.text {
				function(): string
					return locale.s(`chat.lead.ask.{ask.what}`, { title = ask.title })
				end,
				literal = true,
				wrap = true,
				text_size = "$font.size.md",
				weight = "$font.weight.medium",
				color = "$text.primary",
			},
			if ask.detail and ask.detail ~= ""
				then ui.text { ask.detail, literal = true, wrap = true, lines = 3, text_size = "$font.size.sm", color = "$text.secondary" }
				else nil,
		},
		ui.row {
			shrink = 0,
			gap = "$space.2",
			items = "center",
			ds.Button {
				ui.t("chat.lead.ask.refuse"),
				tone = "ghost",
				size = "sm",
				disabled = busy,
				on_click = function()
					M.answer(ask, false)
				end,
			},
			ds.Button {
				ui.t("chat.lead.ask.allow"),
				tone = if ask.what == "discard" then "danger" else "primary",
				size = "sm",
				disabled = busy,
				on_click = function()
					M.answer(ask, true)
				end,
			},
		},
	}
end

-- What Lead waits for the person to allow, over their conversation.
function M.Asks(which: () -> string?): Node
	local ids = ui.computed(function(): { string }
		local out: { string } = {}
		for _, ask in api.asks:get() do
			table.insert(out, ask.id)
		end
		return out
	end)
	return ui.show(function(): boolean
		return route.is_lead(which()) and #api.asks:get() > 0
	end, ui.column {
		id = "lead-asks",
		role = "group",
		label = ui.t("chat.lead.ask.label"),
		live = "polite",
		w_full = true,
		shrink = 0,
		items = "center",
		px = "$space.5",
		pt = "$space.3",
		ui.column {
			w_full = true,
			max_w = function(): number
				return prefs.column()
			end,
			Rule(),
			ui.each(ids, function(id: string): Node
				for _, ask in api.asks:peek() do
					if ask.id == id then
						return ui.column { w_full = true, ask_row(ask), Rule() }
					end
				end
				return ui.div {}
			end),
		},
	})
end

local LARGEST, SMALLEST = 200, 96

-- Before the first message: Lead's portrait, and what to ask of them.
function M.Welcome(): Node
	local Portrait = require("@app/screens/shell/lead").Portrait
	local room = ui.use_state(0)
	local function side(): number
		local s = math.min(room:get() * 0.4, LARGEST)
		return if s >= SMALLEST then math.floor(s) else 0
	end
	return ui.column {
		id = "lead-welcome",
		w_full = true,
		h_full = true,
		min_h = 0,
		items = "center",
		justify = "center",
		px = "$space.5",
		gap = "$space.4",
		overflow = "hidden",
		on_resize = function(size: { w: number, h: number })
			if math.abs(room:peek() - size.h) >= 0.5 then
				room:set(size.h)
			end
		end,
		ui.show(function(): boolean
			-- Already at the top of the left column when it is open.
			return not theme_art.on() and side() > 0 and require("@app/screens/shell/view").collapsed:get()
		end, Portrait { id = "lead-portrait", size = side }),
		theme_art.Switch(function(art): Node
			return ui.div {
				w_full = true,
				h = function(): number
					return math.floor(room:get() * 0.42)
				end,
				relative = true,
				overflow = "hidden",
				art.Call(function(): number
					return 0
				end),
			}
		end, nil, { w_full = true }),
		ui.column {
			items = "center",
			gap = "$space.2",
			max_w = 440,
			ui.text { ui.t("chat.lead.hello"), text_size = "$font.size.lg", weight = "$font.weight.semibold", color = "$text.primary", align = "center" },
			ui.text { function(): string return locale.s(if theme_art.on() then "theme.welcome" else "chat.lead.what") end, text_size = "$font.size.sm", color = "$text.secondary", align = "center" },
		},
		ui.show(first_call.coming, ui.text {
			function(): string
				return ui.t("shell.lead.first_call.coming", { percent = math.floor(first_call.part() * 100) }):get()
			end,
			id = "lead-voice-coming",
			text_size = "$font.size.sm",
			color = "$text.tertiary",
			align = "center",
		}),
		ui.show(function(): boolean
			return not api.on_call() and not first_call.coming()
		end, function(): Node
			local call = require("@app/screens/shell/call")
			return ui.row {
				gap = "$space.2",
				items = "center",
				ds.Button {
					ds.Icon { name = "phone", size = 16 },
					ui.t("shell.lead.call.start"),
					id = "lead-welcome-call",
					tone = "primary",
					on_click = call.start,
				},
				call.Microphone(),
			}
		end),
	}
end

function M.empty(id: string?): boolean
	return id ~= nil and route.is_lead(id) and not started() and store.draft:get().text == ""
end

return M
