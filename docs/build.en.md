# Build and publish

[Project home](../README.en.md) · [简体中文](build.md)

## Build in Actions

Choose Build Gentoo Sheng (single boot) for userdata or Build Gentoo Sheng (dual boot) for linux. Select Run workflow and choose main. Both call Build Gentoo Sheng image (reusable).

| Input | Default | Purpose |
| --- | --- | --- |
| username | sheng | Login account |

The current profile is OpenRC + glibc with a TTY. The initial password is `sheng`. Change it with `passwd` after login. The password input defaults to sheng and can be changed in the form. Form passwords are visible in workflow run metadata. The profile input selects the desktop and defaults to tty.

Download `gentoo-sheng-<partition>-openrc-tty` from a successful run. It contains `uboot-<partition>.img`, `rootfs-<partition>-openrc-tty.img` and `SHA256SUMS`.

## Build method

An ARM64 GitHub runner builds the board kernel natively. The root filesystem starts from a pinned OpenRC stage3. Portage prefers compatible binary packages and compiles from source when needed. Image creation, checks and upload all run in CI.

The kernel and ccache use an Actions cache keyed by architecture and source configuration hashes. Stage3 and firmware downloads are reused after content-hash verification. Portage distfiles, binpkgs and ccache are shared between layouts. Each run saves an incremental userspace cache, including completed work from failed jobs. The job timeout is 350 minutes.

| Configuration | File |
| --- | --- |
| Kernel source, configuration and revision | [kernel-sources](../scripts/kernel-sources) |
| Stage3, firmware and checksums | [image-sources](../scripts/image-sources) |
| Root filesystem builder | [build-image](../scripts/build-image) |
| Actions workflow | [build.yml](../.github/workflows/build.yml) |

The current workflow uploads image artifacts. A device binary repository, publication signing and the complete Portage overlay are pending.

Main-branch pushes and PRs build the dual-boot image. Single boot has its own manual entry point. Both share kernel and compiler caches and produce separate complete image bundles.

Desktop inputs now include tty, kde, gnome, niri and umbriel, with tty selected by default for manual builds. New desktop and board integration is undergoing CI validation. Boot parameters and Niri/Umbriel request 120 Hz. KDE/GNOME apply 120 Hz after session startup; the actual mode still needs device verification.

## Cache scope

Kernel payloads and compiler ccache are saved separately. A successful kernel build saves its payload immediately, allowing reuse even when root image creation later fails. Failed kernel builds also attempt to save ccache. Only an exact payload cache hit skips compilation; a miss starts with a clean payload directory.

U-Boot is cached by architecture, target partition and pinned upstream revision. A hit skips Nix installation and building. Portage caches distfiles, binpkgs, official binary downloads under binhost and ccache. Layouts and desktop profiles share userspace caches while Portage checks package compatibility. Each run and rerun can save incremental data.

GitHub cache access is branch-scoped. Branches can restore default-branch caches, and PRs can restore their base branch's caches. PR-created caches normally serve reruns of that PR. Arbitrary branches cannot always read each other's caches.
