# Salon Appointment Scheduler

A Bash and PostgreSQL appointment scheduler for a salon. The program displays a list
of services, collects the customer's phone number and appointment time, creates a
customer when necessary, and stores the appointment in PostgreSQL.

This project is based on the freeCodeCamp **Salon Appointment Scheduler** exercise.

## Features

- Interactive command-line menu
- Five menu choices: four services and exit
- Customer lookup by phone number
- Automatic customer creation
- Appointment creation for existing or new customers
- PostgreSQL foreign-key relationships
- Input validation for an empty phone number, name, or appointment time
- SQL apostrophe escaping
- Automated freeCodeCamp tests

## Project structure

```text
.
|-- README.md
|-- salon.sh
|-- create_insert_data.sh
|-- schema.sql
|-- examples.txt
|-- .gitignore
`-- .freeCodeCamp/
    |-- setup.sh
    |-- test/
    |   |-- 1.1.test.js
    |   `-- utils.js
    |-- package.json
    `-- package-lock.json
```

### Main files

- `salon.sh`: interactive Bash entry point and appointment workflow.
- `create_insert_data.sh`: starts PostgreSQL, creates the database, and launches the
  salon script.
- `schema.sql`: creates the database, tables, constraints, and initial services.
- `examples.txt`: example interaction and expected output.
- `.freeCodeCamp/test/`: automated project tests.

## Architecture

The project follows a simple, small-shell application architecture:

1. `create_insert_data.sh` prepares the environment.
2. `schema.sql` initializes the PostgreSQL data model.
3. `salon.sh` presents the menu and reads user input.
4. The selected menu function identifies the service.
5. `SERVICE_SELECTION` finds or creates the customer.
6. The appointment is inserted into PostgreSQL.
7. A confirmation message is displayed and the program exits.

```text
User
  |
  v
create_insert_data.sh
  |
  v
schema.sql -> PostgreSQL
  |
  v
salon.sh -> menu and customer flow
  |
  v
appointments table
```

## Database design

### `customers`

| Column | Type | Constraint |
|---|---|---|
| `customer_id` | `SERIAL` | Primary key |
| `phone` | `VARCHAR(50)` | Unique and not null |
| `name` | `VARCHAR(50)` | Not null |

### `services`

| Column | Type | Constraint |
|---|---|---|
| `service_id` | `SERIAL` | Primary key |
| `name` | `VARCHAR(50)` | Not null |

### `appointments`

| Column | Type | Constraint |
|---|---|---|
| `appointment_id` | `SERIAL` | Primary key |
| `service_id` | `INTEGER` | Foreign key referencing `services.service_id` |
| `customer_id` | `INTEGER` | Foreign key referencing `customers.customer_id` |
| `time` | `VARCHAR(50)` | Not null |

The database is recreated by `schema.sql` on setup.

## Available services

1. Manicure
2. Pedicure
3. Soin du visage
4. Coiffure

## Prerequisites

- Linux environment
- Bash
- PostgreSQL 12 or compatible
- A `freecodecamp` PostgreSQL role
- Node.js and npm for the automated tests

## Installation

Clone the repository:

```bash
git clone https://github.com/abbas001900/salon-script-freecodecamp.git
cd salon-script-freecodecamp
```

Make the setup script executable if necessary:

```bash
chmod +x create_insert_data.sh salon.sh
```

Create the database and start the application:

```bash
./create_insert_data.sh
```

You can also initialize only the database:

```bash
sudo service postgresql start
psql -U freecodecamp -d postgres -f schema.sql
```

Then run the application:

```bash
./salon.sh
```

## Manual usage

1. Start the application.
2. Choose a service from `1` to `4`.
3. Enter the customer's phone number.
4. Enter the customer's name if the phone number is unknown.
5. Enter the appointment time.
6. Read the confirmation message.
7. Choose `5` to exit at the main menu.

Invalid menu choices display the menu again.

## Running tests

Install the test dependencies if needed:

```bash
cd .freeCodeCamp
npm install
```

Run the complete test suite:

```bash
npm run programmatic-test
```

The tests verify the database structure, script permissions, menu output, customer
creation, appointment creation, and confirmation messages.

## PostgreSQL connection

The application uses:

```text
Host: localhost
Database: salon
User: postgres
```

The setup SQL connects to PostgreSQL through the `freecodecamp` role. PostgreSQL
authentication and role configuration must permit both setup and application access.

## Git and GitHub

This repository should contain source files and SQL scripts, but not runtime
dependencies or test-generated logs.

After cloning or downloading the project, configure the GitHub remote:

```bash
git remote add origin https://github.com/abbas001900/salon-script-freecodecamp.git
git remote -v
git add .
git commit -m "Add salon appointment scheduler"
git branch -M main
git push -u origin main
```

If `origin` already exists:

```bash
git remote set-url origin https://github.com/abbas001900/salon-script-freecodecamp.git
```

## Notes

- `schema.sql` drops the existing `salon` database before recreating it.
- The project should not be used with production data as a setup script.
- Values from user input are escaped before they are included in SQL strings.
- PostgreSQL must be running before `salon.sh` is used.
