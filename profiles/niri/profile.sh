source "$project/profiles/common/greetd.sh"
desktop_packages+=(gui-wm/niri gui-apps/xwayland-satellite)

setup_desktop() {
    sheng_greetd_setup config.kdl "niri --session"
}
