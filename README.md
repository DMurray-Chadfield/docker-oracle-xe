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

This produces an image with:

- Oracle Database 19c software installed
- environment configured for `oracle` user shell access

## Notes

- The container image does not start the database automatically.
- Runtime database setup (SID, PDB, listener, ports) is intentionally left to the runtime entrypoint/startup logic.
- Use according to Oracle licensing terms.
