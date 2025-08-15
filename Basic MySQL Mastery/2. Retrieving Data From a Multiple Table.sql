-- ====================================// Retrieving Data From a Multiple Table // ===================================================

-- -------------// Inner Joins // -----------------------
-- 1. It is use to JOIN to different table with in the database, as you can see that I want orders and customers table data together.
-- 2. Now the primary key for customer_id is same for both the tables orders and customers, so we will say that join orders and customers by referring and comparing customer_id of both the tables (1st query).
-- 3. We can specify table name with any letter you wanted and then use just the letter to refer the table name (3rd query).
SELECT *
FROM orders
INNER JOIN customers										-- We can use only "JOIN" as well!
		ON orders.customer_id = customers.customer_id;
-- OR
SELECT order_id, first_name, last_name, orders.customer_id  			-- The reason we specified "orders.customer_id" to say sql that get, customer_id from orders table. If we don't specify then it will get confused with both tables customer_id.
FROM orders
INNER JOIN customers
		ON orders.customer_id = customers.customer_id;
-- OR
SELECT order_id, first_name, last_name, o.customer_id
FROM orders o											-- letter "o" in now referred to orders table and we can specify this letter where ever orders tabale name is present.
INNER JOIN customers c
		ON o.customer_id = c.customer_id;




-- -------------// Joining Across Databases // -----------------------
-- 1. In this we will JOIN tables from multiple seperate databases (see 1st query).
-- 2. We should only pre-fix the database name before tablename which are not part of current database.
SELECT *
FROM order_items oi
INNER JOIN sql_inventory.products p  		-- sql_inventory is completely different database so we specify the "databasename.tablename" to get details of the table.
		ON oi.product_id = p.product_id;


-- -------------// Self Joins // -----------------------
-- 1. Suppose if you want to join two columns from the same table then we make use of self-join.
-- 2. E.g; I want to know employee's reports to manager's, but here employee's manager is also an employee in the orginazation, so we want this manager as well and this goes on to top-level hirarchy.
USE sql_hr;
SELECT 
	e.employee_id, 
	e.first_name, 
      m.first_name AS manager
FROM employees e						 						-- Get employees from table!
INNER JOIN employees m											-- Join employees which reports to 1st line employees!
		ON e.reports_to = m.employee_id;						      -- Take reports_to column from employee table and match with employee_id from the same table.



-- -------------// Joining Multiple Tables // -----------------------
-- 1. This is similar to self-join but here we will use multiple coulmns to JOIN and get the values.
-- 2. I want customer order_id, first_name, last_name with shipping date and order_status which is stored in different table.
-- 3. We can have multiple JOIN fuctions in sql queries depending on the requirement.
USE sql_store;
SELECT 
    o.order_id,
    o.order_date,
    c.first_name,
    c.last_name,
    os.name AS 'Current Status'
FROM orders o								 -- Get orders table as "o"!
INNER JOIN customers c						 -- Get customer table as "c"!
		ON o.customer_id = c.customer_id	 -- Join orders & customers table based on customer_id of both the tables.
INNER JOIN order_statuses os				 -- Get order_statuses table as "os"!
		ON o.status = os.order_status_id;	 -- Now, finally joining order_statuses table & orders table based on status and order_status_id.


-- -------------// Compound Join Conditions // -----------------------
-- 1. The reason why we use compound join is to get seperate values for each order_id and customer_is tables.
-- 2. We need to filter out all the data with the same product_id and order_id. We will need a combination of two inner join functions to evaluate the final result.
SELECT *
FROM order_items oi
INNER JOIN order_item_notes oin
		ON oi.order_id = oin.order_id
		AND oi.product_id = oin.product_id;
 


-- -------------// Implicit Join Syntax // -----------------------
-- 1. Specifying multiple table in the from statement line only. Instead of using Inner Join.
-- 2. See he first query, it is very simple to get values using INNER Join but you can also use IMPLICT join.
-- 3. If you see the 2nd query we have not used any kind of INNER JOIN function. Instead we used WHERE clause and it will give you the same result.
-- 4. Don't practise to use this kind of syntax because if you forget to use where clause then it will give you result in cross join.
SELECT *
FROM orders o
INNER JOIN customers c
		ON o.customer_id = c.customer_id;
-- OR 
-- This below is Implict Join Syntax!
SELECT *
FROM orders o, customers c
WHERE o.customer_id = c.customer_id;



-- -------------// Outer Joins // -----------------------
-- 1. Now if you see the first query we can find that, we will get customers deatils who only have orders but what if we want details of customers who don't have any orders.
-- 2. To solve above problem we use OUTER JOIN. If you use outer join then we will get customer who have orders and also who don't have orders.
-- 3. In this also we have two kind of outer join (LEFT & RIGHT).
-- 4. If you specify LEFT then we will get all customer_id from (customers table), no matter if they have orders or not (2nd query).
-- 5. If you specify RIGHT then we will get all customer_id  from (customers table), no matter if they have orders or not (3rd query).
-- 6. NOTE: I have mentioned LEFT & RIGHT for same table because the 2nd query FROM clause and 3rd query FROM clause is swapped.
-- 7. No need to specify OUTER term in the query, because if you say LEFT or RIGHT its means that you are doing OUTER JOIN.
SELECT
    c.customer_id,
    c.first_name,
    o.order_id
FROM customers c
INNER JOIN orders o
		ON c.customer_id = o.customer_id;
-- OR
SELECT
    c.customer_id,
    c.first_name,
    o.order_id
FROM customers c   					-- Left table is customers!
LEFT JOIN orders o
		ON c.customer_id = o.customer_id;
-- OR
SELECT
    c.customer_id,
    c.first_name,
    o.order_id
FROM orders o						-- Right table is customers becoz we have swapped in the from clause!
RIGHT JOIN customers c
		ON c.customer_id = o.customer_id;
        
        

-- -------------// Outer Join Between Multiple Tables // -----------------------
-- 1. We can join multiple tables using multiple OUTER functions.
-- 2. If you can see the 1st query, I will not get the correct result beacuse some of our orders don't have shippers so we will not get correct result.
-- 3. 2nd query states " get all customers wheather they have any orders or not & for those who do have orders, we get all shipeers wheather they have shippers or not.
-- 4. We will get the same result if you just swap the order of the tables (check outer join). Always use any one kind of join to avoid confusion.
SELECT
    c.customer_id,
    c.first_name,
    o.order_id
FROM customers c   								-- Get all the customers_id from customers table!
LEFT JOIN orders o								-- Join customers table with all customers_id wheather they have any orders or not!
		ON c.customer_id = o.customer_id
INNER JOIN shippers sh							      -- Join shippers table with all shipper_id.
		ON o.shipper_id = sh.shipper_id; 
-- OR
SELECT
    c.customer_id,
    c.first_name,
    o.order_id,
    sh.name AS 'shipper'
FROM customers c   								-- Get all the customers_id from customers table!
LEFT JOIN orders o								-- Join customers table with all customers_id wheather they have any orders or not!
		ON c.customer_id = o.customer_id
LEFT JOIN shippers sh					 		      -- Join shippers table with all shipper_id wheather they have any orders or not!.
		ON o.shipper_id = sh.shipper_id; 



-- -------------// Self Outer Joins // -----------------------
-- 1. Remember the INNER join where we got all the details of employee who reports to there managers.
-- 2. But as we know the CEO of company don't have any manager and that should return NULL value but due to INNER JOIN we will not see that.
-- 3. We use SELF Outer Join to get all employees wheather they have manager's or not.
USE sql_hr;
SELECT
	e.employee_id, 
	e.first_name, 
      m.first_name AS manager
FROM employees e						 						-- Get employees from table!
LEFT JOIN employees m											-- Join employees to their managers (employees tables) wheather they reports to manager or not.
		ON e.reports_to = m.employee_id;



-- -------------// The USING Clause // -----------------------
-- 1. This USING clause is used to simplify the command in simple ways. Instead of using "(ON c.customer_id = o.customer_id)", we can directly put "USING(customer_id)"
-- 2. If we have same coulmn name in both the tables and pulling data on comparing them. so we will user ON command.
-- 3. We can use this USING clause with INNER, OUTER, LEFT, RIGHT joins.
-- 4. The USING clause only works if the column name is same across the database tables.
-- 5. We can also use this keyword in composite join (table which have multiple primary keys), see order_item tables for info.
SELECT
    c.customer_id,
    c.first_name,
    o.order_id,
    sh.name AS 'shippers'
FROM customers c   								
INNER JOIN orders o								
		USING(customer_id)		-- The column customer_id is present in both the tables (customers & orders) so we are using USING clause!
LEFT JOIN shippers sh				-- Join shippers table with all shipper_id wheather they have any orders or not!
		USING(shipper_id);		-- Column shipper_id is avaliable in both the tables (orders & shippers), so we can write this way!
-- OR
SELECT *
FROM order_items oi
INNER JOIN order_item_notes oin
	USING(order_id, product_id);		-- Earlier this was the command (ON oi.order_id = oin.order_id AND oi.product_id = oin.product_id)!	



-- -------------// Natural Joins // -----------------------
-- 1. This Natural join is used to get details of two-different tables, if any of the column name matched in both the tables.
-- 2. It is not easyalways to use this join because it will decide on what table to join automatically.
SELECT 
	o.order_id,
      c.first_name
FROM orders o
NATURAL JOIN customers c;   			-- It is using order_id of both tables (orders & customers) and matches automatically when we specify NATURAL join!



-- -------------// Cross Joins // -----------------------
-- 1. We use Cross join to get all the details from 1st & 2nd table.
-- 2. We can use explict and implict syntax in thsi cross join.
-- 3. It is used to get data associated to multiples sub data (Get product details of one particular customer he have order or wise versa).
-- 4. E.g.; (CX1 has order 1,2,3,4,5), (CX2 has orders 1,2,3,4,5,6) and so on and we will get 11 rows of data.
SELECT
	c.first_name AS customers,
	p.name AS product
FROM customers c
CROSS JOIN products p        		-- This is Explict syntax for cross join!
ORDER BY c.first_name;
-- OR
SELECT
	c.first_name AS customers,
	p.name AS product
FROM customers c, products p		-- This is Implict syntax for cross join! (Instead of typing cross join just select multiple table using FROM clause)!
ORDER BY c.first_name;


-- -------------// Unions // -----------------------
-- 1. It is mostly used to combine data from 2 or more different queries (See 1st query).
-- 2. In the 1st query both of our query is against the same table.
-- 3. We can also use queries against different tables and then we can combine there result in one-result set.
-- 4. If you see the 2nd query the data it is from 2-different tables. Though we are using two different query but with UNION the result set will be in one column itselft.
SELECT 
	order_id, 
	order_date,
      "Active" AS Status			-- We are using "Active" string to say that orders above '2019-01-01' is still Active!
FROM orders
WHERE order_date >= '2019-01-01'
UNION
SELECT 
	order_id, 
	order_date,
      "Inactive" AS Status			-- We are using "Inactive" string to say that orders below '2019-01-01' is Inactive!
FROM orders
WHERE order_date < '2019-01-01';
-- OR
SELECT first_name AS customers	-- NOTE: what ever we have specified in the first select column, it will be the name of the column result!
FROM customers				-- customers table have 10 different first name!
UNION
SELECT name					-- shippers have 5 five names! "(Total in one coumn we will get 15 data)"
FROM shippers;
