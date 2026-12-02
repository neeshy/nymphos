# Copyright 2026 NymphOS Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit go-module optfeature shell-completion

DESCRIPTION="Fast and secure initramfs generator"
HOMEPAGE="https://github.com/anatol/booster"
if [[ "${PV}" = 9999 ]]; then
	inherit git-r3
	EGIT_REPO_URI="${HOMEPAGE}.git"

	src_unpack() {
		git-r3_src_unpack
		go-module_live_vendor
	}
else
	EGO_SUM=(
		"github.com/anatol/clevis.go v0.0.0-20260526031059-8cd07c1db068"
		"github.com/anatol/clevis.go v0.0.0-20260526031059-8cd07c1db068/go.mod"
		"github.com/anatol/devmapper.go v0.0.0-20260315162726-c47dfb6cf674"
		"github.com/anatol/devmapper.go v0.0.0-20260315162726-c47dfb6cf674/go.mod"
		"github.com/anatol/go-udev v0.0.0-20220806124306-5f28d899f64f"
		"github.com/anatol/go-udev v0.0.0-20220806124306-5f28d899f64f/go.mod"
		"github.com/anatol/luks.go v0.0.0-20260315175739-98c0a50095cb"
		"github.com/anatol/luks.go v0.0.0-20260315175739-98c0a50095cb/go.mod"
		"github.com/anatol/smart.go v0.0.0-20260427185427-04c4679efd4e"
		"github.com/anatol/smart.go v0.0.0-20260427185427-04c4679efd4e/go.mod"
		"github.com/anatol/tang.go v0.0.0-20260314012254-926d9c91008f"
		"github.com/anatol/tang.go v0.0.0-20260314012254-926d9c91008f/go.mod"
		"github.com/anatol/vmtest v0.0.0-20260509163454-0d3e5bd9399c"
		"github.com/anatol/vmtest v0.0.0-20260509163454-0d3e5bd9399c/go.mod"
		"github.com/cavaliergopher/cpio v1.0.1"
		"github.com/cavaliergopher/cpio v1.0.1/go.mod"
		"github.com/davecgh/go-spew v1.1.0/go.mod"
		"github.com/davecgh/go-spew v1.1.1"
		"github.com/davecgh/go-spew v1.1.1/go.mod"
		"github.com/decred/dcrd/dcrec/secp256k1/v4 v4.4.1"
		"github.com/decred/dcrd/dcrec/secp256k1/v4 v4.4.1/go.mod"
		"github.com/dgryski/go-camellia v0.0.0-20191119043421-69a8a13fb23d"
		"github.com/dgryski/go-camellia v0.0.0-20191119043421-69a8a13fb23d/go.mod"
		"github.com/goccy/go-json v0.10.6"
		"github.com/goccy/go-json v0.10.6/go.mod"
		"github.com/google/go-tpm v0.9.8"
		"github.com/google/go-tpm v0.9.8/go.mod"
		"github.com/google/renameio/v2 v2.0.2"
		"github.com/google/renameio/v2 v2.0.2/go.mod"
		"github.com/insomniacslk/dhcp v0.0.0-20260407060928-11b94ed970f2"
		"github.com/insomniacslk/dhcp v0.0.0-20260407060928-11b94ed970f2/go.mod"
		"github.com/jessevdk/go-flags v1.6.1"
		"github.com/jessevdk/go-flags v1.6.1/go.mod"
		"github.com/jzelinskie/whirlpool v0.0.0-20201016144138-0675e54bb004"
		"github.com/jzelinskie/whirlpool v0.0.0-20201016144138-0675e54bb004/go.mod"
		"github.com/kballard/go-shellquote v0.0.0-20180428030007-95032a82bc51"
		"github.com/kballard/go-shellquote v0.0.0-20180428030007-95032a82bc51/go.mod"
		"github.com/keys-pub/go-libfido2 v1.5.3"
		"github.com/keys-pub/go-libfido2 v1.5.3/go.mod"
		"github.com/klauspost/compress v1.18.6"
		"github.com/klauspost/compress v1.18.6/go.mod"
		"github.com/lestrrat-go/blackmagic v1.0.4"
		"github.com/lestrrat-go/blackmagic v1.0.4/go.mod"
		"github.com/lestrrat-go/dsig v1.3.0"
		"github.com/lestrrat-go/dsig v1.3.0/go.mod"
		"github.com/lestrrat-go/dsig-secp256k1 v1.0.0"
		"github.com/lestrrat-go/dsig-secp256k1 v1.0.0/go.mod"
		"github.com/lestrrat-go/httpcc v1.0.1"
		"github.com/lestrrat-go/httpcc v1.0.1/go.mod"
		"github.com/lestrrat-go/httprc/v3 v3.0.5"
		"github.com/lestrrat-go/httprc/v3 v3.0.5/go.mod"
		"github.com/lestrrat-go/jwx/v3 v3.1.1"
		"github.com/lestrrat-go/jwx/v3 v3.1.1/go.mod"
		"github.com/lestrrat-go/option/v2 v2.0.0"
		"github.com/lestrrat-go/option/v2 v2.0.0/go.mod"
		"github.com/pierrec/lz4/v4 v4.1.26"
		"github.com/pierrec/lz4/v4 v4.1.26/go.mod"
		"github.com/pkg/errors v0.9.1"
		"github.com/pkg/errors v0.9.1/go.mod"
		"github.com/pmezard/go-difflib v1.0.0"
		"github.com/pmezard/go-difflib v1.0.0/go.mod"
		"github.com/segmentio/asm v1.2.1"
		"github.com/segmentio/asm v1.2.1/go.mod"
		"github.com/stretchr/objx v0.1.0/go.mod"
		"github.com/stretchr/testify v1.5.1/go.mod"
		"github.com/stretchr/testify v1.7.1/go.mod"
		"github.com/stretchr/testify v1.11.1"
		"github.com/stretchr/testify v1.11.1/go.mod"
		"github.com/tmc/scp v0.0.0-20170824174625-f7b48647feef"
		"github.com/tmc/scp v0.0.0-20170824174625-f7b48647feef/go.mod"
		"github.com/u-root/uio v0.0.0-20240224005618-d2acac8f3701"
		"github.com/u-root/uio v0.0.0-20240224005618-d2acac8f3701/go.mod"
		"github.com/ulikunitz/xz v0.5.15"
		"github.com/ulikunitz/xz v0.5.15/go.mod"
		"github.com/valyala/fastjson v1.6.10"
		"github.com/valyala/fastjson v1.6.10/go.mod"
		"github.com/vishvananda/netlink v1.3.1"
		"github.com/vishvananda/netlink v1.3.1/go.mod"
		"github.com/vishvananda/netns v0.0.5"
		"github.com/vishvananda/netns v0.0.5/go.mod"
		"github.com/xi2/xz v0.0.0-20171230120015-48954b6210f8"
		"github.com/xi2/xz v0.0.0-20171230120015-48954b6210f8/go.mod"
		"github.com/yookoala/realpath v1.0.0"
		"github.com/yookoala/realpath v1.0.0/go.mod"
		"golang.org/x/crypto v0.52.0"
		"golang.org/x/crypto v0.52.0/go.mod"
		"golang.org/x/net v0.55.0"
		"golang.org/x/net v0.55.0/go.mod"
		"golang.org/x/sync v0.0.0-20200317015054-43a5402ce75a/go.mod"
		"golang.org/x/sys v0.2.0/go.mod"
		"golang.org/x/sys v0.10.0/go.mod"
		"golang.org/x/sys v0.45.0"
		"golang.org/x/sys v0.45.0/go.mod"
		"golang.org/x/term v0.43.0"
		"golang.org/x/term v0.43.0/go.mod"
		"gopkg.in/check.v1 v0.0.0-20161208181325-20d25e280405"
		"gopkg.in/check.v1 v0.0.0-20161208181325-20d25e280405/go.mod"
		"gopkg.in/yaml.v2 v2.2.2/go.mod"
		"gopkg.in/yaml.v3 v3.0.0-20200313102051-9f266ea9e77c/go.mod"
		"gopkg.in/yaml.v3 v3.0.1"
		"gopkg.in/yaml.v3 v3.0.1/go.mod"
	)

	go-module_set_globals

	SRC_URI="${HOMEPAGE}/archive/${PV}.tar.gz -> ${P}.tar.gz
		${EGO_SUM_SRC_URI}"
	KEYWORDS="~amd64"
fi

LICENSE="MIT"
SLOT="0"
IUSE="man"

BDEPEND="man? ( app-text/ronn-ng )"

PATCHES=(
	"${FILESDIR}/${PN}-fix-lib-path.patch"
	"${FILESDIR}/${PN}-fix-console-font-path.patch"
)

src_compile() {
	if use man; then
		ronn docs/manpage.md || die "ronn failed"
	fi

	cd generator || die "cd failed"
	ego build

	cd ../init || die "cd failed"
	ego build
}

src_install() {
	newbin generator/generator "${PN}"
	exeinto "/usr/lib/${PN}"
	doexe init/init
	insinto /etc
	: | newins - "${PN}.yaml"
	use man && newman docs/manpage.1 "${PN}.1"
	newbashcomp contrib/completion/bash "${PN}"
}

pkg_postinst() {
	optfeature "emergency shell at boot time" sys-apps/busybox[static]
	optfeature "clevis Yubikey challenge-response support" sys-auth/yubikey-personalization-gui
	optfeature "systemd-cryptenroll with FIDO2" sys-apps/systemd[fido2]
}
