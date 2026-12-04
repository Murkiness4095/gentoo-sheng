source "$project/profiles/common/greetd.sh"
desktop_packages+=(gui-wm/umbriel x11-base/xwayland gui-apps/wlr-randr)

setup_desktop() {
    sheng_greetd_setup config.toml umbriel
    # Use the keybind table from the example shipped by this Umbriel build.
    awk '
        /^\[keybinds\]/ { found = 1; print; next }
        found && /^\[/ { exit }
        found { print }
        END { if (!found) exit 1 }
    ' "$root/usr/share/umbriel/config.toml" >> "$skel/umbriel/config.toml"
}
