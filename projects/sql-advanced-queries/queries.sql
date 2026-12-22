-- SQL log analysis: subqueries and window functions
-- Dataset: logins(user, ip, ts, success) — auth log with a brute-force scenario

-- 1) Subquery with = : all rows of the IP with the most failed logins
--    Inner query returns ONE value (the worst IP); outer filters by it.
SELECT * FROM logins
WHERE ip = (
  SELECT ip FROM logins
  WHERE success = 0
  GROUP BY ip
  ORDER BY COUNT(*) DESC
  LIMIT 1
);

-- 2) Subquery with IN : all rows from ANY IP that had a failed login
--    Inner query returns a LIST of values; use IN (not =).
SELECT * FROM logins
WHERE ip IN (
  SELECT ip FROM logins WHERE success = 0
);

-- 3) Window function: keep every row, add total events per IP
--    GROUP BY collapses rows; a window function keeps them all.
SELECT user, ip, COUNT(*) OVER (PARTITION BY ip) AS ip_total
FROM logins;

-- 4) Window function: number each IP's events in time order (attack timeline)
--    Attacker IP: attempts 1-3 fail, attempt 4 succeeds => account compromised.
SELECT user, ip, ts,
       ROW_NUMBER() OVER (PARTITION BY ip ORDER BY ts) AS attempt_no
FROM logins;
