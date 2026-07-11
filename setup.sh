#!/bin/bash

DB_NAME="shopdb"
DB_USER="admin"
DB_PASS="admin"
PG_HBA="/etc/postgresql/16/main/pg_hba.conf"
BACKUP="/etc/postgresql/16/main/pg_hba.conf.bak"


./confs.sh
echo "confs.sh execute..."

echo "Restarting PostgreSQL..."

sudo systemctl restart postgresql

echo "Done"


echo "Now We Can Create New userName and DataBase with permissions to the created user "

echo "Start SetUping and Createing DataBase... " 


./permissions.sh
echo "permissions.sh execute..."

echo "Create Schema..."

./create.sh
echo "create.sh execute..."


echo " Add Data To the Tables : "


./seed.sh
echo "seed.sh execute..."


# psql -U $DB_USER -d $DB_NAME -f sql/insert.sql


echo " some sql's "