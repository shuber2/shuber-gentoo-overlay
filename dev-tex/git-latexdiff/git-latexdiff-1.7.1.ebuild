# Copyright 2021 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="A wrapper around git and latexdiff"
HOMEPAGE="https://gitlab.com/git-latexdiff/git-latexdiff"
SRC_URI="https://gitlab.com/git-latexdiff/git-latexdiff/-/archive/${PV}/${P}.tar.gz"

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64 ~x86"

DEPEND="
	dev-tex/latexdiff
	dev-vcs/git"
RDEPEND="${DEPEND}"
BDEPEND=""
