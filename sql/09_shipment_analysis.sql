SELECT COUNT(*) AS total_shipments, SUM(CASE WHEN shipment_status='DELIVERED' THEN 1 ELSE 0 END) AS delivered, SUM(CASE WHEN shipment_status='RETURNED' THEN 1 ELSE 0 END) AS returned FROM shipments;

SELECT carrier, AVG(delivered_date - shipped_date) AS avg_delivery_days, SUM(CASE WHEN delivered_date <= expected_delivery_date THEN 1 ELSE 0 END) AS on_time_count, COUNT(*) AS total FROM shipments GROUP BY carrier ORDER BY avg_delivery_days;

SELECT TRUNC(shipped_date,'MM') AS month, COUNT(*) AS shipments, SUM(CASE WHEN delivered_date <= expected_delivery_date THEN 1 ELSE 0 END) AS on_time FROM shipments GROUP BY TRUNC(shipped_date,'MM') ORDER BY month;

SELECT o.order_id,o.order_status,s.shipment_status,s.shipped_date,s.expected_delivery_date,s.delivered_date FROM orders o JOIN shipments s ON o.order_id = s.order_id WHERE s.delivered_date IS NULL OR s.delivered_date < s.shipped_date;
