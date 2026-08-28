EXPLAIN PLAN FOR
SELECT /*+ NO_MERGE */ o.order_id,o.order_date,o.order_status,ot.net_sales
FROM orders o JOIN vw_order_totals ot ON o.order_id = ot.order_id WHERE o.order_date >= TRUNC(ADD_MONTHS(SYSDATE,-3));

SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY());

SELECT index_name,table_name,uniqueness FROM user_indexes WHERE table_name IN ('ORDERS','ORDER_ITEMS','PRODUCTS');
