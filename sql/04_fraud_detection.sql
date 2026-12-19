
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
    'Transaction flagged for further investigation'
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
