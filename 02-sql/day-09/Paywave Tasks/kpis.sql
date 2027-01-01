USE paywave;

-- Q1: Transaction status mix with count and percentage

SELECT
    status,
    COUNT(*) AS total_transactions,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM transactions),
        2
    ) AS percentage
FROM transactions
GROUP BY status
ORDER BY total_transactions DESC;

-- Q2: GMV, successful payments and average ticket by transaction type

SELECT
    txn_type,
    SUM(amount) AS total_gmv,
    COUNT(*) AS successful_payments,
    ROUND(AVG(amount), 2) AS average_ticket
FROM transactions
WHERE status = 'Success'
GROUP BY txn_type
ORDER BY total_gmv DESC;

-- Q3: Monthly GMV and Monthly Active Users for 2025

SELECT
    MONTH(txn_time) AS month_number,
    MONTHNAME(txn_time) AS month_name,
    SUM(amount) AS monthly_gmv,
    COUNT(DISTINCT user_id) AS monthly_active_users
FROM transactions
WHERE status = 'Success'
AND YEAR(txn_time) = 2025
GROUP BY
    MONTH(txn_time),
    MONTHNAME(txn_time)
ORDER BY month_number;

-- Q4: Calculate GMV by standardized merchant category

SELECT
    CASE
        WHEN m.category IN ('Food', 'food', 'FOOD')
            THEN 'Food'
        WHEN m.category IN ('Grocery', 'groceries')
            THEN 'Grocery'
        ELSE 'Other'
    END AS standard_category,

    SUM(t.amount) AS total_gmv

FROM transactions t

JOIN merchants m
    ON t.merchant_id = m.merchant_id

WHERE t.status = 'Success'

GROUP BY standard_category

ORDER BY total_gmv DESC;

-- Q5(a): Count users by KYC level and device OS

SELECT
    kyc_level,
    device_os,
    COUNT(*) AS total_users
FROM users
GROUP BY
    kyc_level,
    device_os
ORDER BY
    kyc_level,
    device_os;
    
    -- Q5(b): Calculate average user age by device OS

SELECT
    device_os,
    ROUND(
        AVG(TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE())),
        2
    ) AS average_age
FROM users
WHERE date_of_birth IS NOT NULL
GROUP BY device_os
ORDER BY average_age DESC;

-- Q6: Find the 5 worst bank-weeks by failure rate

SELECT
    bank_partner,
    YEARWEEK(txn_time, 3) AS bank_week,
    COUNT(*) AS total_attempts,

    SUM(
        CASE
            WHEN status = 'Failed' THEN 1
            ELSE 0
        END
    ) AS failed_transactions,

    ROUND(
        SUM(CASE WHEN status = 'Failed' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*),
        2
    ) AS failure_rate

FROM transactions

GROUP BY
    bank_partner,
    YEARWEEK(txn_time, 3)

HAVING COUNT(*) >= 25

ORDER BY failure_rate DESC

LIMIT 5;

-- Q7: Cashback paid by campaign

SELECT
    campaign_id,
    SUM(cashback) AS total_cashback_paid,
    COUNT(
        CASE
            WHEN cashback > 0 THEN 1
        END
    ) AS payments_with_cashback

FROM transactions

WHERE status = 'Success'

GROUP BY campaign_id

ORDER BY total_cashback_paid DESC;

-- Q8: Monthly user signups by signup campaign

SELECT
    YEAR(signup_date) AS signup_year,
    MONTHNAME(signup_date) AS signup_month,
    COALESCE(signup_campaign, 'Organic') AS signup_source,
    COUNT(*) AS total_signups

FROM users

GROUP BY
    YEAR(signup_date),
    MONTH(signup_date),
    MONTHNAME(signup_date),
    COALESCE(signup_campaign, 'Organic')

ORDER BY
    signup_year,
    MONTH(signup_date),
    signup_source;
    
    -- Q9: Calculate estimated MDR revenue by merchant

SELECT
    m.merchant_id,
    m.merchant_name,
    COUNT(t.txn_id) AS successful_payments,

    ROUND(
        SUM(t.amount * m.mdr_pct / 100),
        2
    ) AS estimated_mdr_revenue

FROM transactions t

JOIN merchants m
    ON t.merchant_id = m.merchant_id

WHERE t.status = 'Success'

GROUP BY
    m.merchant_id,
    m.merchant_name

ORDER BY estimated_mdr_revenue DESC;