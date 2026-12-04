desktop_packages=(gnome-base/gnome gnome-base/gdm gui-libs/display-manager-init)

setup_desktop() {
    install -Dm644 "$project/profiles/common/fcitx5-autostart.desktop" "$root/etc/xdg/autostart/fcitx5.desktop"
    printf 'DISPLAYMANAGER="gdm"\n' > "$root/etc/conf.d/display-manager"
    target rc-update add display-manager default
    test -x "$root/usr/libexec/sheng-display-mode"
}
