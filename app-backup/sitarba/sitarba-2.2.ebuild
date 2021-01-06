# Copyright 1999-2020 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=7

DESCRIPTION="A simple tar-based backup tool"
HOMEPAGE="https://www.sthu.org/code/sitarba.html"
SRC_URI="http://git.sthu.org/?p=${PN}.git;a=snapshot;h=refs/tags/v${PV};sf=tgz -> ${P}.tar.gz"
S="${WORKDIR}/${PN}-v${PV}"

LICENSE="LGPL-3"
SLOT="0"
KEYWORDS="~x86 ~amd64"
RESTRICT="mirror"

DEPEND="
	>=dev-lang/python-3.2
	app-arch/tar
	"
RDEPEND="${DEPEND}"

src_install() {
	dobin sitarba
	doman sitarba.1
	dodoc sitarba.conf
}
