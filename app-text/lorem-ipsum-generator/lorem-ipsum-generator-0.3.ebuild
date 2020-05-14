# Copyright 2020 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=7

PYTHON_COMPAT=( python2_7 )
inherit distutils-r1

DESCRIPTION="A lorem ipsum generator with a gtk+ interface"
HOMEPAGE="http://code.google.com/p/lorem-ipsum-generator/"
SRC_URI="https://storage.googleapis.com/google-code-archive-downloads/v2/code.google.com/${PN}/${P}.tar.gz"

LICENSE="BSD"
SLOT="0"
KEYWORDS="~x86 ~amd64"
RESTRICT="mirror"
IUSE=""

DEPEND="
	${PYTHON_DEPS}
	dev-python/pygtk"
RDEPEND="${DEPEND}"
