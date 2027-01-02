-- Keeps a virtualized block or transcript run mounted when rapid layout feedback flips it near the viewport edge,
-- then unlatches once the viewport scrolls or resizes cleanly.
local M = {}

export type View = {
	offset: any,
	view: any,
}

export type Latch = {
	judge: () -> boolean,
	on_visible: (visible: boolean) -> (),
	take_returning: () -> boolean,
}

export type Options = {
	view: View,
	near: State<boolean>,
	cache_get: () -> boolean?,
	cache_set: (shows: boolean) -> (),
	should_show: () -> boolean,
	ignore_initial_hidden: boolean?,
}

function M.new(opts: Options): Latch
	local w = opts.view
	local near = opts.near
	local returning = false
	local seen: boolean? = nil
	local flips = 0
	local flip_reset = false
	local latched = ui.use_state(false)
	local latched_off, latched_vw, latched_vh = 0, 0, 0
	local viewport_moved = false

	local function judge(): boolean
		if seen == nil then
			return near:peek()
		end
		local raw_shows = opts.should_show() or (seen :: boolean)
		local shows = raw_shows
		if near:peek() ~= shows then
			flips += 1
			if not flip_reset then
				flip_reset = true
				ui.after(0, function()
					flips = 0
					flip_reset = false
					if latched:peek() then
						local recheck = viewport_moved
						viewport_moved = false
						latched_off = w.offset:peek()
						latched_vw = w.view.width or 0
						latched_vh = w.view.height or 0
						if recheck and seen == false then
							latched:set(false)
							judge()
						end
					else
						viewport_moved = false
					end
				end)
			end
			if flips >= 6 then
				shows = true
				if not raw_shows then
					latched_off = w.offset:peek()
					latched_vw = w.view.width or 0
					latched_vh = w.view.height or 0
					viewport_moved = false
					if not latched:peek() then
						latched:set(true)
					end
				end
			end
		end
		if raw_shows and latched:peek() then
			viewport_moved = false
			latched:set(false)
		end
		if opts.cache_get() ~= shows then
			opts.cache_set(shows)
		end
		if near:peek() ~= shows then
			returning = shows
			near:set(shows)
		end
		return shows
	end

	ui.effect(function()
		if not latched:get() then
			return
		end
		local off = w.offset:get()
		local vw, vh = w.view.width or 0, w.view.height or 0
		local resized = math.abs(vw - latched_vw) >= 0.5 or math.abs(vh - latched_vh) >= 0.5
		local scrolled = math.abs(off - latched_off) >= 0.5
		if resized or scrolled then
			if flips == 0 then
				viewport_moved = false
				latched:set(false)
				judge()
			elseif resized then
				viewport_moved = true
			end
		end
	end)

	return {
		judge = judge,
		on_visible = function(visible: boolean)
			if opts.ignore_initial_hidden and seen == nil and not visible and near:peek() then
				seen = false
				return
			end
			seen = visible
			judge()
		end,
		take_returning = function(): boolean
			local back = returning
			returning = false
			return back
		end,
	}
end

return M
