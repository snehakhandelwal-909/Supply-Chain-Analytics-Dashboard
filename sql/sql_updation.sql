SELECT COUNT(*) AS total_rows
FROM orders;
DESCRIBE orders;
SELECT
SUM(real_shipping_days IS NULL) AS real_shipping_days_null,
SUM(schedule_shipping_days IS NULL) AS schedule_shipping_days_null,
SUM(benefit_per_order IS NULL) AS benefit_per_order_null,
SUM(sales_per_customer IS NULL) AS sales_per_customer_null,
SUM(delivery_status IS NULL) AS delivery_status_null,
SUM(category_name IS NULL) AS category_name_null,
SUM(customer_city IS NULL) AS customer_city_null,
SUM(product_name IS NULL) AS product_name_null,
SUM(sales IS NULL) AS sales_null,
SUM(order_profit_per_order IS NULL) AS profit_null
FROM orders;

SELECT
COUNT(*) AS total_rows,
COUNT(DISTINCT order_id) AS unique_orders
FROM orders;

SELECT DISTINCT category_name
FROM orders
ORDER BY category_name;

SELECT shipping_mode,
COUNT(*) AS total_orders
FROM orders
GROUP BY shipping_mode;

SELECT delivery_status,
COUNT(*) AS total_orders
FROM orders
GROUP BY delivery_status;

UPDATE orders
SET shipping_mode = 'Standard Class'
WHERE shipping_mode = 'standard-class';

SELECT shipping_mode, COUNT(*)
FROM orders
GROUP BY shipping_mode;

select order_state,count(*) from orders group by order_state;