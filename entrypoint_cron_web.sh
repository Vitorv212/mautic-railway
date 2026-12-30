#!/bin/bash
set -e

(
  until curl -fs --max-time 5 "http://127.0.0.1:${PORT:-80}/" >/dev/null; do sleep 5; done
  export MAUTIC_VOLUME_CONFIG="${MAUTIC_VOLUME_CONFIG:-/var/www/html/config}"
  export MAUTIC_DB_PORT="${MAUTIC_DB_PORT:-3306}"
  exec /entrypoint_mautic_cron.sh
) &

exec /entrypoint.sh "$@"
