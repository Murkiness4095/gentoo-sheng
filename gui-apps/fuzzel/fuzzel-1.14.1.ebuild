# Copyright 2022-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit meson

DESCRIPTION="Application launcher for wlroots based Wayland compositors"
HOMEPAGE="https://codeberg.org/dnkl/fuzzel"
SRC_URI="https://codeberg.org/dnkl/fuzzel/releases/download/${PV}/${P}.tar.gz"
LICENSE="MIT"
SLOT="0"
KEYWORDS="~arm64"
IUSE="+png +svg"

RDEPEND="
	dev-libs/wayland
	>=media-libs/fcft-3.3.1:=
	<media-libs/fcft-4.0.0
	media-libs/fontconfig
	x11-libs/libxkbcommon
	>=x11-libs/pixman-0.46.0
	png? ( media-libs/libpng:= )
	svg? ( media-libs/nanosvg )
"
DEPEND="
	${RDEPEND}
	>=dev-libs/tllist-1.0.1
	>=dev-libs/wayland-protocols-1.41
"
BDEPEND="
	app-text/scdoc
	dev-util/wayland-scanner
	virtual/pkgconfig
"

src_configure() {
	local emesonargs=(
		-Denable-cairo=disabled
		-Dpng-backend=$(usex png libpng none)
		-Dsvg-backend=$(usex svg nanosvg none)
		$(meson_feature svg system-nanosvg)
	)
	meson_src_configure
}
