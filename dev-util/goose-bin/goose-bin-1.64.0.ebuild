# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Goose CLI: an extensible open source AI agent"
HOMEPAGE="https://goose-docs.ai/ https://github.com/aaif-goose/goose"
SRC_URI="https://github.com/aaif-goose/goose/releases/download/v${PV}/goose-x86_64-unknown-linux-gnu-vulkan.tar.bz2"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="-* ~amd64"

RESTRICT="bindist mirror strip"

QA_PREBUILT="usr/bin/goose"

S="${WORKDIR}"

src_install() {
	# doins() avoids chown to root when installing as a non-root user.
	insinto /usr/bin
	doins goose
	fperms 0755 /usr/bin/goose
}
