--!strict

local arbor = require("./arbor")("github")
local Badge = require("./badge")
local CardRow = require("./card_row")
local pulls = require("./pulls")(arbor)
local watch = require("./watch")(arbor, pulls)
local Viewer = require("./viewer")(arbor, pulls)
local Board = require("./board")(arbor, pulls, Viewer)
require("./notices")(arbor, watch)

arbor.place {
	at = ".session-title",
	after = function(): Node
		local id = arbor.need("session").id
		local show_pr = arbor.live("sidebar_show_pr")
		local pr = watch.pr(id)
		local panel = arbor.context("panel")
		return ui.show(function(): boolean
			return show_pr() ~= false and pr() ~= nil
		end, Badge {
			words = arbor,
			pr = pr,
			on_open = function()
				local now = pr()
				if now and panel then
					arbor.open({ session = id })
					panel.open_tab {
						kind = "github-pr",
						title = if now.title and now.title ~= "" then now.title else `#{now.number}`,
						icon = "pull-request",
						data = { url = now.url, number = now.number, session = id },
					}
				end
			end,
		})
	end,
}

arbor.place {
	at = ".session-card-end",
	after = function(): Node
		local pr = watch.pr(arbor.need("session").id)
		return ui.show(function(): boolean
			return pr() ~= nil
		end, CardRow(pr))
	end,
}

local GitSlot = require("./git_slot")(arbor, watch)
arbor.place {
	at = "slot:git.branch",
	after = GitSlot.build,
}

require("./git_history")(arbor, pulls)

arbor.place {
	at = "slot:arbor.panel.details",
	after = require("./panel_row")(arbor, watch),
}

arbor.tab("github-pr", function(tab: any): Node
	return Viewer { tab = tab }
end)

arbor.page {
	id = "pulls",
	title = arbor.t("page.pulls"),
	icon = "pull-request",
	build = function(page: any): Node
		return Board { page = page, panel = arbor.context("panel") }
	end,
}
