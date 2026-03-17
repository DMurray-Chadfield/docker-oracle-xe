#!/usr/bin/env bash
set -euo pipefail

cat >> /home/oracle/.bashrc <<EOT
export ORACLE_BASE=${ORACLE_BASE}
export ORACLE_HOME=${ORACLE_HOME}
export PATH=\$PATH:${ORACLE_HOME}/bin
EOT
chown oracle:oinstall /home/oracle/.bashrc

chown -R oracle:oinstall ${ORACLE_BASE}
rm -rf /tmp/* /var/tmp/*
