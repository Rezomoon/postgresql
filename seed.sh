#!/bin/bash

DB_NAME="shopdb"


SEED_DIR="./sql"


for file in "$SEED_DIR"/insert.sql ; do
    echo "Running sql's files... :  $file   "
    sudo -u postgres psql -d "$DB_NAME" -f "$file"
done  

echo "All sql files executed..."