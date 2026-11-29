-- Monthly customer churn from a monthly customer snapshot table.
-- Required schema: customer_month_snapshot(month, customer_id, is_active).
WITH monthly_counts AS (
    SELECT
        month,
        COUNT(DISTINCT CASE WHEN is_active = 1 THEN customer_id END) AS active_customers
    FROM customer_month_snapshot
    GROUP BY month
),
with_previous AS (
    SELECT
        month,
        active_customers,
        LAG(active_customers) OVER (ORDER BY month) AS previous_active_customers
    FROM monthly_counts
)
SELECT
    month,
    previous_active_customers,
    active_customers,
    previous_active_customers - active_customers AS net_customer_decline,
    ROUND(
        100.0 * (previous_active_customers - active_customers)
        / NULLIF(previous_active_customers, 0), 2
    ) AS net_decline_pct
FROM with_previous
ORDER BY month;

-- Note: net decline is not the same as gross logo churn when new customers
-- join during the period. For true churn, use a start-of-period customer cohort
-- and count which of those customers cancelled during the period.
