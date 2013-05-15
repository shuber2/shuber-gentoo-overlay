# Distributed under the terms of the GNU General Public License v2
# $Header: $

EAPI=4

CMAKE_BUILD_TYPE=Release

inherit base multilib cmake-utils

CGAL_P=CGAL-${PV}
PID=31639
DPID=31647

DESCRIPTION="Ipe addons shipped with the CGAL library"
HOMEPAGE="http://www.cgal.org/ https://gforge.inria.fr/projects/cgal/"
SRC_URI="http://gforge.inria.fr/frs/download.php/${PID}/${CGAL_P}.tar.xz"

LICENSE="LGPL-3 GPL-3 Boost-1.0"
SLOT="0"
KEYWORDS="~amd64 ~x86 ~amd64-linux ~x86-linux"
IUSE=""

DEPEND="
	media-gfx/ipe
	sci-mathematics/cgal
	"
RDEPEND="${DEPEND}"


S="${WORKDIR}/${CGAL_P}/demo/CGAL_ipelets"
