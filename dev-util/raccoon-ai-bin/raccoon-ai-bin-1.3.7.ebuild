# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit desktop unpacker xdg

MY_PN="商汤小浣熊"

DESCRIPTION="商汤小浣熊：由商汤科技出品，面向真实工作场景，实现从需求出发，稳定交付可编辑、可协作、可复用的办公成果"
HOMEPAGE="https://xiaohuanxiong.com/"
SRC_URI="https://sta-volc.xiaohuanxiong.com/office-agent/linux/x64/${MY_PN}-${PV}-amd64.deb -> ${P}-amd64.deb"

# Bundled Electron/Chromium, Node.js, Python runtime and helper binaries.
LICENSE="all-rights-reserved"
SLOT="0"
KEYWORDS="-* ~amd64"

# No runtime dependencies on purpose: the bundle carries its own Electron,
# libffmpeg, libgbm and Python runtime. Shared libraries from the host
# (GTK+3, NSS, X11, etc.) are expected to be present already.
BDEPEND="app-arch/xz-utils"

RESTRICT="bindist mirror strip"

QA_PREBUILT="opt/${MY_PN}/*"

S="${WORKDIR}"

src_install() {
	insinto "/opt/${MY_PN}"
	# Install the payload as-is: doins() would drop the executable bit, which
	# the launcher, the bundled pandoc/rg/Node/Python runtimes and the *.node
	# modules all need. File modes are kept exactly as shipped upstream,
	# including chrome-sandbox, which runs fine without setuid here.
	cp -RP "opt/${MY_PN}/." "${ED}/opt/${MY_PN}/" || die

	dosym -r "/opt/${MY_PN}/raccoon-ai" /usr/bin/raccoon-ai

	domenu usr/share/applications/raccoon-ai.desktop || die

	local s
	for s in 16 32 48 64 128 256 512 1024; do
		newicon -s "${s}" "usr/share/icons/hicolor/${s}x${s}/apps/raccoon-ai.png" \
			raccoon-ai.png || die
	done
}

pkg_postinst() {
	xdg_pkg_postinst
}

pkg_postrm() {
	xdg_pkg_postrm
}
