# Distributed under the terms of the GNU General Public License v2
# $Header: $

EAPI=8

CMAKE_BUILD_TYPE=Release

inherit cmake

MY_P=CGAL-${PV}

DESCRIPTION="Ipe addons shipped with the CGAL library"
HOMEPAGE="http://www.cgal.org/"
SRC_URI="https://github.com/CGAL/cgal/releases/download/v${PV}/${MY_P}.tar.xz"

S="${WORKDIR}/${MY_P}/demo/CGAL_ipelets"

LICENSE="LGPL-3 GPL-3 Boost-1.0"
SLOT="0"
KEYWORDS="~amd64 ~x86"

DEPEND="
	media-gfx/ipe
	~sci-mathematics/cgal-${PV}
	"
RDEPEND="${DEPEND}"

src_configure() {
	# Ipe's IPELIB_VERSION in ipebase.h does not always match the actual
	# release (7.3.2 still claims 70301), so CGAL's autodetection of the
	# ipelet directory fails and no install target gets generated.
	local ipe_pv=$(best_version media-gfx/ipe)
	ipe_pv=$(ver_cut 1-3 "${ipe_pv#media-gfx/ipe-}")

	local mycmakeargs=(
		-DIPELET_INSTALL_DIR="${EPREFIX}/usr/$(get_libdir)/ipe/${ipe_pv}/ipelets"
	)
	cmake_src_configure
}
