# Distributed under the terms of the GNU General Public License v2
# $Header: $

EAPI=7

DESCRIPTION="A simple mail queue"
HOMEPAGE="http://www.sthu.org/code/smailq.html"
LICENSE="LGPL-3"
SLOT="0"
IUSE="+mta"
RESTRICT="mirror"

if [ "${PV}" == "9999" ]; then
	inherit git-r3
	EGIT_REPO_URI="https://git.sthu.org/repos/smailq.git"
else
	SRC_URI="http://git.sthu.org/?p=${PN}.git;a=snapshot;h=refs/tags/v${PV};sf=tgz -> ${P}.tar.gz"
	KEYWORDS="~x86 ~amd64"
	S="${WORKDIR}/${PN}-v${PV}"
fi

DEPEND="
	>=dev-lang/python-3.2
	app-text/docbook2X
	!net-mail/mailwrapper
	!mail-mta/courier
	!mail-mta/esmtp
	!mail-mta/exim
	!mail-mta/mini-qmail
	!mail-mta/msmtp[mta]
	!mail-mta/nbsmtp
	!mail-mta/netqmail
	!mail-mta/nullmailer
	!mail-mta/postfix
	!mail-mta/qmail-ldap
	!mail-mta/sendmail
	!mail-mta/opensmtpd
	!<mail-mta/ssmtp-2.64-r2
	!>=mail-mta/ssmtp-2.64-r2[mta]
	"
RDEPEND="${DEPEND}"


src_install() {
	if quse mta; then
		dosbin sendmail
		dobin mailq
	fi
	dobin smailq
	doman smailq.1
	dodoc smailq.conf
}
