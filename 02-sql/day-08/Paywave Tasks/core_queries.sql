USE paywave;

SHOW TABLES;

SELECT COUNT(*) as merchants_count FROM merchants;

SELECT COUNT(*) as campaigns_count FROM campaigns;

SELECT COUNT(*) as users_count FROM users;

SELECT COUNT(*) as transaction_count FROM transactions;

SELECT COUNT(*) as refund_count FROM refunds;

-- WHERE – 4 Queries

-- Q1: Find successful transactions
SELECT *
FROM transactions
WHERE status = 'Success';


-- Q2: Find transactions within an amount range
SELECT *
FROM transactions
WHERE amount BETWEEN 1000 AND 10000;



-- Q3: Find transactions from selected bank partners
SELECT *
FROM transactions
WHERE bank_partner IN ('HDFC', 'ICICI');



-- Q4: Find users whose names start with A
SELECT *
FROM users
WHERE full_name LIKE 'A%';

-- ORDER BY + LIMIT


-- Q5: Find top 10 largest transactions
SELECT txn_id, user_id, amount
FROM transactions
ORDER BY amount DESC
LIMIT 10;

-- Q6: Find 10 recently onboarded merchants
SELECT merchant_id, merchant_name, onboarded_on
FROM merchants
ORDER BY onboarded_on DESC
LIMIT 10;

-- Q7: Find unique merchant categories
SELECT DISTINCT category
FROM merchants;

-- Q8: Find unique bank partners
SELECT DISTINCT bank_partner
FROM transactions;

-- Q9: Classify transactions by ticket size
SELECT
    txn_id,
    amount,
    CASE
        WHEN amount < 1000 THEN 'Low'
        WHEN amount BETWEEN 1000 AND 5000 THEN 'Medium'
        ELSE 'High'
    END AS ticket_size
FROM transactions;

-- Q10: Find transactions made in January 2025
SELECT *
FROM transactions
WHERE MONTH(txn_time) = 1
AND YEAR(txn_time) = 2025;

-- 