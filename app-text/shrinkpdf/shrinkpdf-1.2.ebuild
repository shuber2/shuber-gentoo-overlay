# Copyright 1999-2024 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

#COMMIT_ID=""

DESCRIPTION="Presenter console with multi-monitor support for PDF files"
HOMEPAGE="https://pdfpc.github.io https://github.com/pdfpc/pdfpc"
GITHUBUSER="aklomp"

if [[ ${PV} == *9999 ]]; then
	EGIT_REPO_URI="https://github.com/${GITHUBUSER}/${PN}.git"
	inherit git-r3
else
	KEYWORDS="~amd64 ~arm ~arm64 ~x86"
	if [[ ${PV} == *_p* ]]; then
		SRC_URI="https://github.com/${GITHUBUSER}/${PN}/archive/${COMMIT_ID}.tar.gz -> ${P}.tar.gz"
		S="${WORKDIR}/${PN}-${COMMIT_ID}"
	else
		SRC_URI="https://github.com/${GITHUBUSER}/${PN}/archive/v${PV}.tar.gz -> ${P}.tar.gz"
	fi
fi

LICENSE="BSD"
SLOT="0"
IUSE=""

RDEPEND="
	app-text/ghostscript-gpl
"
DEPEND="${RDEPEND}"
BDEPEND=""

src_prepare() {
	default
	mv shrinkpdf.sh shrinkpdf
}

src_install() {
	dobin shrinkpdf
}
