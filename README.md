# Volunteer Shift-Swap Board

## Project Overview
The Volunteer Shift-Swap Board is an Oracle SQL database project designed to simplify volunteer scheduling and shift management for organizations. It allows organizations to manage events, assign volunteers to shifts, handle shift-swap requests, record coordinator approvals, and track completed shifts.

## Features
- Store volunteer and coordinator information.
- Create events and organize shifts.
- Assign volunteers to available shifts.
- Submit and manage shift-swap requests.
- Record swap approvals and rejections.
- Track completed and incomplete shifts.
- Generate useful reports using SQL queries.

## Database Structure
The project consists of eight related tables:

1. `VOLUNTEER` – Stores volunteer information.
2. `EVENT` – Stores event details.
3. `COORDINATOR` – Stores coordinator information.
4. `SHIFT` – Stores event shift schedules.
5. `ASSIGNMENT` – Connects volunteers with shifts.
6. `SWAP_REQUEST` – Stores shift-swap requests.
7. `SWAP_APPROVAL` – Records approval decisions.
8. `SHIFT_FULFILLMENT` – Tracks shift completion.

## Technologies Used
- Oracle Database
- Oracle SQL / SQL*Plus

## SQL Concepts Demonstrated
- Table creation and constraints
- Primary and foreign keys
- INSERT, SELECT, UPDATE, and DELETE
- JOIN operations
- Aggregate functions and GROUP BY
- Subqueries
- Data integrity and relational database design

## How to Run
1. Open Oracle SQL*Plus or another Oracle SQL environment.
2. Connect to your Oracle database.
3. Execute the SQL script in the correct order.
4. Run the provided queries to explore and manage the database.

## Purpose
This project demonstrates how a relational database can solve a real-life volunteer scheduling problem by organizing information, managing shift exchanges, and tracking volunteer participation.
