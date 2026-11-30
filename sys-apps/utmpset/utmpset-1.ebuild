# Copyright 2026 NymphOS Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit flag-o-matic toolchain-funcs

DESCRIPTION="Logout a line from the utmp or wtmp file"
HOMEPAGE="https://smarden.org/runit/"
S="${WORKDIR}"

LICENSE="GPL-2+"
SLOT="0"
KEYWORDS="~amd64"
IUSE="static"

RDEPEND="!sys-process/runit"

src_configure() {
	use static && append-ldflags -static
}

src_compile() {
	"$(tc-getCC)" ${CFLAGS} ${CPPFLAGS} ${LDFLAGS} "${FILESDIR}/${PN}.c" -o "${PN}" || die "build failed"
}

src_install() {
	dobin "${PN}"
}
