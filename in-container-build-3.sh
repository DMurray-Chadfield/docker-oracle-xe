#!/usr/bin/env bash
set -euo pipefail

cat >> /home/oracle/.bashrc <<EOT
export ORACLE_BASE=${ORACLE_BASE}
export ORACLE_HOME=${ORACLE_HOME}
export ORACLE_SID=${ORACLE_SID}
export PATH=\$PATH:${ORACLE_HOME}/bin
EOT
chown oracle:oinstall /home/oracle/.bashrc

su - oracle -c "\
  export ORACLE_BASE=${ORACLE_BASE} ORACLE_HOME=${ORACLE_HOME} PATH=${ORACLE_HOME}/bin:\$PATH; \
  netca -silent -responseFile ${ORACLE_HOME}/assistants/netca/netca.rsp"

su - oracle -c "\
  export ORACLE_BASE=${ORACLE_BASE} ORACLE_HOME=${ORACLE_HOME} ORACLE_SID=${ORACLE_SID} PATH=${ORACLE_HOME}/bin:\$PATH; \
  dbca -silent -createDatabase \
    -gdbname ${ORACLE_SID} \
    -sid ${ORACLE_SID} \
    -createAsContainerDatabase true \
    -numberOfPDBs 1 \
    -pdbName ${ORACLE_PDB} \
    -sysPassword ${ORACLE_PASSWORD} \
    -systemPassword ${ORACLE_PASSWORD} \
    -pdbAdminPassword ${ORACLE_PASSWORD} \
    -databaseType MULTIPURPOSE \
    -characterSet AL32UTF8 \
    -memoryMgmtType auto_sga \
    -totalMemory 1024 \
    -storageType FS \
    -datafileDestination ${ORACLE_BASE}/oradata \
    -redoLogFileSize 50 \
    -emConfiguration NONE"

chown -R oracle:oinstall ${ORACLE_BASE}
rm -rf /tmp/* /var/tmp/*
