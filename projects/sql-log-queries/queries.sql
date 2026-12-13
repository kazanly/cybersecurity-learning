-- Hunt 1 (WHERE): all failed logins
SELECT * FROM logins WHERE status = 'fail';

-- Hunt 2 (GROUP BY + COUNT): events per source IP, find the loud one
SELECT src_ip, COUNT(*) FROM logins GROUP BY src_ip;

-- Hunt 3 (JOIN + WHERE): compromise, success from the bad IP + department
SELECT logins.ts, logins.username, users.department, logins.src_ip, logins.status
FROM logins
JOIN users ON logins.username = users.username
WHERE logins.status = 'success' AND logins.src_ip = '185.220.101.4';
