SELECT COUNT(*) AS total_payments, SUM(CASE WHEN payment_status = 'SUCCESS' THEN 1 ELSE 0 END) AS successful_payments, SUM(CASE WHEN payment_status = 'FAILED' THEN 1 ELSE 0 END) AS failed_payments, SUM(CASE WHEN payment_status = 'REFUNDED' THEN 1 ELSE 0 END) AS refunded_payments FROM payments;

SELECT payment_method, COUNT(*) AS attempts, SUM(CASE WHEN payment_status='SUCCESS' THEN 1 ELSE 0 END) AS success_count, ROUND(SUM(CASE WHEN payment_status='SUCCESS' THEN 1 ELSE 0 END)/NULLIF(COUNT(*),0),4) AS success_rate FROM payments GROUP BY payment_method ORDER BY success_rate DESC;

SELECT TRUNC(payment_date,'MM') AS month, COUNT(*) AS attempts, SUM(CASE WHEN payment_status='FAILED' THEN 1 ELSE 0 END) AS failed FROM payments GROUP BY TRUNC(payment_date,'MM') ORDER BY month;

SELECT p.payment_method, ROUND(AVG(p.payment_amount),2) AS avg_amount FROM payments p GROUP BY p.payment_method ORDER BY avg_amount DESC;
