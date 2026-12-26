# Online-Bookstore-SQL-Analysis


A SQL analysis of an online bookstore using three related tables: books, customers and orders. It answers **20 business questions** on sales, revenue, customers and inventory.

## Business problem

A bookstore has its catalogue, customers and orders in separate CSV files. It needs to know what sells, who buys, how much revenue comes in and which books are running short.

**Tools:** MySQL, SQL.
**Workflow:** CSV files → create tables → load data → query → findings.

## Database

| Table | Rows | Columns |
|---|---|---|
| Books | 500 | Book_ID, Title, Author, Genre, Published_Year, Price, Stock |
| Customers | 500 | Customer_ID, Name, Email, Phone, City, Country |
| Orders | 500 | Order_ID, Customer_ID, Book_ID, Order_Date, Quantity, Total_Amount |

```mermaid
erDiagram
    Customers ||--o{ Orders : places
    Books ||--o{ Orders : "appears in"
```

Orders run from 9 December 2022 to 7 December 2024.

## SQL concepts used

DDL, primary and foreign keys, `LOAD DATA`, `STR_TO_DATE`, `WHERE`, `BETWEEN`, `ORDER BY`, `LIMIT`, `DISTINCT`, `SUM`, `AVG`, `COUNT`, `GROUP BY`, `HAVING`, `JOIN`, `LEFT JOIN`, `COALESCE`.

## Basic questions

| # | Question | How | Result |
|---|---|---|---|
| 1 | Books in the Fiction genre | WHERE | 60 books |
| 2 | Books published after 1950 | WHERE | 292 books |
| 3 | Customers from Canada | WHERE | 3 customers |
| 4 | Orders in November 2023 | BETWEEN | 25 orders |
| 5 | Total stock | SUM | 25,056 copies |
| 6 | Most expensive book | ORDER BY, LIMIT | Proactive system-worthy orchestration, $49.98 |
| 7 | Orders with quantity above 1 | WHERE | 438 orders |
| 8 | Orders above $20 | WHERE | 473 orders |
| 9 | Available genres | DISTINCT | 7 genres |
| 10 | Book with the lowest stock | ORDER BY, LIMIT | 5 books are tied at 0 |
| 11 | Total revenue | SUM | $75,628.66 |

## Advanced questions

| # | Question | How | Result |
|---|---|---|---|
| 1 | Books sold per genre | JOIN, SUM, GROUP BY | Mystery leads with 504; Fiction is lowest with 225 |
| 2 | Average Fantasy book price | AVG | $25.98 |
| 3 | Customers with 2 or more orders | GROUP BY, HAVING | 139 customers |
| 4 | Most frequently ordered book | COUNT, ORDER BY | 7 books are tied at 4 orders each |
| 5 | Top 3 expensive Fantasy books | ORDER BY, LIMIT | $49.90, $49.23, $48.97 |
| 6 | Quantity sold per author | JOIN, SUM | Patrick Contreras leads with 28 |
| 7 | Cities with an order above $30 | JOIN, DISTINCT | 283 cities |
| 8 | Highest-spending customer | SUM, ORDER BY | Kim Turner, $1,398.90 |
| 9 | Stock left after all orders | LEFT JOIN, COALESCE | 30 books have more ordered than in stock |

## Key insights

- Mystery sells the most copies, so it is a priority for stocking.
- 139 of the 307 customers who ordered have ordered more than once.
- 30 books show demand above current stock. If `Stock` is the level before these orders, they need restocking.

## How to run

1. Clone this repository and open a terminal in its folder.
2. Allow file loading once, from MySQL: `SET GLOBAL local_infile = 1;`
3. Run: `mysql --local-infile=1 -u root -p < OnlineBookstore.sql`

In MySQL Workbench, enable local file loading for the connection and use full file paths in the `LOAD DATA` lines.

## Files

```
├── OnlineBookstore.sql
├── data/
│   ├── Books.csv
│   ├── Customers.csv
│   └── Orders.csv
└── README.md
```
