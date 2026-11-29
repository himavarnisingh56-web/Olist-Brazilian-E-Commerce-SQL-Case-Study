-- =====================================================
-- BUSINESS QUESTION 2:
-- TOP 10 PRODUCT CATEGORIES BY REVENUE
-- =====================================================
-- Category handling:
-- Preserve products with missing or untranslated categories
-- by using LEFT JOIN and a fallback category label.
-- =====================================================

WITH category_revenue AS (

    SELECT
        COALESCE(
            ct.product_category_name_english,
            CASE
                WHEN p.product_category_name = 'pc_gamer'
                    THEN 'pc_gamer'
                WHEN p.product_category_name =
                     'portateis_cozinha_e_preparadores_de_alimentos'
                    THEN 'portable_kitchen_food_preparers'
                ELSE p.product_category_name
            END,
            'unknown'
        ) AS product_category,

        SUM(oi.price) AS total_revenue,

        COUNT(DISTINCT oi.order_id) AS total_orders,

        COUNT(*) AS total_items_sold

    FROM workspace.olist.orders AS o

    INNER JOIN workspace.olist.order_items AS oi
        ON o.order_id = oi.order_id

    INNER JOIN workspace.olist.products AS p
        ON oi.product_id = p.product_id

    LEFT JOIN workspace.olist.category_translation AS ct
        ON p.product_category_name = ct.product_category_name

    WHERE o.order_status = 'delivered'

    GROUP BY
        COALESCE(
            ct.product_category_name_english,
            CASE
                WHEN p.product_category_name = 'pc_gamer'
                    THEN 'pc_gamer'
                WHEN p.product_category_name =
                     'portateis_cozinha_e_preparadores_de_alimentos'
                    THEN 'portable_kitchen_food_preparers'
                ELSE p.product_category_name
            END,
            'unknown'
        )
)

SELECT
    product_category,
    ROUND(total_revenue, 2) AS total_revenue,
    total_orders,
    total_items_sold

FROM category_revenue

ORDER BY total_revenue DESC

LIMIT 10;
