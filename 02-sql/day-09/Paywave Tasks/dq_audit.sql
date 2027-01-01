USE paywave;
-- Q1: Find failed transactions with cashback

SELECT
    txn_id,
    user_id,
    amount,
    status,
    cashback
FROM transactions
WHERE status = 'Failed'
AND cashback > 0;

SELECT COUNT(*) AS failed_cashback_count
FROM transactions
WHERE status = 'Failed'
AND cashback > 0;

-- Q2(a): Find users with NULL city

SELECT
    user_id,
    full_name,
    city
FROM users
WHERE city IS NULL;

SELECT COUNT(*) AS null_city_count
FROM users
WHERE city IS NULL;

-- Q2(b): Check city names and their counts

SELECT
    city,
    COUNT(*) AS total_users
FROM users
GROUP BY city
ORDER BY total_users DESC;

-- Q3: Check merchant category names and counts

SELECT
    category,
    COUNT(*) AS total_merchants
FROM merchants
GROUP BY category
ORDER BY total_merchants DESC;

-- Q4: Identify duplicate-posting candidates

SELECT
    user_id,
    merchant_id,
    amount,
    DATE(txn_time) AS transaction_date,
    COUNT(*) AS duplicate_count
FROM transactions
GROUP BY
    user_id,
    merchant_id,
    amount,
    DATE(txn_time)
HAVING COUNT(*) > 1
ORDER BY duplicate_count DESC;

-- Count duplicate candidate groups

SELECT COUNT(*) AS duplicate_candidate_groups
FROM (
    SELECT
        user_id,
        merchant_id,
        amount,
        DATE(txn_time)
    FROM transactions
    GROUP BY
        user_id,
        merchant_id,
        amount,
        DATE(txn_time)
    HAVING COUNT(*) > 1
) AS duplicate_groups;

-- Q5(a): List all unique merchant categories

SELECT DISTINCT category
FROM merchants
ORDER BY category;

