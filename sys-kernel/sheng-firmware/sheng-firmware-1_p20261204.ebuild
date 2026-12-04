EAPI=8

DESCRIPTION="Board firmware for the Xiaomi Pad 6S Pro"
HOMEPAGE="https://github.com/ianchb/sheng-firmware"
FIRMWARE_COMMIT=053da477a5c338ac28d7c1c869e8c3ff7ca24d11
SRC_URI="https://codeload.github.com/ianchb/sheng-firmware/tar.gz/${FIRMWARE_COMMIT} -> sheng-firmware-${FIRMWARE_COMMIT}.tar.gz"
S="${WORKDIR}/sheng-firmware-${FIRMWARE_COMMIT}"

LICENSE="all-rights-reserved"
SLOT="0"
KEYWORDS="~arm64"
RESTRICT="bindist mirror strip"

# The initial Portage kernel package owned these same firmware files.
RDEPEND="!<sys-kernel/linux-sheng-7.3.6-r1"

src_compile() { :; }

src_install() {
	dodir /usr/lib/firmware/updates
	cp -a . "${ED}/usr/lib/firmware/updates" || die
}
