SELECT VERSION();
SHOW DATABASES;
USE trustbank;
SHOW TABLES;
DESCRIBE customers;
DESCRIBE transactions;
SELECT * FROM branches;
SELECT * FROM customers LIMIT 10;
SELECT * FROM accounts LIMIT 50;
SELECT * FROM transactions LIMIT 20;
SELECT DISTINCT channel
FROM transactions;
SELECT * FROM loans LIMIT 10;
SELECT COUNT(*) FROM transactions;
SELECT * FROM branches;