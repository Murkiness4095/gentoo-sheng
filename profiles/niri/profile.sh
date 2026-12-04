source "$project/profiles/common/greetd.sh"
desktop_packages+=(gui-wm/niri gui-apps/xwayland-satellite gui-terms/alacritty gui-apps/swaylock media-sound/playerctl app-misc/brightnessctl app-accessibility/orca)

setup_desktop() {
    sheng_greetd_setup config.kdl "niri --session"
    # Use the default binds shipped with the selected Niri ebuild.
    awk '
        /^binds \{/ { found = 1 }
        found { print }
        found && /^\}$/ { closed = 1; exit }
        END { if (!closed) exit 1 }
    ' "$root/usr/share/niri/default-config.kdl" >> "$skel/niri/config.kdl"
}
