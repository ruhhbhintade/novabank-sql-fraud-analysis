
SELECT
    c.customer_id,
    c.first_name || ' ' || c.last_name AS customer_name,
    COUNT(t.transaction_id) AS total_transactions,
    SUM(t.amount) AS total_transaction_value,
    AVG(t.amount) AS average_transaction_value
FROM customers c
JOIN accounts a
    ON c.customer_id = a.cus_id
JOIN transactions t
    ON a.acc_id = t.acc_id
GROUP BY c.customer_id, customer_name
ORDER BY total_transaction_value DESC;


SELECT
    m.merchant_name,
    m.category,
    COUNT(t.transaction_id) AS total_transactions,
    SUM(t.amount) AS total_amount
FROM merchants m
JOIN transactions t
    ON m.merchant_id = t.merchant_id
GROUP BY m.merchant_id, m.merchant_name, m.category
ORDER BY total_amount DESC;


SELECT
    transaction_status,
    COUNT(*) AS total_transactions,
    SUM(amount) AS total_amount
FROM transactions
GROUP BY transaction_status;


SELECT
    risk_level,
    COUNT(*) AS total_alerts
FROM fraud_alerts
GROUP BY risk_level
ORDER BY total_alerts DESC;
