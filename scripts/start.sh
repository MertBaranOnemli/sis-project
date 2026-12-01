#!/usr/bin/env bash
set -Eeuo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"

log() { printf '[%s] %s\n' "$(date +%H:%M:%S)" "$*"; }

# shellcheck disable=SC2317,SC2329
on_exit() {
    local rc=$?
    if (( rc != 0 )); then
        log "start.sh failed (exit code ${rc})"
    fi
}
trap on_exit EXIT

create_network()    { log "TODO: create private bridge network (if missing)"; }
create_volume()     { log "TODO: create named volume for PostgreSQL data (if missing)"; }
start_database()    { log "TODO: run official postgres container"; }
wait_for_database() { log "TODO: wait with pg_isready"; }
build_app_image()   { log "TODO: docker build ${PROJECT_ROOT}"; }
start_app()         { log "TODO: run app container on the same network"; }

main() {
    create_network
    create_volume
    start_database
    wait_for_database
    build_app_image
    start_app
    log "skeleton finished"
}

main "$@"
