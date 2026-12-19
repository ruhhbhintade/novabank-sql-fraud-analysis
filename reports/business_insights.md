# NovaBank — Business Insights Report

## 1. Project Summary

This report summarises the analysis of simulated banking transaction data using SQLite.

## 2. Analysis Areas

### Customer Analysis
Customer transaction volumes and values were analysed using aggregate functions and joins.

### Merchant Analysis
Merchant activity was compared using transaction counts and total transaction values.

### Transaction Status
Successful and failed transactions were grouped to understand transaction outcomes.

### Fraud Monitoring
Transactions meeting the configured high-value or overnight monitoring criteria were flagged for review.

## 3. Monitoring Rules

| Rule | Threshold |
|---|---|
| High-value transaction | ₹40,000 or above |
| Overnight transaction | 00:00–05:59 |
| High monitoring risk | Both conditions met |

## 4. Business Recommendations

- Review high-value transactions.
- Investigate unusual overnight activity.
- Monitor repeated activity on individual accounts.
- Review failed transaction patterns.
- Regularly evaluate monitoring thresholds to reduce false positives.

## 5. Limitations

- Dataset is simulated and small.
- Monitoring rules are illustrative.
- No machine learning or real-time detection is implemented.
- Alerts are not confirmed fraud cases.

## 6. Conclusion

The project demonstrates how SQL can support banking transaction analysis, customer behaviour analysis and basic risk monitoring.