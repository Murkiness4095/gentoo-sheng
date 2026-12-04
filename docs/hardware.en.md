# Sheng hardware

[Project home](../README.en.md) · [简体中文](hardware.md)

Debian-sheng provides the board integration reference. This table reflects the current Gentoo code. Gentoo device acceptance has not started.

| Feature | Current implementation | Verification or remaining work |
| --- | --- | --- |
| Boot | Pinned U-Boot, kernel, DTB and dracut initramfs | TTY boot and root mounting |
| Display | Requests 3048×2032 at 120 Hz | Check the active mode |
| Firmware | Pinned Sheng firmware with early firmware in initramfs | Driver loading logs |
| Root expansion | OpenRC local startup service | Compare partition and filesystem sizes |
| Network | NetworkManager and dynamic DNS setup | Wi-Fi driver, authentication and reconnection |
| Audio | Debian ALSA UCM installed; desktop audio services pending | Speakers, microphones and headphones |
| Touch and pen | THP userspace service pending | Multitouch, pressure, 120 Hz and pairing |
| Keyboard | MCU firmware, QTEE and devauth OpenRC services integrated; build and device testing pending | Input, authentication and backlight |
| Rotation | SSC, FastRPC and IIO userspace services pending | Four orientations and touch coordinates |
| Fast charging | MiPPS authentication, udev triggers and OpenRC service integrated; device testing pending | Negotiation and desktop notifications |
| Fingerprint | fprintd and FPC backend pending | Enrollment and verification |
| Desktop | TTY only at present | Desktop packages, greeter, Chinese fonts and input |
| USB maintenance | USB Ethernet with key-based SSH for Niri and Umbriel | Connect to the host after normal boot |

Reports should include the Actions run, layout, kernel version and logs. Results from other ports help comparison; Gentoo services still need independent validation.
