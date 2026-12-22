-- Create and populate the demo auth log
DROP TABLE IF EXISTS logins;
CREATE TABLE logins(user TEXT, ip TEXT, ts TEXT, success INTEGER);
INSERT INTO logins VALUES
('admin','185.220.101.4','23:01',0),
('admin','185.220.101.4','23:02',0),
('admin','185.220.101.4','23:03',0),
('svp','185.220.101.4','23:04',1),
('root','45.33.12.9','10:00',0),
('alice','192.168.1.5','09:00',1),
('bob','45.33.12.9','11:00',0);
