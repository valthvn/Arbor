local material = require("@self/material")

local M = {}

M.TEXT_SIZES = { 12, 13, 14, 15, 16 }
M.text_size = ui.persist("text_size", 13)

local SIZED = {
	"font.size.xs", "font.size.sm", "font.size.md", "font.size.lg", "font.size.xl", "font.size.xxl",
	"font.line.xs", "font.line.sm", "font.line.md", "font.line.lg", "font.line.xl", "font.line.xxl",
	"arbor.prose.size", "arbor.prose.line",
	"arbor.prose.h1.size", "arbor.prose.h1.line",
	"arbor.prose.h2.size", "arbor.prose.h2.line",
	"arbor.prose.h3.size", "arbor.prose.h3.line",
	"arbor.prose.small.size", "arbor.prose.small.line",
}

function M.text_theme(size: number?): { [string]: any }?
	local body = size or M.text_size:get()
	local base = (ui.theme.get("font.size.md") :: number?) or 13
	if body == base then
		return nil
	end
	local scale = body / base
	local out: { [string]: any } = {}
	for _, token in SIZED do
		local v = ui.theme.get(token) :: number?
		if type(v) == "number" then
			local line = string.find(token, "line", 1, true) ~= nil
			out[token] = if line then math.floor(v * scale + 0.5) else math.floor(v * scale * 2 + 0.5) / 2
		end
	end
	return out
end

M.interface_font = ui.persist("interface_font", "")
M.code_font = ui.persist("code_font", "")

function M.font_theme(interface: string?, code: string?): { [string]: any }?
	local sans = interface or M.interface_font:get()
	local mono = code or M.code_font:get()
	if sans == "" and mono == "" then
		return nil
	end
	local out: { [string]: any } = {}
	if sans ~= "" then
		out["font.sans"] = `"{sans}"`
	end
	if mono ~= "" then
		out["font.mono"] = `"{mono}"`
	end
	return out
end

function M.code_family(): string
	local chosen = M.code_font:get()
	if chosen ~= "" then
		return chosen
	end
	local own = ui.theme.get("font.mono")
	return if type(own) == "string" and own ~= "" then own else "mono"
end

local ACCENTED_INK = "$arbor.accented.ink"
M.accented_ink = ACCENTED_INK

function M.accented_theme(): { [string]: any }
	return {
		["arbor.status.working"] = ACCENTED_INK,
		["arbor.status.dot.working"] = ACCENTED_INK,
		["arbor.editor.match"] = "$arbor.accented.find",
		["arbor.editor.match_current"] = "$arbor.accented.find_current",
		["arbor.composer.token.file"] = ACCENTED_INK,
		["arbor.prose.marker"] = ACCENTED_INK,
		["arbor.prose.quote_rail"] = "$arbor.accented.rail",
		["arbor.prose.code_wash"] = "$arbor.accented.code_wash",
	}
end

function M.window_theme(): { [string]: any }?
	local out: { [string]: any }? = nil
	for _, part in { M.text_theme(), M.font_theme(), M.accented_theme() } do
		if part then
			out = out or {}
			for k, v in part do
				(out :: any)[k] = v
			end
		end
	end
	local glass = material.glass_theme()
	if glass then
		out = out or {}
		for k, v in glass do
			(out :: any)[k] = v
		end
	end
	local solid = material.solid_theme()
	if solid then
		out = out or {}
		for k, v in solid do
			(out :: any)[k] = v
		end
	end
	return out
end

return M
