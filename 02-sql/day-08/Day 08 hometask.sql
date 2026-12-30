-- all branches in the database

SELECT DISTINCT branch FROM branches;

--  only customer ID, first name and city

SELECT customers.customer_id , first_name, city FROM customers;

-- all customers from Coimbator

SELECT * FROM customers WHERE city = "Coimbatore";

-- all active accounts

SELECT * FROM accounts WHERE status = "active";

-- all Fixed Deposit accounts

SELECT * FROM accounts WHERE account_type = "Fd";

-- accounts with a balance above 1,00,000

SELECT * FROM accounts WHERE current_balance > 100000;

-- five highest account balances

SELECT * FROM accounts ORDER BY current_balance DESC LIMIT 5;

-- customers whose phone number is missing

SELECT * FROM customers WHERE phone is null;

-- unique account types

SELECT DISTINCT account_type FROM accounts;

--  debit transactions above 5,000
SELECT * FROM transactions WHERE txn_type = "Debit" AND amount > 5000;