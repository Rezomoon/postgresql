#!/bin/bash


SETUP_PER="./permissions"
DB_NAME="shopdb"

for file in "$SETUP_PER"/*.sql ; do

    echo "Its Setuping permissions... $file  " 

    sudo -u postgres psql -f "$file"

done

echo "Permissions Set up Done ! " 