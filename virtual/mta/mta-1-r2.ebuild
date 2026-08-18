# Copyright 1999-2025 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# This override only wins on a --getbinpkg setup if the main tree's
# virtual/mta is masked by repo, e.g.:
#   /etc/portage/package.mask/virtual-mta-shuber:
#     virtual/mta::gentoo
# Otherwise an identically-versioned binhost binary for virtual/mta from
# ::gentoo outranks building this ebuild, even with a higher repo priority.

DESCRIPTION="Virtual for Message Transfer Agents"
SLOT="0"
KEYWORDS="~alpha amd64 arm arm64 ~hppa ~loong ~m68k ~mips ppc ppc64 ~riscv ~s390 ~sparc x86 ~x64-macos ~x64-solaris"

RDEPEND="|| (	mail-mta/nullmailer
				mail-mta/msmtp[mta]
				mail-mta/ssmtp[mta]
				mail-mta/courier
				mail-mta/esmtp
				mail-mta/exim
				mail-mta/netqmail
				mail-mta/notqmail
				mail-mta/postfix
				mail-mta/sendmail
				mail-mta/opensmtpd[mta]
				mail-mta/smailq[mta] )"
