# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit unpacker xdg

DESCRIPTION="Goose Desktop: an extensible open source AI agent"
HOMEPAGE="https://goose-docs.ai/ https://github.com/aaif-goose/goose"
SRC_URI="https://github.com/aaif-goose/goose/releases/download/v${PV}/goose_${PV}_amd64-vulkan.deb"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="-* ~amd64"

BDEPEND="app-arch/xz-utils"

RESTRICT="bindist mirror strip"

QA_PREBUILT="usr/lib/goose/*"

S="${WORKDIR}"

src_install() {
	# Install the deb payload verbatim to keep the executable bits, the
	# /usr/bin/goose symlink and chrome-sandbox permissions as shipped upstream.
	cp -RP "usr/." "${ED}/usr/" || die

	# Drop Debian-specific metadata (lintian overrides, /usr/share/doc/goose).
	rm -r "${ED}/usr/share/doc" "${ED}/usr/share/lintian" || die

	# Rename the launcher to avoid colliding with the goose CLI package.
	mv "${ED}/usr/bin/goose" "${ED}/usr/bin/goose-desktop" || die
}

pkg_postinst() {
	xdg_pkg_postinst
}

pkg_postrm() {
	xdg_pkg_postrm
}
