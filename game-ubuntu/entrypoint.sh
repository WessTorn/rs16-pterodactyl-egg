#!/bin/bash
set -euo pipefail

cd /home/container
if (( $# )); then
    exec "$@"
fi

: "${STARTUP:?Missing Pterodactyl startup command}"
if [[ $STARTUP != 'exec ./cs-server '* ]]; then
    exec /bin/bash -c "$STARTUP"
fi

fail() { printf '[ReStrike] %s\n' "$*" >&2; exit 1; }
integer() {
    local value="${1:-}" lo="$2" hi="$3"
    [[ "$value" =~ ^(0|[1-9][0-9]{0,4})$ ]] && (( value >= lo && value <= hi )) || fail "Invalid $4 (expected $lo..$hi)."
}
[[ $(uname -m) == x86_64 ]] || fail 'Linux x86_64 required.'
[[ -x ./cs-server ]] || fail 'Missing cs-server. Use Reinstall to restore the executable.'
integer "${SERVER_PORT:-}" 1 65535 SERVER_PORT
integer "${RS_PLAYERS:-}" 1 32 RS_PLAYERS
integer "${RS_BOTS:-}" 0 31 RS_BOTS
integer "${RS_TICRATE:-}" 30 2000 RS_TICRATE
integer "${RS_REPLAYS:-}" 0 32 RS_REPLAYS
integer "${RS_AMXX:-}" 0 1 RS_AMXX
(( RS_BOTS < RS_PLAYERS )) || fail 'Reserve at least one player slot. Reduce RS_BOTS.'
[[ "${RS_MAP:-}" =~ ^[A-Za-z0-9_][A-Za-z0-9_.-]{0,62}$ && "$RS_MAP" != *.bsp ]] || fail 'Invalid RS_MAP. Specify a map name without .bsp.'
[[ -d cstrike && -d valve ]] || fail 'Upload cstrike/ and valve/ to the server root (next to cs-server), then start again.'
[[ -s "cstrike/maps/$RS_MAP.bsp" ]] || fail "Missing cstrike/maps/$RS_MAP.bsp. Check spelling and case."
[[ -s valve/decals.wad || -s cstrike/decals.wad ]] || fail 'Missing decals.wad. Upload complete CS 1.6 game files.'
if [[ "$RS_AMXX" == 1 ]]; then
    [[ -d cstrike/addons/amxmodx ]] || fail 'Upload cstrike/addons/amxmodx first or set RS_AMXX=0.'
    STARTUP+=' --amxx-dir /home/container/cstrike/addons/amxmodx'
fi

exec /bin/bash -c "$STARTUP"
