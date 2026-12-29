local RollText = require("@self/roll_text")
local status = require("@self/status")
local locale = require("@self/locale")
local theme_art = require("@self/theme_art")

export type Props = { since: number | () -> number, seed: number?, sending: (() -> boolean)?, doing: (() -> string?)? }

local WORDS = {
	"ds.working.words.thinking",
	"ds.working.words.working",
	"ds.working.words.reading",
	"ds.working.words.looking",
	"ds.working.words.sorting",
	"ds.working.words.following",
	"ds.working.words.checking",
	"ds.working.words.putting",
	"ds.working.words.trying",
	"ds.working.words.comparing",
	"ds.working.words.noting",
	"ds.working.words.almost",
}
local ROTATE = 7

local function took(seconds: number): string
	if seconds < 60 then
		return locale.s("theme.took.seconds", { s = seconds })
	elseif seconds < 3600 then
		return locale.s("theme.took.minutes", { m = seconds // 60, s = seconds % 60 })
	end
	return locale.s("theme.took.hours", { h = seconds // 3600, m = seconds % 3600 // 60 })
end

return ui.component(function(props: Props): Node
	local now = ui.use_state(ui.now() / 1000)
	local shown = true
	ui.every(1000, function()
		if shown then
			now:set(ui.now() / 1000)
		end
	end)
	local seed = props.seed or 0
	local function since(): number
		local given: any = props.since
		if type(given) == "function" then
			local call: () -> number = given
			return call()
		end
		return given
	end
	local function sending(): boolean
		return props.sending ~= nil and props.sending()
	end
	local function seconds(): number
		return math.max(0, math.floor(now:get() - since()))
	end
	local function words(): string
		if sending() then
			return locale.s("ds.working.sending")
		end
		local word = WORDS[(seed + seconds() // ROTATE) % #WORDS + 1]
		return locale.s("ds.working.word", { word = locale.s(word) })
	end
	-- Over the box to write in: what is being done at its left, for how long at its right.
	if props.doing then
		local doing = props.doing
		return ui.row {
			id = "at-work",
			role = "status",
			w_full = true,
			h = 20,
			px = ui.raw(20, "the drawn themes' inset"),
			gap = "$space.3",
			items = "center",
			label = locale.t("ds.working.label"),
			on_visible = function(visible: boolean)
				shown = visible
			end,
			RollText {
				function(): string
					return doing() or words()
				end,
				rolls = function(): boolean
					return shown
				end,
				glide = false,
				grow = 1,
				min_w = 0,
				text_size = "$font.size.md",
				color = "$text.primary",
			},
			ui.text {
				function(): string
					return if sending() then "" else took(seconds())
				end,
				literal = true,
				shrink = 0,
				tabular = true,
				text_size = "$font.size.sm",
				color = "$text.secondary",
			},
		}
	end
	return ui.row {
		h = 26,
		gap = "$space.2",
		items = "center",
		selectable = false,
		label = locale.t("ds.working.label"),
		on_visible = function(visible: boolean)
			local was = shown
			shown = visible
			if visible and not was then
				now:set(ui.now() / 1000)
			end
		end,
		theme_art.Switch(function(art): Node
			return art.Mark("work", 15, seed)
		end, function(): Node
			return status.StatusIcon { kind = "working", size = 16 }
		end),
		RollText {
			function(): string
				return words()
			end,
			rolls = function(): boolean
				return shown
			end,
			glide = false,
			text_size = "$font.size.md",
			color = "$text.secondary",
		},
		ui.text {
			function(): string
				return if sending() then "" else status.elapsed(seconds())
			end,
			tabular = true,
			text_size = "$font.size.md",
			color = "$text.tertiary",
		},
	}
end)
