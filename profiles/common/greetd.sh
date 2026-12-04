desktop_packages=(
    gui-libs/greetd
    'sys-auth/seatd[server]'
    'sys-auth/pambase[elogind]'
    'media-libs/mesa[video_cards_freedreno]'
    gui-apps/fuzzel
    x11-terms/kitty
    gui-apps/noctalia
    gui-apps/noctalia-greeter
    gui-apps/luciole
    dev-python/pygobject
)

sheng_greetd_setup() {
    local config=$1 session_command=$2
    install -Dm755 "$project/hardware/sheng-rotate" "$root/usr/bin/sheng-rotate"
    install -Dm644 "$project/profiles/$profile/$config" "$skel/$profile/$config"
    grep -F '3048x2032@120' "$skel/$profile/$config"
    target getent passwd _greeter >/dev/null || target useradd -r -d /var/lib/noctalia-greeter -s /sbin/nologin _greeter
    target usermod -aG seat,video _greeter
    target install -d -o _greeter -g _greeter -m750 /var/lib/noctalia-greeter
    install -d "$root/etc/greetd" "$root/usr/share/wayland-sessions"
    cat > "$root/usr/share/wayland-sessions/sheng-$profile.desktop" <<SESSION
[Desktop Entry]
Name=$profile (Gentoo Sheng)
Exec=dbus-run-session -- $session_command
Type=Application
DesktopNames=$profile
SESSION
    if [[ $profile == umbriel ]]; then
        sed -i 's/umbriel --session/umbriel/' "$root/usr/share/wayland-sessions/sheng-umbriel.desktop"
    fi
    cat > "$root/etc/greetd/config.toml" <<GREETD
[terminal]
vt = 7
[default_session]
command = "/usr/bin/noctalia-greeter-session -- --session sheng-$profile"
user = "_greeter"
GREETD
    install -Dm755 "$project/hardware/init.d/greetd" "$root/etc/init.d/greetd"
    target rc-update add seatd default
    target rc-update add greetd default
}
