
-- ============================================================
-- BUSINESS QUESTION 10:
-- CUSTOMER COHORT RETENTION ANALYSIS
-- ============================================================
-- Objective:
-- Group customers by their first purchase month and calculate
-- monthly retention in subsequent months.
--
-- Tables Used:
-- workspace.olist.orders
-- workspace.olist.customers
--
-- SQL Concepts:
-- CTEs, INNER JOIN, MIN, COUNT DISTINCT, DATE_TRUNC,
-- MONTHS_BETWEEN, EXPLODE, SEQUENCE, COALESCE,
-- TRY_DIVIDE, LEFT JOIN
-- ============================================================

WITH delivered_orders AS (

    -- Step 1: Retrieve delivered orders and unique customers

    SELECT
        c.customer_unique_id,
        o.order_id,

        CAST(
            DATE_TRUNC(
                'MONTH',
                o.order_purchase_timestamp
            ) AS DATE
        ) AS purchase_month

    FROM workspace.olist.orders AS o

    INNER JOIN workspace.olist.customers AS c
        ON o.customer_id = c.customer_id

    WHERE o.order_status = 'delivered'
),

customer_cohorts AS (

    -- Step 2: Identify each customer's first purchase month

    SELECT
        customer_unique_id,
        MIN(purchase_month) AS cohort_month

    FROM delivered_orders

    GROUP BY customer_unique_id
),

customer_activity AS (

    -- Step 3: Identify customer activity in each month

    SELECT DISTINCT
        customer_unique_id,
        purchase_month

    FROM delivered_orders
),

cohort_activity AS (

    -- Step 4: Calculate months since first purchase

    SELECT
        c.customer_unique_id,
        c.cohort_month,
        a.purchase_month,

        CAST(
            MONTHS_BETWEEN(
                a.purchase_month,
                c.cohort_month
            ) AS INT
        ) AS months_since_first_purchase

    FROM customer_cohorts AS c

    INNER JOIN customer_activity AS a
        ON c.customer_unique_id = a.customer_unique_id
),

cohort_sizes AS (

    -- Step 5: Calculate original cohort size

    SELECT
        cohort_month,
        COUNT(DISTINCT customer_unique_id) AS cohort_size

    FROM customer_cohorts

    GROUP BY cohort_month
),

monthly_retention AS (

    -- Step 6: Count customers active in each cohort month

    SELECT
        cohort_month,
        months_since_first_purchase,

        COUNT(DISTINCT customer_unique_id)
            AS returning_customers

    FROM cohort_activity

    GROUP BY
        cohort_month,
        months_since_first_purchase
),

max_data_month AS (

    -- Step 7: Find the latest available purchase month

    SELECT
        MAX(purchase_month) AS max_month

    FROM delivered_orders
),

cohort_periods AS (

    -- Step 8: Generate all observation months for each cohort

    SELECT
        cs.cohort_month,
        cs.cohort_size,

        EXPLODE(
            SEQUENCE(
                0,
                CAST(
                    MONTHS_BETWEEN(
                        md.max_month,
                        cs.cohort_month
                    ) AS INT
                )
            )
        ) AS months_since_first_purchase

    FROM cohort_sizes AS cs

    CROSS JOIN max_data_month AS md
)

-- Step 9: Calculate cohort retention percentage

SELECT

    cp.cohort_month,
    cp.months_since_first_purchase,
    cp.cohort_size,

    COALESCE(
        mr.returning_customers,
        0
    ) AS returning_customers,

    ROUND(
        TRY_DIVIDE(
            COALESCE(mr.returning_customers, 0),
            cp.cohort_size
        ) * 100,
        2
    ) AS retention_percentage

FROM cohort_periods AS cp

LEFT JOIN monthly_retention AS mr

    ON cp.cohort_month = mr.cohort_month

    AND cp.months_since_first_purchase =
        mr.months_since_first_purchase

ORDER BY
    cp.cohort_month,
    cp.months_since_first_purchase;
