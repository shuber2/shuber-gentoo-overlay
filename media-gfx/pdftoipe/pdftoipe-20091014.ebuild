# Copyright 1999-2010 Gentoo Foundation
# Distributed under the terms of the GNU General Public License v2
# $Header: $

EAPI=3

DESCRIPTION="Converts pdf files to Ipe xml files"
HOMEPAGE="http://ipe7.sourceforge.net/"
SRC_URI="http://sourceforge.net/projects/ipe7/files/zzz_archived_files/${P}.tar.gz/download
		-> ${P}.tar.gz"

LICENSE="GPL-3"
SLOT="0"
KEYWORDS="~amd64 ~x86"
RESTRICT="mirror"
IUSE=""

DEPEND="app-text/poppler
	>=media-gfx/ipe-7.0.0"
RDEPEND="${DEPEND}"

src_compile() {
	emake || die
}

src_install() {
	base=$WORKDIR/${P}
	exeinto /usr/bin/
	doexe $base/pdftoipe
	doman $base/pdftoipe.1
}


