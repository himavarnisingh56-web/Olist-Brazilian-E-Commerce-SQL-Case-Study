
-- ============================================================
-- BUSINESS QUESTION 7:
-- MONTH-OVER-MONTH REVENUE GROWTH
-- ============================================================
-- Objective:
-- Calculate monthly revenue and measure percentage growth
-- compared with the previous calendar month.
--
-- Revenue Definition:
-- SUM(order_items.price) for delivered orders.
--
-- SQL Concepts:
-- CTEs, INNER JOIN, DATE_TRUNC, EXPLODE, SEQUENCE,
-- COALESCE, LAG(), TRY_DIVIDE, CASE
-- ============================================================

WITH monthly_revenue AS (

    -- Step 1: Calculate monthly product revenue

    SELECT
        CAST(
            DATE_TRUNC(
                'MONTH',
                o.order_purchase_timestamp
            ) AS DATE
        ) AS order_month,

        COUNT(DISTINCT o.order_id) AS total_orders,

        SUM(oi.price) AS total_revenue

    FROM workspace.olist.orders AS o

    INNER JOIN workspace.olist.order_items AS oi
        ON o.order_id = oi.order_id

    WHERE o.order_status = 'delivered'

    GROUP BY
        CAST(
            DATE_TRUNC(
                'MONTH',
                o.order_purchase_timestamp
            ) AS DATE
        )
),

date_range AS (

    -- Step 2: Identify first and last months

    SELECT
        MIN(order_month) AS min_month,
        MAX(order_month) AS max_month

    FROM monthly_revenue
),

calendar_months AS (

    -- Step 3: Generate consecutive calendar months

    SELECT
        EXPLODE(
            SEQUENCE(
                min_month,
                max_month,
                INTERVAL 1 MONTH
            )
        ) AS order_month

    FROM date_range
),

complete_monthly_revenue AS (

    -- Step 4: Include months with zero orders

    SELECT
        c.order_month,

        COALESCE(m.total_orders, 0) AS total_orders,

        COALESCE(m.total_revenue, 0) AS total_revenue

    FROM calendar_months AS c

    LEFT JOIN monthly_revenue AS m
        ON c.order_month = m.order_month
),

revenue_growth AS (

    -- Step 5: Calculate previous month's revenue using LAG()

    SELECT
        order_month,
        total_orders,
        total_revenue,

        LAG(total_revenue, 1) OVER (
            ORDER BY order_month
        ) AS previous_month_revenue

    FROM complete_monthly_revenue
)

-- Step 6: Calculate revenue difference and growth percentage

SELECT
    order_month,

    total_orders,

    ROUND(total_revenue, 2) AS total_revenue,

    ROUND(
        previous_month_revenue, 2
    ) AS previous_month_revenue,

    ROUND(
        total_revenue - previous_month_revenue, 2
    ) AS revenue_difference,

    ROUND(
        TRY_DIVIDE(
            total_revenue - previous_month_revenue,
            previous_month_revenue
        ) * 100,
        2
    ) AS mom_growth_percentage

FROM revenue_growth

ORDER BY order_month;
