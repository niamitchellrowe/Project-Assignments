/*
Scenario: 

Assignment 3 - I'm helping a candle shop owner get and analyse their data. the store owner wants to understand more about their customers, orders, and products. 
I've created a database to store the data and created separate tables with primary and foreign keys to normalise the db. 
I've inserted a table and run some SQL statements to retrieve the data.
The store owner wanted to identify his top 5 customers based on spend. I've used joins, inbuilt functions 'sum' to see the total amount spent per customer. [I saved the highest_spenders information to a new table so that the shop owner can review this in the future.] I used a limit clasure to retrieve the top 5 customers.
Next the store owner wanted to reward loyal customers by assigning them different membership tiers based on their spend. I used Alter and update statements to do this. 
The store owner noticed that stock was getting low, so I created a stored procedure that will flag when quantity is less than 10.
This made the candle owner think about how much the cheapest item is to restock- I've used the min function to retrieve this data.
The logistics team reached out and asked for the full names, address and customer notes details so that they could ensure they ship products to customers. I used a concate function to group the first and last name of a customer.
The marketing team wanted a view of all customers' names. I created a view and used the reverse function to hide any customers who had opted out of marketing communications.
*/

-- Adding a drop statement. If there are any duplicate DBs these will be dropped so that the following queries can run.

DROP DATABASE IF EXISTS candle_shop;

-- i'm creating a database, table and then altering the table to set the primary key.

CREATE DATABASE candle_shop;

-- adding another drop statement to remove any existing duplicate tables.

USE candle_shop;
DROP TABLE IF EXISTS customers;

-- using a varchar for phone so that sql does not remove leading 0s in the future - data intergrity

-- creating a table and using my first constraint = not null
CREATE TABLE customers
(customer_id INT NOT NULL AUTO_INCREMENT,
first_name VARCHAR(50) NOT NULL,
last_name VARCHAR (50) NOT NULL,
birthday DATE,
address VARCHAR(250) NOT NULL,
city VARCHAR (50) NOT NULL,
phone VARCHAR(50),
marketing_opt_in BOOLEAN,
PRIMARY KEY (`customer_id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- ALTER TABLE customers
-- ADD CONSTRAINT
-- PRIMARY KEY (customer_id);

-- I'm creating a table and adding a constraint into the table (unique and check). The unique contraint will ensure all of the products have different prices and the check constraint will check if an item has low stock.
CREATE TABLE products
(product_id INT PRIMARY KEY AUTO_INCREMENT,
product_name VARCHAR (50),
quantity INT,
size VARCHAR(50),
unit_price DECIMAL (5,2),
CONSTRAINT unique_unit_price UNIQUE (unit_price),
fees DECIMAL(5,2)
-- low_stock BOOLEAN, 
-- CONSTRAINT chk_low_stock CHECK (quantity < 12)
);

-- I'm creating the table and assigning the primary and 2 foregin keys within the same CREATE statement.
CREATE TABLE orders
(order_id INT PRIMARY KEY AUTO_INCREMENT,
product_id INT NOT NULL,
customer_id INT NOT NULL,
order_date DATE NOT NULL,
order_time TIMESTAMP,
status varchar(50),
shipped BOOLEAN,
shipped_date DATE,
customer_notes VARCHAR(100),
FOREIGN KEY(product_id) REFERENCES products(product_id),
FOREIGN KEY(customer_id) REFERENCES customers(customer_id)

);

-- Now that the tables are created I'm inserting data into them:

-- first i will insert data into the customer table -- I generated the dummy data from 'https://filldb.info/dummy/step1'

INSERT INTO customers VALUES  
		(1, 'Jody', 'Kessler', '2014-10-16', '9 Schuppe Manor\nNew Lessie\nSL2 6CX', 'East Ozella', 447700900014, FALSE),
		(2, 'Jake', 'Douglas', '2023-07-17', '269 Golden Circle\nSouth Elishaburgh\nMB26 3UM', 'Ricefort', 447700900003, FALSE),
		(3, 'Orland', 'Homenick', '2021-06-23', '8 Dibbert Unions\nSouth Christy\nWW5Y 6JM', 'Norbertside', 447700900019, TRUE),
		(4, 'Roscoe', 'Zemlak', '1997-06-11', '912 Kirk Spring\nLake Dennisfort\nN3N 1GR', 'East Alexandreburgh', 447700900010, TRUE),
		(5, 'Alverta', 'Kessler', '1978-07-04', '91 Gretchen Bypass\nOrloport\nWB87 1CV', 'West Urbanside', 447700900001, FALSE),
		(6, 'Damien', 'Kuvalis', '2020-08-28', '090 Altenwerth Fork\nWest Robertabury\nMZ98 4US', 'Royfort', 447700900018, FALSE),
		(7, 'Darrion', 'Kilback', '2021-03-11', '15 Susanna Valleys\nNorth Josefina\nBR8T 8BI', 'South Idellbury', 447700900007, FALSE),
		(8, 'Letitia', 'Spinka', '2018-12-30', '13 Orie Viaduct\nSouth Shakiramouth\nJY0 0RY', 'New Javonte', 447700900012, FALSE),
		(9, 'Donavon', 'Predovic', '1977-07-11', '898 Bednar Mountains\nGracielaland\nJY7 9XG', 'Bradtkestad', 447700900005, TRUE),
		(10, 'Minerva', 'Frami', '2020-12-16', '6 Eldred Lakes\nEast Anya\nWV1L 0DD', 'Osinskiburgh', 447700900020, TRUE),
		(11, 'Mia', 'Bins', '2008-07-18', 'Studio 14s\nWatsica Estate\nMortonburgh\nPU0 0CR', 'Carlieton', 447700900004, TRUE),
		(12, 'Vernice', 'Mayer', '1973-12-13', '8 Runolfsson Plains\nCrawfordhaven\nDR91 1IC', 'South Zakary', 447700900017, TRUE),
		(13, 'Malcolm', 'Ernser', '1990-12-26', 'Studio 04\nDuane Mountains\nLudwigberg\nI0O 0TP', 'Santinachester', 447700900011, TRUE),
		(14, 'Daija', 'Balistreri', '1975-01-25', '3 Madyson Roads\nMacejkovicberg\nNK50 1GX', 'East Vernland', 447700900002, TRUE),
		(15, 'Ashly', 'Kozey', '1997-05-22', '956 Prudence Loaf\nNyasiachester\nUQ6T 3TB', 'Alexandrinestad', 447700900016, TRUE),
		(16, 'Cristopher', 'Murphy', '1988-02-04', '05 Ferry Plaza\nWest Mariomouth\nW5Z 2TA', 'East Sarina', 447700900006, TRUE),
		(17, 'Eldora', 'Kassulke', '1990-11-25', 'Studio 73\nElmore Lights\nKertzmannton\nDR01 4QD', 'Gabemouth', 447700900015, FALSE),
		(18, 'Omer', 'Heller', '2019-05-16', 'Flat 85p\nLisa Club\nSouth Jed\nS2Q 9VC', 'West Malloryside', 447700900008, FALSE),
		(19, 'Glenda', 'Lindgren', '1998-12-20', 'Studio 72\nBruen Gateway\nDoyleberg\nQP0 6RI', 'Penelopetown', 447700900009, TRUE),
		(20, 'Norris', 'Kiehn', '1982-02-10', '8 Alysa Vista\nKshlerintown\nJL0 3CR', 'Abshiremouth', 447700900013, FALSE);


INSERT INTO products VALUES
				(1,'jasmine small candle', 32,'90ml',1.12,0.10),
				(2,'jasmine standard candle',56,'150ml',7.59,0.70),
				(3,'jasmine large candle',7,'300ml',32.45,0.68),
				(4,'sandwood & pine small candle',13,'90ml',3.00,0.10),
				(5,'sandwood & pine standard candle',6,'150ml',6.59,0.70),
				(6,'sandwood & pine large candle',50,'300ml',29.99,0.68),
				(7,'fresh linen small candle',23,'90ml',5.41,0.32),
				(8,'fresh linen standard candle',23,'150ml',10.00,0.12),
				(9,'fresh linen large candle',0,'300ml',35.87,0.56),
				(10,'tealight',30,'12ml',1.00,0.05);
                
            
INSERT INTO `orders` VALUES
				(1,10,2,'2025-01-20','2025-01-20 14:17:00','delivery attempted',TRUE,'2025-01-23','Leave at front door if no answer.'),
				(2,8,14,'2024-10-30','2024-10-30 09:42:00','shipped',TRUE,'2024-11-03','Ring bell twice, please.'),
				(3,6,17,'2025-07-14','2025-07-14 16:05:00','in transit',TRUE,'2025-07-18','Leave with neighbour at number 12.'),
				(4,9,19,'2024-12-29','2024-12-29 11:33:00','delivery delayed',TRUE,'2025-01-02','Please call before delivery.'),
				(5,6,15,'2024-10-04','2024-10-04 08:26:00','shipped',TRUE,'2024-10-07','Behind the bin if I’m not home.'),
				(6,7,19,'2024-11-16','2024-11-16 13:58:00','delivery attempted',TRUE,'2024-11-20',NULL),
				(7,6,4,'2025-03-22','2025-03-22 10:14:00','in transit',TRUE,'2025-03-26','Use side gate for access.'),
				(8,1,3,'2025-04-27','2025-04-27 15:47:00','delivery delayed',TRUE,'2025-05-01','Do not leave with reception.'),
				(9,7,14,'2025-05-28','2025-05-28 12:39:00','shipped',TRUE,'2025-06-01','Leave in porch if raining.'),
				(10,8,14,'2025-07-23','2025-07-23 17:21:00','in transit',TRUE,'2025-07-27',NULL),
				(11,10,19,'2025-02-28','2025-02-28 09:03:00','delivery attempted',TRUE,'2025-03-03','Please deliver after 5pm.'),
				(12,1,19,'2025-09-10','2025-09-10 14:55:00','shipped',TRUE,'2025-09-14','Call if gate is locked.'),
				(13,7,16,'2024-11-10','2024-11-10 07:44:00','delivery delayed',TRUE,'2024-11-13','Leave in garage if open.'),
				(14,2,6,'2025-04-11','2025-04-11 16:32:00','shipped',TRUE,'2025-04-15',NULL),
				(15,4,12,'2025-03-24','2025-03-24 10:18:00','in transit',TRUE,'2025-03-28','Don’t knock, baby sleeping.'),
				(16,2,9,'2024-12-23','2024-12-23 13:07:00','delivery attempted',TRUE,'2024-12-27','Leave with concierge.'),
				(17,6,5,'2025-03-14','2025-03-14 08:59:00','shipped',TRUE,'2025-03-18','Please leave by back door.'),
				(18,2,5,'2024-11-15','2024-11-15 15:36:00','delivery delayed',TRUE,'2024-11-19',NULL),
				(19,1,9,'2024-10-29','2024-10-29 12:11:00','in transit',TRUE,'2024-11-02','Leave in shed if unlocked.'),
				(20,8,18,'2025-08-06','2025-08-06 11:29:00','shipped',TRUE,'2025-08-10','Please don’t bend parcel.'),
				(21,1,17,'2025-05-09','2025-05-09 14:43:00','delivery attempted',TRUE,'2025-05-13','Leave with flat 2 next door.'),
				(22,10,15,'2025-01-24','2025-01-24 09:50:00','in transit',TRUE,'2025-01-28',NULL),
				(23,8,2,'2025-01-01','2025-01-01 07:25:00','delivery delayed',TRUE,'2025-01-04','Please don’t leave unattended.'),
				(24,4,16,'2025-03-05','2025-03-05 13:41:00','shipped',TRUE,'2025-03-09','Knock loudly, doorbell broken.'),
				(25,5,8,'2025-02-25','2025-02-25 10:06:00','delivery attempted',TRUE,'2025-03-01',NULL),
				(26,6,5,'2025-08-05','2025-08-05 16:28:00','in transit',TRUE,'2025-08-09','Leave in hallway cupboard.'),
				(27,2,1,'2025-04-23','2025-04-23 08:15:00','delivery delayed',TRUE,'2025-04-27','Please deliver before noon.'),
				(28,9,20,'2024-12-19','2024-12-19 12:52:00','shipped',TRUE,'2024-12-23','Leave with shop next door.'),
				(29,5,14,'2024-10-22','2024-10-22 15:39:00','delivery attempted',TRUE,'2024-10-26',NULL),
				(30,10,3,'2024-11-04','2024-11-04 09:22:00','shipped',TRUE,'2024-11-08','Please call on arrival.');

-- retrieveing data to checked that it has been inserted into my tables.
USE candle_shop;

-- SELECT * FROM customers;
-- SELECT * FROM orders;
-- SELECT * FROM products;


-- The candle shop owner wants to identify the top 5 spenders.  I will create a view of all customer purcharses, create a new table and return the results as a query.
-- 1) Created a join to see orders and product prices.
CREATE VIEW vm_customer_purchases AS
	SELECT 
		order_id, 
		o.product_id, 
		customer_id,
		product_name,
		unit_price
	FROM orders o
	JOIN products p
	ON o.product_id = p.product_id;

-- 2) aggregate function to review the total spend by customer and create a table.
CREATE TABLE highest_spenders AS    
SELECT 
customer_id, 
SUM(unit_price) AS 'amount_spent'
FROM vm_customer_purchases 
GROUP BY customer_id
ORDER BY (SUM(unit_price)) desc;

-- View the top 5 spenders and their names.
SELECT 
c.first_name,
c.last_name,
amount_spent
FROM highest_spenders h
JOIN customers c
ON h.customer_id = c.customer_id
LIMIT 5;

-- Now the candle shop owner wants to add loyalty information to the highest spenders table. Customers will be assigned different loyalty tiers dependant on their total spend.

ALTER TABLE highest_spenders
ADD COLUMN loyalty VARCHAR(10);
SELECT * FROM highest_spenders;


-- UPDATE highest_spenders
-- SET loyalty = 'Gold'
-- WHERE amount_spent > 30.00;

-- UPDATE highest_spenders
-- SET loyalty = 'Silver'
-- WHERE amount_spent >=20 AND amount_spent <=29.99;

-- UPDATE highest_spenders
-- SET loyalty = 'Bronze'
-- WHERE amount_spent <=19;

-- querying the table.
SELECT * FROM highest_spenders;

-- The shop owner wants to see which products are low in stock. If a product has less than 10 quantity it's considered low stock. Below I'm using a stored procedure to retrieve this data.
-- DELIMITER $$
-- CREATE PROCEDURE get_low_stock()
-- BEGIN
-- SELECT * 
-- FROM products
-- WHERE Quantity < 10;
-- END $$
-- DELIMITER ;

-- CALL get_low_stock()

-- The candle shop owner wants to restock the product range. He wants to know how much (per unit)the cheapest product costs to restock. I will use the fees column to find this information.
-- USE candle_shop;
-- SELECT
-- MIN(fees) 
-- FROM products;


-- The logistics team need to see the full name of the customer,their address details, marketing info and any order notes. I will use an inbuilt function and select statement for this.
-- SELECT 
-- CONCAT(first_name,' ', last_name) AS full_name,
-- address,
-- marketing_opt_in,
-- o.customer_notes
-- FROM customers c
-- JOIN orders o
-- ON c.customer_id = o.customer_id;

-- Lastly the marketing team would like a view of all customer first names.
-- To protect the discretion of customers that have opted out of marketing i will use an inbuilt function to hide their personal info.
-- CREATE VIEW customer_insights AS
-- SELECT REVERSE(first_name)
-- FROM customers
-- WHERE marketing_opt_in != 'True'
-- UNION
-- SELECT first_name
-- FROM customers
-- WHERE marketing_opt_in = 'True'
