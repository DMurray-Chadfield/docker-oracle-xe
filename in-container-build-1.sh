#!/usr/bin/env bash
set -euo pipefail

dnf -y install \
  oracle-database-preinstall-19c \
  unzip \
  hostname \
  procps-ng \
  shadow-utils

dnf clean all
rm -rf /var/cache/dnf

mkdir -p /opt/oracle/product/19c/dbhome_1 /opt/oraInventory /opt/install
chown -R oracle:oinstall /opt/oracle /opt/oraInventory /opt/install
chmod -R 775 /opt/oracle /opt/oraInventory
