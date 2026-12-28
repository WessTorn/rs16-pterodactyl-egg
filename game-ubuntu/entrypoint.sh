#!/bin/bash
set -euo pipefail

cd /home/container
if (( $# )); then
    exec "$@"
fi

# Wings supplies STARTUP. The egg's launcher reads RS_* directly from the environment.
exec /bin/bash -c "${STARTUP:-exec /bin/bash ./start-restrike.sh}"
