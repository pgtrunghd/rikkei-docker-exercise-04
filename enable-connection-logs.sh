#!/usr/bin/env bash
set -euo pipefail
docker exec quickbite-db psql -U postgres -c "ALTER SYSTEM SET log_connections = on;"
docker exec quickbite-db psql -U postgres -c "SELECT pg_reload_conf();"
