# docker-oracle-xe

Docker image build for Oracle Database 19c.

## Requirements

You must download the Oracle Database 19c Linux x86-64 db home zip from Oracle and place it in this directory.

Default expected filename:

`LINUX.X64_193000_db_home.zip`

You can use another filename by setting `DB_ZIP` when running the build script.

## Build

```bash
./build.sh
```

Optional overrides:

```bash
IMAGE_NAME=my-oracle-19c DB_ZIP=LINUX.X64_193000_db_home.zip ./build.sh
```

You can also override DB identity and password at build time:

```bash
ORACLE_SID=ORCLCDB ORACLE_PDB=ORCLPDB1 ORACLE_PASSWORD=secret123 ./build.sh
```

This produces an image with:

- Oracle Database 19c software installed
- listener configured
- a pre-created CDB (`ORCLCDB`) and PDB (`ORCLPDB1`)

Default DB password for SYS/SYSTEM/PDBADMIN is `oracle` during build.

## Notes

- The container image does not start the database automatically.
- This repo only automates image build and initial database creation.
- Use according to Oracle licensing terms.
