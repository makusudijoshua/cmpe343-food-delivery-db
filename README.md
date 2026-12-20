# Online Food Delivery Platform — Database

A PostgreSQL database for an online food delivery platform: customers order from restaurants, drivers deliver to the customer's chosen address, and each order is paid and can be reviewed.

## ER diagram

![ER diagram](erd.png)

## Tables

| Table | Description |
|---|---|
| customers | People who order on the platform |
| addresses | Delivery addresses; a customer can have several |
| restaurants | Partner restaurants, with city and opening hours |
| menu_items | Dishes and drinks offered by each restaurant |
| drivers | Delivery drivers and their vehicle type |
| orders | One order from one customer to one restaurant |
| order_items | Lines of an order (junction table orders ↔ menu_items) |
| payments | One payment per order |
| reviews | At most one review per delivered order |

## Files

| File | Contents |
|---|---|
| [01_ddl.sql](01_ddl.sql) | CREATE TABLE statements with all keys and constraints |
| [02_dml_inserts.sql](02_dml_inserts.sql) | Sample data for all 9 tables |
| [03_queries.sql](03_queries.sql) | 15 analytical queries |
| [04_dml_updates_deletes.sql](04_dml_updates_deletes.sql) | UPDATE and DELETE statements |

## How to run

1. Run `01_ddl.sql` to create the tables.
2. Run `02_dml_inserts.sql` to insert the sample data. It starts with `TRUNCATE … RESTART IDENTITY`, so it can be re-run.
3. Run the queries in `03_queries.sql` one at a time.
4. Run `04_dml_updates_deletes.sql` to apply the updates and deletes.

## Queries

| No. | Question |
|---|---|
| Q1 | Active restaurants with their city and opening hours |
| Q2 | Customer full names and email domains |
| Q3 | Number of orders per status |
| Q4 | Menu statistics per restaurant |
| Q5 | Total amount of each order |
| Q6 | Revenue per restaurant from delivered orders |
| Q7 | Revenue and number of orders per month |
| Q8 | Average delivery time per driver |
| Q9 | Busiest hours of the day |
| Q10 | Average rating per restaurant (at least 2 reviews) |
| Q11 | Customers who have never ordered |
| Q12 | Completed deliveries per driver, including zero |
| Q13 | Menu items priced above the average |
| Q14 | Top 3 best-selling dishes |
| Q15 | Customer value and days since last order |
