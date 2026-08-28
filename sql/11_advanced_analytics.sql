SELECT order_date, SUM(net_sales) OVER (ORDER BY order_date ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS running_revenue FROM vw_order_totals ORDER BY order_date FETCH FIRST 1000 ROWS ONLY;

SELECT month_start, revenue, ROUND(AVG(revenue) OVER (ORDER BY month_start ROWS BETWEEN 2 PRECEDING AND CURRENT ROW),2) AS moving_avg_3m FROM (
 SELECT TRUNC(order_date,'MM') AS month_start,SUM(net_sales) AS revenue FROM vw_order_totals GROUP BY TRUNC(order_date,'MM')
) t ORDER BY month_start;

SELECT customer_id, order_date, net_sales, LAG(net_sales) OVER (PARTITION BY customer_id ORDER BY order_date) AS prev_order_amount FROM vw_order_totals WHERE customer_id IS NOT NULL ORDER BY customer_id,order_date;

SELECT product_id, SUM(quantity) AS units_sold, SUM(quantity * unit_price * (1-discount_pct)) AS revenue, RANK() OVER (PARTITION BY category_id ORDER BY SUM(quantity * unit_price * (1-discount_pct)) DESC) AS product_rank_in_category FROM (
 SELECT oi.product_id,oi.quantity,oi.unit_price,oi.discount_pct,p.category_id FROM order_items oi JOIN products p ON oi.product_id = p.product_id
) GROUP BY product_id,category_id ORDER BY product_rank_in_category FETCH FIRST 200 ROWS ONLY;
