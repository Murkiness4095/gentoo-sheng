desktop_packages=(kde-plasma/plasma-meta gui-apps/sddm kde-apps/dolphin kde-apps/konsole gui-libs/display-manager-init)

setup_desktop() {
    install -Dm644 "$project/profiles/kde/kwinrc" "$skel/kwinrc"
    printf 'DISPLAYMANAGER="sddm"\n' > "$root/etc/conf.d/display-manager"
    target rc-update add display-manager default
    test -x "$root/usr/libexec/sheng-display-mode"
}
