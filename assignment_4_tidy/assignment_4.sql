DROP DATABASE IF EXISTS ecommerce;
CREATE DATABASE ecommerce;
USE ecommerce;

DROP TABLE IF EXISTS transactions_data;
CREATE TABLE transactions_data
(customer_name VARCHAR(200),
payment_method VARCHAR(200)
);

-- Dummy data - I've written this dummy data myself - no tools were used.
INSERT INTO transactions_data(customer_name, payment_method)
VALUES('Angela Yung', 'Paypal'),
('Chris Chispin', 'Credit Card'),
('Sussie Smith', 'Debit Card'),
('Tom Harry', 'Cash');