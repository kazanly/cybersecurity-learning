# SQL advanced queries — subqueries & window functions

Log analysis on a small auth-log dataset using **subqueries** and **window
functions** (SQLite).

## Dataset
`logins(user, ip, ts, success)` — login attempts. IP `185.220.101.4`
brute-forces `admin` and finally breaks into `svp`.

## Setup
    sqlite3 security.db < setup.sql

## Subqueries
A subquery is a `SELECT` inside another query; the inner query runs first and
its result feeds the outer query.
- `= (...)` — inner query returns **one** value (the single worst attacker IP).
- `IN (...)` — inner query returns a **list** (every suspicious IP at once).

## Window functions
Unlike `GROUP BY` (which collapses rows into one per group), a window function
keeps **all** rows and adds a computed column.
- `COUNT(*) OVER (PARTITION BY ip)` — total events per IP, on every row.
- `ROW_NUMBER() OVER (PARTITION BY ip ORDER BY ts)` — numbers each IP's events
  in time order, reconstructing the attack timeline.

## Takeaway
Subqueries and window functions turn a raw auth log into an incident story —
who the worst source is, which accounts fell, and in what order — in one query.
