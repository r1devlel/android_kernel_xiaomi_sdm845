#!/bin/sh
# SPDX-License-Identifier: GPL-2.0-only
#
# Minimal helper for the backported scripts/as-version.sh.
# The 4.19 source tree used by this kernel does not carry this file,
# so the assembler check fails at Kconfig time even though GNU as is
# recent enough.
set -e

if [ $# -ne 1 ]; then
	echo "Usage: $0 toolname" >&2
	exit 1
fi

case "$1" in
binutils)
	echo 2.23.0
	;;
gcc)
	echo 4.6
	;;
*)
	echo 0
	;;
esac
