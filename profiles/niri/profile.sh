source "$project/profiles/common/greetd.sh"
desktop_packages+=(gui-wm/niri gui-apps/xwayland-satellite gui-apps/swaylock media-sound/playerctl app-misc/brightnessctl app-accessibility/orca)

setup_desktop() {
    sheng_greetd_setup config.kdl "niri --session"
    # Keep the versioned upstream keymap with Kitty as the terminal.
    awk '
        /^binds \{/ { found = 1 }
        found && $1 == "Mod+T" && /spawn/ {
            $0 = "    Mod+T hotkey-overlay-title=\"Open a Terminal: kitty\" { spawn \"kitty\"; }"
            terminal = 1
        }
        found { print }
        found && /^\}$/ { closed = 1; exit }
        END { if (!closed || !terminal) exit 1 }
    ' "$root/usr/share/niri/default-config.kdl" >> "$skel/niri/config.kdl"
}
