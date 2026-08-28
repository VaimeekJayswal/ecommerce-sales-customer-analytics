CREATE OR REPLACE VIEW vw_pbi_sales_fact AS
SELECT oi.order_item_id,oi.order_id,o.order_date,o.customer_id,oi.product_id,oi.quantity,oi.unit_price,oi.discount_pct,
(oi.quantity * oi.unit_price) AS line_gross_sales,
(oi.quantity * oi.unit_price * oi.discount_pct) AS line_discount_amount,
(oi.quantity * oi.unit_price * (1 - oi.discount_pct)) AS line_net_sales,
(p.unit_cost * oi.quantity) AS line_cost_amount,
(oi.quantity * oi.unit_price * (1 - oi.discount_pct)) - (p.unit_cost * oi.quantity) AS line_gross_profit,
o.order_status,o.sales_channel
FROM order_items oi
JOIN orders o ON oi.order_id = o.order_id
JOIN products p ON oi.product_id = p.product_id;

CREATE OR REPLACE VIEW vw_pbi_customer_dim AS
SELECT customer_id,first_name||' '||last_name AS customer_name,city,state,country,signup_date FROM customers;

CREATE OR REPLACE VIEW vw_pbi_product_dim AS
SELECT p.product_id,p.sku,p.product_name,p.category_id,c.category_name,p.unit_price,p.unit_cost,p.active_flag FROM products p JOIN categories c ON p.category_id = c.category_id;

CREATE OR REPLACE VIEW vw_pbi_fulfillment_fact AS
SELECT o.order_id,o.order_date,o.customer_id,o.order_status,o.sales_channel,
MIN(p.payment_date) KEEP (DENSE_RANK FIRST ORDER BY p.payment_date) AS first_payment_date,
MIN(p.payment_status) KEEP (DENSE_RANK FIRST ORDER BY p.payment_date) AS first_payment_status,
MIN(s.shipped_date) KEEP (DENSE_RANK FIRST ORDER BY s.shipped_date) AS shipped_date,
MIN(s.expected_delivery_date) KEEP (DENSE_RANK FIRST ORDER BY s.shipped_date) AS expected_delivery_date,
MIN(s.delivered_date) KEEP (DENSE_RANK FIRST ORDER BY s.shipped_date) AS delivered_date,
CASE WHEN MIN(s.delivered_date) IS NOT NULL AND MIN(s.delivered_date) <= MIN(s.expected_delivery_date) THEN 1 ELSE 0 END AS on_time_flag
FROM orders o
LEFT JOIN payments p ON o.order_id = p.order_id
LEFT JOIN shipments s ON o.order_id = s.order_id
GROUP BY o.order_id,o.order_date,o.customer_id,o.order_status,o.sales_channel;

COMMIT;
