# SQL for Log Analysis: Brute-Force Investigation

Training mini-project: analyzing login events with SQL, the way a SOC / monitoring analyst does.
SQLite database with two related tables: logins (login events) and users (employees).

## What it demonstrates
- SELECT / WHERE: selection and filtering
- GROUP BY + COUNT(*): aggregation (who is "loud")
- JOIN: joining two tables on a shared column
- Same logic as Splunk: WHERE = filter, GROUP BY = stats count by

## Investigation (see queries.sql)
1. WHERE: all fails come from 185.220.101.4 at night against several users -> looks like brute force.
2. GROUP BY: count per IP, 185.220.101.4 = 6 events, clearly stands out.
3. JOIN + WHERE: successful login from that IP + department -> account svp.

## Conclusion
Account svp (Sergey Volkov, Management) is compromised: after a brute-force burst of fails from
185.220.101.4, a SUCCESSFUL login came from the same address at 23:04.
Recommendations: block the IP, reset svp password, review their sessions.

## How to reproduce
    sqlite3 security.db < setup.sql
    sqlite3 -header -column security.db < queries.sql
