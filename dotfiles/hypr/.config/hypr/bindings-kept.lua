-- Omarchy default keybindings we intentionally keep, pinned in our own config.
--
-- hyprland.lua sets `omarchy_preinstalled_bindings = false`, so the core
-- modules still load and these bindings already exist upstream. Rebinding them
-- here makes ownership explicit: when we later switch to
-- `omarchy_default_bindings = false` (option A), the unbinds become no-ops and
-- this file supplies the whole keep-list on its own.
--
-- Loaded after `default.hypr.omarchy` and before `hypr.bindings`, so personal
-- overrides still win. The media, clipboard and voxtype modules are pulled
-- back in at the bottom when all defaults are disabled.

local keep_defaults = _G.omarchy_default_bindings ~= false

local function keep(keys, description, dispatcher, options)
  if keep_defaults then
    hl.unbind(keys)
  end
  o.bind(keys, description, dispatcher, options)
end

local function keep_toggle(keys, description, toggle, options)
  if keep_defaults then
    hl.unbind(keys)
  end
  o.bind_toggle(keys, description, toggle, options)
end

-- =============================================================================
-- Workspaces
-- =============================================================================

-- Switch to workspace 1..0. `code:` avoids keyboard-layout dependent digits.
for workspace = 1, 10 do
  local key = "SUPER + code:" .. tostring(workspace + 9)
  keep(key, "Switch to workspace " .. workspace, hl.dsp.focus({ workspace = tostring(workspace) }))
end

-- =============================================================================
-- Window management
-- =============================================================================

keep("SUPER + T", "Toggle window floating/tiling", hl.dsp.window.float({ action = "toggle" }))
keep("SUPER + F", "Full screen", hl.dsp.window.fullscreen({ mode = "fullscreen" }))
keep("SUPER + CTRL + F", "Tiled full screen", "omarchy-hyprland-window-tiled-fullscreen-toggle")
keep("SUPER + O", "Pop window out (float & pin)", "omarchy-hyprland-window-pop")
keep(
  "SUPER + ALT + S",
  "Move window to scratchpad",
  hl.dsp.window.move({ workspace = "special:scratchpad", follow = false })
)

-- Monitor moves (vim-key equivalents live in hypr.bindings).
keep("SUPER + SHIFT + ALT + LEFT", "Move workspace to left monitor", hl.dsp.workspace.move({ monitor = "l" }))
keep("SUPER + SHIFT + ALT + RIGHT", "Move workspace to right monitor", hl.dsp.workspace.move({ monitor = "r" }))
keep("SUPER + SHIFT + ALT + UP", "Move workspace to up monitor", hl.dsp.workspace.move({ monitor = "u" }))
keep("SUPER + SHIFT + ALT + DOWN", "Move workspace to down monitor", hl.dsp.workspace.move({ monitor = "d" }))

-- =============================================================================
-- Focus and mouse
-- =============================================================================

keep("ALT + TAB", "Focus on next window", hl.dsp.window.cycle_next())
keep("ALT + SHIFT + TAB", "Focus on previous window", hl.dsp.window.cycle_next({ next = false }))
keep("CTRL + ALT + TAB", "Focus on next monitor", hl.dsp.focus({ monitor = "+1" }))
keep("CTRL + ALT + SHIFT + TAB", "Focus on previous monitor", hl.dsp.focus({ monitor = "-1" }))

keep("SUPER + mouse_down", "Scroll active workspace forward", hl.dsp.focus({ workspace = "e+1" }))
keep("SUPER + mouse_up", "Scroll active workspace backward", hl.dsp.focus({ workspace = "e-1" }))
keep("SUPER + mouse:272", "Move window", hl.dsp.window.drag(), { mouse = true })
keep("SUPER + mouse:273", "Resize window", hl.dsp.window.resize(), { mouse = true })

keep("SUPER + SLASH", "Monitor scaling up", "omarchy-hyprland-monitor-scaling up")
keep("SUPER + ALT + SLASH", "Monitor scaling down", "omarchy-hyprland-monitor-scaling down")

-- =============================================================================
-- Menus and system
-- =============================================================================

keep("SUPER + SPACE", "Omarchy menu", "omarchy-menu toggle")
keep("SUPER + CTRL + E", "Emojis", "omarchy-shell shell toggle omarchy.emojis")
keep("SUPER + CTRL + C", "Capture menu", "omarchy-menu toggle capture")
keep("SUPER + CTRL + O", "Toggle menu", "omarchy-menu toggle toggle")
keep("SUPER + CTRL + H", "Hardware menu", "omarchy-menu toggle hardware")
keep("SUPER + CTRL + SPACE", "Background switcher", "omarchy-menu toggle background")
keep("SUPER + SHIFT + CTRL + SPACE", "Theme menu", "omarchy-menu toggle theme")
keep("SUPER + CTRL + Q", "Calculator", "omacalc")
keep("XF86Calculator", "Calculator", "omacalc")

keep_toggle("SUPER + SHIFT + SPACE", "Toggle top bar", "bar")

keep("SUPER + ESCAPE", "System menu", "omarchy-menu toggle system")
keep("XF86PowerOff", "Power menu", "omarchy-menu toggle system", { locked = true })
keep("SUPER + CTRL + L", "Lock system", "omarchy-system-lock")

keep("SUPER + CTRL + Delete", "Toggle laptop display", "omarchy-hyprland-monitor-internal toggle")
keep(
  "SUPER + CTRL + ALT + Delete",
  "Toggle laptop display mirroring",
  "omarchy-hyprland-monitor-internal-mirror toggle"
)

-- =============================================================================
-- Control panels and toggles
-- =============================================================================

keep("SUPER + CTRL + A", "Audio", "omarchy-shell shell toggle omarchy.audio")
keep("SUPER + CTRL + B", "Bluetooth", "omarchy-shell shell toggle omarchy.bluetooth")
keep("SUPER + CTRL + D", "Display", "omarchy-shell shell toggle omarchy.monitor")
keep("SUPER + CTRL + W", "Network", "omarchy-shell shell toggle omarchy.network")
keep("SUPER + CTRL + P", "Power", "omarchy-shell shell toggle omarchy.power")
keep("SUPER + CTRL + T", "Activity", { tui = "btop" })

keep_toggle("SUPER + CTRL + I", "Toggle locking on idle", "idle")
keep_toggle("SUPER + CTRL + N", "Toggle nightlight", "nightlight")

-- =============================================================================
-- Notifications
-- =============================================================================
-- SUPER + comma / SUPER + SHIFT + comma stay personal (dismiss all / restore).

keep_toggle("SUPER + CTRL + comma", "Toggle silencing notifications", "notification-silencing")
keep("SUPER + ALT + comma", "Invoke last notification", "omarchy-shell notifications invokeLast")
keep("SUPER + SHIFT + ALT + comma", "Open notification history", "omarchy-shell notifications showHistory")

-- =============================================================================
-- Screenshots and zoom
-- =============================================================================

keep("PRINT", "Screenshot", "omarchy-capture-screenshot")
keep(
  "ALT + PRINT",
  "Screenrecording",
  "omarchy-capture-screenrecording --stop-recording || omarchy-menu toggle trigger.capture.screenrecord"
)
keep("SUPER + PRINT", "Color picker", "pkill hyprpicker || hyprpicker -a")
keep("SUPER + CTRL + PRINT", "Extract text (OCR) from screenshot", "omarchy-capture-text")

keep("SUPER + CTRL + S", "Share", "omarchy-menu toggle share")

keep("SUPER + CTRL + Z", "Zoom in", function()
  local zoom = hl.get_config("cursor.zoom_factor") or 1
  hl.config({ cursor = { zoom_factor = zoom + 1 } })
end)
keep("SUPER + CTRL + ALT + Z", "Reset zoom", function()
  hl.config({ cursor = { zoom_factor = 1 } })
end)

-- =============================================================================
-- Modules and switch binds restored when all Omarchy defaults are disabled
-- =============================================================================
-- Media/hardware keys, universal copy-paste and dictation are kept wholesale
-- rather than copied here, so upstream OSD/terminal handling stays current.
if _G.omarchy_default_bindings == false then
  require("default.hypr.bindings.media")
  require("default.hypr.bindings.clipboard")
  require("default.hypr.bindings.voxtype")

  -- Switch binds are not safely unbindable, so they only get bound here when
  -- upstream did not already install them.
  o.bind("switch:on:Lid Switch", nil, "omarchy-system-lid-close", { locked = true })
  o.bind("switch:off:Lid Switch", nil, "omarchy-hyprland-monitor-clamshell", { locked = true })
end
