#!/bin/bash

set -e

# Start PostgreSQL before creating the database.
sudo service postgresql start

# Make sure the interactive script can be run directly.
chmod +x salon.sh

# Create the salon database and tables from the SQL file.
psql --username=freecodecamp --dbname=postgres -f schema.sql
echo -e "\nTables created"