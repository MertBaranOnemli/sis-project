#!/usr/bin/env bash
set -Eeuo pipefail

log() { printf '[%s] %s\n' "$(date +%H:%M:%S)" "$*"; }

trap 'log "error on line ${LINENO}"' ERR

remove_app()     { log "TODO: stop and remove application container"; }
remove_db()      { log "TODO: stop and remove PostgreSQL container (keep volume)"; }
remove_network() { log "TODO: remove network"; }

main() {
    remove_app
    remove_db
    remove_network
    log "skeleton finished"
}

main "$@"
