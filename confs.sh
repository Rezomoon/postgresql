#!/bin/bash


PG_HBA="/etc/postgresql/16/main/pg_hba.conf"
BACKUP="/etc/postgresql/16/main/pg_hba.conf.bak"

echo "Create Backup at $BACKUP"
sudo cp "$PG_HBA" "$BACKUP" 

echo "Writing new pg_hba.conf content..."
echo " Its user auth configs and settings..."

sudo tee "$PG_HBA" > /dev/null <<EOF

# -------------------------------
# Custom pg_hba.conf (Generated)
# -------------------------------
#
# Database administrative login by Unix domain socket
local   all             postgres                                peer

# TYPE  DATABASE        USER            ADDRESS                 METHOD

# "local" is for Unix domain socket connections only
local   all             all                                     md5
# IPv4 local connections:
host    all             all             127.0.0.1/32            scram-sha-256
# IPv6 local connections:
host    all             all             ::1/128                 scram-sha-256
# Allow replication connections from localhost, by a user with the
# replication privilege.
local   replication     all                                     peer
host    replication     all             127.0.0.1/32            scram-sha-256
host    replication     all             ::1/128                 scram-sha-256

EOF