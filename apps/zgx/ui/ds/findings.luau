-- What a Bot found, out of its report: a last list whose every line starts with a title in bold. Each one can be handed to Lead.

local Button = require("@self/button")
local theme_art = require("@self/theme_art")

local M = {}

export type Finding = { title: string, about: string }
export type Hand = { given: (f: Finding) -> boolean, give: (f: Finding) -> () }

local function finding_of(line: string): Finding?
	local title, about = string.match(line, "^%s*[%-%*]%s+%*%*(.-)%*%*%s*(.*)$")
	if not title or title == "" then
		return nil
	end
	title = string.gsub(title, "[:%.]+$", "")
	about = string.gsub(string.gsub(about, "^[:%-–—]+%s*", ""), "[%*`]", "")
	return { title = title, about = about }
end

-- The words before the list, what it holds, and the words after. Nil when there is no such list.
function M.split(text: string): (string?, { Finding }, string)
	local before: { string }, found: { Finding }, after: { string } = {}, {}, {}
	local over = false
	for line in string.gmatch(text .. "\n", "([^\n]*)\n") do
		local f = if over then nil else finding_of(line)
		if f then
			table.insert(found, f)
		elseif #found == 0 then
			table.insert(before, line)
		elseif not over and string.find(line, "^%s*$") then
			continue
		elseif not over and string.find(line, "^%s%s+%S") then
			-- A line that goes on under its title.
			local last = found[#found]
			last.about = `{last.about} {string.match(line, "^%s*(.-)%s*$")}`
		else
			over = true
			table.insert(after, line)
		end
	end
	if #found == 0 then
		return nil, {}, ""
	end
	return table.concat(before, "\n"), found, table.concat(after, "\n")
end

function M.List(props: { id: string, found: { Finding }, hand: Hand }): Node
	local rows: { Node } = {}
	for i, f in props.found do
		if i > 1 then
			table.insert(rows, ui.div { w_full = true, h = 1, bg = "$zeron.page.edge" })
		end
		local function given(): boolean
			return props.hand.given(f)
		end
		table.insert(
			rows,
			ui.row {
				class = "finding",
				role = "listitem",
				w_full = true,
				pl = "$space.4",
				pr = "$space.3",
				py = "$space.3",
				gap = ui.raw(14, "a finding's sign to its words"),
				items = "center",
				theme_art.Switch(function(art): Node
					-- The first is the most pressing: it is the person's turn.
					if i > 1 then
						return ui.div { w = 15, h = 15, shrink = 0, items = "center", justify = "center", ui.div { w = 4, h = 4, rounded = "$radius.full", bg = "$text.primary" } }
					end
					return art.Mark("ask", 15, i)
				end),
				ui.column {
					grow = 1,
					min_w = 0,
					ui.text { f.title, literal = true, w_full = true, wrap = true, text_size = "$font.size.lg", line_height = 20, weight = "$font.weight.medium", color = "$text.primary" },
					if f.about ~= "" then ui.text { f.about, literal = true, w_full = true, wrap = true, text_size = "$font.size.md", line_height = 20, color = "$text.secondary" } else nil,
				},
				ui.show(given, ui.text { ui.t("theme.bot.given"), role = "status", shrink = 0, px = "$space.3", text_size = "$font.size.md", color = "$text.secondary" }, Button {
					ui.t("theme.bot.give"),
					class = "finding-give",
					label = ui.t("theme.bot.give_named", { title = f.title }),
					tone = "rest",
					color = "$text.primary",
					size = "md",
					h = 30,
					text_size = "$font.size.md",
					rounded = ui.raw(8, "a button's corner in a list"),
					shrink = 0,
					on_click = function()
						props.hand.give(f)
					end,
				}),
			}
		)
	end
	return ui.column {
		id = props.id,
		role = "list",
		w_full = true,
		rounded = ui.raw(12, "the page's own corner"),
		border = 1,
		border_color = "$zeron.page.edge",
		table.unpack(rows),
	}
end

return M
