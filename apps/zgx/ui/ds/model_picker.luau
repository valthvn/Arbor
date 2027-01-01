local control = require("@self/control")
local Dropdown = require("@self/dropdown")
local Mark = require("@self/mark")
local AgentMark = require("@self/agent_mark")
local EffortRow = require("@self/effort_row")
local Switch = require("@self/switch")
local Icon = require("@self/icon")
local icon_button = require("@self/icon_button")
local IconButton = icon_button.IconButton
local Menu = require("@self/menu")
local FadeText = require("@self/fade_text")
local Tooltip = require("@self/tooltip")
local PrivateText = require("@self/private_text")
local context_usage = require("@self/context_usage")
local locale = require("@self/locale")
local theme_art = require("@self/theme_art")

export type Harness = { id: string, label: string, mark: Mark.Name, icon: string?, auto: boolean?, access: { string }? }
export type Choice = { id: string, label: string }
export type Option = { id: string, label: string, default: string, choices: { Choice } }
export type Provider = { id: string, name: string }
export type Model = {
	value: string,
	label: string,
	harness: string,
	provider: Provider?,
	efforts: { EffortRow.Level }?,
	effort: string?,
	fast: boolean?,
	options: { Option }?,
	default: boolean?,
	about: string?,
}
-- Where an agent stands: what is left of its subscription, or what keeps it from working and the way out.
export type Standing = {
	left: number?,
	trial: boolean?,
	note: string?,
	fix: { label: string, keep_open: boolean?, on_click: () -> () }?,
}
export type Account = {
	id: string,
	email: string,
	plan: string?,
	used: number?,
	detail: string,
	active: boolean,
	can_switch: boolean,
}
export type AccountGroup = { name: string, add: string?, on_add: (() -> ())? }
export type Props = {
	accounts: ((harness: string, model: string, provider: string?) -> { Account }?)?,
	account_group: ((harness: string, provider: string?) -> AccountGroup?)?,
	on_account: ((harness: string, id: string) -> ())?,
	on_accounts_open: (() -> ())?,
	model: State<string?>,
	effort: State<string?>,
	fast: State<boolean>?,
	options: State<{ [string]: string }>?,
	loading: (() -> boolean)?,
	model_label: (() -> string?)?,
	default_model: (() -> string?)?,
	harnesses: { Harness } | State<{ Harness }> | () -> { Harness },
	models: { Model } | State<{ Model }> | () -> { Model },
	tone: Dropdown.Tone?,
	label: string?,
	w_full: boolean?,
	placement: { side: string?, align: string?, offset: number? }?,
	-- Agents with no model to offer yet, shown after the others.
	missing: (() -> { Harness })?,
	standing: ((harness: string) -> Standing?)?,
	about: ((model: Model) -> string?)?,
	on_more: (() -> ())?,
	seek: State<string>?,
	favorites: State<{ [string]: boolean }>?,
	open_with: State<number>?,
	showing: State<boolean>?,
	fold: (() -> number)?,
	head: Node?,
	trigger: ((menu: Dropdown.Menu) -> Node)?,
	on_open: (() -> ())?,
	on_choose: ((value: string) -> ())?,
	on_effort: ((value: string) -> ())?,
	keep_open: boolean?,
}

local LEAD = "lead"
local CHOICES_W = 232
local SIDE_W, PANEL_W, LIST_H = 164, 540, 244
local DRAWN_W, DRAWN_SIDE_W, DRAWN_LIST_H = 480, 148, 204

local function ordered(m: Model): { Option }
	local out: { Option } = {}
	for _, o in m.options or {} do
		if o.id == LEAD then
			table.insert(out, o)
		end
	end
	for _, o in m.options or {} do
		if o.id ~= LEAD then
			table.insert(out, o)
		end
	end
	return out
end
local STARRED = "*starred"
local NAMED = { minimal = true, low = true, medium = true, high = true, xhigh = true, max = true }

local FAVORITES = ui.persist("model_favorites", {} :: { [string]: boolean })

local function read(given: any): any
	local out: any
	if type(given) == "function" then
		local call: () -> any = given
		out = call()
	elseif type(given) == "userdata" then
		local state: State<any> = given
		out = state:get()
	else
		out = given
	end
	return if type(out) == "table" then out else {}
end

return ui.component(function(props: Props): Node
	local function harness_list(): { Harness }
		local raw = read(props.harnesses) :: { Harness }
		local n = #raw
		if n == 0 then
			return raw
		end
		if n == 1 then
			local first = raw[1]
			if type(first) == "table" and first.id ~= nil then
				return raw
			end
		end
		local dirty = false
		if n <= 8 then
			for i = 1, n do
				local h = raw[i]
				if type(h) ~= "table" or h.id == nil then
					dirty = true
					break
				end
				for j = 1, i - 1 do
					if raw[j].id == h.id then
						dirty = true
						break
					end
				end
				if dirty then
					break
				end
			end
		else
			local check: { [string]: boolean } = {}
			for i = 1, n do
				local h = raw[i]
				if type(h) ~= "table" or h.id == nil or check[h.id] then
					dirty = true
					break
				end
				check[h.id] = true
			end
		end
		if not dirty then
			return raw
		end
		local out: { Harness } = {}
		local seen: { [string]: boolean } = {}
		for i = 1, n do
			local h = raw[i]
			if type(h) == "table" and h.id ~= nil and not seen[h.id] then
				seen[h.id] = true
				table.insert(out, h)
			end
		end
		return out
	end
	local model_list = ui.computed(function(): { Model }
		local raw = read(props.models) :: { Model }
		local n = #raw
		if n == 0 then
			return raw
		end
		if n == 1 then
			local first = raw[1]
			if type(first) == "table" and first.value ~= nil then
				return raw
			end
		end
		local seen: { [string]: boolean } = {}
		local dirty = false
		for i = 1, n do
			local m = raw[i]
			if type(m) ~= "table" or m.value == nil or seen[m.value] then
				dirty = true
				break
			end
			seen[m.value] = true
		end
		if not dirty then
			return raw
		end
		table.clear(seen)
		local out: { Model } = {}
		for i = 1, n do
			local m = raw[i]
			if type(m) == "table" and m.value ~= nil and not seen[m.value] then
				seen[m.value] = true
				table.insert(out, m)
			end
		end
		return out
	end)
	local by_id = ui.computed(function(): { [string]: Model }
		local out: { [string]: Model } = {}
		for _, m in model_list:get() do
			out[m.value] = m
		end
		return out
	end)
	local agents = ui.computed(function(): { [string]: Harness }
		local out: { [string]: Harness } = {}
		for _, h in harness_list() do
			out[h.id] = h
		end
		return out
	end)
	local function shown_id(): string?
		local v = props.model:get()
		if v == nil and props.default_model then
			return props.default_model()
		end
		return v
	end
	local function current(): Model?
		return by_id:get()[shown_id() or ""]
	end
	local function chosen_agent(): Harness?
		local m = current()
		local id = if m then m.harness else string.match(shown_id() or "", "^([^/]+)/")
		return if id then agents:get()[id] else nil
	end
	local function own_effort(m: Model): string?
		if not m.efforts or #m.efforts == 0 then
			return nil
		end
		return m.effort or m.efforts[math.ceil(#m.efforts / 2)].value
	end
	local function shown_effort(): string?
		local e = props.effort:get()
		if e == nil then
			local m = current()
			return if m then own_effort(m) else nil
		end
		return e
	end
	local shown_model = ui.use_state(shown_id())
	local shown_level = ui.use_state(shown_effort())
	ui.effect(function()
		local v = shown_id()
		if shown_model:peek() ~= v then
			shown_model:set(v)
		end
	end)
	ui.effect(function()
		local e = shown_effort()
		if shown_level:peek() ~= e then
			shown_level:set(e)
		end
	end)
	local function named(): string?
		if current() ~= nil or not props.model_label then
			return nil
		end
		local said = props.model_label()
		return if said and said ~= "" then said else nil
	end
	local function chosen(opt: Option): Choice
		local picks = if props.options then props.options:get() else {}
		local id = picks[opt.id] or opt.default
		for _, c in opt.choices do
			if c.id == id then
				return c
			end
		end
		return opt.choices[1] or { id = opt.default, label = "" }
	end
	local function pick(opt: Option, choice: string)
		if not props.options then
			return
		end
		local now = table.clone(props.options:peek())
		now[opt.id] = if choice == opt.default then nil else choice
		props.options:set(now)
	end
	local favorites: State<{ [string]: boolean }> = props.favorites or FAVORITES
	local function starred(value: string): boolean
		return favorites:get()[value] == true
	end
	local function toggle_star(value: string)
		local now = table.clone(favorites:peek())
		now[value] = if now[value] then nil else true
		favorites:set(now)
	end
	local tab = ui.use_state(nil :: string?)
	local function viewed(): string
		local t = tab:get()
		if t then
			return t
		end
		local agent = chosen_agent()
		if agent then
			return agent.id
		end
		local first = harness_list()[1]
		return if first then first.id else STARRED
	end
	local function listed(): { Harness }
		local out = table.clone(harness_list())
		local seen: { [string]: boolean } = {}
		for _, h in out do
			seen[h.id] = true
		end
		for _, h in if props.missing then props.missing() else {} do
			if not seen[h.id] then
				table.insert(out, h)
			end
		end
		return out
	end
	local function agent_shown(): Harness?
		local id = viewed()
		for _, h in listed() do
			if h.id == id then
				return h
			end
		end
		return nil
	end
	local function standing(id: string): Standing?
		return if props.standing and id ~= STARRED then props.standing(id) else nil
	end
	local function step(by: number)
		local ids = { STARRED }
		for _, h in listed() do
			table.insert(ids, h.id)
		end
		local at = table.find(ids, viewed()) or 1
		tab:set(ids[(at + by - 1) % #ids + 1])
	end
	local function levels(): { EffortRow.Level }
		local m = current()
		local out = {}
		for i, l in if m and m.efforts then m.efforts else {} do
			out[i] = { value = l.value, label = if NAMED[l.value] then locale.s(`ds.effort.{l.value}`) else l.label }
		end
		return out
	end

	ui.effect(function()
		local m = current()
		if not m or not m.efforts or #m.efforts == 0 or props.model:get() == nil then
			return
		end
		local e = props.effort:peek()
		for _, l in m.efforts do
			if l.value == e then
				return
			end
		end
		props.effort:set(own_effort(m))
	end)

	local items = ui.computed(function(): { Dropdown.Item }
		local out: { Dropdown.Item } = {}
		local by_agent = agents:get()
		for _, m in model_list:get() do
			local agent = by_agent[m.harness]
			table.insert(out, {
				value = m.value,
				label = m.label,
				mark = if agent then agent.mark else nil,
				svg = if agent then agent.icon else nil,
				svg_seed = m.harness,
				hint = if m.provider then m.provider.name else nil,
				hint_when_found = nil,
				description = if m.provider then nil elseif props.about then props.about(m) else m.about,
			})
		end
		return out
	end)

	local corner = control.nest("$radius.lg", 1, "$space.1")
	local function tab_of(id: string, label: Label, glyph: Node): Node
		local function shown(): boolean
			return viewed() == id
		end
		local function said(): string
			local s = standing(id)
			if not s then
				return ""
			elseif s.note then
				return s.note
			elseif s.left then
				return locale.s("ds.model_picker.left", { percent = math.floor(s.left * 100 + 0.5) })
			end
			return if s.trial then locale.s("ds.model_picker.trial") else ""
		end
		return ui.button {
			label = label,
			role = "tab",
			selected = shown,
			w_full = true,
			shrink = 0,
			min_h = 32,
			px = "$space.2",
			py = "$space.1",
			gap = "$space.2",
			items = "center",
			justify = "start",
			rounded = Menu.row_radius(),
			cursor = "pointer",
			bg = function()
				return if shown() then "$zeron.menu.selected" else "#00000000"
			end,
			color = function()
				return if shown() then "$text.primary" else "$text.secondary"
			end,
			hover = { bg = "$hover", color = "$text.primary" },
			active = { bg = "$pressed" },
			on_click = function()
				tab:set(id)
			end,
			glyph,
			ui.column {
				grow = 1,
				min_w = 0,
				ui.text { label, truncate = true, text_size = "$font.size.md", line_height = "$font.line.md", weight = "$font.weight.medium" },
				ui.show(function(): boolean
					return said() ~= ""
				end, ui.text {
					said,
					literal = true,
					truncate = true,
					tabular = true,
					text_size = "$font.size.xs",
					color = function()
						local s = standing(id)
						return if s and s.left and s.left <= 0.2 and not s.note then "$warning" else "$text.tertiary"
					end,
				}),
			},
		}
	end
	local side = ui.div {
		w = SIDE_W,
		shrink = 0,
		relative = true,
		ui.scroll {
			absolute = true,
			left = 0,
			right = 0,
			top = 0,
			bottom = 0,
			fade = { 12, 12 },
			fade_overflow = true,
			ui.column {
				role = "tablist",
				label = locale.t("ds.model_picker.agents"),
				w_full = true,
				p = "$space.1",
				gap = "$zeron.list.gap",
				tab_of(
					STARRED,
					locale.t("ds.model_picker.starred"),
					Icon {
						name = function(): Icon.Name
							return if viewed() == STARRED then "star-bold" else "star"
						end,
						size = 16,
					}
				),
				ui.each(ui.computed(listed), function(h: Harness): Node
					return tab_of(h.id, h.label, AgentMark { label = h.label, seed = h.id, mark = if h.icon then nil else h.mark, icon = h.icon, size = 16, bare = true })
				end, {
					key = function(h: Harness): string
						return h.id
					end,
					w_full = true,
					gap = "$zeron.list.gap",
				}),
				if props.on_more
					then ui.button {
						id = "model-picker-more",
						w_full = true,
						shrink = 0,
						h = 32,
						px = "$space.2",
						gap = "$space.2",
						items = "center",
						justify = "start",
						rounded = Menu.row_radius(),
						cursor = "pointer",
						bg = "#00000000",
						color = "$text.tertiary",
						hover = { bg = "$hover", color = "$text.primary" },
						active = { bg = "$pressed" },
						on_click = props.on_more,
						Icon { name = "plus", size = 16 },
						ui.text { locale.t("ds.model_picker.more"), truncate = true, text_size = "$font.size.md" },
					}
					else nil,
			},
		},
	}

	local function star(item: Dropdown.Item, lit: () -> boolean): Node
		local button: icon_button.Props = {
			label = function(): string
				return locale.s(if starred(item.value) then "ds.model_picker.unstar" else "ds.model_picker.star")
			end,
			tooltip = false,
			size = "sm",
			tone = "quiet",
			self = "center",
			color = function()
				if starred(item.value) then
					return if theme_art.on() then "$zeron.hot.bg" else "$text.primary"
				end
				return "$text.tertiary"
			end,
			on_click = function()
				toggle_star(item.value)
			end,
			icon = function(): Icon.Name
				return if starred(item.value) then "star-bold" else "star"
			end,
		}
		return ui.show(function(): boolean
			return lit() or starred(item.value)
		end, IconButton(button))
	end

	local fast = props.fast
	local function bolt(): Node?
		if not fast then
			return nil
		end
		local on = fast
		local g = icon_button.glyph_size("lg")
		return IconButton {
			label = locale.t("ds.model_picker.fast_mode"),
			tooltip = locale.s("ds.model_picker.fast_mode"),
			role = "switch",
			checked = on,
			size = "lg",
			tone = "quiet",
			color = function()
				return if on:get() then "$accent" else "$text.tertiary"
			end,
			on_click = function()
				on:toggle()
			end,
			ui.overlay {
				w = g,
				h = g,
				Icon { name = "fast-tier", size = g },
				ui.div {
					opacity = ui.tween(on, { duration = 160 }),
					Icon { name = "fast-tier-bold", size = g },
				},
			},
		}
	end

	local function option_row(opt: Option, before: (() -> ())?): Node
		local value = ui.use_state(chosen(opt).id :: string?)
		ui.effect(function()
			local c = chosen(opt).id
			if value:peek() ~= c then
				value:set(c)
			end
		end)
		local items: { Dropdown.Item } = {}
		for _, c in opt.choices do
			table.insert(items, { value = c.id, label = c.label, tag = if c.id == opt.default then locale.s("ds.model_picker.default") else nil })
		end
		return Dropdown {
			value = value,
			items = items,
			label = opt.label,
			search = false,
			width = CHOICES_W,
			placement = { side = "right", align = "start", offset = 7 },
			on_choose = function(c: string)
				if before then
					before()
				end
				pick(opt, c)
			end,
			trigger = function(menu: Dropdown.Menu): Node
				local row: ContainerProps = {
					label = opt.label,
					bg = function()
						return if menu.open:get() then "$hover" else "#00000000"
					end,
					on_click = menu.toggle,
					ui.text { opt.label, text_size = "$font.size.md", color = "$text.primary", grow = 1 },
					FadeText {
						function(): string
							return chosen(opt).label
						end,
						text_size = "$font.size.md",
						color = "$text.tertiary",
						max_w = 120,
					},
					Menu.chevron(),
				}
				Menu.look(row)
				return ui.row(row)
			end,
		}
	end

	local function provider_of(m: Model?): string?
		return if m and m.provider then m.provider.id else nil
	end
	local function accounts(): { Account }
		local m = current()
		return (if m and props.accounts then props.accounts(m.harness, m.value, provider_of(m)) else nil) or {}
	end
	local function group(): AccountGroup?
		local m = current()
		return if m and props.account_group then props.account_group(m.harness, provider_of(m)) else nil
	end
	local function has_account_row(): boolean
		if #accounts() > 0 then
			return true
		end
		local g = group()
		return g ~= nil and g.add ~= nil
	end
	local function account_label(): string
		local g = group()
		return if g then locale.s("ds.model_picker.account_of", { name = g.name }) else locale.s("ds.model_picker.account")
	end
	local function account_by_id(id: string?): Account?
		for _, a in accounts() do
			if a.id == id then
				return a
			end
		end
		return nil
	end
	local function in_use(): Account?
		for _, a in accounts() do
			if a.active then
				return a
			end
		end
		return nil
	end
	local function used(a: Account?): number
		return if a and a.used then a.used else 0
	end
	local function percent(f: number): string
		return locale.s("ds.composer.context.percent", { n = math.floor(f * 100 + 0.5) })
	end

	local function account_row(): Node
		local value = ui.use_state(nil :: string?)
		local function sync()
			local a = in_use()
			value:set(if a then a.id else nil)
		end
		ui.effect(sync)
		return Dropdown {
			value = value,
			items = function(): { Dropdown.Item }
				local out: { Dropdown.Item } = {}
				local seen: { [string]: boolean } = {}
				for _, a in accounts() do
					if type(a) == "table" and a.id ~= nil and not seen[a.id] then
						seen[a.id] = true
						local words = { a.plan or "", a.detail or "" }
						table.insert(out, {
							value = a.id,
							label = a.email,
							private = true,
							disabled = not a.active and not a.can_switch,
							description = if words[1] ~= "" and words[2] ~= ""
								then `{words[1]} · {words[2]}`
								else words[1] .. words[2],
						})
					end
				end
				return out
			end,
			label = account_label,
			search = false,
			width = 300,
			placement = { side = "right", align = "start", offset = 7 },
			on_open = sync,
			actions = {
				{
					label = function(): string
						local g = group()
						return if g and g.add then g.add else ""
					end,
					icon = "plus",
					shown = function(): boolean
						local g = group()
						return g ~= nil and g.add ~= nil and g.on_add ~= nil
					end,
					on_click = function()
						local g = group()
						if g and g.on_add then
							g.on_add()
						end
					end,
				},
			},
			trailing_item = function(item: Dropdown.Item): Node?
				return ui.show(function(): boolean
					local a = account_by_id(item.value)
					return a ~= nil and a.used ~= nil
				end, ui.div {
					self = "center",
					shrink = 0,
					context_usage.Ring {
						ink = context_usage.usage_ink,
						fraction = function(): number
							return used(account_by_id(item.value))
						end,
					},
				})
			end,
			on_choose = function(id: string)
				local m = current()
				if m and props.on_account then
					props.on_account(m.harness, id)
				end
			end,
			trigger = function(menu: Dropdown.Menu): Node
				local row: ContainerProps = {
					id = "model-picker-account",
					label = account_label,
					bg = function()
						return if menu.open:get() then "$hover" else "#00000000"
					end,
					on_click = menu.toggle,
					ui.text { account_label, text_size = "$font.size.md", color = "$text.primary", grow = 1, min_w = 0, truncate = true },
					ui.show(function(): boolean
						return in_use() == nil
					end, ui.text { locale.t("ds.model_picker.no_account"), shrink = 0, text_size = "$font.size.md", color = "$text.tertiary" }),
					PrivateText {
						function(): string
							local a = in_use()
							return if a then a.email else ""
						end,
						reveal = false,
						truncate = true,
						text_size = "$font.size.md",
						color = "$text.tertiary",
						max_w = 128,
						shrink = 1,
					},
					ui.show(function(): boolean
						local a = in_use()
						return a ~= nil and a.used ~= nil
					end, ui.text {
						function(): string
							return percent(used(in_use()))
						end,
						tabular = true,
						shrink = 0,
						text_size = "$font.size.md",
						color = function(): string
							local f = used(in_use())
							return if f >= 0.8 then context_usage.usage_ink(f) else "$text.tertiary"
						end,
					}),
					Menu.chevron(),
				}
				Menu.look(row)
				return ui.row(row)
			end,
		}
	end

	local function usage_ring(): Node
		return ui.show(function(): boolean
			local a = in_use()
			return a ~= nil and a.used ~= nil and (props.fold == nil or props.fold() < 2)
		end, ui.div {
			id = "model-picker-usage",
			self = "center",
			shrink = 0,
			tooltip = Tooltip {
				function(): string
					local a = in_use()
					return if a then a.detail else ""
				end,
			},
			context_usage.Ring {
				ink = context_usage.usage_ink,
				fraction = function(): number
					return used(in_use())
				end,
			},
		})
	end

	local function fast_row(before: (() -> ())?): Node?
		if not fast then
			return nil
		end
		local on = fast
		local row: ContainerProps = {
			on_click = function()
				if before then
					before()
				end
				on:toggle()
			end,
			ui.text { locale.t("ds.model_picker.fast_mode"), text_size = "$font.size.md", color = "$text.primary", grow = 1 },
			Switch {
				value = on,
				label = locale.t("ds.model_picker.fast_mode") :: any,
				on_change = function()
					if before then
						before()
					end
				end,
			},
		}
		Menu.look(row)
		return ui.row(row)
	end

	local function has_fast(): boolean
		local m = current()
		return m ~= nil and m.fast == true
	end
	local accessory = bolt()
	type Owned = { model: Model, option: Option }
	local owned = ui.computed(function(): { Owned }
		local m = current()
		local out: { Owned } = {}
		for _, o in if m then ordered(m) else {} do
			table.insert(out, { model = m :: Model, option = o })
		end
		return out
	end)
	local foot: { Node } = {
		ui.show(has_account_row, account_row()),
		ui.show(
			function(): boolean
				return #owned:get() > 0
			end,
			ui.column {
				w_full = true,
				ui.each(owned, function(it: Owned): Node
					return option_row(it.option)
				end, {
					key = function(it: Owned): string
						return `{it.model.value}/{it.option.id}`
					end,
					w_full = true,
					gap = "$zeron.list.gap",
				}),
			}
		),
		ui.show(
			function(): boolean
				return #levels() > 0
			end,
			ui.div {
				w_full = true,
				EffortRow {
					value = shown_level,
					on_change = function(v: string)
						props.effort:set(v)
						if props.on_effort then
							props.on_effort(v)
						end
					end,
					levels = levels,
					accessory = if accessory then ui.show(has_fast, accessory) else nil,
				},
			}
		),
	}
	local switch_row = fast_row()
	if switch_row then
		table.insert(
			foot,
			ui.show(function(): boolean
				local m = current()
				return m ~= nil and m.fast == true and (m.efforts == nil or #m.efforts == 0)
			end, switch_row)
		)
	end

	-- The agent of the first model the search opened on names.
	local function sought(): string?
		local q = if props.seek then string.lower(props.seek:peek()) else ""
		if q == "" then
			return nil
		end
		local here = viewed()
		local first: string? = nil
		for _, m in model_list:peek() do
			if string.find(string.lower(m.label), q, 1, true) then
				if m.harness == here then
					return here
				end
				first = first or m.harness
			end
		end
		return first
	end

	-- Drawn themes (Coppice, Aloft): official mockup layout (Coppice/Model.html & Aloft/K10-Model.html).
	-- 480px popover: 148px scrollable agent column | model list, with full-width animated Effort + Fast strip below.
	local function drawn_tab(id: string, label: Label, glyph: Node): Node
		local function shown(): boolean
			return viewed() == id
		end
		local function said(): string
			local s = standing(id)
			if not s then
				return ""
			elseif s.note then
				return s.note
			elseif s.left then
				return locale.s("ds.model_picker.left", { percent = math.floor(s.left * 100 + 0.5) })
			end
			return if s.trial then locale.s("ds.model_picker.trial") else ""
		end
		return ui.button {
			label = label,
			role = "tab",
			selected = shown,
			w_full = true,
			shrink = 0,
			min_h = ui.raw(44, "agent row height in drawn model picker"),
			px = "$space.2",
			py = "$space.1",
			gap = "$space.2",
			items = "center",
			justify = "start",
			rounded = ui.raw(9, "agent row corner in drawn model picker"),
			cursor = "pointer",
			bg = function(): string
				return if shown() then "$zeron.selected.flat.bg" else "#00000000"
			end,
			color = function(): string
				return if shown() then "$text.primary" else "$text.secondary"
			end,
			hover = { bg = "$hover", color = "$text.primary" },
			active = { bg = "$pressed" },
			on_click = function()
				tab:set(id)
			end,
			glyph,
			ui.column {
				grow = 1,
				min_w = 0,
				ui.text { label, truncate = true, text_size = "$font.size.md", line_height = "$font.line.md", weight = "$font.weight.medium" },
				ui.show(function(): boolean
					return said() ~= ""
				end, function(): Node
					return ui.text {
						said,
						literal = true,
						truncate = true,
						tabular = true,
						text_size = "$font.size.xs",
						color = function(): string
							local s = standing(id)
							return if s and s.left and s.left <= 0.2 and not s.note then "$zeron.hot.bg" else "$text.tertiary"
						end,
					}
				end),
			},
		}
	end

	local function drawn_side(): Node
		return ui.div {
			w = DRAWN_SIDE_W,
			shrink = 0,
			relative = true,
			ui.scroll {
				absolute = true,
				left = 0,
				right = 0,
				top = 0,
				bottom = 0,
				fade = { 12, 12 },
				fade_overflow = true,
				ui.column {
					role = "tablist",
					label = locale.t("ds.model_picker.agents"),
					w_full = true,
					p = "$space.1",
					gap = "$zeron.list.gap",
					drawn_tab(
						STARRED,
						locale.t("ds.model_picker.starred"),
						ui.div {
							shrink = 0,
							color = function(): string
								return if viewed() == STARRED then "$zeron.hot.bg" else "$text.secondary"
							end,
							Icon {
								name = function(): Icon.Name
									return if viewed() == STARRED then "star-bold" else "star"
								end,
								size = 16,
							},
						}
					),
					ui.each(ui.computed(listed), function(h: Harness): Node
						return drawn_tab(
							h.id,
							h.label,
							AgentMark { label = h.label, seed = h.id, mark = if h.icon then nil else h.mark, icon = h.icon, size = 18, bare = true }
						)
					end, {
						key = function(h: Harness): string
							return h.id
						end,
						w_full = true,
						gap = "$zeron.list.gap",
					}),
					if props.on_more
						then ui.button {
							id = "model-picker-more",
							w_full = true,
							shrink = 0,
							h = 34,
							px = "$space.2",
							gap = "$space.2",
							items = "center",
							justify = "start",
							rounded = ui.raw(9, "more agents row corner"),
							cursor = "pointer",
							bg = "#00000000",
							color = "$text.tertiary",
							hover = { bg = "$hover", color = "$text.primary" },
							active = { bg = "$pressed" },
							on_click = props.on_more,
							Icon { name = "plus", size = 15 },
							ui.text { locale.t("ds.model_picker.more"), truncate = true, text_size = "$font.size.sm" },
						}
						else nil,
				},
			},
		}
	end

	local function drawn_trailing(item: Dropdown.Item, lit: () -> boolean): Node
		local function is_selected(): boolean
			return shown_model:get() == item.value
		end
		return ui.row {
			shrink = 0,
			self = "center",
			gap = "$space.1",
			items = "center",
			star(item, lit),
			ui.show(is_selected, function(): Node
				return ui.div {
					shrink = 0,
					color = "$text.primary",
					Icon { name = "check", size = 16 },
				}
			end),
		}
	end

	local function effort_say(level_id: string?): string
		local fr = string.sub(locale.s("ds.model_picker.starred"), 1, 5) == "Favor"
		if not level_id then
			return if fr then "Ce modèle n’a pas de niveau d’effort" else "This model has no effort to set"
		end
		local id = string.lower(level_id)
		if id == "minimal" or id == "low" then
			return if fr then "Répond vite, vérifie peu" else "Answers fast, checks little"
		elseif id == "medium" then
			return if fr then "Pour les tâches du quotidien" else "For everyday tasks"
		elseif id == "high" then
			return if fr then "Réfléchit avant d’agir" else "Thinks before it acts"
		elseif id == "xhigh" then
			return if fr then "Planifie, puis vérifie son travail" else "Plans, then checks its work"
		end
		return if fr then "Prend son temps, pousse au maximum" else "Takes its time, uses the most"
	end

	local function drawn_effort_section(): Node
		local lvl = ui.computed(levels)
		local fallback_levels = ui.computed(function(): { EffortRow.Level }
			local list = lvl:get()
			if #list > 0 then
				return list
			end
			local fr = string.sub(locale.s("ds.model_picker.starred"), 1, 5) == "Favor"
			return {
				{ value = "low", label = if fr then "Faible" else "Low" },
				{ value = "medium", label = if fr then "Moyen" else "Medium" },
				{ value = "high", label = if fr then "Élevé" else "High" },
				{ value = "xhigh", label = if fr then "Très élevé" else "Extra high" },
				{ value = "max", label = "Max" },
			}
		end)
		local function has_levels(): boolean
			return #lvl:get() > 0
		end
		local function active_index(): number
			local list = lvl:get()
			if #list == 0 then
				return -1
			end
			local cur = shown_level:get()
			for i, l in list do
				if l.value == cur then
					return i - 1
				end
			end
			return 0
		end
		local function step_effort(to: (at: number, n: number) -> number)
			local list = lvl:peek()
			if #list == 0 then
				return
			end
			local at = 1
			for i, l in list do
				if l.value == shown_level:peek() then
					at = i
				end
			end
			local next_l = list[math.clamp(to(at, #list), 1, #list)]
			if next_l and next_l.value ~= shown_level:peek() then
				props.effort:set(next_l.value)
				if props.on_effort then
					props.on_effort(next_l.value)
				end
			end
		end
		local fast_toggle: Node? = nil
		if fast then
			local on = fast
			fast_toggle = ui.row {
				shrink = 0,
				h = 24,
				px = "$space.1",
				gap = "$space.2",
				items = "center",
				rounded = "$radius.md",
				cursor = function(): string
					return if has_fast() then "pointer" else "default"
				end,
				opacity = function(): number
					return if has_fast() then 1 else 0.5
				end,
				color = function(): string
					return if has_fast() and on:get() then "$text.primary" else "$text.secondary"
				end,
				hover = { color = "$text.primary" },
				on_click = function()
					if has_fast() then
						on:toggle()
					end
				end,
				ui.text { locale.t("ds.model_picker.fast_mode"), text_size = "$font.size.xs", shrink = 0 },
				Switch {
					value = on,
					disabled = function(): boolean
						return not has_fast()
					end,
					label = locale.t("ds.model_picker.fast_mode") :: any,
				},
			}
		end
		return ui.column {
			w_full = true,
			px = "$space.2",
			py = "$space.2",
			gap = "$zeron.space.hair",
			ui.row {
				w_full = true,
				h = 24,
				px = "$space.1",
				gap = "$space.2",
				items = "center",
				ui.text {
					locale.t("ds.model_picker.reasoning"),
					shrink = 0,
					text_size = "$font.size.sm",
					weight = "$font.weight.medium",
					color = "$text.primary",
				},
				ui.text {
					function(): string
						local list = lvl:get()
						if #list == 0 then
							return effort_say(nil)
						end
						return effort_say(shown_level:get())
					end,
					literal = true,
					grow = 1,
					min_w = 0,
					truncate = true,
					text_size = "$font.size.xs",
					color = "$text.secondary",
				},
				fast_toggle,
			},
			ui.div {
				w_full = true,
				h = ui.raw(46, "animated effort art + level buttons"),
				relative = true,
				ui.column {
					role = "radiogroup",
					label = locale.t("ds.model_picker.reasoning"),
					focusable = has_levels,
					focus = control.ring,
					w_full = true,
					h_full = true,
					rounded = "$radius.md",
					on_key = function(e: any): boolean
						if not has_levels() then
							return false
						end
						if e.key == "ArrowLeft" or e.key == "ArrowDown" then
							step_effort(function(at)
								return at - 1
							end)
						elseif e.key == "ArrowRight" or e.key == "ArrowUp" then
							step_effort(function(at)
								return at + 1
							end)
						elseif e.key == "Home" then
							step_effort(function()
								return 1
							end)
						elseif e.key == "End" then
							step_effort(function(_, n)
								return n
							end)
						else
							return false
						end
						return true
					end,
					ui.each(fallback_levels, function(l: EffortRow.Level): Node
						local function on(): boolean
							return has_levels() and shown_level:get() == l.value
						end
						return ui.button {
							label = l.label,
							tooltip = Tooltip { l.label },
							role = "radio",
							checked = on,
							disabled = function(): boolean
								return not has_levels()
							end,
							focusable = false,
							w = function(): number
								return (DRAWN_W - 16) / math.max(1, #fallback_levels:get())
							end,
							shrink = 0,
							h = ui.raw(46, "effort button height"),
							px = "$zeron.space.hair",
							pb = ui.raw(2, "level label under effort art"),
							items = "end",
							justify = "center",
							rounded = "$radius.md",
							cursor = function(): string
								return if has_levels() then "pointer" else "default"
							end,
							opacity = function(): number
								return if has_levels() then 1 else 0.5
							end,
							bg = function(): string
								return if on() then "$zeron.selected.flat.bg" else "#00000000"
							end,
							color = function(): string
								return if on() then "$text.primary" else "$text.secondary"
							end,
							hover = { bg = "$hover", color = "$text.primary" },
							active = { bg = "$pressed" },
							on_click = function()
								if not has_levels() then
									return
								end
								props.effort:set(l.value)
								if props.on_effort then
									props.on_effort(l.value)
								end
							end,
							ui.text {
								l.label,
								literal = true,
								truncate = true,
								text_size = "$font.size.xs",
								weight = function(): string
									return if on() then "$font.weight.medium" else "$font.weight.regular"
								end,
							},
						}
					end, {
						key = function(l: EffortRow.Level): string
							return `{l.value}/{l.label}`
						end,
						w_full = true,
						direction = "row",
					}),
				},
				ui.div {
					absolute = true,
					left = 0,
					right = 0,
					top = 0,
					h = ui.raw(29, "effort art canvas"),
					pointer_events = "none",
					theme_art.Switch(function(art): Node
						if art.Effort then
							return art.Effort {
								count = function(): number
									local n = #lvl:get()
									return if n > 0 then n else 5
								end,
								active = active_index,
							}
						end
						return ui.div {}
					end),
				},
			},
		}
	end

	local function drawn_foot(): Node
		local effort_sec = drawn_effort_section()
		local acc_row = account_row()
		local function has_effort_or_fast(): boolean
			return current() ~= nil
		end
		local function has_meta(): boolean
			return #owned:get() > 0 or has_account_row()
		end
		return ui.column {
			w_full = true,
			ui.show(has_effort_or_fast, effort_sec),
			ui.show(has_meta, ui.column {
				w_full = true,
				ui.show(has_effort_or_fast, ui.div { h = 1, w_full = true, bg = "$zeron.page.edge", aria_hidden = true }),
				ui.column {
					w_full = true,
					p = "$space.1",
					gap = "$zeron.list.gap",
					ui.show(function(): boolean
						return #owned:get() > 0
					end, ui.column {
						w_full = true,
						ui.each(owned, function(it: Owned): Node
							return option_row(it.option)
						end, {
							key = function(it: Owned): string
								return `{it.model.value}/{it.option.id}`
							end,
							w_full = true,
							gap = "$zeron.list.gap",
						}),
					}),
					ui.show(has_account_row, acc_row),
				},
			}),
		}
	end

	-- In the message box the choice reads as words: "Claude Opus 5.6, high".
	local said_plain = props.tone == "outlined"
	local function lower(word: string): string
		return (string.gsub(string.lower(word), "É", "é"))
	end
	local function drawn_trail(): Node?
		local ring = if props.tone == "plain" then nil else usage_ring()
		if not fast then
			return ring
		end
		local on = fast
		return ui.row {
			shrink = 0,
			gap = "$space.1",
			items = "center",
			ui.show(function(): boolean
				return has_fast() and on:get()
			end, ui.div {
				id = "model-picker-fast-bolt",
				shrink = 0,
				color = "$zeron.hot.bg",
				Icon { name = "fast-tier-bold", size = 13 },
			}),
			ring,
		}
	end
	local function build_dropdown(drawn: boolean): Node
		return Dropdown {
			fold = if drawn and props.fold
				then function(): number
					return if (props.fold :: () -> number)() >= 2 then 2 else 0
				end
				else props.fold,
			loading = if props.loading
				then function(): boolean
					return (props.loading :: () -> boolean)() and current() == nil and named() == nil
				end
				else nil,
			say = named,
			say_mark = function(): Mark.Name?
				local agent = chosen_agent()
				return if agent and not agent.icon then agent.mark else nil
			end,
			value = shown_model,
			items = items :: any,
			tone = props.tone or "chip",
			w_full = props.w_full,
			mark = not said_plain,
			detail = function(): string
				local e = shown_effort()
				for _, l in levels() do
					if l.value == e then
						local word = l.label or ""
						if drawn then
							return word
						end
						return if said_plain then lower(word) else word
					end
				end
				return ""
			end,
			joined = said_plain,
			trail = if said_plain then nil elseif drawn then drawn_trail() else usage_ring(),
			roll_in_panel = true,
			label = props.label or locale.t("ds.model_picker.model") :: any,
			search = function(): string
				if viewed() == STARRED then
					return locale.s("ds.model_picker.search_starred")
				end
				local agent = agent_shown()
				return if agent then locale.s("ds.model_picker.search_agent", { agent = agent.label }) else locale.s("ds.model_picker.search_all")
			end,
			filter = function(item: Dropdown.Item): boolean
				if viewed() == STARRED then
					return starred(item.value)
				end
				local m = by_id:get()[item.value]
				return m ~= nil and m.harness == viewed()
			end,
			trailing_item = if drawn then drawn_trailing else star,
			empty = function(q: string): Dropdown.Empty
				local agent = agent_shown()
				local s = if agent then standing(agent.id) else nil
				if agent and s and s.note then
					return { title = `{agent.label} · {s.note}` }
				end
				if q == "" then
					if viewed() == STARRED then
						return { title = locale.s("ds.model_picker.no_starred"), hint = locale.s("ds.model_picker.no_starred_hint") }
					end
					return {
						title = locale.s("ds.model_picker.no_models"),
						hint = if agent then locale.s("ds.model_picker.none_to_offer", { agent = agent.label }) else nil,
					}
				end
				local where = if viewed() == STARRED
					then locale.s("ds.model_picker.where_starred")
					elseif agent then agent.label
					else locale.s("ds.model_picker.where_models")
				return { title = locale.s("ds.model_picker.not_found"), hint = locale.s("ds.model_picker.not_found_hint", { where = where, q = q }) }
			end,
			on_open = function()
				tab:set(nil)
				tab:set(sought())
				if props.on_open then
					props.on_open()
				end
				if props.on_accounts_open then
					props.on_accounts_open()
				end
			end,
			head = props.head,
			trigger = props.trigger,
			keep_open = if props.keep_open == nil then true else props.keep_open,
			on_choose = function(v: string)
				props.model:set(v)
				if props.on_choose then
					props.on_choose(v)
				end
			end,
			width = if drawn then DRAWN_W else PANEL_W,
			list_tall = if drawn then DRAWN_LIST_H else LIST_H,
			seek = props.seek,
			open_with = props.open_with,
			showing = props.showing,
			-- Under its own agent a model needs no mark.
			marked = function(): boolean
				return viewed() == STARRED
			end,
			side = if drawn then drawn_side() else side,
			on_side = step,
			actions = if props.standing
				then {
					{
						label = function(): string
							local s = standing(viewed())
							return if s and s.fix then s.fix.label else ""
						end,
						icon = "arrow-right",
						keep_open = true,
						shown = function(): boolean
							local s = standing(viewed())
							return s ~= nil and s.fix ~= nil
						end,
						on_click = function()
							local s = standing(viewed())
							if s and s.fix then
								s.fix.on_click()
							end
						end,
					},
				}
				else nil,
			extra = if drawn
				then drawn_foot()
				else ui.column {
					w_full = true,
					gap = "$zeron.list.gap",
					theme = { radius = { md = corner, sm = control.nest(corner, "$zeron.space.hair") } },
					table.unpack(foot),
				},
			extra_flush = drawn,
			extra_full_width = drawn,
			extra_when = function(): boolean
				local m = current()
				if drawn then
					return m ~= nil
				end
				return m ~= nil
					and ((m.efforts ~= nil and #m.efforts > 0) or (m.fast == true and fast ~= nil) or #ordered(m) > 0 or has_account_row())
			end,
			placement = props.placement,
		}
	end
	return build_dropdown(theme_art.on())
end)
