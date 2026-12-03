local Grid = require "grid"

local grid_1 = Grid.new({
	x = 10,
	y = 10,
	width = love.graphics.getWidth() - 20,
	height = love.graphics.getHeight() - 20,
	template = {
		{ 1, 1, 1, "btn_1", "btn_1" },
		{ 1, 1, 1, "btn_2", "btn_3" },
		{ 1, 1, 1, "btn_4", "btn_5" }
	}
})

--- aplly to object
local obj = { x = 0, y = 0, w = 0, h = 0 }
local btn2 = grid_1:get("btn_2")
obj.x = btn2.x
obj.y = btn2.y
obj.w = btn2.width
obj.h = btn2.height

love.draw = function()
	love.graphics.printf("Example", 0, 10, love.graphics.getWidth(), "center")

	love.graphics.rectangle("line", obj.x, obj.y, obj.w, obj.h)
	grid_1:draw_debug()
end

love.keypressed = function(key)
	if key == "escape" then
		love.event.quit()
	end
end
