USE banking_credit_card_analysis;

CREATE TABLE IF NOT EXISTS credit_card_customers (
    clientnum BIGINT PRIMARY KEY,
    attrition_flag VARCHAR(30),
    customer_age INT,
    gender VARCHAR(10),
    dependent_count INT,
    education_level VARCHAR(30),
    marital_status VARCHAR(20),
    income_category VARCHAR(30),
    card_category VARCHAR(20),
    months_on_book INT,
    total_relationship_count INT,
    months_inactive_12_mon INT,
    contacts_count_12_mon INT,
    credit_limit DECIMAL(12,2),
    total_revolving_bal DECIMAL(12,2),
    avg_open_to_buy DECIMAL(12,2),
    total_amt_chng_q4_q1 DECIMAL(10,3),
    total_trans_amt DECIMAL(12,2),
    total_trans_ct INT,
    total_ct_chng_q4_q1 DECIMAL(10,3),
    avg_utilization_ratio DECIMAL(10,3)
);
DESCRIBE credit_card_customers;