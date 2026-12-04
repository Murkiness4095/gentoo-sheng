# Distributed under the terms of the GNU General Public License v2
EAPI=8
inherit meson
DESCRIPTION="luciole for Gentoo Sheng"
HOMEPAGE="https://github.com/noctalia-dev/luciole"
SRC_URI="https://codeload.github.com/noctalia-dev/luciole/tar.gz/c9e84d5b71b109a5bb640f30dadbfb0f8bc5cb77 -> ${P}.tar.gz"
S="${WORKDIR}/luciole-c9e84d5b71b109a5bb640f30dadbfb0f8bc5cb77"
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
sys-apps/acl
x11-libs/gdk-pixbuf:2
gnome-base/gvfs
app-arch/libarchive
net-misc/curl
media-libs/libpng:0
" 
RDEPEND="${DEPEND}"
BDEPEND="virtual/pkgconfig dev-util/wayland-scanner dev-libs/wayland-protocols"
src_configure() {
    local emesonargs=( -Dtests=disabled )
    meson_src_configure
}
