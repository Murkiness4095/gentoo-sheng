EAPI=8

inherit toolchain-funcs

DESCRIPTION="Linux kernel and board firmware for the Xiaomi Pad 6S Pro"
HOMEPAGE="https://github.com/Murkiness4095/gentoo-sheng"
KERNEL_COMMIT=dad79b2aad08bfda4c18be5e1252d493ca58c5f7
CONFIG_COMMIT=a93aaa1eff77a2bf0552b8dafaa35c1e0880317f
FIRMWARE_COMMIT=053da477a5c338ac28d7c1c869e8c3ff7ca24d11
SRC_URI="
	https://codeload.github.com/ianchb/sm8550-mainline/tar.gz/${KERNEL_COMMIT} -> sheng-linux-${KERNEL_COMMIT}.tar.gz
	https://raw.githubusercontent.com/ianchb/debian-sheng/${CONFIG_COMMIT}/sm8550.config -> sheng-config-${CONFIG_COMMIT}.config
	https://codeload.github.com/ianchb/sheng-firmware/tar.gz/${FIRMWARE_COMMIT} -> sheng-firmware-${FIRMWARE_COMMIT}.tar.gz
"
S="${WORKDIR}/sm8550-mainline-${KERNEL_COMMIT}"

LICENSE="GPL-2 all-rights-reserved"
SLOT="0"
KEYWORDS="~arm64"
RESTRICT="bindist mirror strip"

BDEPEND="
	app-alternatives/yacc
	app-alternatives/lex
	dev-lang/perl
	dev-libs/elfutils
	dev-libs/openssl
	sys-devel/bc
"
RDEPEND="
	app-arch/zstd
	sys-apps/kmod
	sys-apps/util-linux
	sys-kernel/dracut
"

sheng_make() {
	emake ARCH=arm64 LOCALVERSION= CC="$(tc-getCC)" HOSTCC="$(tc-getBUILD_CC)" "$@"
}

src_unpack() {
	unpack "sheng-linux-${KERNEL_COMMIT}.tar.gz" "sheng-firmware-${FIRMWARE_COMMIT}.tar.gz"
}

src_prepare() {
	default
	cp "${DISTDIR}/sheng-config-${CONFIG_COMMIT}.config" .config || die
	scripts/config --set-str LOCALVERSION "-sheng-portage.${PR#r}" --disable LOCALVERSION_AUTO \
		--enable GPIO_SHARED_PROXY --enable TYPEC_MUX_PS5169 \
		--enable FW_LOADER_COMPRESS --enable FW_LOADER_COMPRESS_ZSTD \
		--enable DEBUG_INFO_NONE --disable DEBUG_INFO_DWARF_TOOLCHAIN_DEFAULT || die
}

src_configure() {
	sheng_make olddefconfig
	local option
	for option in GPIO_SHARED_PROXY TYPEC_MUX_PS5169 SCSI_UFS_QCOM EXT4_FS BLK_DEV_INITRD RD_ZSTD; do
		grep -qx "CONFIG_${option}=y" .config || die "Missing CONFIG_${option}=y"
	done
}

src_compile() {
	sheng_make Image modules qcom/sm8550-xiaomi-sheng.dtb
}

src_install() {
	local release="${PV}-sheng-portage.${PR#r}"
	[[ $(<include/config/kernel.release) == "${release}" ]] || die "Unexpected kernel release"

	sheng_make INSTALL_MOD_PATH="${T}/modules" INSTALL_MOD_STRIP=1 DEPMOD=true modules_install
	rm -f "${T}/modules/lib/modules/${release}"/{build,source} || die
	insinto /usr/lib/sheng-kernel
	doins arch/arm64/boot/Image
	newins arch/arm64/boot/dts/qcom/sm8550-xiaomi-sheng.dtb sheng.dtb
	printf '%s\n' "${release}" > "${T}/release" || die
	doins "${T}/release"
	doins -r "${T}/modules/lib/modules/${release}"

	dodir /usr/lib/firmware/updates
	cp -a "${WORKDIR}/sheng-firmware-${FIRMWARE_COMMIT}/." "${ED}/usr/lib/firmware/updates" || die
	exeinto /usr/libexec
	doexe "${FILESDIR}/sheng-install-kernel"
}

pkg_postinst() {
	if [[ -z ${EROOT} ]]; then
		"${EROOT}/usr/libexec/sheng-install-kernel" ||
			ewarn "Kernel deployment failed. Retry with: sudo /usr/libexec/sheng-install-kernel"
	else
		elog "Run /usr/libexec/sheng-install-kernel inside the target root to deploy the kernel."
	fi
}
