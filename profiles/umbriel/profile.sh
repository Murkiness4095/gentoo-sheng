source "$project/profiles/common/greetd.sh"
desktop_packages+=(gui-wm/umbriel x11-base/xwayland gui-apps/wlr-randr)

setup_desktop() {
    sheng_greetd_setup config.toml umbriel
}
