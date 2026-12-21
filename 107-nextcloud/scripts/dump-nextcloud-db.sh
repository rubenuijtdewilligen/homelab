#!/usr/bin/env bash
set -euo pipefail

DUMP_DIR="/opt/homelab/107-nextcloud/db-dumps"
mkdir -p "$DUMP_DIR"

if [ -f /opt/homelab/107-nextcloud/.env ]; then
  set -a
  source /opt/homelab/107-nextcloud/.env
  set +a
fi

cd /opt/homelab/107-nextcloud
docker compose exec -T db pg_dump -U "${POSTGRES_USER:-nextcloud}" -d "${POSTGRES_DB:-nextcloud}" --clean --if-exists > "${DUMP_DIR}/nextcloud.sql.tmp"
mv "${DUMP_DIR}/nextcloud.sql.tmp" "${DUMP_DIR}/nextcloud.sql"