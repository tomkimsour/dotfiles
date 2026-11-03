-- Workspace rules wiki https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/
-- Add your workspace rules here. Increment the workspace number as you go. Do not have duplicate workspaces.
hl.workspace_rule({ workspace = "name:gaming", monitor = PRIMARY_MONITOR, default = true })
-- Workspaces 1-4 go on the external screen (DP-3) when it is connected,
-- otherwise on the laptop. The laptop (eDP-1) always starts on workspace 5.
local EXTERNAL = "DP-3"
local LAPTOP   = "eDP-1"
local main = hl.get_monitor(EXTERNAL) and EXTERNAL or LAPTOP

for i = 1, 4 do
	hl.workspace_rule({ workspace = tostring(i), monitor = main, default = (i == 1 and main ~= LAPTOP), persistent = true })
end
hl.workspace_rule({ workspace = "5", monitor = LAPTOP, default = true, persistent = true })

-- Re-evaluate the rules above when a screen is plugged in or removed
hl.on("monitor.added",   function() hl.dispatch(hl.dsp.reload_config()) end)
hl.on("monitor.removed", function() hl.dispatch(hl.dsp.reload_config()) end)
-- hl.workspace_rule({ workspace = "4", monitor = MONITOR2, default = true, persistent = true })
-- hl.workspace_rule({ workspace = "5", monitor = MONITOR2, default = true, persistent = true })
-- hl.workspace_rule({ workspace = "6", monitor = MONITOR2, default = true, persistent = true })

-- For other layouts such as scrolling, see example below
-- hl.workspace_rule({ workspace = "1", monitor = MONITOR1, default = true, persistent = true, layout = "scrolling" })
