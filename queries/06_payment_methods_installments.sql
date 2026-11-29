--Query 1 – Most popular payment methods
%sql

WITH payment_summary AS (

    SELECT
        order_id,
        payment_type,
        SUM(payment_value) AS order_payment_value

    FROM workspace.olist.order_payments

    GROUP BY
        order_id,
        payment_type
)

SELECT
    ps.payment_type,

    COUNT(DISTINCT ps.order_id) AS total_orders,

    ROUND(SUM(ps.order_payment_value), 2)
        AS total_payment_value,

    ROUND(
        SUM(ps.order_payment_value) /
        COUNT(DISTINCT ps.order_id), 2
    ) AS average_order_value

FROM payment_summary AS ps

INNER JOIN workspace.olist.orders AS o
    ON ps.order_id = o.order_id

WHERE o.order_status = 'delivered'

GROUP BY ps.payment_type

ORDER BY total_orders DESC;




--Query 2 – Payment methods and installments

%sql

WITH payment_summary AS (

    SELECT
        order_id,
        payment_type,
        payment_installments,

        SUM(payment_value) AS order_payment_value

    FROM workspace.olist.order_payments

    GROUP BY
        order_id,
        payment_type,
        payment_installments
)

SELECT
    ps.payment_type,

    ps.payment_installments,

    COUNT(DISTINCT ps.order_id) AS total_orders,

    ROUND(SUM(ps.order_payment_value), 2)
        AS total_payment_value,

    ROUND(
        SUM(ps.order_payment_value) /
        COUNT(DISTINCT ps.order_id), 2
    ) AS average_order_value

FROM payment_summary AS ps

INNER JOIN workspace.olist.orders AS o
    ON ps.order_id = o.order_id

WHERE o.order_status = 'delivered'

GROUP BY
    ps.payment_type,
    ps.payment_installments

ORDER BY
    ps.payment_type,
    ps.payment_installments;
