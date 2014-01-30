# Copyright 1999-2010 Gentoo Foundation
# Distributed under the terms of the GNU General Public License v2
# $Header: $

EAPI=3

DESCRIPTION="Converts svg files to Ipe xml files"
HOMEPAGE="http://ipe7.sourceforge.net/"
SRC_URI="http://sourceforge.net/projects/ipe7/files/tools/${P}.tar.gz/download
		-> ${P}.tar.gz"

LICENSE="GPL-3"
SLOT="0"
KEYWORDS="~amd64 ~x86"
RESTRICT="mirror"
IUSE=""

DEPEND="|| ( dev-lang/python:2.6[xml] dev-lang/python:2.7[xml] )
		virtual/python-imaging"
RDEPEND="${DEPEND}"


src_install() {
	cd $WORKDIR/${P}
	mv svgtoipe.py svgtoipe

	exeinto /usr/bin/
	doexe svgtoipe
}


