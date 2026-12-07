# SQL Business Questions – Querying a Sales Database

**Module:** Data Analytics, Module 4
**Tools used:** SQL (SQLite)

## What I did
I created a small sales database with two tables, `customers` (10 rows) and `orders` (20 rows). Then I wrote SQL queries to answer five business questions.

| # | Business question | SQL idea used |
|---|---|---|
| 1 | Which orders are worth more than 700 INR? | `SELECT`, `WHERE` |
| 2 | How many orders and how much revenue per product? | `GROUP BY`, `COUNT`, `SUM`, `AVG` |
| 3 | Which customer placed each order? | `JOIN` |
| 4 | Who are the top 3 customers by spend? | `JOIN`, `ORDER BY`, `LIMIT` |
| 5 | Which customers spent more than the average customer? | CTE (`WITH`) |

## Main findings
- Backpack brings the most revenue (5,593 INR from 5 orders).
- Top customer is Mary Johnson (2,648 INR), then Priya Nair and John Smith.
- 4 of 10 customers spent more than the average customer (about 1,247 INR).

## What I learned
- `WHERE` filters rows, and `GROUP BY` turns many rows into one summary row per group.
- `JOIN` connects tables using a shared key such as `customer_id`.
- `ORDER BY ... DESC` with `LIMIT` gives a quick top-N list.
- A CTE with `WITH` gives a step a name, so a long query becomes easier to read.

## Files
| File | What it is |
|---|---|
| `schema.sql` | Creates the tables and inserts the sample data |
| `queries.sql` | The 5 queries with comments |
| `results.txt` | Output of each query |
| `sales.db` | Ready-to-open SQLite database |
| `screenshots/` | Proof images of each query and result |

## How to run
```
sqlite3 sales.db < queries.sql
```
Or open `sales.db` in DB Browser for SQLite and paste the queries.

## Screenshots
![Q1](screenshots/01_select_where.png)
![Q2](screenshots/02_group_by.png)
![Q3](screenshots/03_join.png)
![Q4](screenshots/04_order_by_limit.png)
![Q5](screenshots/05_cte.png)
