# Distributed under the terms of the GNU General Public License v2
# $Header: $

EAPI=7

inherit git-r3

DESCRIPTION="Converts Ipe-5 files to Ipe-6 files"
HOMEPAGE="https://github.com/otfried/ipe-tools/tree/master/figtoipe"
EGIT_REPO_URI="https://github.com/otfried/ipe-tools.git"
SRC_URI=""

LICENSE="GPL-3"
SLOT="0"
KEYWORDS="~amd64 ~x86"
IUSE=""

DEPEND="!media-gfx/ipe-tools"
RDEPEND="${DEPEND}"

BASEDIR="${WORKDIR}/${P}/${PN}"

src_compile() {
	cd ${BASEDIR}
	emake
}

src_install() {
	cd ${BASEDIR}
	exeinto /usr/bin/
	doexe ipe5toxml
	doman ipe5toxml.1
}


