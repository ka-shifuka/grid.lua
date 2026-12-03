---@diagnostic disable-next-line : duplicate-set-field
love.conf = function(conf)
	conf.identity = "grid"
	conf.appendidentity = true
	conf.externalstorage = true
	conf.version = "11.5"

	conf.window.title = "Magic Stories: The Dreaming"
	conf.window.icon = nil

	conf.window.width = 800
	conf.window.height = 700
	conf.window.fullscreen = true
	conf.window.fullscreentype = "desktop"

	conf.window.highdpi = false
	conf.window.usedpiscale = true
	conf.window.vsync = 1
	conf.gammacorrect = false
end
