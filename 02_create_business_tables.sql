USE ecommerce_business;
SET FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS order_items; DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products; DROP TABLE IF EXISTS customers;
SET FOREIGN_KEY_CHECKS=1;
CREATE TABLE customers(customer_id BIGINT PRIMARY KEY, country VARCHAR(100));
CREATE TABLE products(stock_code VARCHAR(30) PRIMARY KEY, description TEXT);
CREATE TABLE orders(
 invoice_no VARCHAR(20) PRIMARY KEY, invoice_date DATETIME NOT NULL,
 customer_id BIGINT NULL, country VARCHAR(100) NOT NULL,
 FOREIGN KEY(customer_id) REFERENCES customers(customer_id)
);
CREATE TABLE order_items(
 order_item_id BIGINT AUTO_INCREMENT PRIMARY KEY, invoice_no VARCHAR(20) NOT NULL,
 stock_code VARCHAR(30) NOT NULL, quantity INT NOT NULL,
 unit_price DECIMAL(12,2) NOT NULL, revenue DECIMAL(14,2) NOT NULL,
 FOREIGN KEY(invoice_no) REFERENCES orders(invoice_no),
 FOREIGN KEY(stock_code) REFERENCES products(stock_code)
);
CREATE INDEX idx_orders_date ON orders(invoice_date);
CREATE INDEX idx_orders_country ON orders(country);
CREATE INDEX idx_orders_customer ON orders(customer_id);
