# Copyright 2021 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

COMMIT="70c0b11b58ca368f10babc3f64ee84ceaa7b9924"
DESCRIPTION="A wrapper around git and latexdiff"
HOMEPAGE="https://gitlab.com/git-latexdiff/git-latexdiff"
SRC_URI="https://gitlab.com/git-latexdiff/git-latexdiff/-/archive/master/git-latexdiff-${COMMIT}.tar.gz"

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64 ~x86"

DEPEND="
	dev-tex/latexdiff
	dev-vcs/git"
RDEPEND="${DEPEND}"
BDEPEND=""

S="${WORKDIR}/${PN}-master-${COMMIT}"
PATCHES="${FILESDIR}/Makefile-distdir.patch"
