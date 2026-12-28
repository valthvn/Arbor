-- One choice among a few, each a row that says what it does. `name_w`: the names in a column of their own.

local control = require("@self/control")

export type Choice = { value: any, label: Message, about: (Message | () -> string)?, disabled: (() -> boolean)? }
export type Props = {
	id: string?,
	label: Label,
	value: () -> any,
	choices: { Choice },
	on_choose: (value: any) -> (),
	name_w: number?,
}

local M = {}

-- The round sign of a choice.
function M.Dot(chosen: () -> boolean): Node
	return ui.div {
		w = 16,
		h = 16,
		shrink = 0,
		rounded = "$radius.full",
		border = function(): number
			return if chosen() then ui.raw(5, "a ring thick enough to read as chosen") else ui.raw(1.5, "the ring of one not chosen")
		end,
		border_color = function(): string
			return if chosen() then "$text.primary" else "$text.secondary"
		end,
	}
end

function M.Rows(props: Props): Node
	local refs: { Ref } = {}
	local rows: { Node } = {}
	for i, choice in props.choices do
		local here = ui.ref()
		refs[i] = here
		local function chosen(): boolean
			return props.value() == choice.value
		end
		local function off(): boolean
			return choice.disabled ~= nil and choice.disabled()
		end
		local function choose()
			if not off() then
				props.on_choose(choice.value)
			end
		end
		if i > 1 then
			table.insert(rows, ui.div { w_full = true, h = 1, bg = "$zeron.page.edge" })
		end
		table.insert(
			rows,
			ui.row {
				ref = here,
				id = if props.id then `{props.id}-{choice.value}` else nil,
				role = "radio",
				checked = chosen,
				label = choice.label,
				focusable = true,
				focus = control.ring,
				disabled = off,
				opacity = function(): any
					return if off() then "$zeron.disabled" else 1
				end,
				w_full = true,
				min_h = 44,
				px = ui.raw(14, "a choice's words, in from its row"),
				py = ui.raw(4, "over and under two lines"),
				gap = ui.raw(12, "a choice's sign to its words"),
				items = "center",
				cursor = "pointer",
				bg = function(): string
					return if chosen() then "$zeron.selected.flat.bg" else "#00000000"
				end,
				hover = { bg = "$hover" },
				on_click = choose,
				on_key = function(e: any): boolean?
					if e.key == " " or e.key == "Enter" then
						choose()
						return true
					end
					local to = if e.key == "ArrowDown" or e.key == "ArrowRight" then i + 1 elseif e.key == "ArrowUp" or e.key == "ArrowLeft" then i - 1 else nil
					local next_choice = if to then props.choices[to] else nil
					if to and next_choice then
						local el = refs[to]:peek()
						if el then
							el:focus()
						end
						if not (next_choice.disabled and next_choice.disabled()) then
							props.on_choose(next_choice.value)
						end
						return true
					end
					return nil
				end,
				M.Dot(chosen),
				ui.text { choice.label, shrink = 0, w = props.name_w, text_size = "$font.size.md", weight = "$font.weight.medium", color = "$text.primary" },
				if choice.about
					then ui.text { choice.about :: any, literal = type(choice.about) == "function", grow = 1, min_w = 0, wrap = true, text_size = "$font.size.md", color = "$text.secondary" }
					else nil,
			}
		)
	end
	return ui.column {
		id = props.id,
		role = "radiogroup",
		label = props.label,
		w_full = true,
		overflow = "hidden",
		rounded = "$radius.lg",
		border = 1,
		border_color = "$zeron.page.edge",
		table.unpack(rows),
	}
end

return M
