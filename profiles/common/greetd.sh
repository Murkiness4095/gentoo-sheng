desktop_packages=(
    gui-libs/greetd
    'sys-auth/seatd[server]'
    'sys-auth/pambase[elogind]'
    'media-libs/mesa[video_cards_freedreno]'
    'media-video/pipewire[bluetooth,dbus,sound-server]'
    'media-video/wireplumber[elogind]'
    'sys-auth/polkit[elogind]'
    net-wireless/bluez
    net-misc/openssh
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
    install -Dm755 "$project/hardware/init.d/sheng-power-profile" "$root/etc/init.d/sheng-power-profile"
    install -Dm755 "$project/hardware/sheng-power-profile" "$root/usr/libexec/sheng-power-profile"
    install -Dm755 "$project/hardware/init.d/sheng-usb" "$root/etc/init.d/sheng-usb"
    install -Dm755 "$project/hardware/init.d/sheng-usb-sshd" "$root/etc/init.d/sheng-usb-sshd"
    install -Dm644 "$project/hardware/sheng-usb-sshd.conf" "$root/etc/ssh/sshd_config.sheng-usb"
    install -Dm644 "$project/hardware/sheng-usb-networkmanager.conf" "$root/etc/NetworkManager/conf.d/90-sheng-usb.conf"
    printf '%s\n' 'rc_need="dbus"' > "$root/etc/conf.d/power-profiles-daemon"
    target rc-update add bluetooth default
    target rc-update add power-profiles-daemon default
    target rc-update add sheng-power-profile default
    target rc-update add sheng-usb default
    target rc-update add sheng-usb-sshd default
    target rc-update add seatd default
    target rc-update add greetd default
}
