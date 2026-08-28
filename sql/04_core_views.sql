CREATE OR REPLACE VIEW vw_order_totals AS
SELECT o.order_id,o.customer_id,o.order_date,o.order_status,o.sales_channel,
SUM(oi.quantity * oi.unit_price) AS gross_sales,
SUM(oi.quantity * oi.unit_price * oi.discount_pct) AS discount_amount,
SUM(oi.quantity * oi.unit_price * (1 - oi.discount_pct)) AS net_sales,
SUM(oi.quantity * p.unit_cost) AS cost_amount,
SUM(oi.quantity * oi.unit_price * (1 - oi.discount_pct)) - SUM(oi.quantity * p.unit_cost) AS gross_profit
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
GROUP BY o.order_id,o.customer_id,o.order_date,o.order_status,o.sales_channel;

CREATE OR REPLACE VIEW vw_customer_summary AS
SELECT c.customer_id,c.first_name||' '||c.last_name AS customer_name,c.city,c.state,c.country,c.signup_date,
NVL(SUM(vs.net_sales),0) AS lifetime_revenue,
COUNT(DISTINCT vs.order_id) AS orders_count
FROM customers c
LEFT JOIN vw_order_totals vs ON c.customer_id = vs.customer_id
GROUP BY c.customer_id,c.first_name||' '||c.last_name,c.city,c.state,c.country,c.signup_date;

CREATE OR REPLACE VIEW vw_product_performance AS
SELECT p.product_id,p.product_name,p.sku,p.category_id,c.category_name,p.unit_price,p.unit_cost,
SUM(oi.quantity) AS units_sold,
SUM(oi.quantity * oi.unit_price * (1 - oi.discount_pct)) AS revenue,
SUM(oi.quantity * p.unit_cost) AS cost_amount,
SUM(oi.quantity * oi.unit_price * (1 - oi.discount_pct)) - SUM(oi.quantity * p.unit_cost) AS gross_profit
FROM products p
LEFT JOIN categories c ON p.category_id = c.category_id
LEFT JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_id,p.product_name,p.sku,p.category_id,c.category_name,p.unit_price,p.unit_cost;

CREATE OR REPLACE VIEW vw_monthly_sales AS
SELECT TRUNC(order_date,'MM') AS month_start,
COUNT(DISTINCT order_id) AS order_count,
SUM(net_sales) AS revenue,
SUM(gross_profit) AS gross_profit
FROM vw_order_totals
GROUP BY TRUNC(order_date,'MM')
;

COMMIT;
