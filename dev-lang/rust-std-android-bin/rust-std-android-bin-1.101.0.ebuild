# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Precompiled Rust standard library for aarch64-linux-android"
HOMEPAGE="https://www.rust-lang.org/"
SRC_URI="https://static.rust-lang.org/dist/rust-std-${PV}-aarch64-linux-android.tar.xz"
S="${WORKDIR}/rust-std-${PV}-aarch64-linux-android"

LICENSE="|| ( MIT Apache-2.0 )"
SLOT="${PV}"
KEYWORDS="amd64"

RESTRICT="strip binchecks"

RDEPEND="~dev-lang/rust-bin-${PV}"

src_install() {
	local target_dir="/opt/rust-bin-${PV}/lib/rustlib/aarch64-linux-android"
	insinto "${target_dir}"
	doins -r "rust-std-aarch64-linux-android/lib/rustlib/aarch64-linux-android/."
}
