# Build and publish

[Project home](../README.en.md) · [简体中文](build.md)

## Build in Actions

Choose Build Gentoo Sheng (single boot) for userdata or Build Gentoo Sheng (dual boot) for linux. Select Run workflow and choose main. Both call Build Gentoo Sheng image (reusable).

| Input | Default | Purpose |
| --- | --- | --- |
| username | sheng | Login account |

The current profile is OpenRC + glibc with a TTY. The initial password is `sheng`. Change it with `passwd` after login. The password input defaults to sheng and can be changed in the form. Form passwords are visible in workflow run metadata. The profile input selects the desktop and defaults to tty.

Download `gentoo-sheng-<partition>-openrc-tty` from a successful run. It contains `uboot-<partition>.img`, `rootfs-<partition>-openrc-tty.img` and `SHA256SUMS`.

Pushes to main and pull requests resolve all profiles automatically, independently of the TTY image and binhost publication. Enable **Check dependencies for all profiles without building images** when dispatching the dual-boot workflow to resolve TTY, KDE, GNOME, Niri and Umbriel on one ARM64 stage3 and Portage snapshot. Each full image also resolves its selected desktop before compiling packages.

Use **Build all registered desktops independently** to run the registered dual-boot desktop builds with fail-fast disabled. If you select both options, the dependency-only check takes precedence.

Register a desktop in `profiles/<name>/profile.sh` by defining `desktop_packages` and, when needed, `setup_desktop` and a sibling `package.use`. CI discovers these directories automatically. For a newly registered desktop, choose `custom` in the manual workflow dropdown and enter its directory name in `custom_profile`.

## Build method

An ARM64 GitHub runner builds the board kernel natively. The root filesystem starts from a pinned OpenRC stage3. Portage prefers compatible binary packages and compiles from source when needed. Image creation, checks and upload all run in CI.


| Configuration | File |
| --- | --- |
| Kernel source, configuration and revision | [linux-sheng ebuild](../sys-kernel/linux-sheng) |
| Stage3 and checksum | [image-sources](../scripts/image-sources) |
| Root filesystem builder | [build-image](../scripts/build-image) |
| Actions workflow | [build.yml](../.github/workflows/build.yml) |

The [dual-boot main-branch workflow](../.github/workflows/build-dual.yml) builds and signs the ARM64 kernel package before assembling the image. The TTY image uses that package from a temporary CI binhost. Once the image succeeds, the workflow publishes the package and Portage index to GitHub Pages and checks that the public index matches the workflow artifact. [Live Sheng ARM64 OpenRC index](https://murkiness4095.github.io/gentoo-sheng/arm64-openrc/Packages)

The published repository contains the Sheng board kernel, DTB and modules. The firmware ebuild fetches the upstream archive separately. See [Rolling updates](updates.en.md) for the commands to enable the signed binhost on an existing image.

Main-branch pushes and PRs build the dual-boot image. Single boot has its own manual entry point. Both share kernel and compiler caches and produce separate complete image bundles.

Desktop inputs now include tty, kde, gnome, niri and umbriel, with tty selected by default for manual builds. New desktop and board integration is undergoing CI validation. Boot parameters and Niri/Umbriel request 120 Hz. KDE/GNOME apply 120 Hz after session startup; the actual mode still needs device verification.

## Cache scope


Portage builds the board kernel on the ARM64 runner. The overlay Manifest verifies the kernel source, configuration and firmware.

U-Boot is cached by architecture, target partition and pinned upstream revision. A hit skips Nix installation and building. Portage caches distfiles, binpkgs, official binary downloads under binhost and ccache. Layouts and desktop profiles share userspace caches while Portage checks package compatibility. Each run and rerun can save incremental data.

GitHub cache access is branch-scoped. Branches can restore default-branch caches, and PRs can restore their base branch's caches. PR-created caches normally serve reruns of that PR. Arbitrary branches cannot always read each other's caches.
