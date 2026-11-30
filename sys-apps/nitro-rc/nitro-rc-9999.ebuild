# Copyright 2026 NymphOS Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit git-r3

DESCRIPTION="nitro init scripts"
HOMEPAGE="https://github.com/neeshy/nitro-rc"
EGIT_REPO_URI="${HOMEPAGE}.git"

LICENSE="CC0-1.0"
SLOT="0"
IUSE="+sysv-utils"

RDEPEND="
	sys-apps/seedrng
	sys-apps/utmpset
	sys-process/nitro
	sysv-utils? (
		!sys-apps/openrc[sysv-utils(-)]
		!sys-apps/s6-linux-init[sysv-utils(-)]
		!sys-apps/systemd[sysv-utils(+)]
		!sys-apps/sysvinit
	)"

src_compile() {
	:
}

src_install() {
	emake DESTDIR="${D}" install

	if use sysv-utils; then
		dosym nitro /sbin/init
		dosym "${EPREFIX}/bin/nitroctl" /sbin/halt
		dosym "${EPREFIX}/bin/nitroctl" /sbin/reboot
		dosym "${EPREFIX}/bin/nitroctl" /sbin/poweroff
	fi
}
