SELECT COUNT(*) AS total_customers FROM customers;

SELECT COUNT(DISTINCT customer_id) AS purchasing_customers FROM orders WHERE order_status IN ('DELIVERED','RETURNED','SHIPPED');

SELECT signup_month, COUNT(*) AS new_customers FROM (
 SELECT TRUNC(signup_date,'MM') AS signup_month FROM customers
) GROUP BY signup_month ORDER BY signup_month;

SELECT customer_id, customer_name, lifetime_revenue, orders_count,
CASE WHEN lifetime_revenue >= (SELECT PERCENTILE_CONT(0.95) WITHIN GROUP (ORDER BY lifetime_revenue) FROM vw_customer_summary) THEN 'VIP'
     WHEN lifetime_revenue >= (SELECT PERCENTILE_CONT(0.75) WITHIN GROUP (ORDER BY lifetime_revenue) FROM vw_customer_summary) THEN 'HIGH VALUE'
     WHEN orders_count >= 5 THEN 'REGULAR'
     WHEN orders_count = 1 THEN 'ONE-TIME'
     ELSE 'OCCASIONAL' END AS segment
FROM vw_customer_summary;

SELECT customer_id, customer_name, lifetime_revenue, orders_count,
RANK() OVER (ORDER BY lifetime_revenue DESC) AS revenue_rank
FROM vw_customer_summary
ORDER BY revenue_rank FETCH FIRST 50 ROWS ONLY;

SELECT state, COUNT(DISTINCT customer_id) AS customers, SUM(lifetime_revenue) AS revenue FROM vw_customer_summary GROUP BY state ORDER BY revenue DESC;

SELECT customer_id, lifetime_revenue,
LAG(lifetime_revenue) OVER (ORDER BY lifetime_revenue) AS prev_lifetime
FROM vw_customer_summary
ORDER BY lifetime_revenue DESC;
