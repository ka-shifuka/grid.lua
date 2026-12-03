# grid.lua
Simple implementation of grid layoute for lua and löve.

Example how to use it
```lua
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

love.draw = function()
	grid_1:draw_debug()
end

```
![example 1](./img/Screenshot_20261203_173849.jpg)
apply to existing object
```lua
local obj = { x = 0, y = 0, w = 0, h = 0 }

local btn2 = grid_1:get("btn_2")
obj.x = btn2.x
obj.y = btn2.y
obj.w = btn2.width
obj.h = btn2.height

love.draw = function()
	love.graphics.rectangle("line", obj.x, obj.y, obj.w, obj.h)
end
```
![example 2](./img/Screenshot_20261203_174423.jpg)

## warn
This libray is very strict you cannot use template like
```lua
{
	{1,1,1},
	{1,2,2},
	{3,2,2}
}
```
this will result undefine behavior the correct one is
every template must be rectangle
```lua
{
	{1,1,1},
	{3,2,2},
	{3,2,2}
}
```
