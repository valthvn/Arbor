-- Settings → Appshots: the shipping app's page (crates/ui settings/ appshots.rs), its rows and words: Appshots on or off, their sound, the global shortcut (record

local ds = require("@ds")
local Shortcut = require("@ds/shortcut_recorder")
local search = require("@app/screens/settings/search")
local Appshots = require("@app/screens/chat/appshots")

local M = {}

M.ID = "appshots"
M.TITLE = "Appshots"

search.index(M.ID, ui.t("settings.appshots.title"), ui.t("settings.appshots.terms"), {
	{ key = "enabled", title = ui.t("settings.appshots.enabled.label"), about = ui.t("settings.appshots.enabled.description"), terms = ui.t("settings.appshots.enabled.terms") },
	{ key = "sound", title = ui.t("settings.appshots.sound.label"), about = ui.t("settings.appshots.sound.description"), terms = ui.t("settings.appshots.sound.terms") },
	{ key = "shortcut", title = ui.t("settings.appshots.shortcut.label"), terms = ui.t("settings.appshots.shortcut.terms") },
	{ key = "destination", title = ui.t("settings.appshots.destination.label"), terms = ui.t("settings.appshots.destination.terms") },
	{ key = "capture", title = ui.t("settings.appshots.capture.label"), about = ui.t("settings.appshots.capture.description"), terms = ui.t("settings.appshots.capture.terms") },
	{ key = "text", title = ui.t("settings.appshots.text.label"), about = ui.t("settings.appshots.text.description"), terms = ui.t("settings.appshots.text.terms") },
})

local function row(key: string, props: any): Node
	return search.anchor(key, ds.Settings.Row(props))
end

local function state(): any
	return Appshots.state:get() or {}
end

local function badge(ready: () -> boolean, missing: Message): Node
	return ui.show(ready, ds.Badge { ui.t("settings.appshots.ready"), tone = "success" }, ds.Badge { missing, tone = "warning" })
end

local function grant(which: string, first: Message): Node
	local asked = ui.use_state(false)
	return ds.Button {
		tone = "secondary",
		size = "sm",
		on_click = function()
			Appshots.request(which)
			asked:set(true)
		end,
		ui.text(function(): string
			return if asked:get() then ui.t("settings.appshots.open_system_settings"):get() else first:get()
		end),
	} :: any
end

M.view = ui.component(function(_: {}): Node
	ui.on_mount(Appshots.refresh)
	local function capture_ready(): boolean
		return state().capture == "ready"
	end
	local function text_ready(): boolean
		return state().text == "ready"
	end
	local function shortcut_ready(): boolean
		return state().shortcut_ready == true
	end
	return ds.Settings.Page {
		title = ui.t("settings.appshots.title"),
		description = ui.t("settings.appshots.description"),
		ds.Settings.Section {
			title = ui.t("settings.appshots.capture_section"),
			ds.Settings.Group {
				row("enabled", {
					label = ui.t("settings.appshots.enabled.label"),
					description = ui.t("settings.appshots.enabled.description"),
					control = ds.Switch { value = Appshots.enabled, label = ui.t("settings.appshots.enabled.label") },
				}),
				row("sound", {
					label = ui.t("settings.appshots.sound.label"),
					description = ui.t("settings.appshots.sound.description"),
					control = ds.Switch { value = Appshots.sound, label = ui.t("settings.appshots.sound.label") },
				}),
				row("shortcut", {
					label = ui.t("settings.appshots.shortcut.label"),
					description = function(): string
						return if shortcut_ready()
							then ui.t("settings.appshots.shortcut.ready"):get()
							else ui.t("settings.appshots.shortcut.unavailable"):get()
					end,
					control = ui.row {
						gap = "$space.2",
						items = "center",
						badge(shortcut_ready, ui.t("settings.appshots.set_up")),
						Shortcut.Recorder {
							value = function(): string
								return Appshots.shortcut:get()
							end,
							on_change = function(combo: string)
								Appshots.shortcut:set(combo)
							end,
							label = ui.t("settings.appshots.shortcut.label"),
							on_listening = Appshots.set_recording,
						},
					},
				}),
				row("destination", {
					label = ui.t("settings.appshots.destination.label"),
					description = function(): string
						local d = Appshots.destination:get()
						if d == "last" then
							return ui.t("settings.appshots.destination.last_description"):get()
						elseif d == "new" then
							return ui.t("settings.appshots.destination.new_description"):get()
						end
						return ui.t("settings.appshots.destination.automatic_description"):get()
					end,
					control = ds.Select {
						value = Appshots.destination,
						name = ui.t("settings.appshots.destination.label"),
						w = 148,
						options = function(): { any }
							return {
								{ value = "automatic", label = ui.t("settings.appshots.destination.automatic"):get() },
								{ value = "last", label = ui.t("settings.appshots.destination.last"):get() },
								{ value = "new", label = ui.t("settings.appshots.destination.new"):get() },
							}
						end,
					},
				}),
			},
		},
		ds.Settings.Section {
			title = ui.t("settings.appshots.permissions"),
			description = ui.t("settings.appshots.permissions_description"),
			ds.Settings.Group {
				row("capture", {
					label = ui.t("settings.appshots.capture.label"),
					description = ui.t("settings.appshots.capture.description"),
					control = ui.row {
						gap = "$space.2",
						items = "center",
						badge(capture_ready, ui.t("settings.appshots.required")),
						ui.show(function(): boolean
							return not capture_ready()
						end, grant("capture", ui.t("settings.appshots.capture.allow"))),
					},
				}),
				row("text", {
					label = ui.t("settings.appshots.text.label"),
					description = ui.t("settings.appshots.text.description"),
					control = ui.row {
						gap = "$space.2",
						items = "center",
						badge(text_ready, ui.t("settings.appshots.required")),
						ui.show(function(): boolean
							return not text_ready()
						end, grant("text", ui.t("settings.appshots.text.allow"))),
					},
				}),
			},
		},
		ui.row {
			gap = "$space.3",
			items = "center",
			pl = ds.Settings.inset(),
			ui.text { ui.t("settings.appshots.changed"), text_size = "$font.size.sm", color = "$text.secondary" },
			ds.Button { tone = "ghost", size = "sm", on_click = Appshots.refresh, ui.t("settings.appshots.check_again") },
		},
	}
end)

return M
