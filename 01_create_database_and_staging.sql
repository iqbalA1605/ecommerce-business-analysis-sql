CREATE DATABASE IF NOT EXISTS ecommerce_business;
USE ecommerce_business;
DROP TABLE IF EXISTS stg_online_retail;
CREATE TABLE stg_online_retail (
 InvoiceNo VARCHAR(20), StockCode VARCHAR(30), Description TEXT,
 Quantity VARCHAR(30), InvoiceDate VARCHAR(40), UnitPrice VARCHAR(30),
 CustomerID VARCHAR(30), Country VARCHAR(100)
);
DESCRIBE stg_online_retail;
