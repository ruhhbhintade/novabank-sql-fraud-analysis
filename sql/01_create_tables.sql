-- ==========================================
-- PROJECT: NovaBank SQL Fraud Analysis
-- PURPOSE: Create banking database tables
-- ==========================================

-- TABLE 1: CUSTOMERS

CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    city TEXT
);

-- TABLE 2: ACCOUNTS

CREATE TABLE accounts (
    account_id INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    account_type TEXT NOT NULL,
    account_balance REAL NOT NULL,
    account_status TEXT DEFAULT 'Active',
    opened_date TEXT,
    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);

-- TABLE 3: MERCHANTS

CREATE TABLE merchants (
    merchant_id INTEGER PRIMARY KEY,
    merchant_name TEXT NOT NULL,
    merchant_category TEXT,
    city TEXT
);

-- TABLE 4: TRANSACTIONS

CREATE TABLE transactions (
    transaction_id INTEGER PRIMARY KEY,
    account_id INTEGER NOT NULL,
    merchant_id INTEGER,
    transaction_type TEXT NOT NULL,
    amount REAL NOT NULL,
    transaction_date TEXT NOT NULL,
    transaction_status TEXT DEFAULT 'Successful',
    payment_method TEXT,
    FOREIGN KEY (account_id)
        REFERENCES accounts(account_id),
    FOREIGN KEY (merchant_id)
        REFERENCES merchants(merchant_id)
);

-- TABLE 5: FRAUD_ALERTS

CREATE TABLE fraud_alerts (
    alert_id INTEGER PRIMARY KEY,
    transaction_id INTEGER NOT NULL,
    alert_type TEXT NOT NULL,
    risk_level TEXT NOT NULL,
    alert_date TEXT NOT NULL,
    alert_status TEXT DEFAULT 'Pending',
    investigation_notes TEXT,
    FOREIGN KEY (transaction_id)
        REFERENCES transactions(transaction_id)
);