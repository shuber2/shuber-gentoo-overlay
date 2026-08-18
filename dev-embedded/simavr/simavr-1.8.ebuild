# Copyright 2021 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Atmel AVR simulator"
HOMEPAGE="https://github.com/buserror/simavr"

if [[ ${PV} == "9999" ]] ; then
	EGIT_REPO_URI="https://github.com/buserror/simavr.git"
	inherit git-r3
else
	SRC_URI="https://github.com/buserror/simavr/archive/v${PV}.tar.gz -> ${P}.tar.gz"
	KEYWORDS="~amd64 ~x86"
fi

LICENSE="GPL-3"
SLOT="0"

PATCHES=(
	"${FILESDIR}/${PN}-libdir.patch"
)

src_compile() {
	emake RELEASE=1 PREFIX=/usr INSTALL_LIBDIR="$(get_libdir)" build-simavr
}

src_install() {
	emake RELEASE=1 DESTDIR="${D}/usr" PREFIX=/usr INSTALL_LIBDIR="$(get_libdir)" SIMAVR_VERSION="${PV}" install-simavr
	dodoc doc/manual/manual.pdf
}
