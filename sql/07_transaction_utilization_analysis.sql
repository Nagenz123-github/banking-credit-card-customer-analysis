WITH utilization_segments AS (
    SELECT *,
        CASE
            WHEN avg_utilization_ratio = 0 THEN 'Zero'
            WHEN avg_utilization_ratio < 0.30 THEN 'Low'
            WHEN avg_utilization_ratio < 0.70 THEN 'Medium'
            ELSE 'High'
        END AS utilization_group
    FROM credit_card_customers
)
SELECT
    utilization_group,
    COUNT(*) AS total_customers,
    ROUND(AVG(credit_limit), 2) AS avg_credit_limit,
    ROUND(AVG(total_revolving_bal), 2) AS avg_balance,
    SUM(total_trans_amt) AS total_spending,
    ROUND(AVG(total_trans_amt), 2) AS avg_spending,
    ROUND(AVG(total_trans_ct), 2) AS avg_transactions,
    SUM(attrition_flag = 'Attrited Customer')
        AS attrited_customers,
    ROUND(
        SUM(attrition_flag = 'Attrited Customer')
        * 100.0 / COUNT(*), 2
    ) AS attrition_rate_pct
FROM utilization_segments
GROUP BY utilization_group
ORDER BY MIN(avg_utilization_ratio);