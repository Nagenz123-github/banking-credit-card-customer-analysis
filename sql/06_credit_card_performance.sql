SELECT
    card_category,
    COUNT(*) AS total_customers,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM credit_card_customers), 2
    ) AS customer_share_pct,

    SUM(total_trans_amt) AS total_spending,

    ROUND(AVG(total_trans_amt), 2)
        AS avg_spending,

    ROUND(AVG(credit_limit), 2)
        AS avg_credit_limit,

    ROUND(AVG(avg_utilization_ratio) * 100, 2)
        AS avg_utilization_pct,

    SUM(attrition_flag = 'Attrited Customer')
        AS attrited_customers,

    ROUND(
        SUM(attrition_flag = 'Attrited Customer')
        * 100.0 / COUNT(*), 2
    ) AS attrition_rate_pct

FROM credit_card_customers
GROUP BY card_category
ORDER BY total_customers DESC;
