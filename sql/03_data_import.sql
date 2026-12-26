USE banking_credit_card_analysis;

LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.4/Uploads/BankChurners.csv'
INTO TABLE credit_card_customers
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
    clientnum,
    attrition_flag,
    customer_age,
    gender,
    dependent_count,
    education_level,
    marital_status,
    income_category,
    card_category,
    months_on_book,
    total_relationship_count,
    months_inactive_12_mon,
    contacts_count_12_mon,
    credit_limit,
    total_revolving_bal,
    avg_open_to_buy,
    total_amt_chng_q4_q1,
    total_trans_amt,
    total_trans_ct,
    total_ct_chng_q4_q1,
    avg_utilization_ratio,
    @unused_column_1,
    @unused_column_2
);

SELECT COUNT(*) AS total_customers
FROM credit_card_customers;