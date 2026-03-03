#!/usr/bin/env bash
set -euo pipefail

if [[ ! -f "/opt/install/${DB_ZIP}" ]]; then
  echo "Installer zip not found at /opt/install/${DB_ZIP}" >&2
  exit 1
fi

su - oracle -c "unzip -q /opt/install/${DB_ZIP} -d ${ORACLE_HOME}"

su - oracle -c "\
  export CV_ASSUME_DISTID=OEL7.8 ORACLE_BASE=${ORACLE_BASE} ORACLE_HOME=${ORACLE_HOME} PATH=${ORACLE_HOME}/bin:\$PATH; \
  ${ORACLE_HOME}/runInstaller -silent -waitforcompletion -ignorePrereqFailure \
    -responseFile ${ORACLE_HOME}/install/response/db_install.rsp \
    oracle.install.option=INSTALL_DB_SWONLY \
    ORACLE_HOSTNAME=localhost \
    UNIX_GROUP_NAME=oinstall \
    INVENTORY_LOCATION=/opt/oraInventory \
    SELECTED_LANGUAGES=en,en_GB \
    ORACLE_HOME=${ORACLE_HOME} \
    ORACLE_BASE=${ORACLE_BASE} \
    oracle.install.db.InstallEdition=EE \
    oracle.install.db.OSDBA_GROUP=dba \
    oracle.install.db.OSOPER_GROUP=oper \
    oracle.install.db.OSBACKUPDBA_GROUP=dba \
    oracle.install.db.OSDGDBA_GROUP=dba \
    oracle.install.db.OSKMDBA_GROUP=dba \
    oracle.install.db.OSRACDBA_GROUP=dba \
    SECURITY_UPDATES_VIA_MYORACLESUPPORT=false \
    DECLINE_SECURITY_UPDATES=true"

/opt/oraInventory/orainstRoot.sh
${ORACLE_HOME}/root.sh

rm -f "/opt/install/${DB_ZIP}"
