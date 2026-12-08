# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

DESCRIPTION="VDL Mode 2 message decoder and protocol analyzer"
HOMEPAGE="https://github.com/szpajder/dumpvdl2"
SRC_URI="https://github.com/szpajder/${PN}/archive/v${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="GPL-3+"
SLOT="0"
KEYWORDS="amd64"
IUSE="protobuf +rtlsdr +soapysdr +sqlite zeromq"

DEPEND="
	dev-libs/glib:2
	>=net-libs/libacars-2.1.0:=
	protobuf? ( >=dev-libs/protobuf-c-1.3.0:= )
	rtlsdr? (
		|| (
			net-wireless/rtl-sdr
			net-wireless/rtl-sdr-blog
		)
	)
	soapysdr? ( net-wireless/soapysdr:= )
	sqlite? ( dev-db/sqlite:3 )
	zeromq? ( >=net-libs/zeromq-3.2.0:= )
"
RDEPEND="${DEPEND}"
BDEPEND="virtual/pkgconfig"

src_configure() {
	local mycmakeargs=(
		-DRTLSDR="$(usex rtlsdr)"
		-DMIRISDR=OFF
		-DSDRPLAY=OFF
		-DSDRPLAY3=OFF
		-DSOAPYSDR="$(usex soapysdr)"
		-DETSY_STATSD=OFF
		-DSQLITE="$(usex sqlite)"
		-DZMQ="$(usex zeromq)"
		-DRAW_BINARY_FORMAT="$(usex protobuf)"
	)
	cmake_src_configure
}
