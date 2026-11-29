-- Cohort retention example.
-- Required table: user_activity(user_id, signup_month, activity_month).
-- A user is retained in a month if they have at least one qualifying activity.
WITH cohort_sizes AS (
    SELECT signup_month, COUNT(DISTINCT user_id) AS cohort_users
    FROM user_activity
    WHERE activity_month = signup_month
    GROUP BY signup_month
),
cohort_activity AS (
    SELECT
        signup_month,
        activity_month,
        COUNT(DISTINCT user_id) AS active_users
    FROM user_activity
    GROUP BY signup_month, activity_month
)
SELECT
    a.signup_month,
    a.activity_month,
    c.cohort_users,
    a.active_users,
    ROUND(100.0 * a.active_users / NULLIF(c.cohort_users, 0), 2) AS retention_pct
FROM cohort_activity a
JOIN cohort_sizes c USING (signup_month)
ORDER BY a.signup_month, a.activity_month;
