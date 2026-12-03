--- @param template any[][]
--- @return string[][]
local function template_to_string(template)
	local t = {}
	for _, v in ipairs(template) do
		local u = {}
		for _, x in ipairs(v) do
			table.insert(u, tostring(x))
		end
		table.insert(t, u)
	end

	return t
end

--- @param grid MumoGrid
local function resolve(grid)
	local padding = grid.padding
	local gap_x = grid.gap_x or grid.gap
	local gap_y = grid.gap_y or grid.gap

	local rows, cols = #grid.template, #grid.template[1]
	grid.rows = rows
	grid.cols = cols

	local inner_width = grid.width - padding * 2
	local inner_height = grid.height - padding * 2

	local cell_width = (inner_width - gap_x * (cols - 1)) / cols
	local cell_height = (inner_height - gap_y * (rows - 1)) / rows

	--- @class MumoGridBuff
	--- @field min_col number
	--- @field max_col number
	--- @field min_row number
	--- @field max_row nil

	--- @type MumoGridBuff[]
	local buffs = {}
	local ids = {}

	for r = 1, rows do
		for c = 1, cols do
			local id = grid.template[r][c]
			if not buffs[id] then
				buffs[id] = { min_col = c, max_col = c, min_row = r, max_row = r }
				table.insert(ids, id)
			else
				--- @type MumoGridBuff
				local b = buffs[id]
				if c < b.min_col then b.min_col = c end
				if c > b.max_col then b.max_col = c end
				if r < b.min_row then b.min_row = r end
				if r > b.max_row then b.max_row = r end
			end
		end
	end

	local rects = {}
	for id, b in pairs(buffs) do
		local span_cols = b.max_col - b.min_col + 1
		local span_rows = b.max_row - b.min_row + 1

		--- @type MumoGridRect
		--- @diagnostic disable-next-line : missing-fields
		local rect = {}
		rect.id = tostring(id)
		rect.col = b.min_col
		rect.row = b.min_row
		rect.cols = span_cols
		rect.rows = span_rows

		rect.x = grid.x + padding + (b.min_col - 1) * (cell_width + gap_x)
		rect.y = grid.y + padding + (b.min_row - 1) * (cell_height + gap_y)
		rect.width = span_cols * cell_width + (span_cols - 1) * gap_x
		rect.height = span_rows * cell_height + (span_rows - 1) * gap_y

		rects[id] = rect
	end

	grid.rects = rects
	grid.ids = ids
end

--- @class MumoGrid : __MumoGrid
local Grid = {}

--- @param template string[][]
Grid.set_template = function(self, template)
	self.template = template
	resolve(self)
end

--- @param id string | number
--- @param target any
Grid.apply = function(self, id, target)
	assert(self:has(tostring(id)), "No match id")

	local m = self.rects[tostring(id)]
	target.x = m.x
	target.y = m.y
	target.width = m.width
	target.height = m.height
end

--- @param id string
Grid.has = function(self, id)
	return self.rects[tostring(id)] ~= nil
end

Grid.get = function(self, id)
	assert(self:has(tostring(id)), "no id " .. tostring(id))
	return self.rects[tostring(id)]
end

Grid.get_all = function(self)
	--- @type MumoGridRect[]
	local out = {}
	for _, id in ipairs(self.ids) do
		table.insert(out, self.rects[id])
	end
	return out
end

Grid.draw_debug = function(self)
	for _, r in ipairs(self:get_all()) do
		love.graphics.rectangle("line", r.x, r.y, r.width, r.height)
		love.graphics.print(r.id .. " " .. r.cols .. "x" .. r.rows, r.x + 8, r.y + 8)
	end
end

--- @class MumoGridOptions
--- @field x number
--- @field y number
--- @field width number
--- @field height number
---
--- @field template any[][]
--- @field gap? number
--- @field gab_x? number
--- @field gab_y? number
--- @field padding? number

--- @param options MumoGridOptions
Grid.new = function(options)
	--- @class __MumoGrid
	local self = {}

	self.x = options.x
	self.y = options.y
	self.width = options.width
	self.height = options.height

	self.template = template_to_string(options.template)
	self.gap = options.gap or 0
	self.gap_x = options.gab_x
	self.gap_y = options.gab_y
	self.padding = options.padding or 0

	--- @class MumoGridRect
	--- @field x number
	--- @field y number
	--- @field width number
	--- @field height number
	--- @field id string
	--- @field col number
	--- @field row number
	--- @field cols number
	--- @field rows number

	--- @type table<string, MumoGridRect>
	self.rects = {}

	--- store all id
	--- @type string[]
	self.ids = {}

	local rows, cols = #self.template, #self.template[1]
	self.rows = rows
	self.cols = cols

	--- @diagnostic disable-next-line : param-type-mismatch
	resolve(self)
	return setmetatable(self, { __index = Grid })
end

return Grid
