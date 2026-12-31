# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

CRATES=""

declare -A GIT_CRATES=(
)

inherit cargo desktop xdg

DESCRIPTION="Fast, lightweight, libcosmic-native emoji picker for Wayland"
HOMEPAGE="https://github.com/lkbddh/${PN}"
SRC_URI="
	https://github.com/lkbddh/${PN}/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz
	${CARGO_CRATE_URIS}
"

LICENSE="GPL-3"
# Dependent crate licenses
LICENSE+=""
SLOT="0"
KEYWORDS="~amd64 ~arm64"

DEPEND="
	dev-libs/wayland
	media-libs/fontconfig
	media-libs/freetype
	media-libs/mesa[vulkan]
	x11-libs/libdrm
	x11-libs/libxkbcommon
"
RDEPEND="
	${DEPEND}
	gui-apps/wl-clipboard
	media-fonts/noto-emoji
"
BDEPEND="
	>=dev-lang/rust-1.93.0
	dev-build/just
	virtual/pkgconfig
"

QA_FLAGS_IGNORED="usr/bin/glyphie"

src_compile() {
	just build-release || die
}

src_install() {
	just rootdir="${D}" prefix="/usr" install || die
}
