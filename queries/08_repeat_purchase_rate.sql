
%sql

-- =====================================================
-- BUSINESS QUESTION 8:
-- REPEAT PURCHASE RATE
-- =====================================================

WITH customer_order_counts AS (

    -- Step 1: Calculate delivered orders per customer

    SELECT
        c.customer_unique_id,

        COUNT(DISTINCT o.order_id) AS total_orders

    FROM workspace.olist.orders AS o

    INNER JOIN workspace.olist.customers AS c
        ON o.customer_id = c.customer_id

    WHERE o.order_status = 'delivered'

    GROUP BY
        c.customer_unique_id
),

customer_segments AS (

    -- Step 2: Classify customers based on order frequency

    SELECT
        customer_unique_id,
        total_orders,

        CASE
            WHEN total_orders = 1 THEN 'One-Time Customer'
            WHEN total_orders > 1 THEN 'Repeat Customer'
        END AS customer_type

    FROM customer_order_counts
)

-- Step 3: Calculate repeat purchase metrics

SELECT

    COUNT(*) AS total_unique_customers,

    SUM(
        CASE
            WHEN total_orders = 1 THEN 1
            ELSE 0
        END
    ) AS one_time_customers,

    SUM(
        CASE
            WHEN total_orders > 1 THEN 1
            ELSE 0
        END
    ) AS repeat_customers,

    ROUND(
        TRY_DIVIDE(
            SUM(
                CASE
                    WHEN total_orders > 1 THEN 1
                    ELSE 0
                END
            ),
            COUNT(*)
        ) * 100,
        2
    ) AS repeat_purchase_rate_percentage

FROM customer_segments;
