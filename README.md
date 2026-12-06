# Music Store Sales Report (SQL)

This is a small SQL project. I wrote 10 queries on a music store database to find out what sells the most, where, and to whom.

## Data

I used the Chinook sample database. It is a made up music store with 11 tables, 412 invoices (2021 to 2025), 59 customers and 3,503 tracks. The data is not real, but it is built to look like a real store.

Source: https://github.com/lerocha/chinook-database (MIT license, copy in `chinook_LICENSE.md`)

## Questions and answers

**1. How much did the store sell in total?**
412 invoices, $2,328.60 in total sales, and about $5.65 per invoice.
Query: `01_total_sales.sql`

**2. Which countries bring in the most money?**
The USA is first with $523.06 (about 22% of all sales). Then Canada ($303.96), France ($195.10), Brazil ($190.10) and Germany ($156.48).
Query: `02_sales_by_country.sql`

**3. Are sales growing each year?**
Not really. Each year is between $450 and $482. 2025 is a little lower, and it has 80 invoices instead of 83.
Query: `03_sales_by_year.sql`

**4. Which genres sell the most?**
Rock is first with $826.65, which is more than a third of all sales. Latin ($382.14) and Metal ($261.36) are next.
Query: `04_top_genres.sql`

**5. Which artists sell the most?**
Iron Maiden ($138.60), U2 ($105.93), Metallica ($90.09) and Led Zeppelin ($86.13). The TV show Lost is also in the top 5 ($81.59).
Query: `05_top_artists.sql`

**6. Who are the best customers?**
Helena Holý from the Czech Republic spent the most ($49.62). The top 10 customers all spent between $42 and $50.
Query: `06_top_customers.sql`

**7. Which customers spent more than the average customer?**
22 of the 59 customers.
Query: `07_customers_above_average.sql`

**8. Which sales rep sold the most?**
Jane Peacock with $833.04 from 21 customers. Margaret Park has $775.40 and Steve Johnson has $720.16.
Query: `08_sales_by_sales_rep.sql`

**9. Which genres have the most tracks?**
Rock has 1,297 tracks, then Latin (579) and Metal (374).
Query: `09_tracks_per_genre.sql`

**10. How many tracks were never sold?**
1,519 of the 3,503 tracks (about 43%) were never bought.
Query: `10_tracks_never_sold.sql`

## SQL used

SELECT, WHERE, GROUP BY, ORDER BY, LIMIT, JOIN, LEFT JOIN, COUNT, SUM, AVG, ROUND, STRFTIME, a subquery and a CTE (WITH).

## Files

- `chinook.db`: the database
- `queries/`: the 10 SQL files, one for each question

## How to run

Option 1: use the free program DB Browser for SQLite. Open `chinook.db`, go to the Execute SQL tab and paste a query.

Option 2: use the command line.

```
sqlite3 -header -column chinook.db < queries/02_sales_by_country.sql
```
