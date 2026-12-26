USE banking_credit_card_analysis;

SELECT
    COUNT(*) AS total_customers,

    SUM(attrition_flag = 'Existing Customer')
        AS active_customers,

    SUM(attrition_flag = 'Attrited Customer')
        AS attrited_customers,

    ROUND(
        SUM(attrition_flag = 'Attrited Customer')
        * 100.0 / COUNT(*), 2
    ) AS attrition_rate_pct,

    ROUND(SUM(total_trans_amt), 2)
        AS total_transaction_amount,

    SUM(total_trans_ct)
        AS total_transactions,

    ROUND(AVG(credit_limit), 2)
        AS average_credit_limit,

    ROUND(AVG(avg_utilization_ratio) * 100, 2)
        AS average_utilization_pct,

    ROUND(AVG(total_trans_amt), 2)
        AS average_spending_per_customer

FROM credit_card_customers;