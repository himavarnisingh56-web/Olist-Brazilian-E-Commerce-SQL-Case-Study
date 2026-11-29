
%sql

WITH state_metrics AS (

    SELECT
        c.customer_state AS state,

        ROUND(SUM(oi.price), 2) AS total_revenue,

        COUNT(DISTINCT o.order_id) AS total_orders

    FROM workspace.olist.orders AS o

    INNER JOIN workspace.olist.order_items AS oi
        ON o.order_id = oi.order_id

    INNER JOIN workspace.olist.customers AS c
        ON o.customer_id = c.customer_id

    WHERE o.order_status = 'delivered'

    GROUP BY c.customer_state
)

SELECT
    state,

    total_revenue,

    total_orders,

    ROUND(
        total_revenue * 100.0 /
        SUM(total_revenue) OVER (), 2
    ) AS revenue_share_percentage,

    ROUND(
        total_orders * 100.0 /
        SUM(total_orders) OVER (), 2
    ) AS order_share_percentage

FROM state_metrics

ORDER BY total_revenue DESC;

