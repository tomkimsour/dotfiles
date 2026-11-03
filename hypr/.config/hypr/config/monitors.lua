-- Monitor wiki https://wiki.hypr.land/Configuring/Basics/Monitors/
-- Example: output can be found with hyprctl monitors. Edit variables.lua for the monitor outputs instead of here directly
-- hl.monitor({
--     output    = MONITOR1,
--     mode      = "1920x1080@60",
--     position  = "0x0",
--     scale     = "1",
-- })

hl.monitor({
	output = MONITOR1,
	mode = "preferred",
	position = "auto",
	scale = "1",
})

-- External screen on the left, laptop on the right
hl.monitor({
	output = "DP-3",
	mode = "preferred",
	position = "0x0",
	scale = "1",
})
hl.monitor({
	output = "eDP-1",
	mode = "2560x1600@240",
	position = "2560x0",
	scale = "1",
	vrr = 1,
})
