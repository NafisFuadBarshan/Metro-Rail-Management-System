# Metro Rail Management System

A relational database for managing the day-to-day operations of a metropolitan rail network: stations, trains, routes, schedules, ticketing, passengers, passes and passenger feedback.

The data is modelled on Dhaka's MRT Line-6 (Uttara North → Motijheel), which opened on 29 December 2022.

> Course project for **CSE 212 – Database Management System**.

## Team

| Name | Registration No. |
| --- | --- |
| Nafis Fuad Barshan | 21201166 |
| Md Kayes Ahammed Biplob | 22101151 |
| Anika Nawer Nabila | 22101152 |
| Abdullah Al-Mamun | 22101158 |
| Md. Sarjil Hasan | 22101168 |

## Repository contents

| File | Description |
| --- | --- |
| `MRT.sql` | Database creation script: tables, sample data and example queries |
| `Metro_Rail-Management-System.pdf` | Project report (19 pages): description, entity list, relationships, ER diagram, schema diagram, SQL code |
| `README.md` | This file |

## Database design

The database is named `METRORAIL` and has 11 tables.

| Table | Purpose | Key columns |
| --- | --- | --- |
| `Station` | Stations on the line | `Station_Id` (PK), `Station_Name`, `location`, `Platform_Number` |
| `Route` | Named routes between two stations | `Route_Id` (PK), `Starting_Route_Station` (FK), `Ending_Route_Station` (FK) |
| `Train` | Train fleet | `Train_Id` (PK), `Train_Name`, `type`, `Capacity` |
| `Train_Sceduler` | Train arrival/departure stations and times | `Schedule_ID` (PK), `Train_Id` (FK), `Arrival_Id` (FK), `Departure_Id` (FK) |
| `Train_Routes` | Links trains to routes (many-to-many) | (`Train_Id`, `Route_ID`) composite PK |
| `Schedule` | Train services at a station | `Schedule_ID` (PK), `Train_ID` (FK), `Station_ID` (FK) |
| `Tickets` | Tickets sold per schedule | `Ticket_ID` (PK), `Schedule_ID` (FK), `Seat_No`, `Fare` |
| `Passenger` | Registered passengers | `Passenger_ID` (PK), `Name`, `Email`, `address`, `phn_no` |
| `Passenger_Tickets` | Links passengers to tickets | (`Passenger_ID`, `Ticket_ID`) composite PK |
| `Passenger_Feedback` | Passenger ratings and comments | `Feedback_Id`, `passenger_ID` (FK) |
| `Passes` | Travel passes (e.g. student passes) | `Pass_ID`, `Pass_Type`, `Price`, `User_ID` (FK) |

### Main relationships

- One train → many schedules; one station → many schedules
- One schedule → many tickets
- One passenger → many tickets (via `Passenger_Tickets`), many passes, many feedback entries
- Trains ↔ routes is many-to-many (via `Train_Routes`)

The ER diagram and schema diagram are in the PDF report.

## Sample data

`MRT.sql` loads:

- 16 stations, from Uttara North to Motijheel
- 48 trains (shuttle and local types, capacity 350–550)
- 10 routes and 10 train-route assignments
- 16 schedules, 16 tickets, 16 passengers, 16 passes and 16 feedback entries

## Getting started

The script is written in **T-SQL**, so it runs on **Microsoft SQL Server** (for example with SQL Server Management Studio or Azure Data Studio). It uses `GO` batch separators and `[dbo]` schema names, so it will not run unchanged on MySQL.

1. Open `MRT.sql` in SQL Server Management Studio or Azure Data Studio.
2. Run the whole script. It creates the `METRORAIL` database, builds the tables, inserts the sample data and runs the example queries.

## Example queries

The end of `MRT.sql` includes:

```sql
-- All train names with capacity
SELECT Train_Name, Capacity FROM Train;

-- Stations in Mirpur
SELECT * FROM Station WHERE location = 'Mirpur,Dhaka';

-- Total number of tickets sold
SELECT COUNT(*) AS total_tickets_sold FROM Tickets;

-- Schedule for a specific train
SELECT * FROM Schedule WHERE Train_ID = 101;

-- Total fare collected for a schedule
SELECT SUM(Fare) AS Total_Fare_Collection FROM Tickets WHERE Schedule_ID = 1;
```

## Known issues

- **Platform:** the original one-line README said MySQL, but the SQL is for SQL Server.
- **Naming:** the table `Train_Sceduler` is misspelled, and the PDF calls it `Train_Schedule`.
- **Schedule columns:** in `Schedule`, `Arrival_ID` and `departure_ID` hold times as `varchar`, but their names suggest IDs.
- **Dates and times:** all dates and times are stored as `varchar`, not `DATE`/`TIME`.
- **Bad data values:** one departure time is `'11400'` and the feedback dates are written `'01.01,2024'`.
- **Mismatched tickets:** `Passenger_Tickets` links passenger IDs to tickets with a different passenger name (for example ticket 1 is for "Mamun" but is linked to passenger 201, "Kayes").
- **Missing keys:** `Passes` and `Passenger_Feedback` have no primary key, and `Pass_ID` values repeat.
- **Redundant data:** `Tickets.Passenger_Name` duplicates information in `Passenger`.

## Possible improvements

- Switch date and time columns to proper types and add primary keys to `Passes` and `Passenger_Feedback`.
- Merge or clearly separate `Schedule` and `Train_Sceduler`.
- Add more example queries, such as joins across tickets, schedules and stations.
- Port the script to MySQL, or update the project description to say SQL Server.
