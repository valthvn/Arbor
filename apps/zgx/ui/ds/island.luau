local M = {}

export type Metrics = { radius: number, inset: number, pad: number, control: number, gap: number, group: number, blur: number }

local function n(token: string, fallback: number): number
	return (ui.theme.get(token) :: number?) or fallback
end

function M.metrics(): Metrics
	return {
		radius = n("arbor.island.radius", 12),
		inset = n("arbor.island.inset", 6),
		pad = n("arbor.island.pad", 4),
		control = n("arbor.island.control", 24),
		gap = n("arbor.island.gap", 2),
		group = n("arbor.island.group", 8),
		blur = n("arbor.island.blur", 20),
	}
end

function M.thickness(): number
	local m = M.metrics()
	return m.control + m.pad * 2
end

function M.glass(props: { [any]: any }): { [any]: any }
	props.rounded = "$arbor.island.radius"
	props.bg = "$arbor.island.tint"
	props.backdrop_blur = "$arbor.island.blur"
	props.shadow = "$arbor.island.shadow"
	return props
end

return M
