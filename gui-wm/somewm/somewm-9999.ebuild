# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

LUA_COMPAT=(lua5-4 luajit)
inherit meson desktop lua-single

# If version ends with 9999, we want to pull from git, otherwise we pull from tarball
if [[ ${PV} == *9999* ]]; then
	inherit git-r3
	EGIT_REPO_URI="https://github.com/trip-zip/${PN}.git"

	# If version contains "2.0" then we fetch from branch feat/2.0-foundation
	#    if [[ ${PV} == 2.0.* ]]; then
	# 	EGIT_BRANCH="feat/2.0-foundation"
	# 	# If version contains "2.0" then we fetch from branch feat/2.0-foundation
	# fi
    if [[ ${PV} == 1.4.* ]]; then
		EGIT_BRANCH="release/1.4"
	fi
else
	KEYWORDS="~amd64 ~arm ~ppc ~ppc64 ~riscv ~x86"
	if [[ ${PV} == *_p* ]]; then
		HASH_COMMIT=
		SRC_URI="https://github.com/awesomeWM/awesome/archive/${HASH_COMMIT}.tar.gz -> ${P}.tar.gz"
		S="${WORKDIR}/${PN}-${HASH_COMMIT}"
	else
		# The 0.x releases followed a different pattern:
		# https://github.com/trip-zip/somewm/archive/refs/tags/0.5.0.tar.gz
		# https://github.com/trip-zip/somewm/archive/refs/tags/v1.4.0.tar.gz
		SRC_URI="https://github.com/trip-zip/${PN}/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"
	fi
fi

DESCRIPTION="An awesome-compatible dynamic floating and tiling Wayland compositor"
HOMEPAGE="https://somewm.org https://github.com/trip-zip/somewm"

LICENSE="GPL-3"
SLOT="0"
IUSE=""

REQUIRED_USE="${LUA_REQUIRED_USE}"

# Based on meson.build:
RDEPEND="
	${LUA_DEPS}
	$(lua_gen_cond_dep 'dev-lua/lgi[${LUA_USEDEP}]')
	dev-libs/glib:2
	dev-libs/libffi
	dev-libs/libinput
	dev-libs/wayland
	dev-libs/wayland-protocols
	dev-util/wayland-scanner
	gui-libs/wlroots:0.19
	sys-apps/dbus
	x11-base/xwayland
	x11-libs/cairo[X]
	x11-libs/gdk-pixbuf:2
	x11-libs/libdrm
	x11-libs/libxkbcommon
	x11-libs/pango
	x11-libs/xcb-util-wm
"
DEPEND="
	${RDEPEND}
"
BDEPEND="
"

pkg_setup() {
	lua-single_pkg_setup
}

src_configure() {
	meson_src_configure
}

pkg_postinst() {
	einfo "Migration check from AwesomeWM:"
	einfo "  somewm --check ~/.config/awesome/rc.lua"
	einfo ""
	einfo "Launching somewm from a TTY:"
	einfo "  somewm-session"
	einfo ""
	einfo "Further details at: https://somewm.org/docs/intro"
}
