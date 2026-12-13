-- Training security-events database (SQLite)
CREATE TABLE users (username TEXT PRIMARY KEY, full_name TEXT, department TEXT);
INSERT INTO users VALUES
  ('jsmith','John Smith','Finance'),
  ('arahimov','Albert Rahimov','IT'),
  ('mpetrov','Maria Petrova','HR'),
  ('svp','Sergey Volkov','Management');
CREATE TABLE logins (id INTEGER PRIMARY KEY, username TEXT, src_ip TEXT, status TEXT, ts TEXT);
INSERT INTO logins (username,src_ip,status,ts) VALUES
  ('jsmith','10.0.0.5','success','2026-12-13 08:01'),
  ('jsmith','10.0.0.5','success','2026-12-13 08:15'),
  ('mpetrov','10.0.0.9','success','2026-12-13 08:20'),
  ('arahimov','10.0.0.7','success','2026-12-13 08:30'),
  ('jsmith','185.220.101.4','fail','2026-12-13 23:01'),
  ('mpetrov','185.220.101.4','fail','2026-12-13 23:02'),
  ('arahimov','185.220.101.4','fail','2026-12-13 23:02'),
  ('svp','185.220.101.4','fail','2026-12-13 23:03'),
  ('jsmith','185.220.101.4','fail','2026-12-13 23:03'),
  ('svp','185.220.101.4','success','2026-12-13 23:04'),
  ('mpetrov','10.0.0.9','success','2026-12-13 09:10');
