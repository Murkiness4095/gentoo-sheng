EAPI=8

inherit toolchain-funcs

DESCRIPTION="Orderly reboot to Fastboot or Recovery on Xiaomi Pad 6S Pro"
HOMEPAGE="https://github.com/Murkiness4095/gentoo-sheng"
S="${WORKDIR}"
LICENSE="MIT"
SLOT="0"
KEYWORDS="~arm64"

RDEPEND="
	app-admin/sudo
	sys-apps/kmod
	sys-apps/sysvinit
"

src_compile() {
	"$(tc-getCC)" ${CFLAGS} ${CPPFLAGS} ${LDFLAGS} \
		-o sheng-restart2 "${FILESDIR}/sheng-restart2.c" || die
}

src_install() {
	exeinto /usr/libexec
	doexe sheng-restart2 "${FILESDIR}/sheng-reboot" "${FILESDIR}/sheng-final-reboot"
	dosbin "${FILESDIR}/sheng-enable-reboot"
}

pkg_postinst() {
	elog "Run sudo /usr/sbin/sheng-enable-reboot to enable the SysVinit shutdown hook."
}
