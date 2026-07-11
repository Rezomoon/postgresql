#!/bin/bash

CREATE_TABLE="./schema"
DB_NAME="shopdb"
for file in "$CREATE_TABLE"/*.sql ; do
    echo "Its Createing tables :... $file"
    sudo -u postgres psql -d "$DB_NAME" -f "$file"
done

echo "Schema is Created !"