---------------------
---- KEYBINDINGS ----
---------------------

-- Define the main modifier keys
if MAIN_MOD == nil then
    MAIN_MOD = "SUPER + "
end
if ALT_MOD == nil then
    ALT_MOD = "ALT + "
end

-- Define the keys that bind directly to a workspace
local workspace_keys = {"U", "I", "O", "P", "BRACKETLEFT", "BRACKETRIGHT"}

-- Define commands to be executed by keybinds
local launcher_cmd = "uwsm app -- fuzzel '--launch-prefix=uwsm app --'"
local raise_volume_cmd = "wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"
local lower_volume_cmd = "wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"
local mute_volume_cmd = "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"
local mute_mic_cmd = "wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"
local raise_brightness_cmd = "brightnessctl -e4 -n2 set 5%+"
local lower_brightness_cmd = "brightnessctl -e4 -n2 set 5%-"
local player_next_cmd = "playerctl next"
local play_pause_cmd = "playerctl play-pause"
local player_previous_cmd = "playerctl previous"
local screenshot_cmd = 'grim -g "$(slurp)"$(xdg-user-dir PICTURES)/$(date +"%b-%d-%Y--%-H:%M:%S-screenshot.png")'

-- Toggle all keybinds
hl.define_submap("empty", function()
  hl.bind(MAIN_MOD .. "ESCAPE", hl.dsp.submap("reset"))
end)
hl.bind(MAIN_MOD .. "ESCAPE", hl.dsp.submap("empty"))

-- Miscellaneous keybinds 
hl.bind(MAIN_MOD .. "SPACE", hl.dsp.exec_cmd(launcher_cmd))
hl.bind(MAIN_MOD .. "M", hl.dsp.window.close({}))
hl.bind(MAIN_MOD .. "COMMA", hl.dsp.workspace.toggle_special("scratchpad"))
hl.bind(MAIN_MOD .. ALT_MOD .. "COMMA", hl.dsp.window.move({workspace = "special:scratchpad"}))
hl.bind(MAIN_MOD .. "PERIOD", hl.dsp.layout("consume"))
hl.bind(MAIN_MOD .. "SLASH", hl.dsp.layout("promote"))
hl.bind(MAIN_MOD .. "F", hl.dsp.window.fullscreen({mode = "maximized", action = "toggle"}))
hl.bind(MAIN_MOD .. ALT_MOD .. "F", hl.dsp.window.fullscreen({mode = "fullscreen", action = "toggle"}))

-- Mouse sensitivity
local function change_sensitivity(step)
    local current = hl.get_config("input.sensitivity") or 0
    local next_sens = math.max(-1.0, math.min(1.0, current + step))
    next_sens = math.floor(next_sens * 100 + 0.5) / 100
    hl.config({
        input = { sensitivity = next_sens },
    })
end
hl.bind("CTRL + MOUSE_UP", function() change_sensitivity(0.1) end)
hl.bind("CTRL + MOUSE_DOWN", function() change_sensitivity(-0.1) end)

-- Vim movement
hl.bind(MAIN_MOD .. "H", hl.dsp.layout("focus l"))
hl.bind(MAIN_MOD .. "J", hl.dsp.focus({direction = "down"}))
hl.bind(MAIN_MOD .. "K", hl.dsp.focus({direction = "up"}))
hl.bind(MAIN_MOD .. "L", hl.dsp.layout("focus r"))

hl.bind(MAIN_MOD .. ALT_MOD .. "H", hl.dsp.layout("swapcol l"))
hl.bind(MAIN_MOD .. ALT_MOD .. "J", hl.dsp.window.move({direction = "down"}))
hl.bind(MAIN_MOD .. ALT_MOD .. "K", hl.dsp.window.move({direction = "up"}))
hl.bind(MAIN_MOD .. ALT_MOD .. "L", hl.dsp.layout("swapcol r"))

-- Workspace keybinds
for workspace_num, key in ipairs(workspace_keys) do
  hl.bind(MAIN_MOD .. key, hl.dsp.focus({workspace = workspace_num}))
  hl.bind(MAIN_MOD .. ALT_MOD .. key, hl.dsp.window.move({workspace = workspace_num}))
end

-- Other top row keybinds for laptops
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd(raise_volume_cmd), {locked = true, repeating = true})
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd(lower_volume_cmd), {locked = true, repeating = true})
hl.bind("XF86AudioMute", hl.dsp.exec_cmd(mute_volume_cmd), {locked = true, repeating = true})
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd(mute_mic_cmd), {locked = true, repeating = true})
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd(raise_brightness_cmd), {locked = true, repeating = true})
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd(lower_brightness_cmd), {locked = true, repeating = true})
hl.bind("XF86AudioNext", hl.dsp.exec_cmd(player_next_cmd), {locked = true})
hl.bind("XF86AudioPause", hl.dsp.exec_cmd(play_pause_cmd), {locked = true})
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd(play_pause_cmd), {locked = true})
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd(player_previous_cmd), {locked = true})
hl.bind("PRINT", hl.dsp.exec_cmd(screenshot_cmd), {locked = true})


-----------------------
---- WINDOWS RULES ----
-----------------------

-- Prevent windows from maximizing themselves
hl.window_rule({
  name  = "suppress-maximize-events",
  match = { class = ".*"},
  suppress_event = "maximize",
})

-- Fix some dragging issues with XWayland
hl.window_rule({
  name  = "fix-xwayland-drags",
  match = {
    class = "^$",
    title = "^$",
    xwayland = true,
    float = true,
    fullscreen = false,
    pin = false,
  },
  no_focus = true,
})
