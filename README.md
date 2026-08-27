# Space Missions Database (PostgreSQL)

![Database Diagram](docs/graph.png)

This repository contains a PostgreSQL database project for managing space missions. It handles the allocation of
scientists and tourists to space missions, calculates mission profitability, and enforces complex business rules based
on passenger waitlists and country conflicts.

## Project Structure

- `docs/` - Documentation and requirements.
- `sql/schema/` - Schema creation and teardown scripts.
- `sql/data/` - Test data scripts.
- `sql/procedures/` - PL/pgSQL procedures (e.g., auto-assigning passengers).
- `sql/queries/` - Analytical and standard queries.

## Key Features

- **Passenger Allocation**: Automates assigning scientists and tourists from a waitlist to a spaceship, respecting
  payload limits and passenger seat limits.
- **Conflict Management**: Prevents passengers from conflicting countries from boarding a mission executed by an enemy
  state.
- **Financial Analytics**: Analyzes mission income, accounting for subsidies, costs, and tourist ticket revenues.

## Advanced SQL Features Used

- **Window Functions**: Leverages advanced window functions (e.g., `SUM() OVER (...)` and `COUNT() OVER (...)`) to
  calculate running totals for payload and passenger capacities. This elegantly enforces complex queue rules (like "no
  queue skipping") using purely set-based operations, entirely avoiding the need for slow procedural loops (cursors).
- **Common Table Expressions (CTEs)**: Extensively uses `WITH` clauses to break down complex analytical queries and
  procedural logic into readable, maintainable steps.
- **Advanced Joins and Constraints**: Implements robust schema constraints, including undirected edge handling for
  country conflicts, and complex joins to resolve relational dependencies.

## Business Domain & Assumptions

- **Spaceship Constraints**: Spaceships have strict limits on passenger seats (shared by tourists and scientists) and
  payload capacity (in kilograms).
- **Scientists and Equipment**: Scientists require specific research equipment based on their specialization. Equipment
  mass counts towards the spaceship's payload limit and is never shared between scientists (e.g., two astronomers
  require two telescopes).
- **Waitlist & Assignment Priorities**: Passengers are automatically assigned to missions from a waitlist. Priority is
  given first to passengers whose nationality (or university's country, for scientists) matches the country executing
  the mission, and then by waitlist entry date. There is no "queue skipping"—if a scientist's equipment exceeds the
  remaining payload, they and everyone behind them wait.
- **Conflict Prevention**: Passengers from countries in a bilateral conflict with the mission's executing country are
  strictly prohibited from boarding.
- **Financial Model**: Tourists pay a ticket price (`revenue_per_tourist`), while scientists fly for free. Overall
  mission profitability is calculated as: `subsidy + (tourists * revenue_per_tourist) - cost`.

## Limitations & Concurrency

- **Transaction Locking**: In a high-concurrency production environment, the `auto_add_scientists` and
  `auto_add_tourists` assignment procedures would need transaction locking (e.g., `SELECT ... FOR UPDATE` or table
  locks) to prevent race conditions that could lead to overbooking if multiple transactions attempt to process the
  waitlist for the same mission simultaneously. Currently, the scripts are designed for sequential execution.

## Usage Instructions

Follow these steps to set up and use the database locally. Alternatively, you can run the included test script to
automate this entire process:

```bash
bash test_all_queries.sh
```

*(Note: The `test_all_queries.sh` script assumes a local PostgreSQL instance running with the user `postgres` and password `postgres`. If your setup differs, please edit the variables at the top of the script.)*

### 1. Prerequisites

- Install [PostgreSQL](https://www.postgresql.org/download/) (version 12+ recommended).
- Have a database client available (such as `psql`, pgAdmin, or DBeaver).

### 2. Setup the Database

Connect to your PostgreSQL server and create a new database:

```sql
CREATE
DATABASE space_missions;
```

Connect to the new `space_missions` database before running the scripts.

### 3. Initialize the Schema, Data & Procedures

Run the SQL scripts in the following order:

1. **Create the schema:**
   ```bash
   psql -U postgres -d space_missions -f sql/schema/create_schema.sql
   ```
2. **Insert the test data:**
   ```bash
   psql -U postgres -d space_missions -f sql/data/test_data.sql
   ```
3. **Load the procedures:**
   ```bash
   psql -U postgres -d space_missions -f sql/procedures/auto_add_scientists.sql
   psql -U postgres -d space_missions -f sql/procedures/auto_add_tourists.sql
   ```

### 4. Running Assignment Scripts and Queries

Once the database is populated and procedures are loaded, you can execute them:

- **Auto-assign passengers**: Run the scripts in `sql/scripts/` to automatically allocate scientists and tourists from
  the waitlists to available missions based on priority and country conflicts.
  ```bash
  psql -U postgres -d space_missions -f sql/scripts/run_auto_add_scientists.sql
  psql -U postgres -d space_missions -f sql/scripts/run_auto_add_tourists.sql
  ```
- **Run Analytics**: Execute files in `sql/queries/` to view standard reports (e.g., `passengers_on_mission.sql`) or run
  `sql/queries/analyze_mission_income.sql` to calculate net mission income.

### 5. Teardown

If you want to reset the database and drop all tables, run the teardown script:

```bash
psql -U postgres -d space_missions -f sql/schema/drop_schema.sql
```
