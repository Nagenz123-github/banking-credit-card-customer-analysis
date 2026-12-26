SELECT
    attrition_flag,
    COUNT(*) AS total_customers,
    ROUND(AVG(customer_age), 2)
        AS avg_age,
    ROUND(AVG(months_on_book), 2)
        AS avg_customer_tenure,
    ROUND(AVG(credit_limit), 2)
        AS avg_credit_limit,
    ROUND(AVG(total_trans_amt), 2)
        AS avg_spending,
    ROUND(AVG(total_trans_ct), 2)
        AS avg_transaction_count,
    ROUND(AVG(avg_utilization_ratio) * 100, 2)
        AS avg_utilization_pct,
    ROUND(AVG(months_inactive_12_mon), 2)
        AS avg_inactive_months,
    ROUND(AVG(contacts_count_12_mon), 2)
        AS avg_contact_count,
    ROUND(AVG(total_relationship_count), 2)
        AS avg_relationship_count
FROM credit_card_customers
GROUP BY attrition_flag;