SELECT COUNT(*) AS customer_count
FROM customers;

SELECT COUNT(*) AS category_count
FROM categories;

SELECT COUNT(*) AS product_count
FROM products;

SELECT COUNT(*) AS order_count
FROM orders;

SELECT COUNT(*) AS order_item_count
FROM order_items;

SELECT COUNT(*) AS payment_count
FROM payments;

SELECT COUNT(*) AS shipment_count
FROM shipments;


SELECT COUNT(*) AS orders_before_customer_signup
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
WHERE o.order_date < c.signup_date;


SELECT COUNT(*) AS duplicate_email_groups
FROM (
    SELECT email
    FROM customers
    GROUP BY email
    HAVING COUNT(*) > 1
);


SELECT COUNT(*) AS duplicate_sku_groups
FROM (
    SELECT sku
    FROM products
    GROUP BY sku
    HAVING COUNT(*) > 1
);


SELECT COUNT(*) AS invalid_quantities
FROM order_items
WHERE quantity <= 0;


SELECT COUNT(*) AS invalid_unit_prices
FROM order_items
WHERE unit_price <= 0;


SELECT COUNT(*) AS invalid_discounts
FROM order_items
WHERE discount_pct < 0
   OR discount_pct > 1;


SELECT COUNT(*) AS products_with_invalid_cost
FROM products
WHERE unit_cost <= 0;


SELECT COUNT(*) AS products_with_invalid_price
FROM products
WHERE unit_price <= 0;


SELECT COUNT(*) AS products_with_cost_above_price
FROM products
WHERE unit_cost > unit_price;


SELECT COUNT(*) AS invalid_delivery_dates
FROM shipments
WHERE delivered_date IS NOT NULL
  AND shipped_date IS NOT NULL
  AND delivered_date < shipped_date;


SELECT COUNT(*) AS orphan_orders
FROM orders o
LEFT JOIN customers c
    ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL;


SELECT COUNT(*) AS orphan_order_items_orders
FROM order_items oi
LEFT JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.order_id IS NULL;


SELECT COUNT(*) AS orphan_order_items_products
FROM order_items oi
LEFT JOIN products p
    ON oi.product_id = p.product_id
WHERE p.product_id IS NULL;


SELECT COUNT(*) AS orphan_products_categories
FROM products p
LEFT JOIN categories c
    ON p.category_id = c.category_id
WHERE c.category_id IS NULL;


SELECT COUNT(*) AS orphan_payments
FROM payments p
LEFT JOIN orders o
    ON p.order_id = o.order_id
WHERE o.order_id IS NULL;


SELECT COUNT(*) AS orphan_shipments
FROM shipments s
LEFT JOIN orders o
    ON s.order_id = o.order_id
WHERE o.order_id IS NULL;


SELECT COUNT(*) AS negative_sales_rows
FROM vw_pbi_sales_fact
WHERE line_net_sales < 0;


SELECT ROUND(SUM(line_net_sales), 2) AS total_revenue
FROM vw_pbi_sales_fact;


SELECT COUNT(DISTINCT order_id) AS reporting_order_count
FROM vw_pbi_sales_fact;


SELECT COUNT(DISTINCT customer_id) AS purchasing_customer_count
FROM vw_pbi_sales_fact;


SELECT COUNT(DISTINCT product_id) AS products_sold
FROM vw_pbi_sales_fact;


SELECT COUNT(DISTINCT TRUNC(order_date, 'MM')) AS sales_month_count
FROM vw_pbi_sales_fact;


SELECT MIN(order_date) AS first_sales_date,
       MAX(order_date) AS last_sales_date
FROM vw_pbi_sales_fact;


SELECT COUNT(*) AS top_three_rank_rows
FROM (
    SELECT
        product_id,
        RANK() OVER (
            ORDER BY SUM(line_net_sales) DESC
        ) AS revenue_rank
    FROM vw_pbi_sales_fact
    GROUP BY product_id
)
WHERE revenue_rank <= 3;


SELECT COUNT(*) AS dense_rank_validation_rows
FROM (
    SELECT
        product_id,
        DENSE_RANK() OVER (
            ORDER BY SUM(line_net_sales) DESC
        ) AS revenue_rank
    FROM vw_pbi_sales_fact
    GROUP BY product_id
)
WHERE revenue_rank <= 3;


SELECT COUNT(*) AS lag_validation_rows
FROM (
    SELECT
        month_start,
        revenue,
        LAG(revenue) OVER (
            ORDER BY month_start
        ) AS previous_month_revenue
    FROM (
        SELECT
            TRUNC(order_date, 'MM') AS month_start,
            SUM(line_net_sales) AS revenue
        FROM vw_pbi_sales_fact
        GROUP BY TRUNC(order_date, 'MM')
    )
)
WHERE previous_month_revenue IS NOT NULL;


SELECT COUNT(*) AS customer_summary_rows
FROM vw_customer_summary;


SELECT COUNT(*) AS product_performance_rows
FROM vw_product_performance;


SELECT COUNT(*) AS monthly_sales_rows
FROM vw_monthly_sales;


SELECT COUNT(*) AS pbi_sales_fact_rows
FROM vw_pbi_sales_fact;


SELECT COUNT(*) AS pbi_customer_dim_rows
FROM vw_pbi_customer_dim;


SELECT COUNT(*) AS pbi_product_dim_rows
FROM vw_pbi_product_dim;


SELECT COUNT(*) AS pbi_fulfillment_fact_rows
FROM vw_pbi_fulfillment_fact;