#!/bin/sh
# Stage SaberMod into the home path (/jk2/SaberMod) and start the JK2MV server with fs_game SaberMod.
# The game module, client pk3, reset.cfg and modes are refreshed from the image on every start;
# server.cfg is created only if missing.
set -eu
M=/jk2/SaberMod
mkdir -p "$M"
rm -f "$M"/SaberMod-*.pk3
cp -rf /opt/sabermod/vm /opt/sabermod/modes /opt/sabermod/reset.cfg /opt/sabermod/SaberMod-*.pk3 "$M/"
[ -e "$M/server.cfg" ] || sed "s#@MODE@#${MODE}#g" /opt/sabermod-docker/server.cfg > "$M/server.cfg"
export EXTRA_ARGS="+set fs_game SaberMod ${EXTRA_ARGS:-}"
exec /opt/entrypoint.sh
