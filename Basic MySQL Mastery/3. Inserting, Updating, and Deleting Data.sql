-- ======= // Inserting, Updating, and Deleting Data // ============ 


-- ------------- // Column Attributes // -----------------------
-- 1. If we see the table attributes then we can find that to insert firstname we are using VARCHAR(50), this means VARIABLE CHARACTER (50). It means string string length upto 50 Values.
-- 2. Also, we can specify CHAR(50) but if any string is of about 5 character then it will utilize the first 5 place and the rest 45 will be reserved. But in VARCHAR is doen't fuction like this.
-- 3. The "Primary Key" values are unique values which are uniquely identified over the table.
-- 4. If we sepecify "NOT NULL" means it can't have empty values. (Primary key will never have Null Values so we have to specify NOT NULL).
-- 5. We AI "(Auto Increment)" attributes as well which will be specified in primary key, as soon as we pass some values it will by default increase the numbering style records (E.g; We have 10 record and soon we put 11, the primary key will automatically the next values to it)
-- 6. We also have default values, if we don't give any values/data to the column then it automatically assign the box with NULL Values.




-- ------------- // Inserting a Row // -----------------------
-- 1. If you see the 1st query we can see that I have specified the customers table and then we are passing the values in "()" and "DEFAULT" specifies that it will automatically assing new unique values. (See attributes exlaination)
-- 2. The reason why we use fixed values in primary key because we don't know that values is being duplicated or not. Always DEFAULT is best to get unique values for your primary key.
-- 3. If you see the 2nd query, I have specified in different way by giving the name of columns and now we don't have to specify Deafult/NUll/Expression in the query.
INSERT INTO customers
	VALUES (
		DEFAULT,                 -- The values should be uniques so I am using as Default (It automatically assign unique values)
		'Vickey', 			 -- First name string values
		'Rajpoot',			 -- Last name string values
		'1786-06-02',            -- Give DOB for the customer (Always remember any kind of string & date values must be in single'' or double quotes'')
		NULL,				 -- If we don't specify NUll, then it will automatically specify NULL for blank values because in the table attributes we have specified Default/Expression as NULL.
		'Yelahanka',
		'Bangalore',
		'IN',
		DEFAULT);			 -- This is points attributes section and here also if we don't specify anything then by default it will take points as 0 because in the table attributes we have specified Default/Expression as 0.
      -- OR
INSERT INTO customers (
		first_name,
            last_name,
            birth_date,
            address,
            city,
            state)
	VALUES (
		'Rahul',			-- The customer_id is not specified and it will automatically give one unique id to the entered data!
		'Rajpoot',			-- The NULL (empty value), DEFAULT (empty/unique value) & any Expression (nothing specified, what to fill) is automatically taken from the attributes specified!
		'1786-06-07',
		'Yelahanaka',
		'Bangalore',
		'KA');




-- ------------- // Inserting Multiple Rows // -----------------------
-- 1. If you see the 1st query, this specify how to insert multiple vales at one go in a column.
-- 2. Shippers table has 2-column (shipper_id and name). shipper_id is unique key & is set to auto increment so no need to specify nay value, it will automatically do it.
INSERT INTO shippers (name)
	VALUES ('shipper 1'),			-- Each value with in the bracket "()" specify a row of data!
		 ('shippers 2'),
             ('shippers 3');
      
	


-- ------------- // Creating a Copy of a Table (Insert data into multiple tables) // -----------------------
-- 1. Now in the below query we can see that orders table has 2-unique keys (order_id [set to auto increment] & product_id [coming from product table}).
-- 2. "LAST_INSERT_ID" is kind of function called in sql when ever required to get last value inserted inthe table.
-- 3. We can use SELECT LAST_INSERT_ID() to get the last inserted values.
INSERT INTO orders (customer_id, order_date, status)		-- Order_id will be auto incremented (AI) because of primary key!
	VALUES (1, '2016-06-20', 1);
INSERT INTO order_items							-- Order_items tables also has order_id and it should point to orders table (orders_id)!
	VALUES 
		(LAST_INSERT_ID(), 1, 1, 1.55),			-- Here the order_id is passed based on last input value from the 1st query and then update the value by calling the second query!
            (LAST_INSERT_ID(), 2, 1, 3.55);			-- "LAST_INSERT_ID" gives you the last entered values into orders table!		



 
 -- -------------// Creating a Copy of a Table // -----------------------
-- 1. We cannot insert the same values into our new table, becuase it is time consuming and this query will help to copy entire table to new table but miss any kind of attributes.
-- 2. Now to overcome from this problem we use sub-query and it is very powerfull in adding any kind of attributes when we copy tables. (see 2nd query)
-- 3. We can use sub query into INSERT statement and it allows us to have much control on it! 
CREATE TABLE orders_new AS					-- New table name is orders_new and passing argument AS to get values from select clause!
SELECT * FROM orders;						-- It will get all the values from table orders, but it will miss all the primary key or NULL value or any other specified attribute values!
-- OR
INSERT INTO orders_new						-- Only the first line is different and the second line is normal select statement!
SELECT *
FROM orders 
WHERE order_date < '2019-01-01';				-- Will copy all the orders placed before 2019-01-01 and will place in new table!




 -- -------------// Updating a Single Row // -----------------------
-- 1. To update any data or row in a table we use this UPDATE command and it very simple to do it (see 1st query).
-- 2. 2nd query to revert all the changes back.
-- 3. 3rd query is to use expression and update the table.
UPDATE invoices
SET payment_total  = 10, payment_date = '2019-04-10'
WHERE invoice_id = 1;						 -- We are changing the value of payment & date for invoice_id (1)!
-- OR
UPDATE invoices
SET payment_total = DEFAULT, payment_date = NULL	-- Reverting back all the changes (payment_date attributes is set to NULL & payment_total expression/default is set to 0.00)!
WHERE invoice_id = 1;	
-- OR
UPDATE invoices
SET 
	payment_total = invoice_total * 0.5,		-- Cx has done half payment of the invoice total, so we will update the half payment in the payment total!
      payment_date = due_date					-- payment_date is due_date because on due_date cx has made some payment!
WHERE  invoice_id = 3;




-- -------------// Updating Multiple Rows // -----------------------
-- 1. It is same as updating single row, but the syntax should be more advance/generic. Suppose 1 client have multile invoice id and we can change all the invoice at a time.
-- 2. Note: BY default the MySQL workbench will give you error, it doesn't happens with any other editor because the MySQL workbench use safe mode update which allows youto update single record at a time. Any how we can change this option by going to EDIT>>PREFERENCES>>SQLEDITOR>>Disable the last option.
-- 3. We can also write this using 2nd method by specifying the values and all the where clause operatores can be used here.
UPDATE invoices
SET 
	payment_total = invoice_total * 0.5,		-- Cx has done half payment of the invoice total, so we will update the half payment in the payment total!
      payment_date = due_date					-- payment_date is due_date because on due_date cx has made some payment!
WHERE  client_id = 3;						-- All the invoices for client_id 3 has been updated!
-- OR
UPDATE invoices
SET 
	payment_total = invoice_total * 0.5,		-- Cx has done half payment of the invoice total, so we will update the half payment in the payment total!
      payment_date = due_date					-- payment_date is due_date because on due_date cx has made some payment!
WHERE  client_id IN (3, 4);					-- This will update client id 4 and 5, but this is optional and you can choose not to use!




-- -------------// Using Subqueries in Updates // -----------------------
-- 1. Here we will use select query as sub query and then update the table on accordingly. We will say that I am not aware of client_id, so first we will get the client_id and then pass that in update statement.
-- 2. We took above example and just passing the select query in place of client_id because we will assume that we don't know client_id.
-- 3. 
UPDATE invoices
SET 
	payment_total = invoice_total * 0.5,		-- Cx has done half payment of the invoice total, so we will update the half payment in the payment total!
      payment_date = due_date					-- payment_date is due_date because on due_date cx has made some payment!
WHERE  client_id =						-- Note: Always use the subquery in where clause with in brackets "()" so that SQL will execute this first and then pass the value to the update query!
		(SELECT client_id
		FROM clients
		WHERE name ='Myworks');				-- Myworks has one client_id and this will execute first and then update will happen!
-- OR
UPDATE invoices
SET 
	payment_total = invoice_total * 0.5,		-- Cx has done half payment of the invoice total, so we will update the half payment in the payment total!
      payment_date = due_date					-- payment_date is due_date because on due_date cx has made some payment!
WHERE  client_id IN 
		(SELECT client_id
		FROM clients
		WHERE state IN ('CA', 'NY'));			-- Myworks has one client_id and this will execute first and then update will happen!




-- -------------// Deleting Rows // -----------------------
-- 1. Suppose if you waant to delete any record in the table, we can use the same where clause and below query to delete the data from the table.
-- 2. If you just specify DLETE from table name without specifying any where clause then it will delete all the record from tables.
DELETE FROM invoices						-- Client_id we will get from sub query!
WHERE client_id = (
		SELECT *
            FROM clients
            WHERE name = 'Myworks')				-- The 'Myworks' have client_id which we are not aware of? so this will filter based on the name and then pass the id to Delete query!




-- -------------// Restoring the Databases // -----------------------
-- 1. The restoring of database means "to get the orginal values or record which we changed earlier."
-- 2. Simply run the SQL query script again to get the default values for upcoimg sessions.
