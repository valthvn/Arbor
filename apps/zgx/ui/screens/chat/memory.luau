-- What Lead remembers, for the person to open in their own editor or delete.

local ds = require("@ds")
local locale = require("@ds/locale")
local api = require("@account/lead")

local M = {}

local open = ui.state("lead_memory_open", false)
local files = ui.state("lead_memory", nil :: { api.Remembered }?)
local deleting = ui.state("lead_memory_deleting", nil :: string?)

local function failed(title: string): (any) -> ()
	return function(err: any)
		local words = if type(err) == "table" and err.message then tostring(err.message) else tostring(err)
		ds.toast.show { key = "lead-memory", tone = "danger", title = locale.s(title), body = words }
	end
end

local function took(found: any)
	files:set(found or {})
end

function M.show()
	deleting:set(nil)
	open:set(true)
	api.memory():after(took, function(err: any)
		open:set(false)
		failed("chat.lead.memory.unread")(err)
	end)
end

local function delete(file: api.Remembered)
	deleting:set(nil)
	api.delete_memory(file.project):after(took, failed("chat.lead.memory.undeleted"))
end

local names = ui.computed(function(): { string }
	local out: { string } = {}
	for _, file in files:get() or {} do
		table.insert(out, file.file)
	end
	return out
end)

local function find(found: { api.Remembered }?, id: string): api.Remembered?
	for _, file in found or {} do
		if file.file == id then
			return file
		end
	end
	return nil
end

local function row(id: string): Node
	local file = find(files:peek(), id)
	if not file then
		return ui.div {}
	end
	local name = if file.project then file.name else locale.s("chat.lead.memory.preferences")
	local function asked(): boolean
		return deleting:get() == file.file
	end
	local function button(label: string, tone: string, run: () -> ()): Node
		return ds.Button { ui.t(label), label = `{locale.s(label)} {name}`, tone = tone :: any, size = "sm", on_click = run }
	end
	return ui.row {
		role = "group",
		label = name,
		w_full = true,
		items = "center",
		gap = "$space.3",
		py = "$space.2",
		ui.column {
			grow = 1,
			basis = 0,
			min_w = 0,
			gap = "$arbor.space.hair",
			ui.text { name, literal = true, truncate = true, text_size = "$font.size.md", weight = "$font.weight.medium", color = "$text.primary" },
			ui.text {
				function(): string
					if asked() then
						return locale.s("chat.lead.memory.sure")
					end
					return locale.s("chat.lead.memory.lines", { n = (find(files:get(), id) or file).lines })
				end,
				text_size = "$font.size.sm",
				color = "$text.secondary",
			},
		},
		ui.show(
			asked,
			ui.row {
				shrink = 0,
				gap = "$space.2",
				button("common.cancel", "ghost", function()
					deleting:set(nil)
				end),
				button("common.delete", "danger", function()
					delete(file)
				end),
			},
			ui.row {
				shrink = 0,
				gap = "$space.2",
				button("chat.lead.memory.open", "secondary", function()
					api.open_memory(file.project):after(function() end, failed("chat.lead.memory.unopened"))
				end),
				button("common.delete", "ghost", function()
					deleting:set(file.file)
				end),
			}
		),
	}
end

function M.Dialog(): Node
	return ds.Dialog {
		open = open,
		size = "md",
		title = ui.t("chat.lead.memory.title") :: any,
		body = ui.t("chat.lead.memory.body") :: any,
		cancel = ui.t("common.close") :: any,
		build = function(): Node
			return ui.column {
				id = "lead-memory",
				w_full = true,
				ui.show(function(): boolean
					local found = files:get()
					return found ~= nil and #found == 0
				end, ui.text { ui.t("chat.lead.memory.empty"), wrap = true, text_size = "$font.size.md", color = "$text.secondary" }),
				ui.each(names, row),
			}
		end,
	}
end

return M
