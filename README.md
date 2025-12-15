# Restaurant Management System

The swarn is a highend restaurant equiped with modern Agentic Automations.

## Getting Started

Update the `.env.local` with necessary variables.

## Docker Compose

Run `docker compose up` to start the containers
Used containers:

- postgres
- adminer

## Database Structure

The sql commands for creating tables are located in `db` directory.
Tables:

- customers (id, firstname, lastname, email, phonenumber, createdat)

## Seed Database

The file for seeding the tables are prefix with `seed`

- 5 unique customers
