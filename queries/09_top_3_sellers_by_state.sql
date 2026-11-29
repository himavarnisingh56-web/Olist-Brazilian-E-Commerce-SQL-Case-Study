
-- =====================================================
-- BUSINESS QUESTION 9:
-- TOP 3 SELLERS BY REVENUE IN EACH STATE
-- =====================================================

WITH seller_revenue AS (

    -- Step 1: Calculate seller revenue

    SELECT
        s.seller_state AS state,
        s.seller_id,
        COUNT(DISTINCT o.order_id) AS total_orders,
        SUM(oi.price) AS total_revenue

    FROM workspace.olist.orders AS o

    INNER JOIN workspace.olist.order_items AS oi
        ON o.order_id = oi.order_id

    INNER JOIN workspace.olist.sellers AS s
        ON oi.seller_id = s.seller_id

    WHERE o.order_status = 'delivered'

    GROUP BY
        s.seller_state,
        s.seller_id
),

seller_ranking AS (

    -- Step 2: Rank sellers within each state

    SELECT
        state,
        seller_id,
        total_orders,
        total_revenue,

        RANK() OVER (
            PARTITION BY state
            ORDER BY total_revenue DESC
        ) AS seller_rank

    FROM seller_revenue
)

-- Step 3: Select top 3 sellers

SELECT
    state,
    seller_id,
    total_orders,
    ROUND(total_revenue, 2) AS total_revenue,
    seller_rank

FROM seller_ranking

WHERE seller_rank <= 3

ORDER BY
    state,
    seller_rank;
