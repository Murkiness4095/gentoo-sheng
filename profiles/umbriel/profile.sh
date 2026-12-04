source "$project/profiles/common/greetd.sh"
desktop_packages+=(gui-wm/umbriel x11-base/xwayland gui-apps/wlr-randr)

setup_desktop() {
    sheng_greetd_setup config.toml umbriel
    # Use the keybind table from the example shipped by this Umbriel build.
    awk '
        /^\[keybinds\]/ { found = 1; print; next }
        found && /^\[/ { exit }
        found && $1 == "\"Mod+Return\"" {
            $0 = "\"Mod+Return\" = { action = \"spawn kitty\", repeat = false }"
            terminal = 1
        }
        found { print }
        END { if (!terminal) exit 1 }
    ' "$root/usr/share/umbriel/config.toml" >> "$skel/umbriel/config.toml"
}
