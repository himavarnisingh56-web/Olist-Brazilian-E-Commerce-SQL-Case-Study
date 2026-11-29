
-- ============================================================
-- BQ10: MONTH 1 CUSTOMER RETENTION VALIDATION
-- ============================================================
-- Objective:
-- Calculate the percentage of customers who place another
-- delivered order in the calendar month immediately following
-- their first delivered purchase.
-- ============================================================

WITH delivered_orders AS (

    SELECT
        c.customer_unique_id,

        CAST(
            DATE_TRUNC(
                'MONTH',
                o.order_purchase_timestamp
            ) AS DATE
        ) AS purchase_month

    FROM workspace.olist.orders o

    INNER JOIN workspace.olist.customers c
        ON o.customer_id = c.customer_id

    WHERE o.order_status = 'delivered'
),

first_purchase AS (

    -- Identify each customer's first delivered purchase

    SELECT
        customer_unique_id,
        MIN(purchase_month) AS cohort_month

    FROM delivered_orders

    GROUP BY customer_unique_id
),

cohort_size AS (

    -- Calculate the number of customers in each cohort

    SELECT
        cohort_month,
        COUNT(*) AS total_customers

    FROM first_purchase

    GROUP BY cohort_month
),

month_one_returns AS (

    -- Count customers returning in the following month

    SELECT
        f.cohort_month,

        COUNT(DISTINCT d.customer_unique_id)
            AS returning_customers

    FROM first_purchase f

    INNER JOIN delivered_orders d

        ON f.customer_unique_id = d.customer_unique_id

        AND d.purchase_month =
            ADD_MONTHS(f.cohort_month, 1)

    GROUP BY f.cohort_month
)

-- Calculate Month 1 retention percentage

SELECT

    c.cohort_month,
    c.total_customers,

    COALESCE(
        r.returning_customers,
        0
    ) AS returning_customers,

    ROUND(
        COALESCE(r.returning_customers, 0)
        * 100.0 / c.total_customers,
        2
    ) AS month_one_retention_percentage

FROM cohort_size c

LEFT JOIN month_one_returns r
    ON c.cohort_month = r.cohort_month

ORDER BY c.cohort_month;
