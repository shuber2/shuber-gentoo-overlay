# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

LUA_COMPAT=( lua5-{3,4} )
inherit lua-single toolchain-funcs xdg

DESCRIPTION="Drawing editor for creating figures in PDF or PS formats"
HOMEPAGE="https://ipe.otfried.org"

if [[ ${PV} == *9999* ]]; then
	inherit git-r3
	EGIT_REPO_URI="https://github.com/otfried/${PN}.git"
else
	SRC_URI="https://github.com/otfried/ipe/archive/refs/tags/${PV}.tar.gz -> ${P}.tar.gz"
	KEYWORDS="~amd64 ~x86"
fi

S="${WORKDIR}/${P}/src"
COMMONDIR=/usr/share/ipe/common

LICENSE="GPL-3"
SLOT="0"
IUSE="highprec"
RESTRICT="mirror"

REQUIRED_USE="${LUA_REQUIRED_USE}"

RDEPEND="
	${LUA_DEPS}
	app-text/texlive-core
	dev-qt/qtbase:6[widgets,gui]
	dev-qt/qtsvg:6
	media-libs/freetype:2
	media-libs/libjpeg-turbo
	media-libs/libpng
	media-libs/libspiro
	sci-libs/gsl
	virtual/zlib
	x11-libs/cairo
	"
DEPEND="${RDEPEND}"

BDEPEND="
	dev-util/desktop-file-utils
	virtual/pkgconfig
	"

search_urw_fonts() {
	# colon-separated list of paths
	local texmfdist="$(kpsewhich -var-value=TEXMFDIST)"
	# according to TeX directory structure
	local urwdir=fonts/type1/urw
	# add colon as field separator
	local IFS="${IFS}:" dir
	for dir in ${texmfdist}; do
		if [[ -d ${dir}/${urwdir} ]]; then
			URWFONTDIR="${dir}/${urwdir}"
			return 0
		fi
	done
	return 1
}

pkg_setup() {
	lua-single_pkg_setup
	if search_urw_fonts; then
		einfo "URW fonts found in ${URWFONTDIR}"
	else
		ewarn "Could not find directory containing URW fonts"
		ewarn "Ipe will not function properly without them."
	fi
}

src_prepare() {
	sed -i \
		-e 's/fpic/fPIC/' \
		-e "s:\$(IPEPREFIX)/lib:\$(IPEPREFIX)/$(get_libdir):g" \
		config.mak || die

	if use highprec; then
		eapply "${FILESDIR}"/${PN}-7.3.1-outputprecision.patch
	fi

	eapply_user
}

ipe_emake() {
	emake \
		IPEUI=QT \
		CXX="$(tc-getCXX)" \
		PKG_CONFIG="$(tc-getPKG_CONFIG)" \
		MOC="${EPREFIX}/usr/$(get_libdir)/qt6/libexec/moc" \
		LUA_CFLAGS="$(lua_get_CFLAGS)" \
		LUA_LIBS="$(lua_get_LIBS)" \
		IPEPREFIX="${EPREFIX}/usr" \
		IPEDOCDIR="${EPREFIX}/usr/share/doc/${PF}/html" \
		"$@"
}

src_compile() {
	ipe_emake
}

src_install() {
	ipe_emake install INSTALL_ROOT="${D}"

	# Link style sheets
	if [[ -d ${COMMONDIR}/styles ]]; then
		einfo "Linking common style sheets from ${COMMONDIR}"
		local f
		for f in "${COMMONDIR}"/styles/*; do
			einfo "  Linking ${f##*/}"
			dosym "${f}" /usr/share/ipe/${PV}/styles/${f##*/}
		done

		elog "Style sheets from ${COMMONDIR}/styles have been symlinked to"
		elog "the style sheet directory of ${P}. If you add additional"
		elog "style sheets later to ${COMMONDIR}/styles you may symlink"
		elog "them by hand to '/usr/share/ipe/${PV}/styles/'."
	fi
}
