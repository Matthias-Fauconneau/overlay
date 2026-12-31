# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=scikit-build-core
PYTHON_COMPAT=( python3_{12..15} )

inherit distutils-r1 pypi

DESCRIPTION="Python bindings for OpenEXR"
HOMEPAGE="https://openexr.com"
LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64"

DEPEND=">=media-libs/openexr-3.3:= dev-libs/imath:= app-arch/libdeflate:= dev-python/numpy[${PYTHON_USEDEP}]"
RDEPEND="${DEPEND}"
BDEPEND="dev-python/pybind11[${PYTHON_USEDEP}]"

src_prepare() {
sed -i -e 's/^cmake\.targets/build.targets/' -e '/^\(OPENEXR_FORCE_INTERNAL_\|OPENEXR_BUILD_JPH\|FETCHCONTENT_FULLY_DISCONNECTED\)/d' pyproject.toml || die
printf '\nOPENEXR_FORCE_INTERNAL_IMATH = "OFF"\nOPENEXR_FORCE_INTERNAL_DEFLATE = "OFF"\nOPENEXR_FORCE_INTERNAL_OPENJPH = "OFF"\nOPENEXR_BUILD_JPH = "OFF"\nFETCHCONTENT_FULLY_DISCONNECTED = "ON"\n' >> pyproject.toml || die
distutils-r1_src_prepare
}
