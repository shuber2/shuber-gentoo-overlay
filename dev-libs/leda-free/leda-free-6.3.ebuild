EAPI=5

UNPACKDIR="LEDA-${PV}-free-fedora-core-8-64-g++-4.1.2"
DESCRIPTION="Library of efficient data types and algorithms."
HOMEPAGE="http://www.algorithmic-solutions.com/leda/index.htm"
SRC_URI="http://www.algorithmic-solutions.info/free/Packages/${UNPACKDIR}.tar.gz"

LICENSE="LEDA-free"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="mirror"
IUSE=""

DEPEND=""
RDEPEND="${DEPEND}"
S="${WORKDIR}/${UNPACKDIR}"


src_unpack() {
	gunzip -c ${DISTDIR}/${UNPACKDIR}.tar.gz | gunzip -c | tar -x -f -
}

src_compile() {
	return
}

src_install() {
	dolib libleda.a
	dolib libleda.so

	dodoc Readme.txt
	dodoc license.txt
	dodoc CHANGES
	dodoc FIXES

	insinto /usr/include/
	doins -r incl/LEDA
}




