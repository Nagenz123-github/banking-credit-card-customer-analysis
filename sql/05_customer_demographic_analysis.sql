WITH age_segments AS (
    SELECT *,
        CASE
            WHEN customer_age < 30 THEN 'Under 30'
            WHEN customer_age < 40 THEN '30-39'
            WHEN customer_age < 50 THEN '40-49'
            WHEN customer_age < 60 THEN '50-59'
            ELSE '60+'
        END AS age_group
    FROM credit_card_customers
)
SELECT
    age_group,
    COUNT(*) AS total_customers,
    SUM(attrition_flag = 'Attrited Customer')
        AS attrited_customers,
    ROUND(
        SUM(attrition_flag = 'Attrited Customer')
        * 100.0 / COUNT(*), 2
    ) AS attrition_rate_pct,
    ROUND(AVG(credit_limit), 2) AS avg_credit_limit,
    ROUND(AVG(total_trans_amt), 2) AS avg_spending
FROM age_segments
GROUP BY age_group
ORDER BY MIN(customer_age);

SELECT
    CASE
        WHEN gender = 'M' THEN 'Male'
        WHEN gender = 'F' THEN 'Female'
        ELSE 'Unknown'
    END AS gender_group,

    COUNT(*) AS total_customers,

    SUM(attrition_flag = 'Attrited Customer')
        AS attrited_customers,

    ROUND(
        SUM(attrition_flag = 'Attrited Customer')
        * 100.0 / COUNT(*), 2
    ) AS attrition_rate_pct,

    ROUND(AVG(credit_limit), 2)
        AS avg_credit_limit,

    ROUND(AVG(total_trans_amt), 2)
        AS avg_spending,

    ROUND(AVG(avg_utilization_ratio) * 100, 2)
        AS avg_utilization_pct

FROM credit_card_customers
GROUP BY gender
ORDER BY total_customers DESC;

SELECT
    income_category,
    COUNT(*) AS total_customers,

    SUM(attrition_flag = 'Attrited Customer')
        AS attrited_customers,

    ROUND(
        SUM(attrition_flag = 'Attrited Customer')
        * 100.0 / COUNT(*), 2
    ) AS attrition_rate_pct,

    ROUND(AVG(credit_limit), 2)
        AS avg_credit_limit,

    ROUND(AVG(total_trans_amt), 2)
        AS avg_spending,

    ROUND(AVG(avg_utilization_ratio) * 100, 2)
        AS avg_utilization_pct

FROM credit_card_customers
GROUP BY income_category
ORDER BY total_customers DESC;