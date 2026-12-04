# Distributed under the terms of the GNU General Public License v2
EAPI=8
inherit meson
DESCRIPTION="umbriel for Gentoo Sheng"
HOMEPAGE="https://github.com/noctalia-dev/umbriel"
SRC_URI="https://codeload.github.com/noctalia-dev/umbriel/tar.gz/f38b0ea2f2f458cec8b98aed1a9c060f81c2b516 -> ${P}.tar.gz"
S="${WORKDIR}/umbriel-f38b0ea2f2f458cec8b98aed1a9c060f81c2b516"
LICENSE="MIT"
SLOT="0"
KEYWORDS="~arm64"
DEPEND="
dev-cpp/nlohmann_json
dev-cpp/tomlplusplus
dev-libs/glib:2
dev-libs/libinput
dev-libs/libxml2
dev-libs/wayland
gnome-base/librsvg:2
media-libs/fontconfig
media-libs/freetype
media-libs/harfbuzz
media-libs/libjxl
media-libs/libwebp
media-libs/mesa[opengl,wayland]
x11-libs/cairo
x11-libs/libxkbcommon
x11-libs/pango
gui-libs/wlroots:0.20
media-libs/lcms:2
media-libs/libdisplay-info
x11-libs/libdrm
x11-libs/libxcb
x11-libs/pixman
x11-libs/xcb-util-wm
" 
RDEPEND="${DEPEND}"
BDEPEND="virtual/pkgconfig dev-util/wayland-scanner dev-libs/wayland-protocols"
src_configure() {
    local emesonargs=( -Dtests=disabled -Dharness=disabled -Dlocaled=disabled -Djemalloc=disabled )
    meson_src_configure
}
