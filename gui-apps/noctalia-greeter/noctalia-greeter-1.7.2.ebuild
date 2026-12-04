# Distributed under the terms of the GNU General Public License v2
EAPI=8
inherit meson
DESCRIPTION="noctalia-greeter for Gentoo Sheng"
HOMEPAGE="https://github.com/noctalia-dev/noctalia-greeter"
SRC_URI="https://codeload.github.com/noctalia-dev/noctalia-greeter/tar.gz/v1.7.2 -> ${P}.tar.gz"
S="${WORKDIR}/noctalia-greeter-1.7.2"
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
" 
RDEPEND="${DEPEND}"
BDEPEND="virtual/pkgconfig dev-util/wayland-scanner dev-libs/wayland-protocols"
src_configure() {
    local emesonargs=(  )
    meson_src_configure
}
