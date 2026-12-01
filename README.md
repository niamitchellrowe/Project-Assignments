# Project-Assignment 3 
SQL Assignment

Assignment 3 - I'm helping a candle shop owner get and analyse their data. the store owner wants to understand more about their customers, orders, and products. 
I've created a database to store the data and created separate tables with primary and foreign keys to normalise the db. 
I've inserted a table and run some SQL statements to retrieve the data.
The store owner wanted to identify his top 5 customers based on spend. I've used joins, inbuilt functions 'sum' to see the total amount spent per customer. [I saved the highest_spenders information to a new table so that the shop owner can review this in the future.] I used a limit clause to retrieve the top 5 customers.
Next the store owner wanted to reward loyal customers by assigning them different membership tiers based on their spend. I used Alter and update statements to do this. 
The store owner noticed that stock was getting low, so I created a stored procedure that will flag when quantity is less than 10.
This made the candle owner think about how much the cheapest item is to restock- I've used the min function to retrieve this data.
The logistics team reached out and asked for the full names, address and customer notes details so that they could ensure they ship products to customers. I used a concate function to group the first and last name of a customer.
The marketing team wanted a view of all customers' names. I created a view and used the reverse function to hide any customers who had opted out of marketing communications.
