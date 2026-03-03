#!/usr/bin/env bash
set -euo pipefail

IMAGE_NAME="${IMAGE_NAME:-philipharries/oracle-19c}"
DB_ZIP="${DB_ZIP:-LINUX.X64_193000_db_home.zip}"

if [[ ! -f "${DB_ZIP}" ]]; then
  echo "Missing installer zip: ${DB_ZIP}" >&2
  echo "Download Oracle 19c Linux x86-64 db home zip and place it in this directory." >&2
  exit 1
fi

docker build \
  --build-arg DB_ZIP="${DB_ZIP}" \
  --build-arg ORACLE_SID="${ORACLE_SID:-ORCLCDB}" \
  --build-arg ORACLE_PDB="${ORACLE_PDB:-ORCLPDB1}" \
  --build-arg ORACLE_PASSWORD="${ORACLE_PASSWORD:-oracle}" \
  -f Dockerfile.tmpl \
  -t "${IMAGE_NAME}" \
  .

echo "Built ${IMAGE_NAME} using ${DB_ZIP}"
