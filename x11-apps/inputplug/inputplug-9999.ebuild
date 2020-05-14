# Copyright 1999-2020 Gentoo Foundation
# Distributed under the terms of the GNU General Public License v2

EAPI=7

DESCRIPTION="XInput event monitor daemon"
HOMEPAGE="https://github.com/andrewshadura/inputplug"

if [ "${PV}" == "9999" ]; then
	inherit git-r3
	EGIT_REPO_URI="https://github.com/andrewshadura/${PN}"
else
	SRC_URI="https://github.com/andrewshadura/${PN}/archive/${PV}.tar.gz"
fi

LICENSE="MIT"
SLOT="0"
KEYWORDS="~x86 ~amd64"
IUSE=""

DEPEND="
	x11-libs/libXi
	x11-libs/libxcb
	"
RDEPEND="${DEPEND}"

src_install() {
	dobin ${PN}
	doman ${PN}.1
}
