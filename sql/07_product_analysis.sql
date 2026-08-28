SELECT product_id,product_name,units_sold,revenue,gross_profit,
RANK() OVER (ORDER BY revenue DESC) AS overall_rank,
DENSE_RANK() OVER (PARTITION BY category_id ORDER BY revenue DESC) AS category_rank
FROM vw_product_performance ORDER BY overall_rank FETCH FIRST 100 ROWS ONLY;

SELECT category_id,category_name,SUM(units_sold) AS units,SUM(revenue) AS revenue,SUM(gross_profit) AS profit FROM vw_product_performance GROUP BY category_id,category_name ORDER BY revenue DESC;

SELECT product_id,product_name,revenue,AVG(revenue) OVER (PARTITION BY category_id) AS category_avg_revenue FROM vw_product_performance WHERE revenue IS NOT NULL ORDER BY revenue DESC FETCH FIRST 100 ROWS ONLY;

SELECT product_id,product_name,SUM(units_sold) AS units_sold,ROUND(SUM(revenue)/NULLIF(SUM(units_sold),0),2) AS avg_price_sold FROM vw_product_performance GROUP BY product_id,product_name ORDER BY units_sold DESC;
