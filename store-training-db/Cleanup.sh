#!/bin/bash


PG_HBA="/etc/postgresql/16/main/pg_hba.conf"
BACKUP="/etc/postgresql/16/main/pg_hba.conf.bak"
CLEAN="./cleanup"

for file in "$CLEAN"/*.sql ; do
    echo "executeing clean up sql files : $file " 

    sudo -u postgres psql -f "$file"

done
echo "DATABASE and USER is DROPed ! "

echo "Its ClEAN UP and REVERT the conf files..."

sudo cp "$BACKUP" "$PG_HBA"

sudo rm "$BACKUP"

sudo systemctl restart postgresql