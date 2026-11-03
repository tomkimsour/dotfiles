-- Input configuration

hl.config({
    input = {
        kb_options = "caps:escape",
        -- sensitivity = -0.25,
        accel_profile = "flat",
        natural_scroll = true, -- mouse wheel (touchpad has its own setting below)
        touchpad = {
            natural_scroll = true,
        },
    },
    -- Uncomment the section below to enable software cursors; this can help with cursor display or behavior issues
    -- cursor = {
    --     no_hardware_cursors = 1,
    -- },
})

hl.gesture({ fingers = 4, direction = "horizontal", action = "workspace" })
hl.gesture({ fingers = 3, direction = "down",       action = "close" })
hl.gesture({ fingers = 3, direction = "up",         action = "fullscreen" })
hl.gesture({ fingers = 3, direction = "left",       action = "float" })
