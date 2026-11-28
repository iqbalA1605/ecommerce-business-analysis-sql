USE ecommerce_business;
CREATE OR REPLACE VIEW vw_valid_sales_staging AS
SELECT DISTINCT TRIM(InvoiceNo) invoice_no, TRIM(StockCode) stock_code,
 NULLIF(TRIM(Description),'') description, CAST(TRIM(Quantity) AS SIGNED) quantity,
 STR_TO_DATE(TRIM(InvoiceDate),'%m/%d/%Y %H:%i') invoice_date,
 CAST(TRIM(UnitPrice) AS DECIMAL(12,2)) unit_price,
 CASE WHEN TRIM(CustomerID) REGEXP '^[0-9]+$'
      THEN CAST(TRIM(CustomerID) AS UNSIGNED) ELSE NULL END customer_id,
 TRIM(Country) country
FROM stg_online_retail
WHERE InvoiceNo IS NOT NULL AND TRIM(InvoiceNo)<>''
 AND StockCode IS NOT NULL AND TRIM(StockCode)<>''
 AND InvoiceDate IS NOT NULL
 AND Quantity IS NOT NULL AND TRIM(Quantity) REGEXP '^-?[0-9]+$'
 AND UnitPrice IS NOT NULL AND TRIM(UnitPrice) REGEXP '^[0-9]+([.][0-9]+)?$'
 AND Country IS NOT NULL AND TRIM(Country)<>''
 AND UPPER(TRIM(InvoiceNo)) NOT LIKE 'C%'
 AND CAST(TRIM(Quantity) AS SIGNED)>0
 AND CAST(TRIM(UnitPrice) AS DECIMAL(12,2))>0
 AND STR_TO_DATE(TRIM(InvoiceDate),'%m/%d/%Y %H:%i') IS NOT NULL;

SET FOREIGN_KEY_CHECKS=0;
TRUNCATE TABLE order_items; TRUNCATE TABLE orders;
TRUNCATE TABLE products; TRUNCATE TABLE customers;
SET FOREIGN_KEY_CHECKS=1;

INSERT INTO customers
SELECT customer_id, MAX(country) FROM vw_valid_sales_staging
WHERE customer_id IS NOT NULL GROUP BY customer_id;
INSERT INTO products
SELECT stock_code, MAX(description) FROM vw_valid_sales_staging GROUP BY stock_code;
INSERT INTO orders
SELECT invoice_no, MIN(invoice_date), MAX(customer_id), MAX(country)
FROM vw_valid_sales_staging GROUP BY invoice_no;
INSERT INTO order_items(invoice_no,stock_code,quantity,unit_price,revenue)
SELECT invoice_no,stock_code,quantity,unit_price,ROUND(quantity*unit_price,2)
FROM vw_valid_sales_staging;

SELECT 'customers' table_name,COUNT(*) row_count FROM customers
UNION ALL SELECT 'products',COUNT(*) FROM products
UNION ALL SELECT 'orders',COUNT(*) FROM orders
UNION ALL SELECT 'order_items',COUNT(*) FROM order_items;
