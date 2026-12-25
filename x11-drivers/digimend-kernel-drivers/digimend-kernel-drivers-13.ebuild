# Copyright 1999-2018 Gentoo Foundation
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit linux-info linux-mod-r1

DESCRIPTION="DIGImend graphics tablet drivers for the Linux kernel"
HOMEPAGE="https://github.com/DIGImend/digimend-kernel-drivers"

if [[ ${PV} = *9999* ]] ; then
    inherit git-r3
	EGIT_REPO_URI="https://github.com/DIGImend/digimend-kernel-drivers.git"
else
    SRC_URI="https://github.com/DIGImend/digimend-kernel-drivers/archive/refs/tags/v${PV}.zip -> ${P}.zip"
fi

KEYWORDS=""

LICENSE="MIT"
SLOT="0"

MODULES_KERNEL_MIN="5.15"
MODULES_KERNEL_MAX="6.12.0"


src_unpack() {
    if [[ ${PV} = *9999* ]] ; then
        git-r3_src_unpack
    else
    	if [[ -n ${A} ]]; then
    		unpack ${A}
    	fi
    fi
}

src_prepare() {
	eapply_user
}

pkg_setup() {
    linux-mod-r1_pkg_setup
}

src_compile() {
    local modlist=(
        hid-kye=kernel/drivers/hid
        hid-uclogic=kernel/drivers/hid
        hid-polostar=kernel/drivers/hid
        hid-viewsonic=kernel/drivers/hid
    )
    local modargs=( NIH_SOURCE="${KV_OUT_DIR}" )

    linux-mod-r1_src_compile
}

src_install() {
    linux-mod-r1_src_install
}
