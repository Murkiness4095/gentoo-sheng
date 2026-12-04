# Rolling updates

[Project home](../README.en.md) · [简体中文](updates.md)

## Portage updates

```sh
sudo emerge --sync
sudo emerge --ask --verbose --update --deep --newuse --getbinpkg @world
```

Portage selects compatible binary packages based on architecture, configuration and USE flags. If no compatible binary is available, compilation runs on the machine executing emerge. Image-build compilation runs in GitHub Actions; post-install emerge commands run on the tablet.

After changing USE flags, review dependency changes, configuration updates and Gentoo news. Read news with `eselect news read`.

## Device kernel and firmware

The initial image deploys its kernel and firmware directly. Device ebuilds do not manage these files yet, so emerge @world currently leaves them unchanged.

The device overlay, kernel installation hooks, candidate confirmation and fallback are pending. The current U-Boot menu contains one Gentoo kernel entry and fastboot. Future integration will follow the Arch and Void candidate/fallback flow, with migration instructions when implemented.

## Fork builds

Forks can run Actions independently. The current image has no project-specific device binary repository. Portage updates use the configured Gentoo repositories; rolling device kernel updates depend on the planned overlay integration.
