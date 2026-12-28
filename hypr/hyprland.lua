---- IMPORTS ----
require("monitors")
require("keybinds")

------------------
---- DEFAULTS ----
------------------
local terminal = "kitty"

-------------------
---- AUTOSTART ----
-------------------
hl.on("hyprland.start", function()
   hl.exec_cmd("qs")
end)

-----------------------
---- LOOK AND FEEL ----
-----------------------
hl.config({
    general = {
        gaps_in  = 1,
        gaps_out = 3,
        border_size = 2,
        col = {
            active_border   = "#fff",
            inactive_border = "rgba(00000000)",
        },
        resize_on_border = true,
        layout = "dwindle",
    },

    decoration = {
        rounding       = 8,
        rounding_power = 2,

        active_opacity   = 1.0,
        inactive_opacity = 1.0,

        shadow = {enabled = false},

        blur = {
            enabled   = true,
            size      = 6,
            passes    = 2,
            vibrancy  = 0.15,
        },
    },

    animations = {
        enabled = true,
    },
})

--------------------
---- ANIMATIONS ----
--------------------
hl.curve("quick",  { type = "bezier", points = { {0.2, 1.0}, {0.0, 1.0} } })
hl.curve("almostLinear", { type = "bezier", points = { {0.5, 0.25}, {0.5, 0.75} } })
hl.animation({ leaf = "global",  enabled = true,  speed = 6,  bezier = "quick"  })
hl.animation({ leaf = "fade",    enabled = true,  speed = 2,  bezier = "almostLinear" })
hl.animation({ leaf = "border",  enabled = true,  speed = 2,  bezier = "almostLinear" })


--------------------
---- WORKSPACES ----
--------------------
hl.workspace_rule({ workspace = "name:second", monitor = "HDMI-A-1", default = true })

for i = 1, 5 do
    hl.workspace_rule({ workspace = tostring(i), monitor = "DP-2", persistent = true })
end

hl.config({
    dwindle = {
        preserve_split = true,
    },
})

----------------
----  MISC  ----
----------------
hl.config({
    misc = {
        force_default_wallpaper = -1,    -- Set to 0 or 1 to disable the anime mascot wallpapers
        disable_hyprland_logo   = false, -- If true disables the random hyprland logo / anime girl background. :(
    },
})

hl.config({
    misc = {
        mouse_move_enables_dpms = true,
        key_press_enables_dpms = true,
    },
})


---------------
---- INPUT ----
---------------
hl.config({
    input = {
        kb_layout  = "us",
        kb_variant = "",
        kb_model   = "",
        kb_options = "",
        kb_rules   = "",

        follow_mouse = 1,

        sensitivity = 0,

        touchpad = {
            natural_scroll = false,
        },
    },
})

hl.gesture({
    fingers = 3,
    direction = "vertical",
    action = "workspace"
})

--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------
hl.window_rule({
    -- Fix some dragging issues with XWayland
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = false,
        float      = true,
        fullscreen = false,
        pin        = false,
    },

    no_focus = true,
})

-- Hyprland-run windowrule
hl.window_rule({
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },

    move  = "20 monitor_h-120",
    float = true,
})

hl.config({
    xwayland = {
        force_zero_scaling = true,
    },
})

hl.config({
    render = {
        cm_auto_hdr = false,
    },
})


---------------
---- MOUSE ----
---------------
hl.env("XCURSOR_THEME", "Moga-Cursors")
hl.env("XCURSOR_SIZE", "28")

hl.env("HYPRCURSOR_THEME", "Moga-Cursors")
hl.env("HYPRCURSOR_SIZE", "28")


-- Blur for Quickshell
    hl.layer_rule({ match = { namespace = "quickshell-bar"                      }, blur = true, ignore_alpha = 0, })
    hl.layer_rule({ match = { namespace = "quickshell-notifications"            }, blur = true, ignore_alpha = 0, })
    hl.layer_rule({ match = { namespace = "quickshell-launcher"                 }, blur = true, ignore_alpha = 0, })
    hl.layer_rule({ match = { namespace = "quickshell-volume-osd"               }, blur = true, ignore_alpha = 0, })
    hl.layer_rule({ match = { namespace = "quickshell-power-menu"               }, blur = true, ignore_alpha = 0, })
    hl.layer_rule({ match = { namespace = "quickshell-control-panel"            }, blur = true, ignore_alpha = 0, })
    hl.layer_rule({ match = { namespace = "quickshell-notification-drawer"      }, blur = true, ignore_alpha = 0, })
    hl.layer_rule({ match = { namespace = "quickshell-screenshot"  				}, blur = true, ignore_alpha = 0, })
