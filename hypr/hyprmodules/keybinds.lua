---------------------
---- MY PROGRAMS ----
---------------------

-- Set programs that you use
local terminal    = "kitty"
local fileManager = "thunar"
local menu = "noctalia msg panel-toggle control-center"
local launcher = "noctalia msg panel-toggle launcher"
local reboot = "noctalia msg session reboot"
local lock = "noctalia msg session lock"
local browser = "firefox"
local session = "noctalia msg panel-toggle session"


---------------------
---- KEYBINDINGS ----
---------------------

local mainMod = "SUPER" -- Sets "Windows" key as main modifier

---- Run Programs ----

-- Open terminal
hl.bind(mainMod .. " + RETURN",
        hl.dsp.exec_cmd(terminal)
)

-- Open file manager
hl.bind(mainMod .. " + E",
        hl.dsp.exec_cmd(fileManager)
)

-- Open browser
hl.bind(mainMod .. " + B",
        hl.dsp.exec_cmd(browser)
)

-- Open Menu
hl.bind(mainMod .. " + ALT_L",
        hl.dsp.exec_cmd(menu)
)

-- Open Launcher
hl.bind(mainMod .. " + D",
        hl.dsp.exec_cmd(launcher)
)

-- Manage Session
hl.bind("CTRL_L + ALT_L + P",
        hl.dsp.exec_cmd(session)
)


---- Window Management ----

-- Floating window
hl.bind(mainMod .. " + SPACE",
        hl.dsp.window.float({ action = "toggle" })
)

-- Close window
local closeWindowBind = hl.bind(mainMod .. " + Q",
                                hl.dsp.window.close()
                                )

-- Fullscreen window
hl.bind(mainMod .. " + SHIFT + F",
        hl.dsp.window.fullscreen({ mode = "fullscreen",
                action = "toggle" })
)


-- Fake fullscreen window
hl.bind(mainMod .. " + CTRL + F",
        hl.dsp.window.fullscreen({ mode = "maximized",
                action = "toggle" })
)


-- Switch window
hl.bind("ALT + Tab",
        hl.dsp.window.cycle_next()
)


-- Pseudo floating window
hl.bind(mainMod .. " + SHIFT + SPACE",
        hl.dsp.window.pseudo()
)

-- Toggle splitting
hl.bind(mainMod .. " + J",
        hl.dsp.layout("togglesplit")
)    -- dwindle only

-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down" }))

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    hl.bind(mainMod .. " + " .. key,             hl.dsp.focus({ workspace = i}))
    hl.bind(mainMod .. " + SHIFT + " .. key,     hl.dsp.window.move({ workspace = i }))
end

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e-1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e+1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

---- Laptops ----
require("hyprmodules.laptops")


---- Miscellaneous ----

-- Take screenshot
hl.bind(mainMod .. " + SHIFT + S",
        hl.dsp.exec_cmd('grim -g "$(slurp)" - | wl-copy')
)

hl.bind(mainMod .. " + S",
        hl.dsp.exec_cmd('grim -g "0,0 1366x768" - | wl-copy')
)

-- Logout of hyprland
hl.bind(mainMod .. " + M",
        hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'")
)

-- Lock screen
hl.bind(mainMod .. " + L",
        hl.dsp.exec_cmd(lock)
)

-- Session menu
hl.bind("CTRL + ALT + DELETE",
        hl.dsp.exec_cmd(reboot)
)

