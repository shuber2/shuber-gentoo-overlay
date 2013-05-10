# Distributed under the terms of the GNU General Public License v2

EAPI=4

inherit cmake-utils

DESCRIPTION="Visualizer for Valgrind Massif data files"
HOMEPAGE="https://projects.kde.org/projects/extragear/sdk/massif-visualizer"
SRC_URI="http://download.kde.org/stable/massif-visualizer/${PV}/src/${P}.tar.bz2"

LICENSE="GPL-2"
SLOT="0"
KEYWORDS="~x86 ~amd64"
IUSE=""

DEPEND="
	kde-base/kdelibs
	>=media-gfx/kgraphviewer-2.1
"
RDEPEND="${DEPEND}"


