#!/bin/bash

# Define the database name and user
DB_NAME="space_missions"
DB_USER="postgres"
export PGPASSWORD="postgres"
export PGHOST="localhost"

echo "======================================"
echo " Testing Space Missions Project (Errors Only)"
echo "======================================"

# 0. Create database if it doesn't exist
echo "[0/7] Creating database if it doesn't exist..."
psql -q -U $DB_USER -d postgres -tc "SELECT 1 FROM pg_database WHERE datname = 'space_missions'" | grep -q 1 || psql -q -U $DB_USER -d postgres -c "CREATE DATABASE space_missions" > /dev/null

# 1. Drop existing schema (if any)
echo "[1/7] Dropping existing schema (if any)..."
psql -q -U $DB_USER -d $DB_NAME -f sql/schema/drop_schema.sql > /dev/null

# 2. Create schema
echo "[2/7] Creating schema..."
psql -q -U $DB_USER -d $DB_NAME -f sql/schema/create_schema.sql > /dev/null

# 3. Insert test data
echo "[3/7] Inserting test data..."
psql -q -U $DB_USER -d $DB_NAME -f sql/data/test_data.sql > /dev/null

# 4. Load procedures
echo "[4/7] Loading procedures..."
psql -q -U $DB_USER -d $DB_NAME -f sql/procedures/auto_add_scientists.sql > /dev/null
psql -q -U $DB_USER -d $DB_NAME -f sql/procedures/auto_add_tourists.sql > /dev/null

# 5. Execute assignment scripts
echo "[5/7] Executing assignment scripts..."
psql -q -U $DB_USER -d $DB_NAME -f sql/scripts/run_auto_add_scientists.sql > /dev/null
psql -q -U $DB_USER -d $DB_NAME -f sql/scripts/run_auto_add_tourists.sql > /dev/null

# 6. Run queries (Read-only)
echo "[6/7] Running analytical and standard queries..."
psql -q -U $DB_USER -d $DB_NAME -f sql/queries/simple_queries.sql > /dev/null
psql -q -U $DB_USER -d $DB_NAME -f sql/queries/analyze_mission_income.sql > /dev/null
psql -q -U $DB_USER -d $DB_NAME -f sql/queries/analytical_queries.sql > /dev/null
psql -q -U $DB_USER -d $DB_NAME -f sql/queries/passengers_on_mission.sql > /dev/null

# 7. Run data operations (Modifies data)
echo "[7/7] Running data operations (INSERT/UPDATE/DELETE)..."
psql -q -U $DB_USER -d $DB_NAME -f sql/queries/data_operations.sql > /dev/null

echo "======================================"
echo " Tests completed."
echo "======================================"
