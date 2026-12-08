# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

DESCRIPTION="Library for decoding various ACARS message payloads"
HOMEPAGE="https://github.com/szpajder/libacars"
SRC_URI="https://github.com/szpajder/${PN}/archive/v${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="MIT"
SLOT="0/2"
KEYWORDS="amd64"
IUSE="jansson +xml +zlib"

DEPEND="
	jansson? ( dev-libs/jansson:= )
	xml? ( dev-libs/libxml2:= )
	zlib? ( virtual/zlib:= )
"
RDEPEND="${DEPEND}"
BDEPEND="virtual/pkgconfig"

src_prepare() {
	cmake_src_prepare
	sed -i 's/add_library(acars_static /add_library(acars_static STATIC /' libacars/CMakeLists.txt || die
}

src_configure() {
	local mycmakeargs=(
		-DJANSSON="$(usex jansson)"
		-DLIBXML2="$(usex xml)"
		-DZLIB="$(usex zlib)"
	)
	cmake_src_configure
}
