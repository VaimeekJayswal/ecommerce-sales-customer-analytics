SELECT SUM(line_net_sales) AS total_revenue FROM vw_pbi_sales_fact;

SELECT TRUNC(order_date,'MM') AS month_start, SUM(line_net_sales) AS revenue, COUNT(DISTINCT order_id) AS orders, ROUND(SUM(line_net_sales)/NULLIF(COUNT(DISTINCT order_id),0),2) AS average_order_value
FROM vw_pbi_sales_fact
GROUP BY TRUNC(order_date,'MM')
ORDER BY TRUNC(order_date,'MM');

SELECT month_start, revenue, LAG(revenue) OVER (ORDER BY month_start) AS previous_revenue,
CASE WHEN LAG(revenue) OVER (ORDER BY month_start) IS NULL THEN NULL ELSE ROUND((revenue - LAG(revenue) OVER (ORDER BY month_start))/NULLIF(LAG(revenue) OVER (ORDER BY month_start),0),4) END AS mom_growth
FROM (
 SELECT TRUNC(order_date,'MM') AS month_start,SUM(line_net_sales) AS revenue FROM vw_pbi_sales_fact GROUP BY TRUNC(order_date,'MM')
) t
ORDER BY month_start;

SELECT TRUNC(order_date,'YYYY') AS year_start, SUM(line_net_sales) AS revenue FROM vw_pbi_sales_fact GROUP BY TRUNC(order_date,'YYYY') ORDER BY year_start;

SELECT p.product_id,p.product_name,SUM(line_net_sales) AS revenue, RANK() OVER (ORDER BY SUM(line_net_sales) DESC) AS revenue_rank
FROM vw_pbi_sales_fact f JOIN vw_pbi_product_dim p ON f.product_id = p.product_id
GROUP BY p.product_id,p.product_name
ORDER BY revenue_rank FETCH FIRST 50 ROWS ONLY;

SELECT c.category_id,c.category_name,SUM(f.line_net_sales) AS revenue,DENSE_RANK() OVER (ORDER BY SUM(f.line_net_sales) DESC) AS category_rank
FROM vw_pbi_sales_fact f JOIN vw_pbi_product_dim p ON f.product_id = p.product_id JOIN categories c ON p.category_id = c.category_id
GROUP BY c.category_id,c.category_name
ORDER BY category_rank;

SELECT month_start,
SUM(revenue) OVER (ORDER BY month_start ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS rolling_3m_revenue
FROM (
 SELECT TRUNC(order_date,'MM') AS month_start,SUM(line_net_sales) AS revenue FROM vw_pbi_sales_fact GROUP BY TRUNC(order_date,'MM')
) t
ORDER BY month_start;