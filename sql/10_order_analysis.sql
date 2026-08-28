SELECT order_status, COUNT(*) AS orders FROM orders GROUP BY order_status;

SELECT sales_channel, COUNT(*) AS orders, ROUND(AVG(gross_sales),2) AS avg_order_gross FROM vw_order_totals GROUP BY sales_channel;

SELECT order_value_bucket, COUNT(*) AS orders, SUM(net_sales) AS revenue FROM (
 SELECT order_id, net_sales,
 CASE WHEN net_sales < 20 THEN 'LOW'
      WHEN net_sales < 100 THEN 'MEDIUM'
      WHEN net_sales < 500 THEN 'HIGH'
      ELSE 'VERY_HIGH' END AS order_value_bucket
 FROM vw_order_totals
) GROUP BY order_value_bucket ORDER BY revenue DESC;

SELECT order_id, COUNT(*) AS items_count FROM order_items GROUP BY order_id HAVING COUNT(*) > 10 ORDER BY items_count DESC;
