# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=scikit-build-core
PYTHON_COMPAT=( python3_{12..15} )

inherit distutils-r1 pypi

DESCRIPTION="Python bindings for OpenEXR"
HOMEPAGE="https://openexr.com/en/latest/python.html"
LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64"

DEPEND=">=media-libs/openexr-3.3:= dev-python/numpy[${PYTHON_USEDEP}]"
RDEPEND="${DEPEND}"
