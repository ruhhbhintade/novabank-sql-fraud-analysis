
-- 1. SUBQUERY ANALYSIS

SELECT
    transaction_id,
    acc_id,
    amount,
    transaction_date
FROM transactions
WHERE amount > (
    SELECT AVG(amount)
    FROM transactions
)
ORDER BY amount DESC;

-- 2. COMMON TABLE EXPRESSION (CTE)

WITH customer_totals AS (
    SELECT
        c.customer_id,
        c.first_name || ' ' || c.last_name AS customer_name,
        SUM(t.amount) AS total_transaction_value
    FROM customers c
    JOIN accounts a
        ON c.customer_id = a.cus_id
    JOIN transactions t
        ON a.acc_id = t.acc_id
    GROUP BY c.customer_id, customer_name
)

SELECT *
FROM customer_totals
ORDER BY total_transaction_value DESC;

-- 3. WINDOW FUNCTION

SELECT
    transaction_id,
    acc_id,
    amount,
    transaction_date,
    RANK() OVER (
        PARTITION BY acc_id
        ORDER BY amount DESC
    ) AS transaction_rank
FROM transactions;
