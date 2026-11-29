#!/bin/bash

# Disallow overriding STEAM_RUNTIME. Setting it to 0 is unsupported and largely
# ineffective. Setting it to 1 breaks things.
unset STEAM_RUNTIME

# Gentoo's lsb-release doesn't set this.
export DISTRIB_RELEASE="@@PVR@@"

# Preload the extest library when running in a Wayland session.
[[ ${XDG_SESSION_TYPE} == wayland && -f /usr/lib64/libextest.so ]] &&
	export LD_PRELOAD+="${LD_PRELOAD+:}/usr/lib64/libextest.so"

. "${0%/*}"/../lib/steam/bin_steam.sh
