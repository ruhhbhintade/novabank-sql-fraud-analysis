-- ==========================================
-- PROJECT: NovaBank SQL Fraud Analysis
-- PHASE 2: DATA EXPLORATION
-- PURPOSE: Understand the available data
-- ==========================================

-- 1. Count total customers

SELECT COUNT(*) AS total_customers
FROM customers;

-- 2. Count total accounts

SELECT COUNT(*) AS total_accounts
FROM accounts;

-- 3. Count total merchants

SELECT COUNT(*) AS total_merchants
FROM merchants;

-- 4. Count total transactions

SELECT COUNT(*) AS total_transactions
FROM transactions;

-- 5. Count total fraud alerts

SELECT COUNT(*) AS total_fraud_alerts
FROM fraud_alerts;



-- NOVABANK: SUSPICIOUS TRANSACTION DETECTION

SELECT
    transaction_id,
    acc_id,
    amount,
    transaction_date,
    CASE
        WHEN amount >= 40000
         AND CAST(strftime('%H', transaction_date) AS INTEGER) BETWEEN 0 AND 5
            THEN 'High-value and overnight'
        WHEN amount >= 40000
            THEN 'High-value transaction'
        ELSE 'Overnight transaction'
    END AS risk_reason
FROM transactions
WHERE amount >= 40000
   OR CAST(strftime('%H', transaction_date) AS INTEGER) BETWEEN 0 AND 5
ORDER BY amount DESC;



-- INSERT RULE-BASED FRAUD ALERTS

INSERT INTO fraud_alerts
(transaction_id, alert_type, risk_level, alert_date,
 alert_status, investigation_notes)

SELECT
    transaction_id,
    'Transaction monitoring',
    CASE
        WHEN amount >= 40000
         AND CAST(strftime('%H', transaction_date) AS INTEGER)
             BETWEEN 0 AND 5
        THEN 'High'
        ELSE 'Medium'
    END,
    substr(transaction_date, 1, 10),
    'Pending',
    CASE
        WHEN amount >= 40000
         AND CAST(strftime('%H', transaction_date) AS INTEGER)
             BETWEEN 0 AND 5
        THEN 'High-value transaction during overnight hours'
        ELSE 'Transaction exceeded monitoring threshold'
    END
FROM transactions t
WHERE (
    amount >= 40000
    OR CAST(strftime('%H', transaction_date) AS INTEGER)
       BETWEEN 0 AND 5
)
AND NOT EXISTS (
    SELECT 1
    FROM fraud_alerts f
    WHERE f.transaction_id = t.transaction_id
);
