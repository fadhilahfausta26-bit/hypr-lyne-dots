-- === 1. OPTIMASI PERFORMA (ASUS E410K 4GB RAM) & TOUCHPAD ===
hl.config({
    general = {
        gaps_in = 3,
        gaps_out = 5,
        layout = "dwindle",
    },
    decoration = {
        blur = { enabled = false },
        shadow = { enabled = false },
    },
    input = {
        kb_layout = "us",
        kb_variant = "",
        sensitivity = 0.4,
        touchpad = {
            natural_scroll = true,
            tap_to_click = true,
            disable_while_typing = false,
        },
    },
})

-- === 2. AUTO-MOUNT GOOGLE DRIVE (RCLONE) ===
hl.on("hyprland.start", function()
    hl.exec_cmd("mkdir -p ~/gdrive && rclone mount gdrive: ~/gdrive --drive-root-folder-id=1J3Zn0rDHhWsPsoY2l3ju2t3MNqPt5IX2 --vfs-cache-mode full --daemon")
end)

-- === 3. PENGECUALIAN GLASS UNTUK ZED & PACKET TRACER ===
hl.window_rule({
    name = "zed-no-glass",
    match = { class = [[(dev\.zed\.Zed|zed)]] },
    opaque = true,
    no_blur = true,
})
hl.window_rule({
    name = "cisco-no-glass",
    match = { class = [[(PacketTracer|CiscoPacketTracer).*]] },
    opaque = true,
    no_blur = true,
})

-- === 4. LEPAS SHORTCUT BAWAAN LYNE-DOTS YANG BENTROK ===
local mainMod = "SUPER"
local unbinds = {
    mainMod .. " + Q",
    mainMod .. " + D",
    mainMod .. " + Z",
    mainMod .. " + B",
    mainMod .. " + H",
    mainMod .. " + J",
    mainMod .. " + K",
    mainMod .. " + L",
    mainMod .. " + SHIFT + H",
    mainMod .. " + SHIFT + J",
    mainMod .. " + SHIFT + K",
    mainMod .. " + SHIFT + L",
    mainMod .. " + SHIFT + R",
    mainMod .. " + CTRL + L",
    mainMod .. " + CTRL + H",
    mainMod .. " + Space",
    mainMod .. " + W",
    mainMod .. " + SHIFT + W",
    mainMod .. " + M",
    mainMod .. " + SHIFT + M",
}
for _, k in ipairs(unbinds) do
    pcall(hl.unbind, k)
end

-- === 5. KEYBINDS SWAY-STYLE PRIBADI ===
-- Basics & Apps
-- hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd("kitty"))
hl.bind(mainMod .. " + SHIFT + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + D", hl.dsp.global("quickshell:app_launcher"))
hl.bind(mainMod .. " + Space", hl.dsp.global("quickshell:app_launcher"))
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ mode = 0 }))
hl.bind(mainMod .. " + S", hl.dsp.layout("togglesplit"))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd("dolphin"))
hl.bind(mainMod .. " + SHIFT + W", hl.dsp.exec_cmd("zen-browser"))
hl.bind(mainMod .. " + CTRL + Escape", hl.dsp.exec_cmd("kitty --class btop -e btop"))
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd("kitty --class bluetui -e bluetui"))
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd("kitty --class nmtui -e nmtui"))

-- Lock, Power & Exit
hl.bind(mainMod .. " + SHIFT + X", hl.dsp.exec_cmd("hyprlock"))
hl.bind(mainMod .. " + CTRL + L", hl.dsp.exec_cmd("hyprlock"))
hl.bind(mainMod .. " + SHIFT + BackSpace", hl.dsp.exec_cmd("systemctl poweroff"))
hl.bind(mainMod .. " + SHIFT + R", hl.dsp.exec_cmd("systemctl reboot"))
hl.bind(mainMod .. " + SHIFT + M", hl.dsp.exit())

-- Screenshot (PrtSc full & Super+Shift+S area -> ~/Pictures/Screenshots + Clipboard)

-- Navigasi Fokus & Pindah Jendela (Panah + Alt+Tab)
hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" }))
hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind("ALT + Tab", hl.dsp.exec_cmd("hyprctl dispatch cyclenext"))
hl.bind("ALT + SHIFT + Tab", hl.dsp.exec_cmd("hyprctl dispatch cyclenext prev"))

hl.bind(mainMod .. " + SHIFT + left", hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + down", hl.dsp.window.move({ direction = "down" }))
hl.bind(mainMod .. " + SHIFT + up", hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + right", hl.dsp.window.move({ direction = "right" }))

-- Minimize / Scratchpad (SUPER + H & SUPER + SHIFT + H)
hl.bind(mainMod .. " + H", hl.dsp.exec_cmd("hyprctl dispatch movetoworkspacesilent special:minimized"))
hl.bind(mainMod .. " + SHIFT + H", hl.dsp.exec_cmd("hyprctl dispatch togglespecialworkspace minimized"))

-- === 6. FIX POWER MENU (SUPER + ESCAPE) ===
pcall(hl.unbind, "SUPER + Escape")
hl.bind("SUPER + Escape", hl.dsp.global("quickshell:power_menu"))
hl.bind("CTRL + SHIFT + P", hl.dsp.exec_cmd([[sh -c 'grim -g "$(slurp)" - | wl-copy']]))
pcall(hl.unbind, "SUPER + SUPER_L")
pcall(hl.unbind, "SUPER + SUPER_R")
hl.exec_cmd("hyprctl keyword unbind SUPER, SUPER_L")
hl.exec_cmd("hyprctl keyword unbind SUPER, SUPER_R")
