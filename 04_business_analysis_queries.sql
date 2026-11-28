USE ecommerce_business;
-- Q1: Preview
SELECT * FROM orders LIMIT 10;
-- Q2: Business KPIs (aggregates + JOIN)
SELECT ROUND(SUM(i.revenue),2) total_revenue_gbp,
 COUNT(DISTINCT o.invoice_no) completed_orders,
 COUNT(DISTINCT o.customer_id) identified_customers,
 COUNT(DISTINCT i.stock_code) distinct_products
FROM orders o JOIN order_items i ON o.invoice_no=i.invoice_no;
-- Q3: Monthly revenue
SELECT DATE_FORMAT(o.invoice_date,'%Y-%m') sales_month,
 ROUND(SUM(i.revenue),2) monthly_revenue_gbp,
 COUNT(DISTINCT o.invoice_no) number_of_orders
FROM orders o JOIN order_items i ON o.invoice_no=i.invoice_no
GROUP BY DATE_FORMAT(o.invoice_date,'%Y-%m') ORDER BY sales_month;
-- Q4: Top products
SELECT p.stock_code,p.description,ROUND(SUM(i.revenue),2) revenue_gbp,
 SUM(i.quantity) units_sold
FROM products p JOIN order_items i ON p.stock_code=i.stock_code
GROUP BY p.stock_code,p.description ORDER BY revenue_gbp DESC LIMIT 10;
-- Q5: Country performance
SELECT o.country,ROUND(SUM(i.revenue),2) revenue_gbp,
 COUNT(DISTINCT o.invoice_no) orders_count
FROM orders o JOIN order_items i ON o.invoice_no=i.invoice_no
GROUP BY o.country ORDER BY revenue_gbp DESC LIMIT 10;
-- Q6: Top identified customers
SELECT c.customer_id,c.country,ROUND(SUM(i.revenue),2) customer_revenue_gbp,
 COUNT(DISTINCT o.invoice_no) orders_count
FROM customers c JOIN orders o ON c.customer_id=o.customer_id
JOIN order_items i ON o.invoice_no=i.invoice_no
GROUP BY c.customer_id,c.country ORDER BY customer_revenue_gbp DESC LIMIT 10;
-- Q7: Average order value
SELECT ROUND(AVG(order_total),2) average_order_value_gbp FROM
 (SELECT o.invoice_no,SUM(i.revenue) order_total FROM orders o
  JOIN order_items i ON o.invoice_no=i.invoice_no GROUP BY o.invoice_no) x;
-- Q8: WHERE + ORDER BY
SELECT o.invoice_no,o.invoice_date,o.country,ROUND(SUM(i.revenue),2) order_revenue
FROM orders o JOIN order_items i ON o.invoice_no=i.invoice_no
WHERE o.country='United Kingdom'
GROUP BY o.invoice_no,o.invoice_date,o.country
ORDER BY order_revenue DESC LIMIT 20;
-- Q9: HAVING
SELECT o.invoice_no,o.country,ROUND(SUM(i.revenue),2) order_revenue
FROM orders o JOIN order_items i ON o.invoice_no=i.invoice_no
GROUP BY o.invoice_no,o.country HAVING SUM(i.revenue)>1000
ORDER BY order_revenue DESC;
-- Q10: Daily sales
SELECT DATE(o.invoice_date) sales_date,ROUND(SUM(i.revenue),2) daily_revenue,
 COUNT(DISTINCT o.invoice_no) daily_orders
FROM orders o JOIN order_items i ON o.invoice_no=i.invoice_no
GROUP BY DATE(o.invoice_date) ORDER BY sales_date;
-- Q11: Product performance by country (3-table JOIN)
SELECT o.country,p.stock_code,p.description,SUM(i.quantity) units_sold,
 ROUND(SUM(i.revenue),2) revenue_gbp
FROM orders o JOIN order_items i ON o.invoice_no=i.invoice_no
JOIN products p ON i.stock_code=p.stock_code
GROUP BY o.country,p.stock_code,p.description ORDER BY revenue_gbp DESC LIMIT 20;
-- Q12: Customer order frequency
SELECT c.customer_id,COUNT(DISTINCT o.invoice_no) order_count,
 ROUND(SUM(i.revenue),2) lifetime_revenue_gbp
FROM customers c JOIN orders o ON c.customer_id=o.customer_id
JOIN order_items i ON o.invoice_no=i.invoice_no
GROUP BY c.customer_id ORDER BY order_count DESC,lifetime_revenue_gbp DESC LIMIT 20;
-- Q13: Weekday performance
SELECT DAYNAME(o.invoice_date) weekday_name,DAYOFWEEK(o.invoice_date) weekday_number,
 ROUND(SUM(i.revenue),2) revenue_gbp
FROM orders o JOIN order_items i ON o.invoice_no=i.invoice_no
GROUP BY weekday_name,weekday_number ORDER BY weekday_number;
-- Q14: Orders without customer IDs
SELECT COUNT(DISTINCT o.invoice_no) orders_without_customer_id,
 ROUND(SUM(i.revenue),2) revenue_without_customer_id_gbp
FROM orders o JOIN order_items i ON o.invoice_no=i.invoice_no
WHERE o.customer_id IS NULL;
-- Q15: Data-quality counts
SELECT (SELECT COUNT(*) FROM stg_online_retail) raw_rows,
 (SELECT COUNT(*) FROM vw_valid_sales_staging) valid_sales_rows,
 (SELECT COUNT(*) FROM orders) loaded_orders,
 (SELECT COUNT(*) FROM order_items) loaded_order_lines;
